package com.diyremodel.api.service;

import java.math.BigDecimal;

import org.springframework.stereotype.Component;

@Component("FIXED")
public class FixedStrategy implements CalculationStrategy {

    @Override
    public int calculate(int squareFeet, BigDecimal coefficient) {
        return coefficient.intValue();
    }
}
