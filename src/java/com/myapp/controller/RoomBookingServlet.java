package com.myapp.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import util.DBConnection; // Make sure your DBConnection is in package util

@WebServlet("/bookRoom")
public class RoomBookingServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1️⃣ Get form data from Rooms.jsp
        String roomType = request.getParameter("roomType");
        String checkinDate = request.getParameter("checkinDate");
        String checkoutDate = request.getParameter("checkoutDate");
        String guests = request.getParameter("guests");

        // 2️⃣ Optional: Get logged-in username if available
        String userName = (String) request.getSession().getAttribute("username");
        if (userName == null) {
            userName = "Guest"; // default
        }

        // 3️⃣ Save booking to database
        Connection conn = null;
        PreparedStatement ps = null;

        try {
            conn = DBConnection.getInstance().getConnection(); // ✅ getInstance().getConnection()
            if (conn != null) {
                String sql = "INSERT INTO roombooking (username, room_type, checkin_date, checkout_date, guests) "
                           + "VALUES (?, ?, ?, ?, ?)";
                
                ps = conn.prepareStatement(sql);
                ps.setString(1, userName);
                ps.setString(2, roomType);
                ps.setString(3, checkinDate);
                ps.setString(4, checkoutDate);
                ps.setInt(5, Integer.parseInt(guests));

                int result = ps.executeUpdate();

                if (result > 0) {
                    response.sendRedirect("dashboad.jsp?msg=BookingSuccess");
                } else {
                    response.sendRedirect("Rooms.jsp?msg=BookingFailed");
                }
            } else {
                response.sendRedirect("Rooms.jsp?msg=DBConnectionError");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("Rooms.jsp?msg=Error");
        } finally {
            try {
                if (ps != null) ps.close();
            } catch (SQLException e) { e.printStackTrace(); }
        }
    }
}