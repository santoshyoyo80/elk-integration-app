package com.elk.controller;

import lombok.extern.slf4j.Slf4j;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@Slf4j
public class ELKController {

    @GetMapping("test")
    public String greetMessage() {
        log.info("Test API hit from Gradle project");
        return "Hi Client ready to send you response";
    }
}
