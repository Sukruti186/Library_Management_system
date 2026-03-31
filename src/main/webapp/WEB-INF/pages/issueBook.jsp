<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>LibraryMS | Assign Book</title>

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

</head>
<body>

<!-- Header -->
<jsp:include page="header.jsp"/>

<div class="form-container">

    <h2>📘 Assign & Issue Book</h2>

    <form action="/issueBook" method="post">

        <!-- Select Student -->
        <div class="form-group">
            <label>Select Student</label>
            <select name="studentId" required>
                <option value="">-- Select Student --</option>
                <c:forEach var="s" items="${studentList}">
                    <option value="${s.id}">${s.name}</option>
                </c:forEach>
            </select>
        </div>

        <!-- Select Book -->
		<!--<label>Select Book</label>
		<select name="bookId" id="bookSelect" required>
		    <option value="">-- Select Book --</option>
		    <c:forEach var="b" items="${bookList}">
		        <option value="${b.book_id}" data-qty="${b.avl_qty}">
		            ${b.title} (Qty: ${b.avl_qty})
		        </option>
		    </c:forEach>
		</select>-->
        <div class="form-group">
            <label>Select Book</label>
            <select name="bookId" id="bookSelect" required>
                <option value="">-- Select Book --</option>
                <c:forEach var="b" items="${bookList}">
                    <option value="${b.book_id}" data-qty="${b.avl_qty}">
                        ${b.title} (Qty: ${b.avl_qty})
                    </option>
                </c:forEach>
            </select>
        </div>

        <!-- Available Qty -->
        <div class="form-group">
            <label>Available Quantity</label>
            <input type="text" id="qty" placeholder="Auto Display" readonly>
        </div>

        <!-- Issue Date -->
        <div class="form-group">
            <label>Issue Date</label>
            <input type="date" name="issueDate" required>
        </div>

        <!-- Due Date -->
        <div class="form-group">
            <label>Due Date</label>
            <input type="text" id="dueDate" placeholder="Auto +7 days" readonly>
        </div>

        <!-- Submit -->
        <button type="submit" class="btn submit-btn">📘 Issue Book</button>

    </form>

    <br>
    <a href="/studentDashboard" class="btn back-btn">⬅ Back to Dashboard</a>

</div>

<!-- Footer -->
<jsp:include page="footer.jsp"/>

<!-- JS for Auto Features -->
<script>
	
//Auto available quantity

document.getElementById("bookSelect").addEventListener("change", function() {
    let selectedOption = this.options[this.selectedIndex];
    let qty = selectedOption.getAttribute("data-qty");

    document.getElementById("qty").value = qty;
});

// Auto Due Date (+7 days)
document.querySelector("input[name='issueDate']").addEventListener("change", function() {
    let date = new Date(this.value);
    date.setDate(date.getDate() + 7);

    let due = date.toISOString().split('T')[0];
    document.getElementById("dueDate").value = due;
});

</script>

</body>
</html>