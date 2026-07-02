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

public class ward extends HttpServlet {
	 protected void doPost(HttpServletRequest req, HttpServletResponse res)
	            throws ServletException, IOException {

	        PrintWriter out = res.getWriter();

	        try {
	            String name = req.getParameter("name");
	            String type = req.getParameter("type");
	            String capacityStr = req.getParameter("capacity");
	            String status = req.getParameter("status");
	            String doctor = req.getParameter("assigned_doctor");
	            String nurse = req.getParameter("assigned_nurse");

	            Connection con = DBConnection.getConnection();

	            String sql = "INSERT INTO ward (name, type, capacity, status, assigned_doctor, assigned_nurse) VALUES (?, ?, ?, ?, ?, ?)";

	            PreparedStatement ps = con.prepareStatement(sql);

	            ps.setString(1, name);
	            ps.setString(2, type);
	            ps.setInt(3, Integer.parseInt(capacityStr));
	            ps.setString(4, status);
	            ps.setString(5, doctor);
	            ps.setString(6, nurse);

	            int result = ps.executeUpdate();

	            if (result > 0) {
	                out.println("<script>alert('Ward Added Successfully'); window.location='/hospital/admin/ward.html';</script>");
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