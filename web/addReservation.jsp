<%-- 
    Document   : addReservation
    Created on : 4 Mar 2026, 18:46:42
    Author     : ADMIN
--%>

<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>New Reservation - Ocean View Resort</title>
    <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@300;400;600&family=Jost:wght@300;400;500&display=swap" rel="stylesheet">
    <style>
        *,*::before,*::after{box-sizing:border-box;margin:0;padding:0}
        :root{
            --bg:#0a1628;--card:rgba(13,34,64,.8);--teal:#00c5b3;
            --white:#f0f4f8;--muted:rgba(240,244,248,.6);--border:rgba(0,197,179,.18)
        }
        body{
            font-family:'Jost',sans-serif;
            background:radial-gradient(circle at top,#132a4a 0%,#050911 55%,#02040a 100%);
            min-height:100vh;display:flex;align-items:center;justify-content:center;color:var(--white)
        }
        .card{
            width:780px;background:var(--card);border-radius:20px;border:1px solid var(--border);
            box-shadow:0 30px 70px rgba(0,0,0,.6);padding:32px 36px 26px;
            display:grid;grid-template-columns:1.2fr 1fr;gap:26px
        }
        .title{font-family:'Cormorant Garamond',serif;font-size:28px;font-weight:400;margin-bottom:6px}
        .sub{font-size:13px;color:var(--muted);margin-bottom:20px}
        .form-grid{display:grid;grid-template-columns:1fr 1fr;gap:14px 18px}
        .form-group{display:flex;flex-direction:column;gap:6px}
        label{font-size:11px;letter-spacing:.12em;text-transform:uppercase;color:var(--muted)}
        input,select{
            padding:10px 11px;border-radius:9px;border:1px solid rgba(255,255,255,.08);
            background:rgba(1,10,22,.4);color:var(--white);font-size:14px;outline:none;
            transition:border-color .25s,box-shadow .25s,background .25s
        }
        input::placeholder{color:rgba(240,244,248,.35)}
        input:focus,select:focus{
            border-color:rgba(0,197,179,.6);background:rgba(0,197,179,.08);
            box-shadow:0 0 0 2px rgba(0,197,179,.18)
        }
        .full{grid-column:1/3}
        .actions{margin-top:20px;display:flex;gap:12px;align-items:center}
        button{
            padding:11px 22px;border-radius:999px;border:none;
            background:linear-gradient(135deg,var(--teal),#0099cc);
            color:#05111f;font-size:12px;letter-spacing:.18em;text-transform:uppercase;
            font-weight:600;cursor:pointer;box-shadow:0 14px 35px rgba(0,197,179,.4);
            transition:transform .2s,box-shadow .2s
        }
        button:hover{transform:translateY(-1px);box-shadow:0 18px 40px rgba(0,197,179,.55)}
        a.back{font-size:12px;color:var(--muted);text-decoration:none}
        a.back span{color:var(--teal)}
        .side{border-left:1px solid rgba(255,255,255,.06);padding-left:22px;font-size:13px;color:var(--muted)}
        .side h2{font-family:'Cormorant Garamond',serif;font-size:20px;font-weight:400;margin-bottom:10px;color:var(--white)}
        ul{list-style:none;margin-top:8px}
        li{margin-bottom:6px}
        .error{margin-top:10px;font-size:12px;color:#ff8080}
    </style>
</head>
<body>
<div class="card">
    <div>
        <div class="title">New Reservation</div>
        <div class="sub">Register a guest and assign a room. The system will calculate the bill automatically.</div>

        <form action="addReservation" method="post">
            <div class="form-grid">
                <div class="form-group">
                    <label>Reservation No</label>
                    <input type="text" name="reservationNo" placeholder="e.g. RES-0045" required>
                </div>
                <div class="form-group">
                    <label>Guest Name</label>
                    <input type="text" name="guestName" placeholder="Guest full name" required>
                </div>
                <div class="form-group full">
                    <label>Address</label>
                    <input type="text" name="address" placeholder="Street, city">
                </div>
                <div class="form-group">
                    <label>Contact Number</label>
                    <input type="text" name="contactNo" placeholder="+94 ...">
                </div>
                <div class="form-group">
                    <label>Room Type</label>
                    <select name="roomType">
                        <option value="Standard">Standard</option>
                        <option value="Deluxe">Deluxe</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>Check-in Date</label>
                    <input type="date" name="checkIn" required>
                </div>
                <div class="form-group">
                    <label>Check-out Date</label>
                    <input type="date" name="checkOut" required>
                </div>
            </div>
            <div class="actions">
                <button type="submit">Save &amp; Bill</button>
                <a class="back" href="dashboad.jsp">← <span>Back to dashboard</span></a>
            </div>
            <%
                Object err = request.getAttribute("error");
                if (err != null) {
            %>
            <div class="error"><%= err.toString() %></div>
            <% } %>
        </form>
    </div>
    <div class="side">
        <h2>Tips</h2>
        <ul>
            <li>Use a unique reservation number (e.g. RES-0001).</li>
            <li>Check dates carefully to avoid overlaps.</li>
            <li>Select correct room type (Standard / Deluxe).</li>
            <li>Confirm contact number for follow-up.</li>
        </ul>
    </div>
</div>
</body>
</html>
