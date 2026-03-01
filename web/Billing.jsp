<%-- 
    Document   : Billing
    Created on : 25 Feb 2026, 22:01:40
    Author     : ADMIN
--%>

<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Billing - Ocean View Resort</title>

    <!-- Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@400;600&family=Jost:wght@300;400;500&display=swap" rel="stylesheet">

    <style>
        body{
            margin:0;
            font-family:'Jost',sans-serif;
            background:#0a1628;
            color:#f0f4f8;
        }

        .container{
            padding:40px;
            margin-left:260px;
        }

        h1{
            font-family:'Cormorant Garamond',serif;
            font-weight:400;
            margin-bottom:8px;
        }

        p{
            color:rgba(240,244,248,0.5);
            margin-bottom:30px;
        }

        .card{
            background:rgba(13,34,64,0.75);
            border:1px solid rgba(0,197,179,0.15);
            border-radius:16px;
            padding:24px;
        }

        table{
            width:100%;
            border-collapse:collapse;
        }

        th{
            text-align:left;
            font-size:11px;
            text-transform:uppercase;
            letter-spacing:0.15em;
            color:rgba(240,244,248,0.35);
            padding:12px;
            border-bottom:1px solid rgba(0,197,179,0.2);
        }

        td{
            padding:14px 12px;
            font-size:14px;
            border-bottom:1px solid rgba(0,197,179,0.08);
        }

        tr:hover{
            background:rgba(0,197,179,0.05);
        }

        .badge{
            padding:4px 10px;
            border-radius:20px;
            font-size:12px;
            font-weight:500;
        }

        .paid{
            background:rgba(0,197,179,0.15);
            color:#00c5b3;
        }

        .pending{
            background:rgba(255,107,107,0.15);
            color:#ff6b6b;
        }

        .btn{
            background:#00c5b3;
            color:#0a1628;
            padding:6px 14px;
            border-radius:8px;
            text-decoration:none;
            font-size:12px;
            font-weight:600;
        }

        .btn:hover{
            opacity:0.85;
        }
    </style>
</head>

<body>

<div class="container">

    <h1>Billing Management</h1>
    <p>View and manage all guest billing information</p>

    <div class="card">
        <table>
            <thead>
                <tr>
                    <th>Bill ID</th>
                    <th>Guest Name</th>
                    <th>Amount (Rs)</th>
                    <th>Payment Method</th>
                    <th>Status</th>
                    <th>Date</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>

            <%
                ResultSet rs = (ResultSet)request.getAttribute("billingData");

                if(rs != null){
                    while(rs.next()){
            %>
                <tr>
                    <td>#BILL-<%= rs.getInt("bill_id") %></td>
                    <td><%= rs.getString("guest_name") %></td>
                    <td>Rs. <%= rs.getDouble("total_amount") %></td>
                    <td><%= rs.getString("payment_method") %></td>
                    <td>
                        <span class="badge <%= rs.getString("payment_status").equalsIgnoreCase("Paid") ? "paid" : "pending" %>">
                            <%= rs.getString("payment_status") %>
                        </span>
                    </td>
                    <td><%= rs.getDate("billing_date") %></td>
                    <td>
                        <a href="#" class="btn">Print</a>
                    </td>
                </tr>
            <%
                    }
                } else {
            %>
                <tr>
                    <td colspan="7" style="text-align:center;color:rgba(240,244,248,0.4)">
                        No billing records found
                    </td>
                </tr>
            <%
                }
            %>

            </tbody>
        </table>
    </div>

</div>

</body>
</html>