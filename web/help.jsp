<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.Date, java.text.SimpleDateFormat" %>
<%
    // Example: User name from session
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
    <title>Help & User Guide - Ocean View Resort</title>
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
        p{
            line-height:1.8;
            color:rgba(240,244,248,0.85);
        }
        ul{
            margin-top:10px;
            margin-left:20px;
        }
        li{
            margin-bottom:10px;
        }
        .note{
            background:#1a3a5c;
            padding:15px;
            border-left:4px solid #00c5b3;
            margin-top:15px;
            border-radius:6px;
        }
        .contact{
            margin-top:30px;
            background:#112a45;
            padding:18px;
            border-radius:8px;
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

    <h2>Help & User Guide</h2>

    <p>
        Welcome to <strong>Ocean View Resort Online Management System</strong>.  
        This guide helps new and existing users understand how to access, register,
        book rooms, and manage billing within the system.
    </p>

    <!-- Access system -->
    <h3>1. How to Access the System</h3>
    <p>
        Users can access the system using a web browser by visiting the Ocean View Resort website.
        The system is available 24/7 and can be accessed from desktops or laptops.
    </p>

    <!-- Register -->
    <h3>2. How to Register (New Users)</h3>
    <ul>
        <li>Click on the <strong>“Create Account”</strong> link on the Login page.</li>
        <li>Enter a unique username, valid email address, and password.</li>
        <li>Confirm your password and submit the registration form.</li>
        <li>Once registered, you will be redirected to the Login page.</li>
    </ul>

    <div class="note">
        📌 Registration is required to book rooms and view billing information.
    </div>

    <!-- Login -->
    <h3>3. How to Login</h3>
    <ul>
        <li>Go to the Login page.</li>
        <li>Enter your registered username and password.</li>
        <li>Click the <strong>Sign In</strong> button.</li>
        <li>If credentials are correct, you will be redirected to the dashboard.</li>
    </ul>

    <!-- Room booking -->
    <h3>4. How to Book a Room</h3>
    <ul>
        <li>Login to the system successfully.</li>
        <li>Navigate to the <strong>Room Reservation</strong> section.</li>
        <li>Select available room type and preferred dates.</li>
        <li>Submit the reservation request.</li>
        <li>Your booking details will be stored in the system.</li>
    </ul>

    <p>
        This process helps customers reserve rooms efficiently without visiting the resort physically.
    </p>

    <!-- Billing -->
    <h3>5. Billing & Payments</h3>
    <ul>
        <li>After booking, billing details are generated automatically.</li>
        <li>Users can view their bills in the <strong>Billing</strong> section.</li>
        <li>Billing includes room charges and additional services.</li>
    </ul>

    <!-- Support -->
    <h3>6. Support & Assistance</h3>
    <p>
        If users face any issues related to login, booking, or billing, they can contact the support team.
    </p>

    <div class="contact">
        <strong>Contact Information</strong><br><br>
        📧 Email: support@oceanviewresort.com <br>
        ☎ Phone: +94 77 123 4567
    </div>

    <a href="dashboad.jsp" class="btn">Back to Dashboard</a>
</div>

</body>
</html>