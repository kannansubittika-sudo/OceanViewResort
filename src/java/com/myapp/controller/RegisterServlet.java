package com.myapp.controller;

import java.io.IOException;
import java.sql.*;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;

@WebServlet("/Register")
public class RegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String u = req.getParameter("username");
        String e = req.getParameter("email");
        String p = req.getParameter("password");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/oceanviewresort","root",""
            );

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO users(username,email,password) VALUES (?,?,?)"
            );
            ps.setString(1, u);
            ps.setString(2, e);
            ps.setString(3, p);

            ps.executeUpdate();
            con.close();

            res.sendRedirect("login.jsp");

        } catch (Exception ex) {
            ex.printStackTrace();
        }
    }
}