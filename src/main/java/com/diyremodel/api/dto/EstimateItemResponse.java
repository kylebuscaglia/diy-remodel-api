package com.diyremodel.api.dto;

import java.math.BigDecimal;

public record EstimateItemResponse(
    String name,
    int quantity,
    String unit,
    RetailerPricing hd,
    RetailerPricing lowes
) {
    public record RetailerPricing(
        BigDecimal unitCost,
        BigDecimal totalCost,
        String url
    ) {}
}
