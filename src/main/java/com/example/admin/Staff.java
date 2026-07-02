package com.example.admin;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.example.DBConnection;


public class Staff extends HttpServlet {
	

	
	    protected void doPost(HttpServletRequest req, HttpServletResponse res)
	            throws ServletException, IOException {

	        res.setContentType("text/html;charset=UTF-8");
	        PrintWriter out = res.getWriter();

	        try {
	            // 🔹 GET DATA FROM FORM
	            String fullname = req.getParameter("fullname");
	            String department = req.getParameter("department");
	            String position = req.getParameter("position");
	            String userIdStr = req.getParameter("userId");

	            // 🔥 VALIDATION
	            if (fullname == null || fullname.isEmpty()) {
	                out.println("❌ Name missing!");
	                return;
	            }

	            if (userIdStr == null || userIdStr.isEmpty()) {
	                out.println("❌ User ID missing!");
	                return;
	            }

	            // 🔹 DB CONNECTION
	            Connection con = DBConnection.getConnection();

	            String sql = "INSERT INTO staff (user_id, fullname, department, position) VALUES (?, ?, ?, ?)";

	            PreparedStatement ps = con.prepareStatement(sql);

	            ps.setInt(1, Integer.parseInt(userIdStr));
	            ps.setString(2, fullname);
	            ps.setString(3, department);
	            ps.setString(4, position);

	            int result = ps.executeUpdate();

	            if (result > 0) {
	                out.println("<script>alert('Staff Added Successfully'); window.location='/hospital/admin/staff.html';</script>");
	            } else {
	                out.println("<script>alert('Failed to Add Staff');</script>");
	            }

	            con.close();

	        } catch (Exception e) {
	            e.printStackTrace();
	            out.println("❌ Error: " + e.getMessage());
	        }
	    }
	}