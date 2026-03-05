<%-- 
    Document   : rooms
    Created on : 4 Mar 2026, 18:51:11
    Author     : ADMIN
--%>

<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Rooms - Ocean View Resort</title>
    <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@300;400;600&family=Jost:wght@300;400;500&display=swap" rel="stylesheet">
    <style>
        body{font-family:'Jost',sans-serif;background:radial-gradient(circle at top,#132a4a 0%,#050911 55%,#02040a 100%);
             min-height:100vh;display:flex;align-items:center;justify-content:center;color:#f0f4f8}
        .card{width:720px;background:rgba(13,34,64,.8);border-radius:20px;border:1px solid rgba(0,197,179,.18);
              box-shadow:0 30px 70px rgba(0,0,0,.6);padding:26px 30px 20px}
        h1{font-family:'Cormorant Garamond',serif;font-size:26px;font-weight:400;margin-bottom:4px}
        .sub{font-size:13px;color:rgba(240,244,248,.6);margin-bottom:16px}
        table{width:100%;border-collapse:collapse;font-size:13px}
        th,td{padding:8px 10px;border-bottom:1px solid rgba(255,255,255,.06)}
        th{text-align:left;font-size:11px;letter-spacing:.12em;text-transform:uppercase;color:rgba(240,244,248,.6)}
        tr:hover{background:rgba(0,197,179,.04)}
        .back{margin-top:10px;font-size:12px}
        a{color:rgba(240,244,248,.7);text-decoration:none}
        a span{color:#00c5b3}
    </style>
</head>
<body>
<div class="card">
    <h1>Room Status</h1>
    <div class="sub">Example overview of room availability.</div>
    <table>
        <tr><th>Room</th><th>Type</th><th>Status</th><th>Notes</th></tr>
        <tr><td>201</td><td>Ocean Suite</td><td>Occupied</td><td>Kavinda Perera</td></tr>
        <tr><td>105</td><td>Beachfront</td><td>Reserved</td><td>Nilufar Silva</td></tr>
        <tr><td>312</td><td>Garden View</td><td>Checkout today</td><td>Ravi Mendis</td></tr>
        <tr><td>418</td><td>Deluxe</td><td>Available</td><td>—</td></tr>
    </table>
    <div class="back">
        <a href="dashboad.jsp">← <span>Back to dashboard</span></a>
    </div>
</div>
</body>
</html>