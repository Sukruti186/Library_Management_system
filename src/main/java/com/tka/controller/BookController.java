package com.tka.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;

import com.tka.model.Book;
import com.tka.service.AdminService;
import com.tka.service.BookService;

@Controller
public class BookController {
	@Autowired
	BookService bookService;
	
	@GetMapping("/viewBook")
	public String viewBook(Model model) {
		List<Book>books=bookService.getAllBooks();
		model.addAttribute("books",books);
		return "viewBook";
	}
	
	
	@GetMapping("/bookDashboard")
	public String showBooks(Model model) {
	    model.addAttribute("bookList", bookService.getAllBooks());
	    return "bookDashboard";
	}
	@GetMapping("/add-book")
	public String getAddBookform() {
		return"add-book";
	}
	
	@PostMapping("/add-book")
	public String addBookDetails(@ModelAttribute Book book) {
		System.err.println("Book>> "+book);
		bookService.addBookDetails(book);
		return "redirect:/bookDashboard";	
	}

	
	@GetMapping("/update/{id}")
	public String showupdateBookDetailsform(@PathVariable int id,Model model) {
		Book book=bookService.getBookByID(id);
		model.addAttribute("book",book);
		return "updateBook";
	}
	
	@PostMapping("/update")
	public String updateBook(@ModelAttribute Book book) {
		bookService.saveBook(book);
		return "redirect:/bookDashboard";
	}
	
	@GetMapping("/delete/{id}")
	public String removeBook(@PathVariable int id) {
	    bookService.removeBook(id);
	    return "redirect:/bookDashboard";
	}
	
	
}
