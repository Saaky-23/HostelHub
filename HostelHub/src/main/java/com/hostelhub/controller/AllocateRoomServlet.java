package com.hostelhub.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.hostelhub.util.DBConnection;

@WebServlet("/allocateRoom")
public class AllocateRoomServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String room = request.getParameter("room");

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO allocations(email, room_no) VALUES(?,?)"
            );

            ps.setString(1, email);
            ps.setString(2, room);

            ps.executeUpdate();

            response.sendRedirect("manageRooms.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
