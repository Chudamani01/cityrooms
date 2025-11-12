package com.example.demo.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.ui.Model;

import com.example.demo.model.User;
import com.example.demo.service.UserService;

@Controller
@RequestMapping("/menu")
public class MyController {
    
    @Autowired
    private UserService userService;

    @GetMapping("/homepage")
    public String homepage() {
        return "register";
    }

    @GetMapping("/about")
    public String about() {
        return "about";
    }

    @GetMapping("/swap")
    public String swap() {
        return "swap";
    }

    @GetMapping("/contact")
    public String contact() {
        return "contact";
    }

    @GetMapping("/signin")
    public String signin() {
        return "signin";
    }

    @GetMapping("/get-in-touch")
    public String get_in_touch() {
        return "get-in-touch";
    }

    // ✅ THIS WAS OUTSIDE. Now it's inside the class
    @PostMapping("/signup")
    public String registerUser(
            @RequestParam String fullname,
            @RequestParam String email,
            @RequestParam String password,
            Model model) {
    	
    	System.out.println("signup Request Received");
    	
        User user = new User();
        user.setFullname(fullname);
        user.setEmail(email);
        user.setPassword(password);

        boolean success = userService.registerUser(user);

        if (!success) {
            model.addAttribute("error", "Email already exists!");
            return "register";
        }

        model.addAttribute("msg", "Account Created Successfully!");
        return "signin";
    }
}
