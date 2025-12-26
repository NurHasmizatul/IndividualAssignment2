<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Search Results</title>
    <style>
        body { 
            font-family: Arial; 
            background: linear-gradient(135deg,#730058,#ff4ec1); 
            padding: 40px; 
        }
        .container { 
            background: white; 
            padding: 30px; 
            border-radius: 12px; 
            box-shadow: 0 8px 20px rgba(0,0,0,0.3); 
            max-width: 900px; margin:auto; 
        }
        h2 { 
            color:#730058; 
            text-align:center; 
            margin-bottom:25px; 
        }
        table { 
            width:100%; 
            border-collapse: collapse; 
            font-size:15px; 
        }
        th, td { 
            border:1px solid #ddd; 
            padding:10px; 
            text-align:left; 
        }
        th { 
            background-color:#730058; 
            color:white; 
        }
        tr:nth-child(even) { 
            background-color:#f9f9f9; 
        }
        a { 
            display:inline-block; 
            margin-top:20px; 
            text-decoration:none; 
            padding:10px 20px; 
            background-color:#730058; 
            color:white; 
            border-radius:8px; 
            transition:0.3s; 
        }
        a:hover { 
            background-color:#ff4ec1;
        }
    </style>
</head>
<body>
<div class="container">
    <h2>Results</h2>

    <%
        ResultSet rs = (ResultSet) request.getAttribute("resultSet");
        if (rs != null) {
    %>
    <table>
        <tr>
            <th>ID</th><th>Name</th><th>Student ID</th><th>Program</th><th>Email</th><th>Hobbies</th><th>Intro</th>
        </tr>
        <%
            while(rs.next()) {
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
        <% } %>
    </table>
    <%
        } else {
    %>
        <p>No results found.</p>
    <%
        }
    %>
    <a href="searchProfile.html">New Search</a><br>
    <a href="index.html">Back to Homepage</a>
</div>
</body>
</html>
