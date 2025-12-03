<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Students</title>

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/viewdata.css">

</head>
<body>

<div class="logout">
    <a href="logout">Logout</a>
</div>

<h2>All Registered Students</h2>
<form action="/delete" method="post">
    <input type="hidden" name="id" value="${s.id}">
    <button type="submit">Delete</button>
</form>

<table border="1">
    <tr>
        <th>ID</th>
        <th>Full Name</th>
        <th>Email</th>
        <th>Password</th>
        <th>Address</th>
        <th>Action</th>
    </tr>

    <c:forEach var="s" items="${list}" varStatus="status">
        <tr>
            <td>${status.index+1}</td>
            <td>${s.fullname}</td>
            <td>${s.email}</td>
            <td>${s.password}</td>
            <td>${s.address}</td>
            <td>
                <a href="delete?id=${s.id}">Delete</a>
                <a href="profileedit?id=${s.id}">ProfileEdit</a>

            </td>
        </tr>
    </c:forEach>
</table>
</body>
</html>
