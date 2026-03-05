<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.myapp.model.Reservation" %>
<%
    Reservation r = (Reservation) request.getAttribute("reservation");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Reservation Details - Ocean View Resort</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(to right, #1e3c72, #2a5298);
            margin: 0;
            padding: 0;
        }

        .container {
            width: 500px;
            margin: 80px auto;
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0px 5px 15px rgba(0,0,0,0.3);
        }

        h2 {
            text-align: center;
            color: #2a5298;
            margin-bottom: 25px;
        }

        .details p {
            font-size: 15px;
            margin: 8px 0;
        }

        .label {
            font-weight: bold;
            color: #333;
        }

        .no-data {
            text-align: center;
            color: red;
            font-weight: bold;
        }

        .btn {
            display: block;
            text-align: center;
            margin-top: 20px;
            padding: 10px;
            background-color: #2a5298;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            transition: 0.3s;
        }

        .btn:hover {
            background-color: #1e3c72;
        }
    </style>

</head>
<body>

<div class="container">
    <h2>All Reservations</h2>

<% 
List<Reservation> list = (List<Reservation>) request.getAttribute("reservationList");
if (list != null && !list.isEmpty()) {
%>
<table border="1" cellpadding="5">
    <tr>
        <th>Reservation No</th>
        <th>Guest Name</th>
        <th>Address</th>
        <th>Contact No</th>
        <th>Room Type</th>
        <th>Check-in</th>
        <th>Check-out</th>
        <th>Total Amount</th>
    </tr>
    <% for(Reservation r : list) { %>
    <tr>
        <td><%= r.getReservationNo() %></td>
        <td><%= r.getGuestName() %></td>
        <td><%= r.getAddress() %></td>
        <td><%= r.getContactNo() %></td>
        <td><%= r.getRoomType() %></td>
        <td><%= r.getCheckIn() %></td>
        <td><%= r.getCheckOut() %></td>
        <td>Rs. <%= r.getTotalAmount() %></td>
    </tr>
    <% } %>
</table>
<% } else { %>
    <p>No reservations to display.</p>
<% } %>

<a href="dashboad.jsp">Back to Dashboard</a>

    <a href="dashboad.jsp" class="btn">Back to Dashboard</a>
</div>

</body>
</html>