package com.tka.model;

import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.stereotype.Component;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import lombok.Data;

@Component
@Data
@Entity
public class Book {
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	int book_id;
	 private String title;
	 private String author;        // ✅ match JSP
	 private double price;
	 private int avl_qty;
	 private String imagepath;
	 public int getBook_id() {
		 return book_id;
	 }
	 public void setBook_id(int book_id) {
		 this.book_id = book_id;
	 }
	 public String getTitle() {
		 return title;
	 }
	 public void setTitle(String title) {
		 this.title = title;
	 }
	 public String getAuthor() {
		 return author;
	 }
	 public void setAuthor(String author) {
		 this.author = author;
	 }
	 public double getPrice() {
		 return price;
	 }
	 public void setPrice(double price) {
		 this.price = price;
	 }
	 public int getAvl_qty() {
		 return avl_qty;
	 }
	 public void setAvl_qty(int avl_qty) {
		 this.avl_qty = avl_qty;
	 }
	 public String getImagepath() {
		 return imagepath;
	 }
	 public void setImagepath(String imagepath) {
		 this.imagepath = imagepath;
	 } 
	 
	 
	
}
