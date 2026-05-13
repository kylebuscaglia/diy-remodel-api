package com.diyremodel.api.dto;

import java.util.List;

public record EstimateResponse(
    List<EstimateItemResponse> items
) {}
