package com.hostelhub.controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.hostelhub.util.DBConnection;

@WebServlet("/downloadAttendanceCSV")
public class DownloadAttendanceCSV extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        response.setContentType("text/csv");
        response.setHeader("Content-Disposition", "attachment; filename=attendance.csv");

        PrintWriter out = response.getWriter();

        out.println("Email,Date,Status,Type");

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement("SELECT * FROM attendance");
            ResultSet rs = ps.executeQuery();

            while(rs.next()){
                out.println(
                    rs.getString("email") + "," +
                    rs.getDate("date") + "," +
                    rs.getString("status") + "," +
                    rs.getString("type")
                );
            }

            con.close();

        } catch(Exception e){
            e.printStackTrace();
        }

        out.close();
    }
}
