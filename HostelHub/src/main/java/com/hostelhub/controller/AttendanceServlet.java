package com.hostelhub.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.time.LocalDate;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.hostelhub.util.DBConnection;

@WebServlet("/mark-attendance")
public class AttendanceServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if(session == null || session.getAttribute("user") == null){
            response.sendRedirect("login.jsp");
            return;
        }

        String email = (String) session.getAttribute("user");
        String type = request.getParameter("type");

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO attendance(email, date, status, type) VALUES(?,?,?,?)"
            );

            ps.setString(1, email);
            ps.setDate(2, java.sql.Date.valueOf(LocalDate.now()));
            
            ps.setString(3, "Present");
            ps.setString(4, type);

            ps.executeUpdate();

            ps.close();
            con.close();

            response.sendRedirect("attendance.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
