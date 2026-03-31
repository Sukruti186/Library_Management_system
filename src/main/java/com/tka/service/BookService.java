package com.tka.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.tka.dao.BookDao;
import com.tka.model.Book;

@Service
public class BookService {
	@Autowired
	BookDao bookdao;

	public List<Book> getAllBooks() {
		return bookdao.findAll();
	}
	
	public void addBookDetails(Book book) {
		bookdao.save(book);
		
	}
	public Book getBookByID(int id) {
		return bookdao.findById(id).orElse(null);
	}

	public void saveBook(Book book) {
		bookdao.save(book);
	}

	public void removeBook(int id) {
	    bookdao.deleteById(id);
	}

}
