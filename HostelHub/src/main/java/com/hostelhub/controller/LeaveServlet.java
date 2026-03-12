package com.hostelhub.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.hostelhub.util.DBConnection;

@WebServlet("/LeaveServlet") // Matches the 'action' in your JSP form
public class LeaveServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        String email = (String) session.getAttribute("user");
        
        // 1. Security Check: Ensure user is logged in
        if (email == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String reason = request.getParameter("reason");
        String from = request.getParameter("fromDate");
        String to = request.getParameter("toDate");

        // 2. Try-with-resources: Automatically closes Connection and PreparedStatement
        // This prevents the "Server Busy" errors common in college projects.
        String query = "INSERT INTO leaves(email, reason, from_date, to_date, status) VALUES(?,?,?,?, 'Pending')";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setString(1, email);
            ps.setString(2, reason);
            ps.setString(3, from);
            ps.setString(4, to);

            int result = ps.executeUpdate();

            if (result > 0) {
                // 3. User Feedback: Let the user know it worked
                session.setAttribute("msg", "Leave applied successfully!");
                response.sendRedirect("myLeaves.jsp");
            } else {
                response.sendRedirect("applyLeave.jsp?error=failed");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("applyLeave.jsp?error=exception");
        }
    }
}