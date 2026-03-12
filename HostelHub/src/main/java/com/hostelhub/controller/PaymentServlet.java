package com.hostelhub.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.hostelhub.util.DBConnection;

@WebServlet("/pay-fee")
public class PaymentServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        String email = (String) session.getAttribute("user");
        double amount = Double.parseDouble(request.getParameter("amount"));

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO payments(email, amount, status) VALUES(?,?,?)"
            );

            ps.setString(1, email);
            ps.setDouble(2, amount);
            ps.setString(3, "Paid");

            ps.executeUpdate();

            ps.close();
            con.close();

            response.sendRedirect("paymentHistory.jsp");

        } catch(Exception e){
            e.printStackTrace();
        }
    }
}
