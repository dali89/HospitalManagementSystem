package com.example.user;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;



import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import java.sql.*;

import com.example.DBConnection;
@WebServlet("/updateProfile")
public class UpdateProfileServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        try {

            res.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
            res.setHeader("Pragma", "no-cache");
            res.setDateHeader("Expires", 0);

            HttpSession session = req.getSession();
            Integer userId = (Integer) session.getAttribute("userId");

            if (userId == null) {
                res.sendRedirect("login.html");
                return;
            }

            String name = req.getParameter("name");
            String email = req.getParameter("email");
            String phone = req.getParameter("phone");

            String firstName = "";
            String lastName = "";

            if (name != null && name.contains(" ")) {
                String[] parts = name.split(" ", 2);
                firstName = parts[0];
                lastName = parts[1];
            } else {
                firstName = name;
            }

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "UPDATE patient SET first_name=?, last_name=?, email=?, mobile_number=? WHERE user_id=?"
            );

            ps.setString(1, firstName);
            ps.setString(2, lastName);
            ps.setString(3, email);
            ps.setString(4, phone);
            ps.setInt(5, userId);

            int rows = ps.executeUpdate();

            if (rows > 0) {
                session.setAttribute("userName", firstName);

                // 🔥 IMPORTANT FIX
                res.sendRedirect(req.getContextPath() + "/user/editprofile.jsp");
            } else {
                res.getWriter().println("❌ Update Failed!");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}

	

//	    protected void doPost(HttpServletRequest req, HttpServletResponse res)
//	            throws ServletException, IOException {
//
//	        try {

//	           
//	            HttpSession session = req.getSession();
//	            Integer userId = (Integer) session.getAttribute("userId");
//
//	            if (userId == null) {
//	                res.getWriter().println("❌ Please login first!");
//	                return;
//	            }
//
//	          
//	            String name = req.getParameter("name");
//	            String email = req.getParameter("email");
//	            String phone = req.getParameter("phone");
//)
//	            String firstName = "";
//	            String lastName = "";
//
//	            if (name != null && name.contains(" ")) {
//	                String[] parts = name.split(" ");
//	                firstName = parts[0];
//	                lastName = parts[1];
//	            } else {
//	                firstName = name;
//	            }
//
//	          
//	            Connection con = DBConnection.getConnection();
//
//	            
//	            PreparedStatement ps = con.prepareStatement(
//	                "UPDATE users SET first_name=?, last_name=?, email=?, mobile_number=? WHERE user_id=?"
//	            );
//
//	            ps.setString(1, firstName);
//	            ps.setString(2, lastName);
//	            ps.setString(3, email);
//	            ps.setString(4, phone);
//	            ps.setInt(5, userId);

//	            int rows = ps.executeUpdate();
//
//	            if (rows > 0) {
//	                
//	                session.setAttribute("userName", firstName);
//
//	                
//	                res.setContentType("text/html");
//	                res.getWriter().println(
//	                    "<script>" +
//	                    "alert('✅ Profile Updated Successfully');" +
//	                    "window.location='profile.html';" +
//	                    "</script>"
//	                );
//	            } else {
//	                res.getWriter().println("❌ Update Failed!");
//	            }
//
//	        } catch (Exception e) {
//	            e.printStackTrace();
//	        }
//	    }
//	}