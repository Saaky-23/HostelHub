package com.hostelhub.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.hostelhub.util.DBConnection;

@WebServlet("/addRoom")
public class AddRoomServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String room = request.getParameter("room");
        int cap = Integer.parseInt(request.getParameter("cap"));

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO rooms(room_no, capacity) VALUES(?,?)"
            );

            ps.setString(1, room);
            ps.setInt(2, cap);

            ps.executeUpdate();

            response.sendRedirect("manageRooms.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
