<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>LibraryMS | Student Dashboard</title>

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

</head>
<body>

<!-- Header -->
<jsp:include page="header.jsp"/>

<div class="dashboard-container">

    <h2 class="dashboard-title">📊 Dashboard Overview</h2>

    <!-- 🔥 Stats Section -->
    <div class="stats-container">
        <div class="stat-card">👨‍🎓 Total Students: ${totalStudents}</div>
        <div class="stat-card">📘 Issued Books: ${issuedBooks}</div>
        <div class="stat-card">📗 Available Books: ${availableBooks}</div>
    </div>

    <!-- 🔥 Feature Cards -->
    <div class="card-container">

        <!-- Issue Book -->
        <div class="feature-card" onclick="openPage('/issueBook')">
            <h3>📘 Assign & Issue Book</h3>
            <p>Issue books to students easily</p>
        </div>

        <!-- Return Book -->
        <div class="feature-card" onclick="openPage('/returnBook')">
            <h3>🔙 Return Book</h3>
            <p>Return books and calculate fine</p>
        </div>

        <!-- Student Management -->
        <div class="feature-card" onclick="openPage('/addStudent')">
            <h3>👨‍🎓 Student Management</h3>
            <p>Add, view, and manage students</p>
        </div>

    </div>

</div>
<div class="bottom-btn-container">
    <a href="/bookDashboard" class="btn dashboard-btn">📚 Go to Book Dashboard</a>
</div>

<!-- Footer -->
<jsp:include page="footer.jsp"/>

<!-- JS Navigation -->
<script>
function openPage(url) {
    window.location.href = url;
}
</script>

</body>
</html>