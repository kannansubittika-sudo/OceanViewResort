<%-- 
    Document   : billing
    Created on : 4 Mar 2026, 18:47:31
    Author     : ADMIN
--%>

<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Billing - Ocean View Resort</title>
    <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@300;400;600&family=Jost:wght@300;400;500&display=swap" rel="stylesheet">
    <style>
        body{
            font-family:'Jost',sans-serif;
            background:radial-gradient(circle at top,#132a4a 0%,#050911 55%,#02040a 100%);
            min-height:100vh;display:flex;align-items:center;justify-content:center;color:#f0f4f8
        }
        .card{
            width:520px;background:rgba(13,34,64,.8);border-radius:20px;
            border:1px solid rgba(0,197,179,.18);box-shadow:0 30px 70px rgba(0,0,0,.6);
            padding:28px 30px 24px
        }
        h1{font-family:'Cormorant Garamond',serif;font-size:26px;font-weight:400;margin-bottom:4px}
        .sub{font-size:13px;color:rgba(240,244,248,.6);margin-bottom:18px}
        label{display:block;font-size:11px;letter-spacing:.12em;text-transform:uppercase;color:rgba(240,244,248,.6);margin-bottom:8px}
        input{
            width:100%;padding:10px 11px;border-radius:9px;border:1px solid rgba(255,255,255,.08);
            background:rgba(1,10,22,.4);color:#f0f4f8;outline:none
        }
        input::placeholder{color:rgba(240,244,248,.35)}
        button{
            margin-top:16px;padding:10px 20px;border-radius:999px;border:none;
            background:linear-gradient(135deg,#00c5b3,#0099cc);color:#05111f;
            font-size:12px;letter-spacing:.16em;text-transform:uppercase;font-weight:600;cursor:pointer
        }
        a{font-size:12px;color:rgba(240,244,248,.7);text-decoration:none}
        a span{color:#00c5b3}
    </style>
</head>
<body>
<div class="card">
    <h1>Generate Bill</h1>
    <div class="sub">Enter an existing reservation number to view and print the bill.</div>
    <form action="viewReservation" method="get">
        <label>Reservation Number</label>
        <input type="text" name="reservationNo" placeholder="e.g. RES-0045" required>
        <button type="submit">View Details</button>
    </form>
    <div style="margin-top:14px;">
        <a href="dashboad.jsp">← <span>Back to dashboard</span></a>
    </div>
</div>
</body>
</html>