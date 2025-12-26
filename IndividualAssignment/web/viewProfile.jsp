<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>View Profiles</title>

    <style>
        body {
            margin: 0;
            font-family: "Times New Roman", Arial, sans-serif;
            min-height: 100vh;
            background: linear-gradient(135deg, #730058, #ff4ec1);
            padding: 40px;
        }

        .container {
            background: #ffffff;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0px 10px 25px rgba(0,0,0,0.3);
            max-width: 900px;
            margin: auto;
        }

        h2 {
            text-align: center;
            color: #730058;
            margin-bottom: 25px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            font-size: 15px;
        }

        th, td {
            border: 1px solid #ddd;
            padding: 10px;
            text-align: left;
        }

        th {
            background-color: #730058;
            color: white;
        }

        tr:nth-child(even) {
            background-color: #f9f9f9;
        }

        a {
            display: inline-block;
            margin-top: 20px;
            text-decoration: none;
            padding: 10px 20px;
            background-color: #730058;
            color: white;
            border-radius: 8px;
            transition: 0.3s;
        }

        a:hover {
            background-color: #ff4ec1;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>All Student Profiles</h2>

    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Student ID</th>
            <th>Program</th>
            <th>Email</th>
            <th>Hobbies</th>
            <th>Introduction</th>
        </tr>

        <%
            Connection conn = null;
            Statement stmt = null;
            ResultSet rs = null;

            try {
                Class.forName("org.apache.derby.jdbc.ClientDriver");

                conn = DriverManager.getConnection(
                    "jdbc:derby://localhost:1527/StudentProfile",
                    "app", "app");

                stmt = conn.createStatement();
                rs = stmt.executeQuery("SELECT * FROM profile");

                while (rs.next()) {
        %>
        <tr>
            <td><%= rs.getInt("id") %></td>
            <td><%= rs.getString("name") %></td>
            <td><%= rs.getString("student_id") %></td>
            <td><%= rs.getString("program") %></td>
            <td><%= rs.getString("email") %></td>
            <td><%= rs.getString("hobbies") %></td>
            <td><%= rs.getString("intro") %></td>
        </tr>
        <%
                }
            } catch (Exception e) {
        %>
        <tr>
            <td colspan="7" style="color:red; text-align:center;">
                Error: <%= e.getMessage() %>
            </td>
        </tr>
        <%
            } finally {
                if (rs != null) rs.close();
                if (stmt != null) stmt.close();
                if (conn != null) conn.close();
            }
        %>
    </table>

    <a href="AddPersonalInformation.html">Add New Profile</a><br>
    <a href="searchProfile.html">Search Profile</a><br>
    <a href="index.html">Back to HomePage</a>
</div>

</body>
</html>
