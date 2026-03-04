<%-- 
    Document   : Rooms
    Created on : 1 Mar 2026, 18:04:49
    Author     : ADMIN
--%>
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.Date, java.text.SimpleDateFormat" %>

<%
    String userName = (String) session.getAttribute("username");
    if(userName == null){
        userName = "Guest";
    }

    SimpleDateFormat sdfDisplay = new SimpleDateFormat("dd MMM yyyy");
    String currentDate = sdfDisplay.format(new Date());

    SimpleDateFormat sdfMin = new SimpleDateFormat("yyyy-MM-dd");
    String minCheckinDate = sdfMin.format(new Date()); // Prevent past date selection
%>

<!DOCTYPE html>
<html>
<head>
    <title>Room Reservation - Ocean View Resort</title>
    <style>
        body {
            font-family: 'Arial', sans-serif;
            background: #0a1628;
            color: #f0f4f8;
            margin: 0;
            padding: 40px;
        }

        .container {
            max-width: 800px;
            margin: auto;
            background: #0d2240;
            padding: 35px;
            border-radius: 12px;
            box-shadow: 0 0 25px rgba(0, 0, 0, 0.6);
        }

        h2 {
            text-align: center;
            color: #00c5b3;
            margin-bottom: 30px;
        }

        label {
            display: block;
            margin-top: 15px;
            color: #c9a84c;
            font-weight: bold;
        }

        input, select {
            width: 100%;
            padding: 10px;
            margin-top: 5px;
            border-radius: 6px;
            border: none;
        }

        .btn {
            display: inline-block;
            margin-top: 25px;
            padding: 12px 20px;
            background: #00c5b3;
            color: #0a1628;
            text-decoration: none;
            border-radius: 8px;
            font-weight: bold;
            cursor: pointer;
            border: none;
            transition: 0.3s;
        }

        .btn:hover {
            background: #00a89a;
        }

        .user-greet {
            text-align: right;
            font-size: 14px;
            color: #c9a84c;
        }

        .date-display {
            text-align: right;
            font-size: 13px;
            color: rgba(240, 244, 248, 0.6);
        }

        .note {
            background: #1a3a5c;
            padding: 12px;
            margin-top: 15px;
            border-left: 4px solid #00c5b3;
            border-radius: 6px;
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
        📌 Please fill all fields to book your room.
    </div>

    <form action="<form action="bookRoom" method="post">" method="post">

        <label>Select Room Type:</label>
        <select name="roomType" required>
            <option value="">--Choose a Room--</option>
            <option value="Single">Single Bedroom (2500)</option>
            <option value="Double">Double Bedroom (5000)</option>
            <option value="Suite">Suite (15000)</option>
        </select>

        <label>Check-in Date:</label>
        <input type="date" name="checkinDate" min="<%= minCheckinDate %>" required>

        <label>Check-out Date:</label>
        <input type="date" name="checkoutDate" required>

        <label>Number of Guests:</label>
        <input type="number" name="guests" min="1" max="5" value="1" required>

        <button type="submit" class="btn">Book Room</button>
    </form>

    <br>

    <a href="dashboad.jsp" class="btn">Back to Dashboard</a>

</div>

</body>
</html>