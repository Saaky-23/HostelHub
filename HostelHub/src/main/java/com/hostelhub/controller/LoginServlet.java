package com.hostelhub.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet; 
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse; 
import javax.servlet.http.HttpSession; 
import com.hostelhub.util.DBConnection;

public class LoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

protected void doGet(HttpServletRequest request, 
		HttpServletResponse response) 
				throws ServletException, IOException { 
	processRequest(request, response);
	}

protected void doPost(HttpServletRequest request, HttpServletResponse response)
		throws ServletException, IOException { processRequest(request, response); }

protected void processRequest(HttpServletRequest request, HttpServletResponse response)
		throws ServletException, IOException { String email = request.getParameter("email"); 
		String pass = request.getParameter("password");
		try { Connection con = DBConnection.getConnection(); 
		String sql = "SELECT role FROM users WHERE email=? AND password=?"; 
		PreparedStatement ps = con.prepareStatement(sql); 
		ps.setString(1, email); 
		ps.setString(2, pass);
		ResultSet rs = ps.executeQuery();
		if (rs.next()) { String role = rs.getString("role").trim().toLowerCase(); 
		HttpSession session = request.getSession(); session.setAttribute("user", email); 
		session.setAttribute("role", role); 
		response.sendRedirect(role + "Dashboard.jsp");
		} else { response.sendRedirect("login.jsp?error=invalid");
	} 
		} catch (Exception e) { e.printStackTrace(); 
		response.sendRedirect("login.jsp?error=server");
		}
	}
}