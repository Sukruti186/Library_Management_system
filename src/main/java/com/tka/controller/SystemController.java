package com.tka.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.tka.model.Admin;
import com.tka.service.AdminService;

import jakarta.servlet.http.HttpSession;

@Controller
public class SystemController {
	@Autowired
	AdminService adminservice;
	
	@GetMapping("/")
	public String getIndexpage() {
		return "index";
	}
	
	@GetMapping("/home")
	public String getHomepage() {
		return "home";
	}
	
	@GetMapping("/login")
	public String getLoginpage() {
		return "login";
	}
	
	@PostMapping("/verify-login")
	public String verifyLoginCred(@RequestParam String username,
	                             @RequestParam String password,
	                             HttpSession session) {

	    Admin admin = adminservice.verifyLoginCred(username, password);

	    if (admin != null) {
	        session.setAttribute("loggedInUser", admin);  // ✅ store user
	        return "mainDashboard";
	    } else {
	        return "login";
	    }
	}
	
	@GetMapping("/register")
    public String registerPage() {
        return "register";
    }
	
	@PostMapping("/register")
	public String getregisterpage(@ModelAttribute Admin admin) {
		System.out.println("REGISTER CALLED ✅");
		adminservice.registerNewUser(admin);
		return "redirect:/login";
	}
	
	@GetMapping("/mainDashboard")
	public String showDashboard() {
	    return "mainDashboard";
	}
	
}
