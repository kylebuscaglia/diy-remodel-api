package com.diyremodel.api.service;

import java.util.ArrayList;
import java.util.List;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

import com.diyremodel.api.dto.QuestionResponse;
import com.diyremodel.api.model.AnswerOption;
import com.diyremodel.api.model.ProjectType;
import com.diyremodel.api.model.ProjectTypeQuestion;
import com.diyremodel.api.model.Question;
import com.diyremodel.api.model.QuestionType;
import com.diyremodel.api.repository.ProjectTypeQuestionRepository;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

class QuestionServiceTest {

    private ProjectTypeQuestionRepository ptqRepository;
    private QuestionService questionService;

    @BeforeEach
    void setUp() {
        ptqRepository = mock(ProjectTypeQuestionRepository.class);
        questionService = new QuestionService(ptqRepository);
    }

    @Test
    void returnsTopLevelQuestionsInOrder() {
        Question q1 = buildQuestion(1L, "Room Size", "Enter size", QuestionType.NUMERIC_INPUT);
        Question q2 = buildQuestion(2L, "Flooring Type", "Choose flooring", QuestionType.SINGLE_SELECT);
        addOption(q2, 1L, "Carpet", "carpet", 1);
        addOption(q2, 2L, "Hardwood", "hardwood", 2);

        ProjectTypeQuestion ptq1 = buildPtq(q1, 1);
        ProjectTypeQuestion ptq2 = buildPtq(q2, 2);

        when(ptqRepository.findByProjectTypeIdOrderByDisplayOrderAsc(1L))
                .thenReturn(List.of(ptq1, ptq2));

        List<QuestionResponse> result = questionService.getQuestionsForProjectType(1L);

        assertEquals(2, result.size());
        assertEquals("Room Size", result.get(0).text());
        assertEquals("NUMERIC_INPUT", result.get(0).type());
        assertEquals("Flooring Type", result.get(1).text());
        assertEquals(2, result.get(1).answerOptions().size());
        assertEquals("Carpet", result.get(1).answerOptions().get(0).label());
    }

    @Test
    void returnsNestedChildrenWithTriggerAnswer() {
        Question parent = buildQuestion(1L, "Replace Vanity?", "Do you want a vanity?", QuestionType.YES_NO);
        Question child = buildQuestion(2L, "Vanity Type", "Choose type", QuestionType.SINGLE_SELECT);
        child.setTriggerAnswer("Yes");
        child.setParentQuestion(parent);
        addOption(child, 1L, "Single", "single", 1);
        addOption(child, 2L, "Double", "double", 2);
        parent.getChildren().add(child);

        Question grandchild = buildQuestion(3L, "Vanity Grade", "Choose grade", QuestionType.SINGLE_SELECT);
        grandchild.setTriggerAnswer("single");
        grandchild.setParentQuestion(child);
        child.getChildren().add(grandchild);

        ProjectTypeQuestion ptq = buildPtq(parent, 1);
        when(ptqRepository.findByProjectTypeIdOrderByDisplayOrderAsc(1L))
                .thenReturn(List.of(ptq));

        List<QuestionResponse> result = questionService.getQuestionsForProjectType(1L);

        assertEquals(1, result.size());
        QuestionResponse parentResp = result.get(0);
        assertEquals("Replace Vanity?", parentResp.text());
        assertEquals(1, parentResp.children().size());

        QuestionResponse childResp = parentResp.children().get(0);
        assertEquals("Vanity Type", childResp.text());
        assertEquals("Yes", childResp.triggerAnswer());
        assertEquals(2, childResp.answerOptions().size());
        assertEquals(1, childResp.children().size());

        QuestionResponse grandchildResp = childResp.children().get(0);
        assertEquals("Vanity Grade", grandchildResp.text());
        assertEquals("single", grandchildResp.triggerAnswer());
    }

    @Test
    void returnsEmptyListForProjectTypeWithNoQuestions() {
        when(ptqRepository.findByProjectTypeIdOrderByDisplayOrderAsc(1L))
                .thenReturn(List.of());

        List<QuestionResponse> result = questionService.getQuestionsForProjectType(1L);

        assertTrue(result.isEmpty());
    }

    private Question buildQuestion(Long id, String text, String description, QuestionType type) {
        Question q = new Question();
        q.setId(id);
        q.setText(text);
        q.setDescription(description);
        q.setType(type);
        q.setChildren(new ArrayList<>());
        q.setAnswerOptions(new ArrayList<>());
        return q;
    }

    private void addOption(Question question, Long id, String label, String value, int order) {
        AnswerOption opt = new AnswerOption();
        opt.setId(id);
        opt.setLabel(label);
        opt.setValue(value);
        opt.setDisplayOrder(order);
        opt.setQuestion(question);
        question.getAnswerOptions().add(opt);
    }

    private ProjectTypeQuestion buildPtq(Question question, int order) {
        ProjectTypeQuestion ptq = new ProjectTypeQuestion();
        ptq.setQuestion(question);
        ptq.setDisplayOrder(order);
        ProjectType pt = new ProjectType();
        pt.setId(1L);
        ptq.setProjectType(pt);
        return ptq;
    }
}
