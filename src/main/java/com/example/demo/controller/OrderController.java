package com.example.demo.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.example.demo.model.Order;
import com.example.demo.repository.OrderRepository;

@Controller
public class OrderController {

    @Autowired
    private OrderRepository orderRepo;

    @GetMapping("/placeOrder")
    public String placeOrder(
            @RequestParam String name,
            @RequestParam int price,
            Model model) {

        model.addAttribute("medicineName", name);
        model.addAttribute("price", price);

        return "place-order";
    }

    @PostMapping("/confirmOrder")
    public String confirmOrder(
            @RequestParam String medicineName,
            @RequestParam String customerName,
            @RequestParam String mobile,
            @RequestParam String email,
            @RequestParam String address,
            @RequestParam int quantity,
            @RequestParam int totalPrice,
            Model model) {

        
        Order order = new Order();
        order.setMedicineName(medicineName);
        order.setCustomerName(customerName);
        order.setMobile(mobile);
        order.setEmail(email);
        order.setAddress(address);
        order.setQuantity(quantity);
        order.setTotalPrice(totalPrice);

        orderRepo.save(order);

        model.addAttribute("customerName", customerName);
        model.addAttribute("totalPrice", totalPrice);

        return "order-success";
    }
    

}
