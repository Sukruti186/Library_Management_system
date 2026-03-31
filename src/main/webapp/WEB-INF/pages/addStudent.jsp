<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>LibraryMS | Add Student</title>

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

</head>
<body>

<!-- Header -->
<jsp:include page="header.jsp"/>

<div class="form-container">

    <h2>👨‍🎓 Add New Student</h2>

    <form action="/addStudent" method="post">

        <!-- Student Name -->
        <div class="form-group">
            <label>Student Name</label>
            <input type="text" name="name" placeholder="Enter student name" required>
        </div>

        <!-- Hidden Book Count -->
        <input type="hidden" name="bookCount" value="0">

        <!-- Submit -->
        <button type="submit" class="btn submit-btn">➕ Add Student</button>

    </form>

    <br>
    <a href="/studentDashboard" class="btn back-btn">⬅ Back to Dashboard</a>

</div>

<!-- Footer -->
<jsp:include page="footer.jsp"/>

</body>
</html>