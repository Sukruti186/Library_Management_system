<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>LibraryMS | Login</title>

<link rel="stylesheet" href="css/style.css">
</head>
<body>

<jsp:include page="header.jsp"/>

<div class="main-container">
    <div class="content-box login-box">
        <h1>🔐 Login</h1>
        <p>Access your library account</p>

        <form action="verify-login" method="post" class="login-form">
            
            <input type="email" name="username" placeholder="Enter Username" required>
            
            <input type="password" name="password" placeholder="Enter Password" required>
            
            <button type="submit" class="btn">Login</button>
        </form>

        <div class="register-link">
            <p>New user? <a href="/register">Register here</a></p>
        </div>
    </div>
</div>

<jsp:include page="footer.jsp"/>

</body>
</html>
