package com.diyremodel.api.controller;

import java.util.List;

import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.server.ResponseStatusException;

import com.diyremodel.api.dto.ProjectTypeResponse;
import com.diyremodel.api.dto.QuestionResponse;
import com.diyremodel.api.service.ProjectTypeService;
import com.diyremodel.api.service.QuestionService;

@RestController
@RequestMapping("/api/project-types")
public class ProjectTypeController {

    private final ProjectTypeService projectTypeService;
    private final QuestionService questionService;

    public ProjectTypeController(ProjectTypeService projectTypeService, QuestionService questionService) {
        this.projectTypeService = projectTypeService;
        this.questionService = questionService;
    }

    @GetMapping
    public List<ProjectTypeResponse> getAllProjectTypes() {
        return projectTypeService.getAllProjectTypes();
    }

    @GetMapping("/{id}/questions")
    public List<QuestionResponse> getQuestions(@PathVariable Long id) {
        try {
            projectTypeService.getProjectTypeById(id);
        } catch (ProjectTypeService.ProjectTypeNotFoundException e) {
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, e.getMessage());
        }
        return questionService.getQuestionsForProjectType(id);
    }
}
