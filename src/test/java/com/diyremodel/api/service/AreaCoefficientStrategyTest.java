package com.diyremodel.api.service;

import java.math.BigDecimal;

import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.*;

class AreaCoefficientStrategyTest {

    private final AreaCoefficientStrategy strategy = new AreaCoefficientStrategy();

    @Test
    void calculatesFlooringQuantity() {
        // 200 * 1.1 = 220
        assertEquals(220, strategy.calculate(200, new BigDecimal("1.1")));
    }

    @Test
    void calculatesPaintQuantity() {
        // 200 * 0.016 = 3.2 -> ceil = 4
        assertEquals(4, strategy.calculate(200, new BigDecimal("0.016")));
    }

    @Test
    void calculatesPrimerQuantity() {
        // 200 * 0.008 = 1.6 -> ceil = 2
        assertEquals(2, strategy.calculate(200, new BigDecimal("0.008")));
    }

    @Test
    void calculatesPainterseTapeQuantity() {
        // 200 * 0.01 = 2.0 -> ceil = 2
        assertEquals(2, strategy.calculate(200, new BigDecimal("0.01")));
    }

    @Test
    void returnsMinimumOfOneForSmallValues() {
        // 10 * 0.008 = 0.08 -> ceil = 1, max(1, 1) = 1
        assertEquals(1, strategy.calculate(10, new BigDecimal("0.008")));
    }

    @Test
    void handlesGroutCoefficient() {
        // 200 * 0.02 = 4.0 -> ceil = 4
        assertEquals(4, strategy.calculate(200, new BigDecimal("0.02")));
    }

    @Test
    void handlesAdhesiveCoefficient() {
        // 200 * 0.025 = 5.0 -> ceil = 5
        assertEquals(5, strategy.calculate(200, new BigDecimal("0.025")));
    }
}
