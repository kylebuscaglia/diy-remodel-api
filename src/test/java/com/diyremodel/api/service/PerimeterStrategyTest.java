package com.diyremodel.api.service;

import java.math.BigDecimal;

import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.*;

class PerimeterStrategyTest {

    private final PerimeterStrategy strategy = new PerimeterStrategy();

    @Test
    void calculatesPerimeterFor100Sqft() {
        // perimeter = 4 * sqrt(100) = 40
        assertEquals(40, strategy.calculate(100, BigDecimal.ZERO));
    }

    @Test
    void calculatesPerimeterFor200Sqft() {
        // perimeter = 4 * sqrt(200) = 56.57, ceil = 57
        assertEquals(57, strategy.calculate(200, BigDecimal.ZERO));
    }

    @Test
    void calculatesPerimeterForSmallRoom() {
        // perimeter = 4 * sqrt(1) = 4
        assertEquals(4, strategy.calculate(1, BigDecimal.ZERO));
    }
}
