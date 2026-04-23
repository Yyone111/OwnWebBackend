package com.yy.controller;

import lombok.RequiredArgsConstructor;
import org.springframework.ai.chat.client.ChatClient;

import org.springframework.web.bind.annotation.*;
import reactor.core.publisher.Flux;

@CrossOrigin(origins = "*")
@RequiredArgsConstructor
@RestController
@RequestMapping("/ai")
public class ChatController {

    private final ChatClient chatClient;

    @PostMapping("/chat")
    public Flux<String> chat(@RequestParam("prompt")String prompt) {
        Flux<String> content = chatClient.prompt()
                .user(prompt)
                .stream()
                .content();
        return content;
    }
}