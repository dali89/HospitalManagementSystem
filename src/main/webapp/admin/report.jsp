
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.example.DBConnection" %>
<% 
String searchId = request.getParameter("searchId");

try {
	 Connection con = DBConnection.getConnection();

	    

	    String sql =
	    "SELECT r.report_id, " +
	    "CONCAT(p.first_name, ' ', p.last_name) AS patient_name, " +
	    "r.report_type, r.file_path, r.created_at, r.status " +
	    "FROM report r " +
	    "LEFT JOIN patient p ON r.patient_id = p.patient_id";

	    PreparedStatement ps;

	    // 🔍 SEARCH BY REPORT ID
	    if(searchId != null && !searchId.trim().isEmpty()){
	        sql += " WHERE r.report_id = ?";
	        ps = con.prepareStatement(sql);
	        ps.setInt(1, Integer.parseInt(searchId));
	    } else {
	        ps = con.prepareStatement(sql);
	    }

	    ResultSet rs = ps.executeQuery();

	    while(rs.next()){
	%>

	<tr>
	    <td><%= rs.getInt("report_id") %></td>
	    <td><%= rs.getString("patient_name") %></td>
	    <td><%= rs.getString("report_type") %></td>

	    <td>
	        <a href="<%= rs.getString("file_path") %>" target="_blank">
	            View File
	        </a>
	    </td>

	    <td><%= rs.getTimestamp("created_at") %></td>

	    <td>
	        <span class="badge">
	            <%= rs.getString("status") == null ? "Pending" : rs.getString("status") %>
	        </span>
	    </td>
	</tr>

	<%
	    }

	    rs.close();
	    ps.close();
	    con.close();

	} catch(Exception e){
	    out.print("Error: " + e.getMessage());
	}
	%>