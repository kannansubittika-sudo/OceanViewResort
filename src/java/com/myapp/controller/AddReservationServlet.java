package com.myapp.controller;

import com.myapp.dao.ReservationDAO;
import com.myapp.model.Reservation;
import service.RoomRateFactory;
import service.RoomRateStrategy;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Date;
import java.time.temporal.ChronoUnit;

public class AddReservationServlet extends HttpServlet {

    private final ReservationDAO reservationDAO = new ReservationDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String resNo     = req.getParameter("reservationNo");
        String guestName = req.getParameter("guestName");
        String address   = req.getParameter("address");
        String contact   = req.getParameter("contactNo");
        String roomType  = req.getParameter("roomType");

        try {
            Date checkIn  = Date.valueOf(req.getParameter("checkIn"));
            Date checkOut = Date.valueOf(req.getParameter("checkOut"));

            long nights = ChronoUnit.DAYS.between(
                    checkIn.toLocalDate(),
                    checkOut.toLocalDate()
            );

            if (nights <= 0) {
                req.setAttribute("error", "Check-out date must be after check-in date.");
                req.getRequestDispatcher("addReservation.jsp").forward(req, res);
                return;
            }

            RoomRateStrategy strategy = RoomRateFactory.getStrategy(roomType);
            double total = nights * strategy.getRatePerNight();

            Reservation r = new Reservation();
            r.setReservationNo(resNo);
            r.setGuestName(guestName);
            r.setAddress(address);
            r.setContactNo(contact);
            r.setRoomType(roomType);
            r.setCheckIn(checkIn);
            r.setCheckOut(checkOut);
            r.setTotalAmount(total);

            reservationDAO.addReservation(r);

            req.setAttribute("reservation", r);
            req.setAttribute("nights", nights);

            req.getRequestDispatcher("bill.jsp").forward(req, res);

        } catch (Exception e) {
            throw new ServletException("Error while saving reservation", e);
        }
    }
}