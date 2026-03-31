<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>LibraryMS | Dashboard</title>

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

</head>
<body>

<!-- Header -->
<jsp:include page="header.jsp"/>

<div class="dashboard-container">

    <h2>📊 Main Dashboard</h2>
    <p class="subtitle">Manage your library system efficiently</p>

    <div class="card-container">

        <!-- Student Management Card -->
        <div class="dashboard-card">
            <h3>👨‍🎓 Student Management</h3>
            <p>Add students, track issued books and manage records</p>
            <a href="/studentDashboard" class="btn">Open</a>
        </div>

        <!-- Book Management Card -->
        <div class="dashboard-card">
            <h3>📚 Book Management</h3>
            <p>Add, update, delete and manage books easily</p>
            <a href="/bookDashboard" class="btn">Open</a>
        </div>

    </div>

</div>

<!-- Footer -->
<jsp:include page="footer.jsp"/>

</body>
</html>