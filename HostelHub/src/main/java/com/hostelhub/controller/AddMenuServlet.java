package com.hostelhub.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.hostelhub.util.DBConnection;

@WebServlet("/add-menu")
public class AddMenuServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO mess_menu(day,breakfast,lunch,dinner) VALUES(?,?,?,?)"
            );

            ps.setString(1, request.getParameter("day"));
            ps.setString(2, request.getParameter("breakfast"));
            ps.setString(3, request.getParameter("lunch"));
            ps.setString(4, request.getParameter("dinner"));

            ps.executeUpdate();

            con.close();

            response.sendRedirect("addMenu.jsp");

        } catch(Exception e){
            e.printStackTrace();
        }
    }
}
