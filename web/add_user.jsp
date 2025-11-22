<%-- 
    Document   : add_user
    Created on : Nov 21, 2025, 9:45:17 PM
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Add New User</title>
    </head>
    <body>
        <h1>Add New User</h1>
        
        <form action="add_music.jsp" method="post">
            Name: <input type="text" name="name"><br>
            Student ID: <input type="text" name="studentID"><br>
            Program: <input type="text" name="program"><br>
            Email: <input type="email" name="email"><br>
            Hobbies: <input type="text" name="hobbies"><br>
            Short Self-Introduction: <input type="textarea" name="selfIntro"><br><br>
            <input type="submit" value="Add">
        </form>
        
        <%
            if ("POST".equalsIgnoreCase(request.getMethod())) {

                String name = request.getParameter("name");
                String studentID = request.getParameter("studentID");
                String program = request.getParameter("program");
                String email = request.getParameter("email");
                String hobbies = request.getParameter("hobbies");
                String selfIntro = request.getParameter("selfIntro");

                // INSERT into database
                Connection conn = null;
                PreparedStatement stmt = null;

                try {
                    Class.forName("org.apache.derby.jdbc.ClientDriver");

                    conn = DriverManager.getConnection(
                        "jdbc:derby://localhost:1527/MusicLibraryDB",
                        "app",
                        "app"
                    );

                    // If ID is auto-generated (recommended)
                    String sql = "INSERT INTO MUSIC (TITLE, ARTIST, GENRE, YEARRELEASED) VALUES (?, ?, ?, ?)";

                    stmt = conn.prepareStatement(sql);
                    stmt.setString(1, title);
                    stmt.setString(2, artist);
                    stmt.setString(3, genre);
                    stmt.setInt(4, Integer.parseInt(year));

                    stmt.executeUpdate();

                    // show message after add
                    request.setAttribute("message", "Music added successfully.");
                    RequestDispatcher rd = request.getRequestDispatcher("list_music.jsp");
                    rd.forward(request, response);

                } catch (Exception e) {
                    // show error message
                    out.println("<p style='color:red;'>Error inserting music: " + e.getMessage() + "</p>");
                } finally {
                    if (stmt != null) stmt.close();
                    if (conn != null) conn.close();
                }
            }
        %>

        <br>
        <a href="list_music.jsp">List Music</a>
    </body>
</html>
