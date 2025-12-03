<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Profile</title>

<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/register.css" type="text/css">
<script src="${pageContext.request.contextPath}/resources/js/myscript.js"></script>

</head>
<body>

<%@include file="header.jsp" %>

<h2>Update the information</h2>

<div>
<form action="/saveprofile/${student.id}" method="post">

    <input type="hidden" name="id" value="${student.id}">

    <!-- Full Name -->
    <label>Full Name:</label><br>
    <input type="text" name="fullname" value="${student.fullname}" required><br><br>

    <!-- Email -->
    <label>Email:</label><br>
    <input type="email" name="email" value="${student.email}" required><br><br>

    <!-- Password -->
    <label>Password:</label><br>
    <input type="password" name="password" value="${student.password}" required><br><br>

    <!-- Address -->
    <label>Address:</label><br>
    <textarea name="address" rows="3" required>${student.address}</textarea><br><br>

    <button type="submit">Update</button>

</form>
</div>

</body>
</html>
