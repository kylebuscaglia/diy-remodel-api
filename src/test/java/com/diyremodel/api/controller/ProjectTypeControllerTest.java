package com.diyremodel.api.controller;

import java.util.List;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.web.server.ResponseStatusException;

import com.diyremodel.api.dto.ProjectTypeResponse;
import com.diyremodel.api.dto.QuestionResponse;
import com.diyremodel.api.model.ProjectType;
import com.diyremodel.api.model.ProjectTypeStatus;
import com.diyremodel.api.service.ProjectTypeService;
import com.diyremodel.api.service.QuestionService;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

class ProjectTypeControllerTest {

    private ProjectTypeService projectTypeService;
    private QuestionService questionService;
    private ProjectTypeController controller;

    @BeforeEach
    void setUp() {
        projectTypeService = mock(ProjectTypeService.class);
        questionService = mock(QuestionService.class);
        controller = new ProjectTypeController(projectTypeService, questionService);
    }

    @Test
    void getAllProjectTypesReturnsOrderedList() {
        var bedroom = new ProjectTypeResponse(1L, "Bedroom", "Remodel your bedroom", "bed", "ACTIVE", 1);
        var bathroom = new ProjectTypeResponse(2L, "Bathroom", "Remodel your bathroom", "bath", "ACTIVE", 2);
        var kitchen = new ProjectTypeResponse(3L, "Kitchen", "Remodel your kitchen", "kitchen", "COMING_SOON", 3);

        when(projectTypeService.getAllProjectTypes()).thenReturn(List.of(bedroom, bathroom, kitchen));

        List<ProjectTypeResponse> result = controller.getAllProjectTypes();

        assertEquals(3, result.size());
        assertEquals("Bedroom", result.get(0).name());
        assertEquals("ACTIVE", result.get(0).status());
        assertEquals("COMING_SOON", result.get(2).status());
        assertEquals(1, result.get(0).displayOrder());
    }

    @Test
    void getQuestionsReturnsQuestionTreeForValidProjectType() {
        ProjectType pt = new ProjectType();
        pt.setId(1L);
        pt.setStatus(ProjectTypeStatus.ACTIVE);
        when(projectTypeService.getProjectTypeById(1L)).thenReturn(pt);

        var childQuestion = new QuestionResponse(2L, "Carpet Grade", "Choose grade", "SINGLE_SELECT", "Yes", List.of(), List.of());
        var rootQuestion = new QuestionResponse(1L, "Flooring Type", "Choose flooring", "SINGLE_SELECT", null, List.of(), List.of(childQuestion));
        when(questionService.getQuestionsForProjectType(1L)).thenReturn(List.of(rootQuestion));

        List<QuestionResponse> result = controller.getQuestions(1L);

        assertEquals(1, result.size());
        assertEquals("Flooring Type", result.get(0).text());
        assertEquals(1, result.get(0).children().size());
        assertEquals("Carpet Grade", result.get(0).children().get(0).text());
        assertEquals("Yes", result.get(0).children().get(0).triggerAnswer());
    }

    @Test
    void getQuestionsReturnsEmptyListForProjectTypeWithNoQuestions() {
        ProjectType pt = new ProjectType();
        pt.setId(1L);
        pt.setStatus(ProjectTypeStatus.ACTIVE);
        when(projectTypeService.getProjectTypeById(1L)).thenReturn(pt);
        when(questionService.getQuestionsForProjectType(1L)).thenReturn(List.of());

        List<QuestionResponse> result = controller.getQuestions(1L);

        assertTrue(result.isEmpty());
    }

    @Test
    void getQuestionsThrows404ForInvalidProjectType() {
        when(projectTypeService.getProjectTypeById(999L))
                .thenThrow(new ProjectTypeService.ProjectTypeNotFoundException(999L));

        ResponseStatusException ex = assertThrows(ResponseStatusException.class,
                () -> controller.getQuestions(999L));

        assertEquals(404, ex.getStatusCode().value());
    }
}
