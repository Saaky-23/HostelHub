package com.hostelhub.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/submitComplaint")
public class ComplaintServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        String userEmail = (session != null) ? (String) session.getAttribute("user") : null;

        if (userEmail == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String category = request.getParameter("category");
        String room = request.getParameter("roomNum");
        String desc = request.getParameter("description");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/hostel_db", "root", "root");
            PreparedStatement ps = con.prepareStatement("INSERT INTO complaints(student_email, category, room_no, description, status) VALUES(?,?,?,?,'Pending')");
            ps.setString(1, userEmail);
            ps.setString(2, category);
            ps.setString(3, room);
            ps.setString(4, desc);
            ps.executeUpdate();
            
            response.sendRedirect("studentDashboard.jsp?success=1");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("complaints.jsp?error=1");
        }
    }
}
