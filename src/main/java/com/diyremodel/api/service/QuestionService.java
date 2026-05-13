package com.diyremodel.api.service;

import java.util.List;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.diyremodel.api.dto.AnswerOptionResponse;
import com.diyremodel.api.dto.QuestionResponse;
import com.diyremodel.api.model.AnswerOption;
import com.diyremodel.api.model.Question;
import com.diyremodel.api.repository.ProjectTypeQuestionRepository;

@Service
public class QuestionService {

    private final ProjectTypeQuestionRepository projectTypeQuestionRepository;

    public QuestionService(ProjectTypeQuestionRepository projectTypeQuestionRepository) {
        this.projectTypeQuestionRepository = projectTypeQuestionRepository;
    }

    @Transactional(readOnly = true)
    public List<QuestionResponse> getQuestionsForProjectType(Long projectTypeId) {
        return projectTypeQuestionRepository.findByProjectTypeIdOrderByDisplayOrderAsc(projectTypeId)
                .stream()
                .map(ptq -> toResponseTree(ptq.getQuestion()))
                .toList();
    }

    private QuestionResponse toResponseTree(Question question) {
        List<AnswerOptionResponse> options = question.getAnswerOptions()
                .stream()
                .map(this::toOptionResponse)
                .toList();

        List<QuestionResponse> children = question.getChildren()
                .stream()
                .map(this::toResponseTree)
                .toList();

        return new QuestionResponse(
                question.getId(),
                question.getText(),
                question.getDescription(),
                question.getType().name(),
                question.getTriggerAnswer(),
                options,
                children
        );
    }

    private AnswerOptionResponse toOptionResponse(AnswerOption option) {
        return new AnswerOptionResponse(
                option.getId(),
                option.getLabel(),
                option.getValue(),
                option.getDisplayOrder()
        );
    }
}
