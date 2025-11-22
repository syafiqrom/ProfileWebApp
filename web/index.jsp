<%-- 
    Document   : index
    Created on : Nov 21, 2025, 9:38:21 PM
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Check login
    if (session == null || session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title></title>
    </head>
    <body>
        <h1>Welcome to Our Profile Web Application</h1>
        <p>What would you like to do?</p>
        <div><a href="add_user.jsp">Add New User</a></div>
        <div><a href="list_user.jsp">View List of Users</a></div>
    </body>
</html>
