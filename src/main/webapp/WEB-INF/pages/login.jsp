<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login Page</title>

<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/login.css" type="text/css">
<%@include file="header.jsp"  %>
</head>
<body>

<div class="login-container">
    <h2>Login</h2>
    <form action="logincheck" method="post">
        <!-- Email -->
        <label>Email</label>
        <input type="email" name="email" placeholder="Enter your email" required>

        <!-- Password -->
        <label>Password</label>
        <input type="password" name="password" placeholder="Enter your password" required>

        <button type="submit">Login</button>

        <p class="register-link">Don't have an account? <a href="register">Register here</a></p>
    </form>
</div>

</body>
</html>
