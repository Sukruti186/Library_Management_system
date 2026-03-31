package com.tka.service;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.tka.dao.AdminDao;
import com.tka.model.Admin;
import com.tka.model.Book;

@Service
public class AdminService {
	@Autowired
	AdminDao admindao;

	public Admin verifyLoginCred(String username, String password) {
		return admindao.findByEmailAndPassword(username, password);
	}

	public void registerNewUser(Admin admin) {
		admindao.save(admin);
	}

	public List<Book> getAllProducts() {
		
		return null;
	}

}
