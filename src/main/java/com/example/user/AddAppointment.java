	package com.example.user;

	import java.io.IOException;
	import java.io.PrintWriter;
	import java.sql.Connection;
	import java.sql.PreparedStatement;

	import javax.servlet.ServletException;
	import javax.servlet.annotation.WebServlet;
	import javax.servlet.http.HttpServlet;
	import javax.servlet.http.HttpServletRequest;
	import javax.servlet.http.HttpServletResponse;
	import javax.servlet.http.*;

	import com.example.DBConnection;
@WebServlet("/addappointment")
public class AddAppointment extends HttpServlet {


	    protected void doPost(HttpServletRequest req, HttpServletResponse res)
	            throws ServletException, IOException {


	        res.setContentType("text/html;charset=UTF-8");
	        PrintWriter out = res.getWriter();

	        HttpSession session = req.getSession();

	        try {
	            // 🔹 GET DATA FROM FORM
	            String date = req.getParameter("date");
	            String time = req.getParameter("time");
	            String status = req.getParameter("status");
	            String problem = req.getParameter("problem");
	            String staffIdStr = req.getParameter("staffId"); // HTML me same hona chahiye

	            Integer patientId = (Integer) session.getAttribute("userId");

	            // 🔥 NULL CHECK (VERY IMPORTANT)
	            if (date == null || time == null || date.isEmpty() || time.isEmpty()) {
	                out.println("❌ Date or Time missing!");
	                return;
	            }

	            if (staffIdStr == null || staffIdStr.isEmpty()) {
	                out.println("❌ Staff ID missing!");
	                return;
	            }

	            // 🔥 COMBINE DATE + TIME → MySQL FORMAT
	            String datetime = date + " " + time + ":00";

	            

	            Connection con = DBConnection.getConnection();

	            String sql = "INSERT INTO appointment (patient_id, staff_id, appointment_datetime, status, problem) VALUES (?, ?, ?, ?, ?)";

	            PreparedStatement ps = con.prepareStatement(sql);
	            ps.setInt(1, patientId);
	            ps.setInt(2, Integer.parseInt(staffIdStr));
	            ps.setString(3, datetime);
	            ps.setString(4, status);
	            ps.setString(5, problem);

	            int result = ps.executeUpdate();

	            if (result > 0) {
	                out.println("<script>alert('Appointment Added Successfully'); window.location='/hospital/user/appointments.html';</script>");
	            } else {
	                out.println("<script>alert('Failed to Add Appointment');</script>");
	            }

	            con.close();

	        } catch (Exception e) {
	            e.printStackTrace();
	            out.println("❌ Error: " + e.getMessage());
	        }
	    }
	}