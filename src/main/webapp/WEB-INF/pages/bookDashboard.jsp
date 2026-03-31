<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>LibraryMS | Book Dashboard</title>

<!-- External CSS -->
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

</head>
<body>

<!-- Header -->
<jsp:include page="header.jsp"/>

<!-- Main Container -->
<div class="dashboard-container">

    <h1 class="dashboard-title">📚 Book Dashboard</h1>

    <!-- Action Buttons -->
    <div class="action-buttons">

        <a href="/add-book" class="btn add-btn">➕ Add New Book</a>

         <%-- <a href="/updateBook" class="btn update-btn">✏️ Update Book</>

        <a href="/deleteBook" class="btn delete-btn">🗑️ Delete Book</a> --%>

        <a href="/studentDashboard" class="btn nav-btn">🎓 Go to Student Dashboard</a>

    </div>

    <!-- Book Table -->
    <div class="table-container">
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Book Name</th>
                    <th>Author</th>
                    <th>Quantity</th>
                    <th>Price</th>
                    <th>Action</th>
                </tr>
            </thead>

			<tbody>
			    <c:forEach var="book" items="${bookList}">
			        <tr>
			            <td>${book.book_id}</td>
			            <td>${book.title}</td>
			            <td>${book.author}</td>
			            <td>${book.avl_qty}</td>
			            <td>₹${book.price}</td>
			            <td>
			                <a href="/update/${book.book_id}" class="table-btn edit">Edit</a>
							<a href="/delete/${book.book_id}" 
							   class="table-btn delete"
							   onclick="return confirm('Are you sure to delete this book?');">
							   Delete
							</a>
			            </td>
			        </tr>
			    </c:forEach>
			</tbody>
        </table>
    </div>

</div>

<!-- Footer -->
<jsp:include page="footer.jsp"/>

</body>
</html>