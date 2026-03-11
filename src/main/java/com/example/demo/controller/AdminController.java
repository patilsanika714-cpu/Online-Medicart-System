package com.example.demo.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.example.demo.model.Medicine;
import com.example.demo.repository.MedicineRepository;
import com.example.demo.repository.OrderRepository;

@Controller
public class AdminController {

    @Autowired
    private MedicineRepository repo;

    @Autowired
    private OrderRepository orderRepo;
    
    @GetMapping("/Admindashboard")
    public String dashboard(Model model) {
        model.addAttribute("name", "Admin");
        model.addAttribute("totalMedicines", repo.count());
        return "Admindashboard";
    }

    @GetMapping("/addMedicine")
    public String openAddMedicine() {
        return "addMedicine";
    }

    @PostMapping("/addMedicine")
    public String saveMedicine(
            @RequestParam String name,
            @RequestParam String category,
            @RequestParam double price,
            @RequestParam int quantity,
            @RequestParam String expiryDate,
            RedirectAttributes redirectAttributes) {

        Medicine m = new Medicine();
        m.setName(name);
        m.setCategory(category);
        m.setPrice(price);
        m.setQuantity(quantity);
        m.setExpiryDate(expiryDate);

        repo.save(m);

        redirectAttributes.addFlashAttribute(
                "successMsg", "Medicine added successfully ✅");

        return "redirect:/addMedicine";
    }
    @GetMapping("/viewMedicines")
    public String viewMedicines(Model model) {
        model.addAttribute("medicines", repo.findAll());
        return "viewMedicines";
    }

@GetMapping("/viewOrders")
public String viewOrders(Model model) {
    model.addAttribute("orders", orderRepo.findAll());
    return "view-orders";
}
 
}
