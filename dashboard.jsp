<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String user = (String) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Dashboard</title>
</head>
<body style="text-align:center; margin-top:100px;">
    <h2>Welcome, <%= user %></h2>
    <p><a href="pilgrim?action=list">Manage Pilgrims</a></p>
    <p><a href="login.jsp">Logout</a></p>
</body>
</html>
