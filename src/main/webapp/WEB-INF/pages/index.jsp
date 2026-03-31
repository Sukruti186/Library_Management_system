<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Library Management System</title>

<link rel="stylesheet" href="css/style.css">
</head>
<body>

<jsp:include page="header.jsp"/>

<div class="main-container">
    <div class="content-box">
        <h1>Welcome to Library System</h1>
        <p>Manage books, users and borrowing easily.</p>

        <div class="btn-group">
            <a href="/viewBook" class="btn">📚 View Book</a>
            <a href="/login" class="btn">🔐 Login</a>
            <a href="/register" class="btn">📝 Register</a>
        </div>
    </div>
</div>

<jsp:include page="footer.jsp"/>

</body>
</html>