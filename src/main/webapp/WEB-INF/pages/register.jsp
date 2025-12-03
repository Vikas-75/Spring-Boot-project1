<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>

<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/register.css" type="text/css">
<script src="${pageContext.request.contextPath}/resources/js/myscript.js"></script>


</head>
<body>
<%@include file="header.jsp"  %>

<h2>Registration Form</h2>
<div>
<form action="saveform" method="post">

    <!-- Full Name -->
    <label>Full Name:</label><br>
    <input type="text" name="fullname" required><br><br>

    <!-- Email -->
    <label>Email:</label><br>
    <input type="email" name="email" required><br><br>

    <!-- Password -->
    <label>Password:</label><br>
    <input type="password" name="password" required><br><br>

    <!-- Address -->
    <label>Address:</label><br>
    <textarea name="address" rows="3" required></textarea><br><br>

    <button type="submit">Register</button>

</form>
</div>
</body>
</html>