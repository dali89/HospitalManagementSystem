<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.example.DBConnection" %>
<% 
String searchId = request.getParameter("searchId");

try {
    Connection con = DBConnection.getConnection();

    String sql =
    "SELECT pr.prescription_id, " +
    "CONCAT(p.first_name, ' ', p.last_name) AS patient_name, " +
    "s.fullname AS staff_name, " +
    "pr.prescribed_on, pr.notes " +
    "FROM prescription pr " +
    "LEFT JOIN patient p ON pr.patient_id = p.patient_id " +
    "LEFT JOIN staff s ON pr.staff_id = s.staff_id";

    PreparedStatement ps;

    // 🔍 SEARCH BY ID
    if(searchId != null && !searchId.trim().isEmpty()){
        sql += " WHERE pr.prescription_id = ?";
        ps = con.prepareStatement(sql);
        ps.setInt(1, Integer.parseInt(searchId));
    } else {
        ps = con.prepareStatement(sql);
    }

    ResultSet rs = ps.executeQuery();

    while(rs.next()){
%>

<tr>
    <td><%= rs.getInt("prescription_id") %></td>
    <td><%= rs.getString("patient_name") %></td>
    <td><%= rs.getString("staff_name") %></td>
    <td><%= rs.getTimestamp("prescribed_on") %></td>
    <td><%= rs.getString("notes") %></td>
</tr>

<%
    }

    rs.close();
    ps.close();
    con.close();

}catch(Exception e){
    out.print("Error: " + e.getMessage());
}
%>