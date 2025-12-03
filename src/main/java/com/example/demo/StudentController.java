package com.example.demo;

import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.ui.Model;

import jakarta.servlet.http.HttpSession;

@Controller
public class StudentController {

    @Autowired
    StudentService ss;

    @GetMapping("/")
    public String home() { return "home"; }

    @GetMapping("/register")
    public String register() { return "register"; }

    @GetMapping("/viewdata")
    public String viewdata(Model model) {
        model.addAttribute("list", ss.getAllStudents());
        return "viewdata";
    }
    @GetMapping("/login")
    public String login() { return "login"; }

    @PostMapping("/saveform")
    public String saveform(@ModelAttribute Student s) {
        ss.registration(s);
        return "redirect:/viewdata";
    }
    
    
    @GetMapping("/delete")
    public String deleteStudent(@RequestParam int id ) {
    	try {
    	ss.delete(id);
    	}catch(Exception e) {
    		System.out.println(e);
    	}
    	return "redirect:/viewdata";
    }

    
    @GetMapping("/profileedit")
    public String editStudent(@RequestParam("id") int id, Model m) {
    	Optional<Student> s=ss.getStudentById(id);
    	m.addAttribute("student", s.get());
    	return "edit";
    }
    
    @PostMapping("/saveprofile/{id}")
    public String saveprofile(@PathVariable int id, @ModelAttribute Student s) {
    	ss.profileupdate(id, s);
    	return "redirect:/viewdata";
    }

    
    @PostMapping("/logincheck")
    public String logincheck(@RequestParam String email,
                          @RequestParam String password,
                          HttpSession session) {
       try {
       Student s=ss.logincheck(email, password);
            session.setAttribute("user", s);
            return "redirect:/dashboard"; // login success
        } catch(Exception e){
        	System.out.println(e);
            //session.setAttribute("error", "Invalid credentials");
            return "redirect:/login"; // login failed
        }
    }
    
    @GetMapping ("/dashboard")
    public String dashboard(HttpSession session,Model m) {
    	Student s=(Student) session.getAttribute("user");
    	m.addAttribute("user",s);
    	if(s==null) {
    	return"redirect:/login"; //dashboard.jsp
    }
    	return"dashboard";
    }
    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "login";
    }
}
