package com.hostelhub.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.hostelhub.util.DBConnection;

@WebServlet({"/approve", "/reject"})
public class AdminLeaveActionServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("id");

        // decide status based on URL
        String status;
        if (request.getServletPath().equals("/approve")) {
            status = "Approved";
        } else {
            status = "Rejected";
        }

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "UPDATE leaves SET status=? WHERE id=?"
            );

            ps.setString(1, status);
            ps.setInt(2, Integer.parseInt(id));

            ps.executeUpdate();

            ps.close();
            con.close();

            response.sendRedirect("approveLeaves.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
