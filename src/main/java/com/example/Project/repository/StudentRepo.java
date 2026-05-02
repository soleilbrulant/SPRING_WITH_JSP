package com.example.Project.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import com.example.Project.entity.Student;

public interface StudentRepo extends JpaRepository<Student, Long>  {
    
    @Query("SELECT s FROM Student s JOIN s.course c")
    List<Student> getStudentsWithCourse();
}
