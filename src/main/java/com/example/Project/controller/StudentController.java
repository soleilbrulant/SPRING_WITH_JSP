package com.example.Project.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.example.Project.entity.Course;
import com.example.Project.entity.Student;
import com.example.Project.repository.CourseRepo;
import com.example.Project.service.StudentService;

@Controller
public class StudentController {

    @Autowired
    private StudentService service;

    @Autowired
    private CourseRepo courseRepo;

    // Home page
    @GetMapping("/")
    public String viewHome(Model model) {
        model.addAttribute("students", service.getAllStudents());
        return "index";
    }

    // Show Add Student Form
    @GetMapping("/addStudent")
    public String showForm(Model model) {
        model.addAttribute("student", new Student());
        model.addAttribute("courses", courseRepo.findAll());
        return "addStudent";
    }

    @PostMapping("/saveStudent")
    public String saveStudent(@RequestParam("courseId") Long courseId,
            @ModelAttribute Student student) {

        System.out.println("Course ID: " + courseId);

        Course course = courseRepo.findById(courseId).orElse(null);

        student.setCourse(course);

        service.saveStudent(student);

        return "redirect:/";
    }
}
