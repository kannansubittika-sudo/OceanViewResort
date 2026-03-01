<%-- 
    Document   : Rooms
    Created on : 25 Feb 2026, 23:06:33
    Author     : ADMIN
--%>

<%-- 
    Document   : Rooms
    Created on : 25 Feb 2026, 22:39:09
    Author     : ADMIN
--%>

<%-- 
    Document   : Rooms
    Created on : 25 Feb 2026
    Author     : ADMIN
--%>

<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.Date, java.text.SimpleDateFormat" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<%
    // Get username from session
    String userName = (String) session.getAttribute("username");
    if(userName == null){
        userName = "Guest";
    }

    // Current date
    SimpleDateFormat sdf = new SimpleDateFormat("dd MMM yyyy");
    String currentDate = sdf.format(new Date());
%>
<!DOCTYPE html>
<html>
<head>
    <title>Room Reservation - Ocean View Resort</title>
    <style>
        body{
            font-family: Arial, sans-serif;
            background:#0a1628;
            color:#f0f4f8;
            margin:0;
            padding:40px;
        }
        .container{
            max-width:800px;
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
        h3{
            color:#c9a84c;
            margin-top:30px;
        }
        label{
            display:block;
            margin-top:15px;
            color:#c9a84c;
            font-weight:bold;
        }
        input, select{
            width:100%;
            padding:10px;
            margin-top:5px;
            border-radius:6px;
            border:none;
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
            cursor:pointer;
        }
        .btn:hover{
            background:#00a89a;
        }
        .user-greet{
            text-align:right;
            font-size:14px;
            color:#c9a84c;
        }
        .date-display{
            text-align:right;
            font-size:13px;
            color:rgba(240,244,248,0.6);
        }
        .note{
            background:#1a3a5c;
            padding:12px;
            margin-top:15px;
            border-left:4px solid #00c5b3;
            border-radius:6px;
        }
        table{
            width:100%;
            margin-top:15px;
            border-collapse:collapse;
        }
        table, th, td{
            border:1px solid #00c5b3;
        }
        th{
            background:#00c5b3;
            color:#0a1628;
            padding:10px;
        }
        td{
            text-align:center;
            padding:8px;
        }
    </style>
</head>
<body>

<div class="container">

    <div class="user-greet">
        Welcome, <strong><%= userName %></strong>
    </div>
    <div class="date-display">
        Date: <%= currentDate %>
    </div>

    <h2>Room Reservation</h2>

    <div class="note">
        📌 Please fill all fields to book your room. Only available rooms are listed.
    </div>

    <form action="RoomBookingServlet" method="post">
        <label for="roomType">Select Room Type:</label>
        <select name="roomType" id="roomType" required>
            <option value="">--Choose a Room--</option>
            <option value="single">Single Room</option>
            <option value="double">Double Room</option>
            <option value="suite">Suite</option>
        </select>

        <label for="checkinDate">Check-in Date:</label>
        <input type="date" id="checkinDate" name="checkinDate" required>

        <label for="checkoutDate">Check-out Date:</label>
        <input type="date" id="checkoutDate" name="checkoutDate" required>

        <label for="guests">Number of Guests:</label>
        <input type="number" id="guests" name="guests" min="1" max="5" value="1" required>

        <button type="submit" class="btn">Book Room</button>
    </form>

    <h3>Available Rooms</h3>
    <table>
        <tr>
            <th>ID</th>
            <th>Number</th>
            <th>Type</th>
            <th>Price</th>
            <th>Status</th>
        </tr>
        <c:forEach var="room" items="${roomsList}">
            <tr>
                <td>${room[0]}</td>
                <td>${room[1]}</td>
                <td>${room[2]}</td>
                <td>${room[3]}</td>
                <td>${room[4]}</td>
            </tr>
        </c:forEach>
    </table>

    <a href="dashboad.jsp" class="btn">Back to Dashboard</a>
</div>

</body>
</html>