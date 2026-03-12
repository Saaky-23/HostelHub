package com.hostelhub.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.hostelhub.util.DBConnection;

@WebServlet("/feedback")
public class FeedbackServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        String email = (String) session.getAttribute("user");
        String message = request.getParameter("message");

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO feedback(email,message) VALUES(?,?)"
            );

            ps.setString(1, email);
            ps.setString(2, message);

            ps.executeUpdate();

            con.close();

            response.sendRedirect("viewMessMenu.jsp");

        } catch(Exception e){
            e.printStackTrace();
        }
    }
}
