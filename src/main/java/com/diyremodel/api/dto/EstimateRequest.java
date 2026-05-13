package com.diyremodel.api.dto;

import java.util.Map;

public record EstimateRequest(
    Long projectTypeId,
    Map<String, String> answers
) {}
