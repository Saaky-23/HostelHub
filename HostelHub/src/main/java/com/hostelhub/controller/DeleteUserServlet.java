package com.hostelhub.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.hostelhub.util.DBConnection;

@WebServlet("/DeleteUserServlet")
public class DeleteUserServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String email = request.getParameter("email");
        
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement("DELETE FROM users WHERE email = ?")) {
            
            ps.setString(1, email);
            int result = ps.executeUpdate();
            
            if(result > 0) {
                // Redirect back to the user list with a success message
                response.sendRedirect("manageUsers.jsp?msg=User Deleted");
            } else {
                response.sendRedirect("manageUsers.jsp?error=Delete Failed");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("manageUsers.jsp?error=exception");
        }
    }
}