package com.hostelhub.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.hostelhub.util.DBConnection;

@WebServlet("/UpdateMenuServlet")
public class UpdateMenuServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Days array to loop through parameters easily
        String[] days = {"Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"};

        try (Connection con = DBConnection.getConnection()) {
            // Using "INSERT INTO ... ON DUPLICATE KEY UPDATE" or simple DELETE/INSERT
            // For simplicity and to match your DESC:
            String query = "INSERT INTO mess_menu (day, breakfast, lunch, dinner) VALUES (?, ?, ?, ?) " +
                           "ON DUPLICATE KEY UPDATE breakfast=?, lunch=?, dinner=?";
            
            // Note: For this to work best, 'day' should be a UNIQUE key. 
            // If not unique, we use a DELETE and INSERT approach:
            
            for (String day : days) {
                String b = request.getParameter(day.toLowerCase() + "_brk");
                String l = request.getParameter(day.toLowerCase() + "_lun");
                String d = request.getParameter(day.toLowerCase() + "_din");

                if (b != null && l != null && d != null) {
                    // First, clear old entry for this day
                    PreparedStatement del = con.prepareStatement("DELETE FROM mess_menu WHERE day = ?");
                    del.setString(1, day);
                    del.executeUpdate();

                    // Insert new entry
                    PreparedStatement ins = con.prepareStatement(
                        "INSERT INTO mess_menu (day, breakfast, lunch, dinner) VALUES (?, ?, ?, ?)");
                    ins.setString(1, day);
                    ins.setString(2, b);
                    ins.setString(3, l);
                    ins.setString(4, d);
                    ins.executeUpdate();
                }
            }
            response.sendRedirect("uploadMenu.jsp?status=success");
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("uploadMenu.jsp?status=error");
        }
    }
}