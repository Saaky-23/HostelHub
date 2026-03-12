package com.hostelhub.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.hostelhub.util.DBConnection;

@WebServlet("/test-db")
public class TestDBServlet extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
	        throws ServletException, IOException {

	    response.setContentType("text/html");

	    try (var con = DBConnection.getConnection()) {

	        if (con != null) {
	            response.getWriter().println("<h1 style='color:green'>Database Connected Successfully</h1>");
	        } else {
	            response.getWriter().println("<h1 style='color:red'>Database Connection Failed</h1>");
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	}

}

