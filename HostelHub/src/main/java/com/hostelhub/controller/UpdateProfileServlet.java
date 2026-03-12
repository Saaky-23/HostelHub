package com.hostelhub.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.hostelhub.util.DBConnection;

@WebServlet("/updateProfile")
public class UpdateProfileServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String phone = request.getParameter("phone");
        String roomNo = request.getParameter("room_no");

        HttpSession session = request.getSession(false);
        String email = (String) session.getAttribute("user");

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "UPDATE users SET name=?, phone=?, room_no=? WHERE email=?"
            );

            ps.setString(1, name);
            ps.setString(2, phone);
            ps.setString(3, roomNo);
            ps.setString(4, email);

            ps.executeUpdate();

            ps.close();
            con.close();

            response.sendRedirect("profile.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
