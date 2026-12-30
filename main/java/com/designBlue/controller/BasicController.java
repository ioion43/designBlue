package com.designBlue.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class BasicController {

	@GetMapping("/")
	public String main() {
		return "main/index";
	}
	
	@GetMapping("/start")
	public String start() {
		return "main/start";
	}
	
	@GetMapping("/signup")
	public String signup() {
		return "member/signup";
	}
	
	@GetMapping("/login")
	public String login() {
		return "member/login";
	}
	
	@GetMapping("/tips")
	public String tips() {
		return "board/tips";
	}
	
	@GetMapping("/trade")
	public String trade() {
		return "board/trade";
	}
	
	
}
