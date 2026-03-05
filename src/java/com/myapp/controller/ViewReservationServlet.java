package com.myapp.controller;

import com.myapp.dao.ReservationDAO;
import com.myapp.model.Reservation;


import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

public class ViewReservationServlet extends HttpServlet {

    private final ReservationDAO reservationDAO = new ReservationDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        // Fetch all reservations from DB
        List<Reservation> reservationList = reservationDAO.getAllReservations();

        if (reservationList != null && !reservationList.isEmpty()) {
            req.setAttribute("reservationList", reservationList);
            req.getRequestDispatcher("viewReservation.jsp").forward(req, res);
        } else {
            req.setAttribute("error", "No reservations found.");
            req.getRequestDispatcher("viewReservation.jsp").forward(req, res);
        }
    }
}