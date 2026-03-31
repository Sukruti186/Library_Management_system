package com.tka.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.tka.dao.StudentDao;
import com.tka.model.BookIssue;
import com.tka.model.Student;

@Service
public class StudentService {
	@Autowired
	StudentDao studentdao;
	

	public List<Student> getAllStudents() {
		return studentdao.findAll();
	}
	
	public void saveStudent(Student student) {
	    studentdao.save(student);
	}


	


}
