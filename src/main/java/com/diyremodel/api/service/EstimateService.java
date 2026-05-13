package com.diyremodel.api.service;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.diyremodel.api.dto.EstimateItemResponse;
import com.diyremodel.api.dto.EstimateResponse;
import com.diyremodel.api.model.ProjectMaterial;
import com.diyremodel.api.model.ProjectMaterialInclusionCondition;
import com.diyremodel.api.model.ProjectType;
import com.diyremodel.api.repository.ProjectMaterialRepository;

@Service
public class EstimateService {

    private final ProjectMaterialRepository projectMaterialRepository;
    private final ProjectTypeService projectTypeService;
    private final Map<String, CalculationStrategy> strategies;

    public EstimateService(ProjectMaterialRepository projectMaterialRepository,
                           ProjectTypeService projectTypeService,
                           Map<String, CalculationStrategy> strategies) {
        this.projectMaterialRepository = projectMaterialRepository;
        this.projectTypeService = projectTypeService;
        this.strategies = strategies;
    }

    @Transactional(readOnly = true)
    public EstimateResponse generateEstimate(Long projectTypeId, Map<String, String> answers) {
        ProjectType projectType = projectTypeService.getProjectTypeById(projectTypeId);

        int squareFeet = extractSquareFeet(projectType, answers);

        List<ProjectMaterial> materials = projectMaterialRepository.findByProjectTypeId(projectTypeId);

        List<EstimateItemResponse> items = new ArrayList<>();
        for (ProjectMaterial material : materials) {
            if (matchesConditions(material, answers)) {
                items.add(buildEstimateLineItem(material, squareFeet));
            }
        }

        return new EstimateResponse(items);
    }

    private int extractSquareFeet(ProjectType projectType, Map<String, String> answers) {
        if (projectType.getDimensionQuestion() == null) {
            throw new InvalidEstimateRequestException("Project type has no dimension question configured");
        }

        String questionId = projectType.getDimensionQuestion().getId().toString();
        String sqftAnswer = answers.get(questionId);

        if (sqftAnswer == null || sqftAnswer.isBlank()) {
            throw new InvalidEstimateRequestException("Room size answer is required");
        }

        try {
            int sqft = Integer.parseInt(sqftAnswer);
            if (sqft <= 0) {
                throw new InvalidEstimateRequestException("Room size must be a positive number");
            }
            return sqft;
        } catch (NumberFormatException e) {
            throw new InvalidEstimateRequestException("Room size must be a valid number");
        }
    }

    private boolean matchesConditions(ProjectMaterial material, Map<String, String> answers) {
        List<ProjectMaterialInclusionCondition> conditions = material.getConditions();
        if (conditions.isEmpty()) {
            return true;
        }
        for (ProjectMaterialInclusionCondition condition : conditions) {
            String questionId = condition.getQuestion().getId().toString();
            String userAnswer = answers.get(questionId);
            if (!condition.getAnswerValue().equals(userAnswer)) {
                return false;
            }
        }
        return true;
    }

    private EstimateItemResponse buildEstimateLineItem(ProjectMaterial material, int squareFeet) {
        String strategyName = material.getCalculationStrategy().name();
        CalculationStrategy strategy = strategies.get(strategyName);
        if (strategy == null) {
            throw new IllegalStateException("Unknown calculation strategy: " + strategyName);
        }

        int quantity = strategy.calculate(squareFeet, material.getCoefficient());

        BigDecimal hdTotal = material.getHdUnitCost().multiply(BigDecimal.valueOf(quantity));
        BigDecimal lowesTotal = material.getLowesUnitCost().multiply(BigDecimal.valueOf(quantity));

        return new EstimateItemResponse(
                material.getProductName(),
                quantity,
                material.getUnit(),
                new EstimateItemResponse.RetailerPricing(material.getHdUnitCost(), hdTotal, material.getHdUrl()),
                new EstimateItemResponse.RetailerPricing(material.getLowesUnitCost(), lowesTotal, material.getLowesUrl())
        );
    }

    public static class InvalidEstimateRequestException extends RuntimeException {
        public InvalidEstimateRequestException(String message) {
            super(message);
        }
    }
}
