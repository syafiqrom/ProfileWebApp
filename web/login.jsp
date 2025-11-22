<%-- 
    Document   : login
    Created on : Nov 21, 2025, 10:57:54 PM
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <link rel="stylesheet" href="style.css">
    <title>Login</title>
</head>
<body>
    <div class="login-container">
        <h1>LOGIN</h1>
            
        <form action="login.jsp" method="post">
            <div class="input-group">
                <label for="username">USERNAME</label>
                <input type="text" name="username">
            </div>
            <div class="input-group">
                <label for="password">PASSWORD</label>
                <input type="password" name="password" placeholder="••••••••">
            </div>
                
            <button type="submit">SIGN IN</button>
        </form>
        
        <div class="footer">
            Don't have an account? <a href="#">Sign up</a>
        </div>
    </div>

<%
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        if ("admin".equals(username) && "password".equals(password)) {
            session.setAttribute("username", username);
            response.sendRedirect("list_user.jsp");
        } else {
            out.println("Invalid login. Try again.");
        }
    }
%>
</body>
</html>
