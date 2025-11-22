<%-- 
    Document   : list_user
    Created on : Nov 21, 2025
    Author     : User
--%>

<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="style.css">
    <title>List of Users</title>
</head>
<body>
<div class="container">
    <h1>List of Users</h1>

    <%
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;

        // Get parameters
        String column = request.getParameter("sort");
        if (column == null || column.isEmpty()) column = "name";
        String order = request.getParameter("order");

        // Allow only valid columns
        List<String> allowedColumns = Arrays.asList(
            "name", "studentID", "program", "email", "hobbies", "selfIntro"
        );
        if (!allowedColumns.contains(column)) column = "name";
        
        // Retrieve previous parameter from session
        String previousColumn = (String) session.getAttribute("previousColumn");
        if (previousColumn == null) previousColumn = "";

        String previousOrder = (String) session.getAttribute("previousOrder");

        // Toggling sort order
        if (column.equals(previousColumn)) {
            // Same column -> toggle
            order = "asc".equals(previousOrder) ? "desc" : "asc";
        } else {
            // New column -> default ascending
            order = "asc";
        }

        // Replace current parameter into session
        session.setAttribute("previousColumn", column);
        session.setAttribute("previousOrder", order);
        
        String arrowAsc = "&#9651";
        String arrowDesc = "&#9661";
        String activeArrowAsc = "&#9650";
        String activeArrowDesc = "&#9660";
    %>

    <div class="table-container">
        <table>
            <tr>
                <th onclick="window.location.href='list_user.jsp?sort=name&order=<%= order %>'" style="cursor:pointer;">
                    <div style="display:flex; justify-content:space-between; align-items:center;">
                        <div>Name</div>
                        <div>&#9651; <br> &#9661;</div>
                    </div>
                </th>
                <th onclick="window.location.href='list_user.jsp?sort=studentID&order=<%= order %>'" style="cursor:pointer;">
                    <div style="display:flex; justify-content:space-between; align-items:center;">
                        <div>Student ID</div>
                        <div>&#9651; <br> &#9661;</div>
                    </div>
                </th>
                <th onclick="window.location.href='list_user.jsp?sort=program&order=<%= order %>'" style="cursor:pointer;">
                    <div style="display:flex; justify-content:space-between; align-items:center;">
                        <div>Program</div>
                        <div>&#9651; <br> &#9661;</div>
                    </div>
                </th>
                <th onclick="window.location.href='list_user.jsp?sort=email&order=<%= order %>'" style="cursor:pointer;">
                    <div style="display:flex; justify-content:space-between; align-items:center;">
                        <div>Email</div>
                        <div>&#9651; <br> &#9661;</div>
                    </div>
                </th>
                <th onclick="window.location.href='list_user.jsp?sort=hobbies&order=<%= order %>'" style="cursor:pointer;">
                    <div style="display:flex; justify-content:space-between; align-items:center;">
                        <div>Hobbies</div>
                        <div>&#9651; <br> &#9661;</div>
                    </div>
                </th>
                <th onclick="window.location.href='list_user.jsp?sort=selfIntro&order=<%= order %>'" style="cursor:pointer;">
                    <div style="display:flex; justify-content:space-between; align-items:center;">
                        <div>Self-Introduction</div>
                        <div>&#9651; <br> &#9661;</div>
                    </div>
                </th>
                <th>Edit</th>
            </tr>

            <%
                try {
                    conn = DriverManager.getConnection(
                        "jdbc:derby://localhost:1527/ProfileDB",
                        "app",
                        "app"
                    );

                    String query = "SELECT * FROM Users ORDER BY LOWER(" + column + ") " + order;
                    stmt = conn.prepareStatement(query);
                    rs = stmt.executeQuery();

                    while (rs.next()) {
            %>
                        <tr>
                            <td><%= rs.getString("name") %></td>
                            <td><%= rs.getString("studentID") %></td>
                            <td><%= rs.getString("program") %></td>
                            <td><%= rs.getString("email") %></td>
                            <td><%= rs.getString("hobbies") %></td>
                            <td><%= rs.getString("selfIntro") %></td>
                            <td><a href="edit_user.jsp?id=<%= rs.getInt("id") %>" class="icon-btn">&#9998;</a></td>
                        </tr>
            <%
                    }
                } catch (SQLException e) {
                    out.println("Error retrieving user records: " + e.getMessage());
                } finally {
                    if (rs != null) rs.close();
                    if (stmt != null) stmt.close();
                    if (conn != null) conn.close();
                }
            %>
        </table>
    </div>

    <div style="display:flex; gap:15px; margin-top:5px;">
        <a href="logout.jsp" class="btn">Logout</a>
        <a href="add_user.html" class="btn">Add New User</a>
    </div>

</div>
</body>
</html>
