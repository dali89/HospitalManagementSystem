package com.example.admin;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.example.DBConnection;

public class Doctor extends HttpServlet {
	protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        res.setContentType("text/html;charset=UTF-8");
        PrintWriter out = res.getWriter();

        try {
            // 🔹 GET DATA
            String userIdStr = req.getParameter("userId");
            String specialization = req.getParameter("specialization");
            String experienceStr = req.getParameter("experience");
            String availability = req.getParameter("availability");
            String feeStr = req.getParameter("fee");

            // 🔥 VALIDATION
            if (userIdStr == null || userIdStr.isEmpty()) {
                out.println("❌ User ID missing!");
                return;
            }

            Connection con = DBConnection.getConnection();

            String sql = "INSERT INTO doctor (user_id, specialization, experience, availability, consultation_fee) VALUES (?, ?, ?, ?, ?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, Integer.parseInt(userIdStr));
            ps.setString(2, specialization);
            ps.setInt(3, Integer.parseInt(experienceStr));
            ps.setString(4, availability);
            ps.setDouble(5, Double.parseDouble(feeStr));

            int result = ps.executeUpdate();

            if (result > 0) {
                out.println("<script>alert('Doctor Added Successfully'); window.location='/hospital/admin/doctor.html';</script>");
            } else {
                out.println("<script>alert('Failed to Add Doctor');</script>");
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
            out.println("❌ Error: " + e.getMessage());
        }
    }
}