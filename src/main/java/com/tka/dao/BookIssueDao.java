package com.tka.dao;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import com.tka.model.BookIssue;

@Repository
public interface BookIssueDao extends JpaRepository<BookIssue, Integer> {
	
	@Query("SELECT COUNT(b) FROM BookIssue b WHERE b.returnDate IS NULL")
    long countIssuedBooks();
}
