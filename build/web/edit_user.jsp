<%-- 
    Document   : edit_user
    Created on : Nov 22, 2025, 12:13:23 AM
    Author     : User
--%>

<%@ page import="java.sql.*" %>

<%
    // Check login
    if (session == null || session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    int id = Integer.parseInt(request.getParameter("id"));

    Connection conn = null;
    PreparedStatement stmt = null;
    ResultSet rs = null;

    String name = "";
    String studentID = "";
    String program = "";
    String email = "";
    String hobbies = "";
    String selfIntro = "";
    
    try {
        conn = DriverManager.getConnection(
                "jdbc:derby://localhost:1527/ProfileDB",
                "app","app"
        );

        stmt = conn.prepareStatement("SELECT * FROM Users WHERE id = ?");
        stmt.setInt(1, id);
        rs = stmt.executeQuery();

        if (rs.next()) {
            name = rs.getString("name");
            studentID = rs.getString("studentID");
            program = rs.getString("program");
            email = rs.getString("email");
            hobbies = rs.getString("hobbies");
            selfIntro = rs.getString("selfIntro");
        }

    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    } finally {
        if (rs != null) rs.close();
        if (stmt != null) stmt.close();
        if (conn != null) conn.close();
    }
%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="style.css">
        <title>Edit User</title>
    </head>
    <body>
        <div class="container">
            <h1>Edit User</h1>

            <form action="EditUserServlet" method="post">
                <input type="hidden" name="id" value="<%= id %>">
                
                <div class="form-row">
                    <div class="form-column">
                        <div class="input-group">
                            <label>NAME</label>
                            <input type="text" name="name" value="<%= name %>" maxlength="50" required>
                        </div>
                        <div class="input-group">
                            <label>STUDENT ID</label>
                            <input type="text" name="studentID" value="<%= studentID %>" maxlength="20" required>
                        </div>
                        <div class="input-group">
                            <label>PROGRAM</label>
                            <input type="text" name="program" value="<%= program %>" maxlength="20" required>
                        </div>
                        <div class="input-group">
                            <label>EMAIL</label>
                            <input type="email" name="email" value="<%= email %>" maxlength="20" required>
                        </div>
                    </div>
                    <div class="form-column">
                        <div class="input-group">
                            <label>HOBBIES</label>
                            <textarea name="hobbies" rows="4" maxlength="50" required><%= hobbies %></textarea>
                        </div>

                        <div class="input-group">
                            <label>SELF-INTRODUCTION</label>
                            <textarea name="selfIntro" rows="4" maxlength="100" required><%= selfIntro %></textarea>
                        </div>

                    </div>
                </div>

                <div style="display:flex; gap:15px;">
                    <a href="list_user.jsp" class="btn">Back</a>
                    <input type="submit" value="Update">
                </div>
            </form>
        </div>
    </body>
</html>
