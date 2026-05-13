package com.diyremodel.api.dto;

public record AnswerOptionResponse(
    Long id,
    String label,
    String value,
    int displayOrder
) {}
