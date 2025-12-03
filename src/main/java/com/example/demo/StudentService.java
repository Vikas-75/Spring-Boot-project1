package com.example.demo;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class StudentService {

    @Autowired
    private StudentRepo repo;

    public void registration(Student s) {
        repo.save(s);
    }

    public Student logincheck(String email, String password) {
        return repo.findByEmailAndPassword(email, password);
    }

    public List<Student> getAllStudents() {
        return repo.findAll();  //select *from student
    }

    public void delete(int id) {
        if (repo.existsById(id)) {   // correct method name
            repo.deleteById(id);
        } else {
            throw new RuntimeException("Id not Found");
        }
    }
    public Optional<Student> getStudentById(int id){
		return repo.findById(id);	
    }
    public void profileupdate(int id, Student s) {
    	Student stud=repo.findById(id).orElseThrow(()->new RuntimeException("Id not Found"));
    	stud.setFullname(s.getFullname());
    	stud.setEmail(s.getEmail());
    	s.setPassword(s.getPassword());
    	s.setAddress(s.getAddress());
    	repo.save(stud);
    }
    
		
	}

	

