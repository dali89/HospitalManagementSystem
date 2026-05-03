package com.example.user;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.sql.*;

import com.example.DBConnection;

/**
 * Servlet implementation class AddReportServlet
 */
@WebServlet("/addReport")
@MultipartConfig
public class AddReportServlet extends HttpServlet {
	 protected void doPost(HttpServletRequest req, HttpServletResponse res)
	            throws ServletException, IOException {

	        try {

	            HttpSession session = req.getSession();

	            // 🔥 Doctor ID (created_by)
	            Integer doctorId = (Integer) session.getAttribute("userId");

	            if (doctorId == null) {
	                res.getWriter().println("❌ Please login first!");
	                return;
	            }

	            String patientName = (String) session.getAttribute("userName");
	            String reportType = req.getParameter("reportType");
	            String status = req.getParameter("status");

	            Part filePart = req.getPart("file");
	            String fileName = filePart.getSubmittedFileName();

	            // 📁 Save path
	            String uploadPath = getServletContext().getRealPath("") + "reports";
	            File uploadDir = new File(uploadPath);
	            if (!uploadDir.exists()) uploadDir.mkdir();

	            String filePath = uploadPath + File.separator + fileName;
	            filePart.write(filePath);

	            // 🔥 DB path (relative)
	            String dbFilePath = "reports/" + fileName;

	            Connection con = DBConnection.getConnection();

	            // 🔹 patient_id निकालो name से (temporary)
	            PreparedStatement ps1 = con.prepareStatement(
	                "SELECT user_id FROM users WHERE first_name=?"
	            );
	            ps1.setString(1, patientName);

	            ResultSet rs = ps1.executeQuery();

	            int patientId = 0;

	            if (rs.next()) {
	                patientId = rs.getInt("user_id");
	            } else {
	                res.getWriter().println("❌ Patient not found!");
	                return;
	            }

	            // 🔹 Insert into reports
	            PreparedStatement ps2 = con.prepareStatement(
	                "INSERT INTO report(patient_id, report_type, file_path, created_by, created_at, status) VALUES (?, ?, ?, ?, NOW(), ?)"
	            );

	            ps2.setInt(1, patientId);
	            ps2.setString(2, reportType);
	            ps2.setString(3, dbFilePath);
	            ps2.setInt(4, doctorId);
	            ps2.setString(5, status);

	            int i = ps2.executeUpdate();

	            res.setContentType("text/html");
	            PrintWriter out = res.getWriter();

	            if (i > 0) {
	                out.println("<script>");
	                out.println("alert('✅ Report Uploaded Successfully!');");
	                out.println("window.location='user/records.html';");
	                out.println("</script>");
	            } else {
	                out.println("<script>");
	                out.println("alert('❌ Upload Failed');");
	                out.println("window.location='user/addreport.html';");
	                out.println("</script>");
	            }

	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	    }
	}