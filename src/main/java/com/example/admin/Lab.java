package com.example.admin;
import com.example.DBConnection;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


public class Lab extends HttpServlet {
	protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        PrintWriter out = res.getWriter();

        try {
            String patientId = req.getParameter("patient_id");
            String orderedBy = req.getParameter("ordered_by");
            String testType = req.getParameter("test_type");
            String result = req.getParameter("result");
            String status = req.getParameter("status");

            Connection con = DBConnection.getConnection();

            String sql = "INSERT INTO lab_test (patient_id, ordered_by, test_type, result, status) VALUES (?, ?, ?, ?, ?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, Integer.parseInt(patientId));
            ps.setInt(2, Integer.parseInt(orderedBy));
            ps.setString(3, testType);
            ps.setString(4, result);
            ps.setString(5, status);

            int r = ps.executeUpdate();

            if (r > 0) {
                out.println("<script>alert('Lab Test Added'); window.location='/hospital/admin//lab.html';</script>");
            } else {
                out.println("Insert Failed");
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
            out.println("Error: " + e.getMessage());
        }
    }
}