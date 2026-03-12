package com.hostelhub.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.time.LocalDate;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.hostelhub.util.DBConnection;

@WebServlet("/fees")
public class FeesServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String amount = request.getParameter("amount");
        String status = request.getParameter("status");

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO payments(email, amount, status, payment_date) VALUES(?,?,?,?)"
            );

            ps.setString(1, email);
            ps.setDouble(2, Double.parseDouble(amount));
            ps.setString(3, status);
            ps.setDate(4, java.sql.Date.valueOf(LocalDate.now()));

            ps.executeUpdate();

            ps.close();
            con.close();

            response.sendRedirect("studentFees.jsp?=success=1");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
