<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.example.DBConnection" %>

<%
try {
    Connection con = DBConnection.getConnection();

    String sql = "SELECT * FROM department";
    PreparedStatement ps = con.prepareStatement(sql);
    ResultSet rs = ps.executeQuery();

    while(rs.next()){
%>

<tr>
    <td>D<%= rs.getInt("dept_id") %></td>

    <td><%= rs.getString("dept_name") %></td>

    <td>Doctor <%= rs.getInt("head_doctor_id") %></td>

    <td><%= rs.getInt("total_doctors") %></td>

    <td><%= rs.getInt("total_rooms") %></td>

    <td>
        <span class="badge 
        <%= rs.getString("status").equalsIgnoreCase("Active") ? "confirmed" :
            rs.getString("status").equalsIgnoreCase("On Leave") ? "pending" : "cancelled" %>">
            <%= rs.getString("status") %>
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