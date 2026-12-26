package com.cookit.backend.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

// Temporary controller that exists only to prove the toolchain works end to end:
// JDK -> Maven -> Spring Boot -> embedded server -> HTTP response.
// Delete this once RecipeController exists and you've confirmed things run.
@RestController
public class HealthController {

    @GetMapping("/health")
    public String health() {
        return "CookIt backend is running";
    }

}
