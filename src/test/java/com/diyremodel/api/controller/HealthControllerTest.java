package com.diyremodel.api.controller;

import java.sql.Connection;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.Map;

import javax.sql.DataSource;

import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.when;

class HealthControllerTest {

    @Test
    void healthReturnsUpWhenDatabaseIsReachable() throws Exception {
        DataSource dataSource = mock(DataSource.class);
        Connection connection = mock(Connection.class);
        Statement statement = mock(Statement.class);

        when(dataSource.getConnection()).thenReturn(connection);
        when(connection.createStatement()).thenReturn(statement);
        when(statement.execute("SELECT 1")).thenReturn(true);

        HealthController controller = new HealthController(dataSource);
        Map<String, String> result = controller.health();

        assertEquals("UP", result.get("status"));
        assertEquals("UP", result.get("database"));
    }

    @Test
    void healthReturnsDownWhenDatabaseIsUnreachable() throws Exception {
        DataSource dataSource = mock(DataSource.class);
        when(dataSource.getConnection()).thenThrow(new SQLException("Connection refused"));

        HealthController controller = new HealthController(dataSource);
        Map<String, String> result = controller.health();

        assertEquals("DOWN", result.get("status"));
        assertEquals("DOWN", result.get("database"));
        assertEquals("Connection refused", result.get("error"));
    }
}
