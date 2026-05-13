package com.diyremodel.api.service;

import java.math.BigDecimal;

import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.*;

class FixedStrategyTest {

    private final FixedStrategy strategy = new FixedStrategy();

    @Test
    void returnsFixedQuantityRegardlessOfSquareFeet() {
        assertEquals(3, strategy.calculate(200, new BigDecimal("3")));
        assertEquals(3, strategy.calculate(500, new BigDecimal("3")));
        assertEquals(1, strategy.calculate(100, new BigDecimal("1")));
    }
}
