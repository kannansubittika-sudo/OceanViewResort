<%-- 
    Document   : guests
    Created on : 25 Feb 2026, 22:48:35
    Author     : ADMIN
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*,java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Guests - Ocean View Resort</title>
    <style>
        body{
            font-family: Arial, sans-serif;
            background:#0a1628;
            color:#f0f4f8;
            margin:0;
            padding:40px;
        }
        .container{
            max-width:1000px;
            margin:auto;
            background:#0d2240;
            padding:35px;
            border-radius:12px;
            box-shadow:0 0 25px rgba(0,0,0,0.6);
        }
        h2{
            text-align:center;
            color:#00c5b3;
            margin-bottom:30px;
        }
        table{
            width:100%;
            border-collapse:collapse;
            margin-top:20px;
        }
        th, td{
            padding:12px;
            border-bottom:1px solid #1a3a5c;
            text-align:left;
        }
        th{
            background:#112a45;
            color:#c9a84c;
        }
        .btn{
            display:inline-block;
            margin-top:25px;
            padding:12px 20px;
            background:#00c5b3;
            color:#0a1628;
            text-decoration:none;
            border-radius:8px;
            font-weight:bold;
        }
        .btn:hover{
            background:#00a89a;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Guests List</h2>

    <table>
        <tr>
            <th>Guest ID</th>
            <th>Name</th>
            <th>Email</th>
            <th>Phone</th>
            <th>Room Number</th>
        </tr>
        <%
            // Database connection
            Connection conn = null;
            Statement stmt = null;
            ResultSet rs = null;
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/oceanviewresort","root","");
                stmt = conn.createStatement();
                rs = stmt.executeQuery("SELECT * FROM guests");
                while(rs.next()){
        %>
        <tr>
            <td><%= rs.getInt("guest_id") %></td>
            <td><%= rs.getString("name") %></td>
            <td><%= rs.getString("email") %></td>
            <td><%= rs.getString("phone") %></td>
            <td><%= rs.getString("room_number") %></td>
        </tr>
        <%
                }
            } catch(Exception e){
                out.println("<tr><td colspan='5'>Error: " + e.getMessage() + "</td></tr>");
            } finally{
                if(rs!=null) rs.close();
                if(stmt!=null) stmt.close();
                if(conn!=null) conn.close();
            }
        %>
    </table>

    <!-- Back to Dashboard button (absolute path) -->
    <a href="<%= request.getContextPath() %>/dashboad.jsp" class="btn">Back to Dashboard</a>
</div>

</body>
</html>