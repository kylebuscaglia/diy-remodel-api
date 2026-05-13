package com.diyremodel.api.service;

import java.math.BigDecimal;

public interface CalculationStrategy {
    int calculate(int squareFeet, BigDecimal coefficient);
}
