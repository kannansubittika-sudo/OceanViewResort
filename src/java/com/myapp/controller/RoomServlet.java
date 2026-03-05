package com.myapp.controller;

import com.myapp.dao.RoomDAO;
import com.myapp.model.rooms;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

public class RoomServlet extends HttpServlet {

    private final RoomDAO roomDAO = new RoomDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        List<rooms> rooms = roomDAO.getAllRooms();
        req.setAttribute("roomList", rooms);
        req.getRequestDispatcher("rooms.jsp").forward(req, res);
    }
}