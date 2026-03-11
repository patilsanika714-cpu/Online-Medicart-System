package com.example.demo.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class CartController {

    @GetMapping("/addToCart")
    public String addToCart(
            @RequestParam String name,
            @RequestParam int price,
            Model model) {

        model.addAttribute("name", name);
        model.addAttribute("price", price);

        return "cart-details"; 
    }
}
