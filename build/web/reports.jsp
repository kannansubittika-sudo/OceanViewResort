<%-- 
    Document   : reports
    Created on : 4 Mar 2026, 18:51:48
    Author     : ADMIN
--%>

<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Reports - Ocean View Resort</title>
    <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@300;400;600&family=Jost:wght@300;400;500&display=swap" rel="stylesheet">
    <style>
        body{font-family:'Jost',sans-serif;background:radial-gradient(circle at top,#132a4a 0%,#050911 55%,#02040a 100%);
             min-height:100vh;display:flex;align-items:center;justify-content:center;color:#f0f4f8}
        .card{width:640px;background:rgba(13,34,64,.8);border-radius:20px;border:1px solid rgba(0,197,179,.18);
              box-shadow:0 30px 70px rgba(0,0,0,.6);padding:26px 30px 20px}
        h1{font-family:'Cormorant Garamond',serif;font-size:26px;font-weight:400;margin-bottom:4px}
        .sub{font-size:13px;color:rgba(240,244,248,.6);margin-bottom:16px}
        ul{font-size:13px;margin-left:16px}
        li{margin-bottom:6px}
        .back{margin-top:14px;font-size:12px}
        a{color:rgba(240,244,248,.7);text-decoration:none}
        a span{color:#00c5b3}
    </style>
</head>
<body>
<div class="card">
    <h1>Monthly Reports</h1>
    <div class="sub">Sample analytics you can mention in your report (static for assignment).</div>
    <ul>
        <li>Total reservations this month: <b>142</b></li>
        <li>Average occupancy: <b>75%</b></li>
        <li>Total revenue: <b>Rs. 284,000</b></li>
        <li>Most popular room type: <b>Deluxe</b></li>
        <li>Peak days: <b>Friday – Sunday</b></li>
    </ul>
    <div class="back">
        <a href="dashboard.jsp">← <span>Back to dashboard</span></a>
    </div>
</div>
</body>
</html>