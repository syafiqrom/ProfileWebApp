<%-- 
    Document   : logout
    Created on : Nov 22, 2025, 12:03:31 PM
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // End the session if it exists
    if (session != null) {
        session.invalidate();
    }

    // Redirect to login page (change path as needed)
    response.sendRedirect("login.jsp");
%>
