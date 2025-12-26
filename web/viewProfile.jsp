<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Profile Management System</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #f9f3f3;
            margin: 20px;
        }
        .container {
            max-width: 90%;
            margin: auto;
            background: #ffffff;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            border: 3px solid #a7c7a9;
        }
        h2 {
            text-align: center;
            color: #a7c7a9;
            margin-bottom: 25px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            background-color: white;
        }
        th {
            background-color: #a7c7a9;
            color: white;
            padding: 15px;
            text-align: left;
            border-bottom: 2px solid #8eaf90;
        }
        td {
            padding: 12px;
            border-bottom: 1px solid #eee;
            font-size: 14px;
            color: #555;
        }
        tr:hover {
            background-color: #fdf6f6;
        }
        .student-id {
            font-weight: bold;
            color: #d77a7a;
        }
        .btn-delete {
            background-color: #d77a7a;
            color: white;
            padding: 6px 12px;
            text-decoration: none;
            border-radius: 5px;
            font-size: 13px;
            transition: 0.3s;
        }
        .btn-delete:hover {
            background-color: #c45d5d;
        }
        .nav-links {
            margin-top: 25px;
            text-align: center;
        }
        .btn-home {
            text-decoration: none;
            color: #a7c7a9;
            font-weight: bold;
            border: 2px solid #a7c7a9;
            padding: 10px 20px;
            border-radius: 8px;
            transition: 0.3s;
        }
        .btn-home:hover {
            background-color: #a7c7a9;
            color: white;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>🍓 Student Profile Management 🍵</h2>

    <table>
        <thead>
            <tr>
                <th>Student ID</th>
                <th>Full Name</th>
                <th>Program</th>
                <th>Email</th>
                <th>Hobbies</th>
                <th>Introduction</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
        <%
            String url = "jdbc:derby://localhost:1527/Profile";   
            String user = "anis";
            String password = "123";   

            try {
                Class.forName("org.apache.derby.jdbc.ClientDriver");
                Connection conn = DriverManager.getConnection(url, user, password);

                String sql = "SELECT STUDENTID, NAME, PROGRAM, EMAIL, HOBBIES, INTRO FROM PROFILE";
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(sql);

                boolean hasData = false;
                while (rs.next()) {
                    hasData = true;
        %>
            <tr>
                <td class="student-id"><%= rs.getString("STUDENTID") %></td>
                <td><%= rs.getString("NAME") %></td>
                <td><%= rs.getString("PROGRAM") %></td>
                <td><%= rs.getString("EMAIL") %></td>
                <td><%= rs.getString("HOBBIES") %></td>
                <td><%= rs.getString("INTRO") %></td>
                <td>
                    <a href="deleteProfile.jsp?id=<%= rs.getString("STUDENTID") %>"
                       class="btn-delete"
                       onclick="return confirm('Are you sure you want to delete this profile?')">
                        Delete
                    </a>
                </td>
            </tr>
        <%
                }
                if (!hasData) {
                    out.println("<tr><td colspan='7' style='text-align:center;'>No profiles found in database.</td></tr>");
                }
                rs.close();
                stmt.close();
                conn.close();
            } catch (Exception e) {
                out.println("<tr><td colspan='7' style='color:red;'>Database Error: " + e.getMessage() + "</td></tr>");
            }
        %>
        </tbody>
    </table>

    <div class="nav-links">
        <a href="index.html" class="btn-home">⬅ Register New Profile</a>
    </div>
</div>

</body>
</html>
