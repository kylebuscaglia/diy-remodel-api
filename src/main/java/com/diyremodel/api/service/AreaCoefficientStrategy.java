package com.diyremodel.api.service;

import java.math.BigDecimal;
import java.math.RoundingMode;

import org.springframework.stereotype.Component;

@Component("AREA_COEFFICIENT")
public class AreaCoefficientStrategy implements CalculationStrategy {

    @Override
    public int calculate(int squareFeet, BigDecimal coefficient) {
        BigDecimal result = BigDecimal.valueOf(squareFeet).multiply(coefficient);
        return Math.max(1, result.setScale(0, RoundingMode.CEILING).intValue());
    }
}
