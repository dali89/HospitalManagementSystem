 
 
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.example.DBConnection" %>
<% 
String searchId = request.getParameter("searchId");

try {
	 Connection con = DBConnection.getConnection();
 
 String sql =
    "SELECT a.*, " +
    "p.first_name AS p_fname, p.last_name AS p_lname, " +
    "s.fullname AS staff_name " +
    "FROM appointment a " +
    "LEFT JOIN patient p ON a.patient_id = p.patient_id " +
    "LEFT JOIN staff s ON a.staff_id = s.staff_id ";

    PreparedStatement ps;

    if(searchId != null && !searchId.trim().isEmpty()){
        sql += " WHERE a.appointment_id = ?";
        ps = con.prepareStatement(sql);
        ps.setInt(1, Integer.parseInt(searchId));
    } else {
        ps = con.prepareStatement(sql);
    }

    ResultSet rs = ps.executeQuery();

    while(rs.next()){
%>

<tr>
<td><%= rs.getInt("appointment_id") %></td>

<td>
<%= rs.getString("p_fname") != null ? rs.getString("p_fname") : "-" %>
<%= rs.getString("p_lname") != null ? rs.getString("p_lname") : "" %>
</td>

<td><%= rs.getString("staff_name") != null ? rs.getString("staff_name") : "-" %></td>

<td><%= rs.getTimestamp("appointment_datetime") %></td>

<td><%= rs.getString("status") %></td>

<td>
<button onclick="alert('Edit ID: <%= rs.getInt("appointment_id") %>')">
Edit
</button>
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
