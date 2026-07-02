package com.example;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 * Servlet implementation class SigninServlet
 */
@WebServlet("/signin")
public class SigninServlet extends HttpServlet {


	    protected void doPost(HttpServletRequest request, HttpServletResponse response)
	            throws ServletException, IOException {

	        String email = request.getParameter("email");
	        String password = request.getParameter("password");

	        try {
	           
	        	 Connection con = DBConnection.getConnection();

	             PreparedStatement ps = con.prepareStatement(
	                     "SELECT * FROM users WHERE email=? AND password=?");

	             ps.setString(1, email);
	             ps.setString(2, password);

	             ResultSet rs = ps.executeQuery();

	            if (rs.next()) {

	                // 🔥 Session start
	                HttpSession session = request.getSession();

	                session.setAttribute("userId", rs.getInt("user_id"));
	                session.setAttribute("userName", rs.getString("first_name"));
	                session.setAttribute("role", rs.getString("role"));

	                String role = rs.getString("role");

	                // 🔀 Role based redirect
	                if ("Admin".equalsIgnoreCase(role)) {
	                    response.sendRedirect("admin/dashboardadmin.html");

	                } else if ("Doctor".equalsIgnoreCase(role)) {
	                    response.sendRedirect("doctor/dashboarddoctor.html");

	                } else if ("Patient".equalsIgnoreCase(role)) {
	                    response.sendRedirect("user/user1.html");

	                } else {
	                    response.sendRedirect("index.jsp");
	                }

	            } else {
	                response.getWriter().println("Invalid Login!");
	            }

	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	    }
	}