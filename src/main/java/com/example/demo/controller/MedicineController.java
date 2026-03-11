package com.example.demo.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class MedicineController {

    
    @GetMapping("/shop")
    public String shopMedicines() {
        return "shop-category";   
    }

   
    @GetMapping("/medicines")
    public String showCategory(
            @RequestParam("type") String type,
            Model model) {

        model.addAttribute("category", type);
        return "category-page";   
    }
    
    @GetMapping("/tablets")
    public String showTablets() {
        return "tablets";   
    }

  
}