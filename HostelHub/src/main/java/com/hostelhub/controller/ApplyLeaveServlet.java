package com.hostelhub.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.hostelhub.util.DBConnection;

@WebServlet("/applyLeave")
public class ApplyLeaveServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        try {
            HttpSession session = request.getSession(false);
            String email = (String) session.getAttribute("user");

            String from = request.getParameter("fromDate");
            String to = request.getParameter("toDate");
            String reason = request.getParameter("reason");

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO leaves(email, from_date, to_date, reason) VALUES(?,?,?,?)"
            );

            ps.setString(1, email);
            ps.setString(2, from);
            ps.setString(3, to);
            ps.setString(4, reason);

            ps.executeUpdate();

            response.sendRedirect("myLeaves.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
