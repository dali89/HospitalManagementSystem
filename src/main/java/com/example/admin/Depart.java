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




public class Depart extends HttpServlet {
	protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        PrintWriter out = res.getWriter();

        try {
            String name = req.getParameter("dept_name");
            String headId = req.getParameter("head_doctor_id");
            String doctors = req.getParameter("total_doctors");
            String rooms = req.getParameter("total_rooms");
            String status = req.getParameter("status");

            Connection con = DBConnection.getConnection();

            String sql = "INSERT INTO department (dept_name, head_doctor_id, total_doctors, total_rooms, status) VALUES (?, ?, ?, ?, ?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, name);
            ps.setInt(2, Integer.parseInt(headId));
            ps.setInt(3, doctors == null || doctors.isEmpty() ? 0 : Integer.parseInt(doctors));
            ps.setInt(4, rooms == null || rooms.isEmpty() ? 0 : Integer.parseInt(rooms));
            ps.setString(5, status);

            int result = ps.executeUpdate();

            if (result > 0) {
                out.println("<script>alert('Department Added'); window.location='/hospital/admin/departments.html';</script>");
            } else {
                out.println("Insert Failed");
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}