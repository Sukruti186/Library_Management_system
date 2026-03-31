package com.tka.service;
import java.time.LocalDate;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.tka.dao.BookDao;
import com.tka.dao.BookIssueDao;
import com.tka.dao.StudentDao;
import com.tka.model.Book;
import com.tka.model.BookIssue;
import com.tka.model.Student;

@Service
public class bookIssueService {
	@Autowired
    private  BookIssueDao issuedao;
    @Autowired
    private  StudentDao studentdao;
    @Autowired
    private  BookDao bookdao;
 // Total Students
    public long getTotalStudents() {
        return studentdao.count();
    }
    // Issued Books
    public long getIssuedBooks() {
        return issuedao.countIssuedBooks();
    }
    // Available Books
    public int getAvailableBooks() {
        Integer count = bookdao.getTotalAvailableBooks();
        return count != null ? count : 0;
    }	
	public void issueBook(int studentId, int bookId, String issueDateStr) {
		// 🔹 Fetch Student
        Student student = studentdao.findById(studentId).orElse(null);
        // 🔹 Fetch Book
        Book book = bookdao.findById(bookId).orElse(null);
        // 🔴 Validation
        if (student == null || book == null) {
            throw new RuntimeException("Student or Book not found");
        }
        // 🔴 Check availability
        if (book.getAvl_qty() <= 0) {
            throw new RuntimeException("Book not available");
        }
        // 🔹 Create Issue Object
        BookIssue issue = new BookIssue();
        issue.setStudent(student);
        issue.setBook(book);
        // 🔹 Convert date
        LocalDate issueDate1 = LocalDate.parse(issueDateStr);
        issue.setIssueDate(issueDate1);
        // 🔹 Auto due date (+7 days)
        issue.setDueDate(issueDate1.plusDays(7));
        // 🔹 Save Issue
        issuedao.save(issue);
        // 🔹 Update Book Quantity
        book.setAvl_qty(book.getAvl_qty() - 1);
        bookdao.save(book);
        // 🔹 Update Student Book Count
        student.setBookCount(student.getBookCount() + 1);
        studentdao.save(student);
    }
	
	
	
	public void returnBook(int issueId, String returnDateStr) {

	    BookIssue issue = issuedao.findById(issueId).orElse(null);

	    if (issue == null) {
	        throw new RuntimeException("Issue not found");
	    }

	    // Convert date
	    LocalDate returnDate = LocalDate.parse(returnDateStr);
	    issue.setReturnDate(returnDate);

	    // 🔥 Fine calculation
	    LocalDate dueDate = issue.getDueDate();

	    long daysLate = java.time.temporal.ChronoUnit.DAYS
	                        .between(dueDate, returnDate);

	    int fine = (daysLate > 0) ? (int) daysLate * 5 : 0;

	    System.out.println("Fine = ₹" + fine);

	    // Save issue
	    issuedao.save(issue);

	    // 🔹 Update book quantity
	    Book book = issue.getBook();
	    book.setAvl_qty(book.getAvl_qty() + 1);
	    bookdao.save(book);

	    // 🔹 Update student count
	    Student student = issue.getStudent();
	    student.setBookCount(student.getBookCount() - 1);
	    studentdao.save(student);
	}



	public List<BookIssue> findAll() {
		// TODO Auto-generated method stub
		return issuedao.findAll();
	}
		
}


