package com.diyremodel.api.service;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

import com.diyremodel.api.dto.EstimateResponse;
import com.diyremodel.api.model.CalculationStrategyType;
import com.diyremodel.api.model.ProjectMaterial;
import com.diyremodel.api.model.ProjectMaterialInclusionCondition;
import com.diyremodel.api.model.ProjectType;
import com.diyremodel.api.model.Question;
import com.diyremodel.api.model.QuestionType;
import com.diyremodel.api.repository.ProjectMaterialRepository;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

class EstimateServiceTest {

    private ProjectMaterialRepository projectMaterialRepository;
    private ProjectTypeService projectTypeService;
    private EstimateService estimateService;

    @BeforeEach
    void setUp() {
        projectMaterialRepository = mock(ProjectMaterialRepository.class);
        projectTypeService = mock(ProjectTypeService.class);

        Map<String, CalculationStrategy> strategies = Map.of(
                "AREA_COEFFICIENT", new AreaCoefficientStrategy(),
                "FIXED", new FixedStrategy(),
                "PERIMETER", new PerimeterStrategy()
        );

        estimateService = new EstimateService(projectMaterialRepository, projectTypeService, strategies);
    }

    private ProjectType buildProjectType(Long dimensionQuestionId) {
        ProjectType pt = new ProjectType();
        pt.setId(1L);
        Question dimQ = new Question();
        dimQ.setId(dimensionQuestionId);
        dimQ.setType(QuestionType.NUMERIC_INPUT);
        pt.setDimensionQuestion(dimQ);
        return pt;
    }

    private ProjectMaterial buildMaterial(String name, String unit, CalculationStrategyType strategy,
                                          BigDecimal coefficient, BigDecimal hdCost, BigDecimal lowesCost) {
        ProjectMaterial m = new ProjectMaterial();
        m.setProductName(name);
        m.setUnit(unit);
        m.setCalculationStrategy(strategy);
        m.setCoefficient(coefficient);
        m.setHdUnitCost(hdCost);
        m.setHdUrl("https://hd.example.com");
        m.setLowesUnitCost(lowesCost);
        m.setLowesUrl("https://lowes.example.com");
        m.setConditions(new ArrayList<>());
        return m;
    }

    private void addCondition(ProjectMaterial material, Long questionId, String answerValue) {
        ProjectMaterialInclusionCondition c = new ProjectMaterialInclusionCondition();
        Question q = new Question();
        q.setId(questionId);
        c.setQuestion(q);
        c.setAnswerValue(answerValue);
        c.setProjectMaterial(material);
        material.getConditions().add(c);
    }

    @Test
    void areaCoefficientProducesCorrectQuantityAndCost() {
        when(projectTypeService.getProjectTypeById(1L)).thenReturn(buildProjectType(10L));

        ProjectMaterial carpet = buildMaterial("Carpet (Standard)", "sqft",
                CalculationStrategyType.AREA_COEFFICIENT, new BigDecimal("1.1"),
                new BigDecimal("1.50"), new BigDecimal("1.40"));
        when(projectMaterialRepository.findByProjectTypeId(1L)).thenReturn(List.of(carpet));

        EstimateResponse response = estimateService.generateEstimate(1L, Map.of("10", "200"));

        assertEquals(1, response.items().size());
        assertEquals(220, response.items().get(0).quantity());
        assertEquals(new BigDecimal("330.00"), response.items().get(0).hd().totalCost());
        assertEquals(new BigDecimal("308.00"), response.items().get(0).lowes().totalCost());
    }

    @Test
    void fixedStrategyReturnsFixedQuantity() {
        when(projectTypeService.getProjectTypeById(1L)).thenReturn(buildProjectType(10L));

        ProjectMaterial fan = buildMaterial("Exhaust Fan", "unit",
                CalculationStrategyType.FIXED, new BigDecimal("1"),
                new BigDecimal("45.00"), new BigDecimal("42.00"));
        when(projectMaterialRepository.findByProjectTypeId(1L)).thenReturn(List.of(fan));

        EstimateResponse response = estimateService.generateEstimate(1L, Map.of("10", "200"));

        assertEquals(1, response.items().get(0).quantity());
    }

    @Test
    void perimeterStrategyCalculatesCorrectly() {
        when(projectTypeService.getProjectTypeById(1L)).thenReturn(buildProjectType(10L));

        ProjectMaterial trim = buildMaterial("Baseboard Trim", "lft",
                CalculationStrategyType.PERIMETER, BigDecimal.ZERO,
                new BigDecimal("1.25"), new BigDecimal("1.30"));
        when(projectMaterialRepository.findByProjectTypeId(1L)).thenReturn(List.of(trim));

        // sqft=100 -> perimeter = 4 * sqrt(100) = 40
        EstimateResponse response = estimateService.generateEstimate(1L, Map.of("10", "100"));

        assertEquals(40, response.items().get(0).quantity());
    }

    @Test
    void materialWithConditionsMatchesWhenAllConditionsMet() {
        when(projectTypeService.getProjectTypeById(1L)).thenReturn(buildProjectType(10L));

        ProjectMaterial tile = buildMaterial("Tile (Luxury)", "sqft",
                CalculationStrategyType.AREA_COEFFICIENT, new BigDecimal("1.1"),
                new BigDecimal("8.00"), new BigDecimal("7.50"));
        addCondition(tile, 20L, "Tile");
        addCondition(tile, 21L, "luxury");
        when(projectMaterialRepository.findByProjectTypeId(1L)).thenReturn(List.of(tile));

        EstimateResponse response = estimateService.generateEstimate(1L,
                Map.of("10", "200", "20", "Tile", "21", "luxury"));

        assertEquals(1, response.items().size());
        assertEquals("Tile (Luxury)", response.items().get(0).name());
    }

    @Test
    void materialWithConditionsDoesNotMatchOnPartialMatch() {
        when(projectTypeService.getProjectTypeById(1L)).thenReturn(buildProjectType(10L));

        ProjectMaterial tile = buildMaterial("Tile (Luxury)", "sqft",
                CalculationStrategyType.AREA_COEFFICIENT, new BigDecimal("1.1"),
                new BigDecimal("8.00"), new BigDecimal("7.50"));
        addCondition(tile, 20L, "Tile");
        addCondition(tile, 21L, "luxury");
        when(projectMaterialRepository.findByProjectTypeId(1L)).thenReturn(List.of(tile));

        // Only one condition matches
        EstimateResponse response = estimateService.generateEstimate(1L,
                Map.of("10", "200", "20", "Tile"));

        assertTrue(response.items().isEmpty());
    }

    @Test
    void unconditionalMaterialAlwaysMatches() {
        when(projectTypeService.getProjectTypeById(1L)).thenReturn(buildProjectType(10L));

        ProjectMaterial fan = buildMaterial("Exhaust Fan", "unit",
                CalculationStrategyType.FIXED, new BigDecimal("1"),
                new BigDecimal("45.00"), new BigDecimal("42.00"));
        // No conditions added
        when(projectMaterialRepository.findByProjectTypeId(1L)).thenReturn(List.of(fan));

        EstimateResponse response = estimateService.generateEstimate(1L, Map.of("10", "200"));

        assertEquals(1, response.items().size());
    }

    @Test
    void noMatchingMaterialsReturnsEmptyList() {
        when(projectTypeService.getProjectTypeById(1L)).thenReturn(buildProjectType(10L));

        ProjectMaterial tile = buildMaterial("Tile", "sqft",
                CalculationStrategyType.AREA_COEFFICIENT, new BigDecimal("1.1"),
                new BigDecimal("2.00"), new BigDecimal("2.25"));
        addCondition(tile, 20L, "Tile");
        when(projectMaterialRepository.findByProjectTypeId(1L)).thenReturn(List.of(tile));

        // Answer doesn't match
        EstimateResponse response = estimateService.generateEstimate(1L,
                Map.of("10", "200", "20", "Vinyl"));

        assertTrue(response.items().isEmpty());
    }

    @Test
    void missingProjectTypeIdThrows404() {
        when(projectTypeService.getProjectTypeById(999L))
                .thenThrow(new ProjectTypeService.ProjectTypeNotFoundException(999L));

        assertThrows(ProjectTypeService.ProjectTypeNotFoundException.class,
                () -> estimateService.generateEstimate(999L, Map.of("10", "200")));
    }

    @Test
    void missingRoomSizeAnswerThrowsBadRequest() {
        when(projectTypeService.getProjectTypeById(1L)).thenReturn(buildProjectType(10L));

        assertThrows(EstimateService.InvalidEstimateRequestException.class,
                () -> estimateService.generateEstimate(1L, Map.of()));
    }

    @Test
    void nonNumericRoomSizeThrowsBadRequest() {
        when(projectTypeService.getProjectTypeById(1L)).thenReturn(buildProjectType(10L));

        assertThrows(EstimateService.InvalidEstimateRequestException.class,
                () -> estimateService.generateEstimate(1L, Map.of("10", "abc")));
    }

    @Test
    void negativeRoomSizeThrowsBadRequest() {
        when(projectTypeService.getProjectTypeById(1L)).thenReturn(buildProjectType(10L));

        assertThrows(EstimateService.InvalidEstimateRequestException.class,
                () -> estimateService.generateEstimate(1L, Map.of("10", "-5")));
    }
}
