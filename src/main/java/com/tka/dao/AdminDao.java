package com.tka.dao;

import org.springframework.data.jpa.repository.JpaRepository;

import com.tka.model.Admin;
import com.tka.model.Book;

public interface AdminDao extends JpaRepository<Admin, Integer> {

	Admin save(Admin admin);
	 Admin findByEmailAndPassword(String email, String password);
	
	
}
