package com.example.demo.controller;


import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class mycontroller {

	 @GetMapping("/")
	    public String home() {
	        return "home";   
	    }
	 
	   @GetMapping("/login")
	    public String loginPage() {
	        return "login";
	    }


	 @PostMapping("/login")
	    public String login(
	            @RequestParam String username,
	            @RequestParam String password,
	            Model model) {

	        if (username.equals("sanika") && password.equals("123")) {
	            model.addAttribute("name", username);
	            return "Admindashboard";
	        } else {
	            model.addAttribute("error", "Invalid Username or Password");
	            return "home";
	        }
	 }
	
}
