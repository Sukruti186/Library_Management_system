<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>LibraryMS | Return Book</title>

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

</head>
<body>

<jsp:include page="header.jsp"/>

<div class="form-container">

    <h2>📚 Return Book</h2>

    <form action="/returnBook" method="post">

        <!-- Select Issue -->
        <div class="form-group">
            <label>Select Issued Book</label>
            <select name="issueId" id="issueSelect" required>
                <option value="">-- Select Book --</option>
                <c:forEach var="i" items="${issueList}">
                    <option value="${i.id}" 
                        data-duedate="${i.dueDate}">
                        ${i.student.name} - ${i.book.title} (Due: ${i.dueDate})
                    </option>
                </c:forEach>
            </select>
        </div>

        <!-- Return Date -->
        <div class="form-group">
            <label>Return Date</label>
            <input type="date" name="returnDate" id="returnDate" required>
        </div>

        <!-- Fine -->
        <div class="form-group">
            <label>Fine (₹)</label>
            <input type="text" id="fine" readonly placeholder="Auto Calculated">
        </div>

        <!-- Submit -->
        <button type="submit" class="btn submit-btn">📥 Return Book</button>

    </form>

    <br>
    <a href="/studentDashboard" class="btn back-btn">⬅ Back to Dashboard</a>

</div>

<jsp:include page="footer.jsp"/>

<script>

// Calculate fine
document.getElementById("returnDate").addEventListener("change", calculateFine);
document.getElementById("issueSelect").addEventListener("change", calculateFine);

function calculateFine() {
    let issueSelect = document.getElementById("issueSelect");
    let selectedOption = issueSelect.options[issueSelect.selectedIndex];

    let dueDateStr = selectedOption.getAttribute("data-duedate");
    let returnDateStr = document.getElementById("returnDate").value;

    if (!dueDateStr || !returnDateStr) return;

    let dueDate = new Date(dueDateStr);
    let returnDate = new Date(returnDateStr);

    let diffTime = returnDate - dueDate;
    let diffDays = Math.ceil(diffTime / (1000 * 60 * 60 * 24));

    let fine = diffDays > 0 ? diffDays * 5 : 0;

    document.getElementById("fine").value = fine;
}

</script>

</body>
</html>