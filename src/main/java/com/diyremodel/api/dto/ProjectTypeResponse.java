package com.diyremodel.api.dto;

public record ProjectTypeResponse(
    Long id,
    String name,
    String description,
    String icon,
    String status,
    int displayOrder
) {}
