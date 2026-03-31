<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>LibraryMS | Add New Book</title>

<!-- External CSS -->
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

</head>
<body>

<!-- Header -->
<jsp:include page="header.jsp"/>

<div class="form-container">

    <h2>Add New Book 📚</h2>

    <form action="add-book" method="post">

        <div class="form-group">
            <label>Book Title</label>
            <input type="text" name="title" required>
        </div>

        <div class="form-group">
            <label>Author</label>
            <input type="text" name="author" required>
        </div>

        <div class="form-group">
            <label>Price</label>
            <input type="number" name="price" step="0.01" required>
        </div>

        <div class="form-group">
            <label>Available Quantity</label>
            <input type="number" name="avl_qty" required>
        </div>

        <div class="form-group">
            <label>Image Path</label>
            <input type="text" name="imagepath">
        </div>

        <button type="submit" class="btn submit-btn">➕ Add Book</button>

    </form>

    <br>
    <a href="/bookDashboard" class="btn back-btn">⬅ Back to Dashboard</a>

</div>

<!-- Footer -->
<jsp:include page="footer.jsp"/>

</body>
</html>