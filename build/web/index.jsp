<%-- 
    Document   : index
    Created on : 27 Feb 2026, 20:01:21
    Author     : ADMIN
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String user = (String) session.getAttribute("username");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Ocean View Resort</title>
    <style>
        body{
            margin:0;
            font-family: Arial, sans-serif;
            background:#0a1628;
            height:100vh;
            display:flex;
            justify-content:center;
            align-items:center;
            color:white;
            text-align:center;
        }
        .container{
            background:#0d2240;
            padding:50px;
            border-radius:15px;
            box-shadow:0 0 25px rgba(0,0,0,0.6);
            width:400px;
        }
        h1{
            font-size:38px;
            color:#00c5b3;
            margin-bottom:15px;
        }
        p{
            font-size:16px;
            margin-bottom:25px;
            color:#d0d8e2;
        }
        .btn{
            display:inline-block;
            margin:10px;
            padding:12px 25px;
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

    <h1>🌊 Ocean View Resort</h1>
    <p>Welcome to our Online Resort Management System</p>

    <% if(user == null){ %>

        <!-- Not Logged In -->
        <a href="<%= request.getContextPath() %>/login.jsp" class="btn">Login</a>
        <a href="<%= request.getContextPath() %>/Register.jsp" class="btn">Register</a>

    <% } else { %>

        <!-- Logged In -->
        <p>Welcome, <strong><%= user %></strong></p>
        <a href="<%= request.getContextPath() %>/dashboard.jsp" class="btn">Dashboard</a>
        <a href="<%= request.getContextPath() %>/LogoutServlet" class="btn">Logout</a>

    <% } %>

</div>

</body>
</html>