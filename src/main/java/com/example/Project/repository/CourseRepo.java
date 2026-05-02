package com.example.Project.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.example.Project.entity.Course;

public interface CourseRepo extends JpaRepository<Course, Long>  {
    
}
