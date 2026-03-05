<%-- 
    Document   : guests
    Created on : 4 Mar 2026, 18:50:25
    Author     : ADMIN
--%>

<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Guests - Ocean View Resort</title>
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
    <h1>Guest Records</h1>
    <div class="sub">Sample guest list for the reservation system UI.</div>
    <table>
        <tr><th>Name</th><th>Phone</th><th>Last Stay</th><th>Notes</th></tr>
        <tr><td>Kavinda Perera</td><td>077-1234567</td><td>22–26 Feb 2026</td><td>Prefers ocean view</td></tr>
        <tr><td>Nilufar Silva</td><td>071-9876543</td><td>20–23 Feb 2026</td><td>Late check-in</td></tr>
        <tr><td>Ravi Mendis</td><td>075-5556677</td><td>18–22 Feb 2026</td><td>VIP guest</td></tr>
    </table>
    <div class="back">
        <a href="dashboad.jsp">← <span>Back to dashboard</span></a>
    </div>
</div>
</body>
</html>
