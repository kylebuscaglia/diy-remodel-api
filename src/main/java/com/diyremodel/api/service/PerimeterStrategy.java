package com.diyremodel.api.service;

import java.math.BigDecimal;

import org.springframework.stereotype.Component;

@Component("PERIMETER")
public class PerimeterStrategy implements CalculationStrategy {

    @Override
    public int calculate(int squareFeet, BigDecimal coefficient) {
        double perimeter = 4 * Math.sqrt(squareFeet);
        return Math.max(1, (int) Math.ceil(perimeter));
    }
}
