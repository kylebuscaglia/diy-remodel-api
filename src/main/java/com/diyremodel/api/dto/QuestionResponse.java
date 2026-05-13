package com.diyremodel.api.dto;

import java.util.List;

public record QuestionResponse(
    Long id,
    String text,
    String description,
    String type,
    String triggerAnswer,
    List<AnswerOptionResponse> answerOptions,
    List<QuestionResponse> children
) {}
