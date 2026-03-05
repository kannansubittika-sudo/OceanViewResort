<%-- 
    Document   : help
    Created on : 4 Mar 2026, 18:52:19
    Author     : ADMIN
--%>

<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Help - Ocean View Resort</title>
    <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@300;400;600&family=Jost:wght@300;400;500&display=swap" rel="stylesheet">
    <style>
        body{font-family:'Jost',sans-serif;background:radial-gradient(circle at top,#132a4a 0%,#050911 55%,#02040a 100%);
             min-height:100vh;display:flex;align-items:center;justify-content:center;color:#f0f4f8}
        .card{width:640px;background:rgba(13,34,64,.8);border-radius:20px;border:1px solid rgba(0,197,179,.18);
              box-shadow:0 30px 70px rgba(0,0,0,.6);padding:26px 30px 22px}
        h1{font-family:'Cormorant Garamond',serif;font-size:26px;font-weight:400;margin-bottom:4px}
        .sub{font-size:13px;color:rgba(240,244,248,.6);margin-bottom:14px}
        ol{font-size:13px;margin-left:18px}
        li{margin-bottom:6px}
        .back{margin-top:14px;font-size:12px}
        a{color:rgba(240,244,248,.7);text-decoration:none}
        a span{color:#00c5b3}
    </style>
</head>
<body>
<div class="card">
    <h1>Help & User Guide</h1>
    <div class="sub">Instructions for new staff members on how to use the reservation system.</div>
    <ol>
        <li>Login with your assigned username and password.</li>
        <li>Use <b>New Reservation</b> to register a new guest and booking.</li>
        <li>Fill reservation number, guest details, room type and stay dates carefully.</li>
        <li>After saving, the system calculates the total bill. Use <b>Print</b> for a paper copy.</li>
        <li>Use <b>Billing</b> to re-open a reservation and view its bill.</li>
        <li><b>Reservations / Guests / Rooms / Reports</b> show summary information for management.</li>
        <li>Always click <b>Logout</b> when you finish to keep the system secure.</li>
    </ol>
    <div class="back">
        <a href="dashboad.jsp">← <span>Back to dashboard</span></a>
    </div>
</div>
</body>
</html>
