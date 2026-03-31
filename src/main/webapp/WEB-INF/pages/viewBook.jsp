<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Books</title>

<!-- External CSS -->
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

</head>
<body>

<jsp:include page="header.jsp"/>

<div class="container">
    <h2 class="title">📚 Book Collection</h2>

    <div class="grid">

        <c:forEach var="book" items="${books}">
            <div class="card">

                <!-- Book Image -->
                <img src="${pageContext.request.contextPath}/images/${book.imagepath}" class="book-img"/>

                <div class="card-body">
                    <h3>${book.title}</h3>
                    <p><strong>Author:</strong> ${book.author}</p>
                    <p><strong>Price:</strong> ₹${book.price}</p>
					<p><strong>Qty:</strong> ${book.avl_qty}</p>
                </div>

            </div>
        </c:forEach>

    </div>
</div>

</body>
</html>