package com.example.demo.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;

import com.example.demo.model.Contact;
import com.example.demo.service.ContactService;

@Controller
public class ContactController {

	
	

	    @Autowired
	    private ContactService service;

	   
	    @GetMapping("/contact")
	    public String contactPage() {
	        return "contact";
	    }

	    
	    @PostMapping("/saveContact")
	    public String saveContact(Contact contact, Model model) {
	        service.saveContact(contact);
	        model.addAttribute("msg", "Message sent successfully!");
	        return "contact";
	    }
	}


