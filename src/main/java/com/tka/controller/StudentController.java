package com.tka.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.tka.model.Book;
import com.tka.model.BookIssue;
import com.tka.model.Student;
import com.tka.service.BookService;
import com.tka.service.StudentService;
import com.tka.service.bookIssueService;

@Controller
public class StudentController {
	@Autowired
	StudentService studentservice;
	
	@Autowired
	BookService bookservice;
	@Autowired
	bookIssueService bookissueservice;
	
	@GetMapping("/studentDashboard")
	public String studentDashboard(Model model) {

	    model.addAttribute("totalStudents", bookissueservice.getTotalStudents());
	    model.addAttribute("issuedBooks", bookissueservice.getIssuedBooks());
	    model.addAttribute("availableBooks", bookissueservice.getAvailableBooks());

	    return "studentDashboard";
	}
	
	@GetMapping("/issueBook")
	public String showIssueBookPage(Model model) {

	    // 🔹 Fetch all students
	    List<Student> studentList = studentservice.getAllStudents();

	    // 🔹 Fetch all books
	    List<Book> bookList = bookservice.getAllBooks();

	    // 🔹 Add to model (for JSP dropdowns)
	    model.addAttribute("studentList", studentList);
	    model.addAttribute("bookList", bookList);

	    return "issueBook";  // your JSP file name (assignBook.jsp)
	}

	@PostMapping("/issueBook")
	public String issueBook(@RequestParam("studentId") int studentId,
	                        @RequestParam("bookId") int bookId,
	                        @RequestParam("issueDate") String issueDateStr,
	                        Model model) {
	    try {
	    	bookissueservice.issueBook(studentId, bookId, issueDateStr);
	        model.addAttribute("success", "Book issued successfully!");
	    } catch (Exception e) {
	        model.addAttribute("error", e.getMessage());
	    }
	    return "redirect:/studentDashboard"; // return to the JSP page
	}
	
	@GetMapping("/returnBook")
	public String showreturnBookPage(Model model) {

	    List<BookIssue> issueList = bookissueservice.findAll(); // or only not returned

	    model.addAttribute("issueList", issueList);

	    return "/returnBook";
	}
	
	@PostMapping("/returnBook")
	public String returnBook(@RequestParam int issueId,
	                         @RequestParam String returnDate) {

		bookissueservice.returnBook(issueId, returnDate);

	    return "redirect:/studentDashboard";
	}
	
	@GetMapping("/addStudent")
	public String showAddStudentPage() {
	    return "addStudent";
	}
	
	@PostMapping("/addStudent")
	public String addStudent(@RequestParam String name,
	                         @RequestParam int bookCount) {

	    Student student = new Student();
	    student.setName(name);
	    student.setBookCount(0);

	    studentservice.saveStudent(student);

	    return "redirect:/studentDashboard";
	}
	
}
