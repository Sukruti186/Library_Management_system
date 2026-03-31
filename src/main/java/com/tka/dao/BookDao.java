package com.tka.dao;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import com.tka.model.Book;

@Repository
public interface BookDao extends JpaRepository<Book, Integer> {
	 @Query("SELECT SUM(b.avl_qty) FROM Book b")
	    Integer getTotalAvailableBooks();
}
