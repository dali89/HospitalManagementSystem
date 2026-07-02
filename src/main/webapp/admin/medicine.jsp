<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.example.DBConnection" %>

<%
try {
    Connection con = DBConnection.getConnection();

    String sql = "SELECT * FROM medicine";
    PreparedStatement ps = con.prepareStatement(sql);
    ResultSet rs = ps.executeQuery();

    while(rs.next()){
%>

<tr>
    <td>M<%= rs.getInt("medicine_id") %></td>

    <td><%= rs.getString("name") %></td>

    <td><%= rs.getString("brand") %></td>

    <td><%= rs.getInt("quantity") %></td>

    <td>₹ <%= rs.getDouble("unit_price") %></td>

    <td><%= rs.getDate("expiry_date") %></td>

    <td><%= rs.getTimestamp("created_at") %></td>

    <td>
        <span class="badge 
        <%= rs.getInt("quantity") < 100 ? "cancelled" : "confirmed" %>">
            <%= rs.getInt("quantity") < 100 ? "Low Stock" : "In Stock" %>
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