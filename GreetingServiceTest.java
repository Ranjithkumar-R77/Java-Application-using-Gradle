package com.example.devops;

import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;

class GreetingServiceTest {

    private final GreetingService service = new GreetingService();

    @Test
    void greetsByName() {
        assertEquals("Hello, Alice!", service.greet("Alice"));
    }

    @Test
    void defaultsToWorldWhenBlank() {
        assertEquals("Hello, World!", service.greet("  "));
        assertEquals("Hello, World!", service.greet(null));
    }
}
