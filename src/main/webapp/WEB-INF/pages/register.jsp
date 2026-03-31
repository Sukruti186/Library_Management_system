<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>LibraryMS | Register</title>

<link rel="stylesheet" href="css/style.css">
</head>
<body>

<jsp:include page="header.jsp"/>

<div class="main-container">
    <div class="content-box form-box">
        <h1>📝 Register</h1>
        <p>Create your library account</p>

        <form action="/register" method="post" class="form">
            
            <input type="text" name="name" placeholder="Enter Full Name" required>
            
            <input type="email" name="email" placeholder="Enter Email" required>
            
            <input type="password" name="password" placeholder="Enter Password" required>
            
            <button type="submit" class="btn">Register</button>
        </form>

        <div class="switch-link">
            <p>Already have an account? <a href="/login">Login here</a></p>
        </div>
    </div>
</div>

<jsp:include page="footer.jsp"/>

</body>
</html>