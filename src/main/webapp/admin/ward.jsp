
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.example.DBConnection" %>
<% 
String searchId = request.getParameter("searchId");

try {
	 Connection con = DBConnection.getConnection();

	    

	 String sql =
			    "SELECT ward_id, name, type, capacity, status, assigned_doctor, assigned_nurse " +
			    "FROM ward";

			    PreparedStatement ps;

			    // 🔍 SEARCH BY WARD ID
			    if(searchId != null && !searchId.trim().isEmpty()){
			        sql += " WHERE ward_id = ?";
			        ps = con.prepareStatement(sql);
			        ps.setInt(1, Integer.parseInt(searchId));
			    } else {
			        ps = con.prepareStatement(sql);
			    }

			    ResultSet rs = ps.executeQuery();

			    while(rs.next()){
			%>

			<tr>
			    <td><%= rs.getInt("ward_id") %></td>
			    <td><%= rs.getString("name") %></td>
			    <td><%= rs.getString("type") %></td>
			    <td><%= rs.getInt("capacity") %></td>

			    <td>
			        <span class="badge">
			            <%= rs.getString("status") %>
			        </span>
			    </td>

			    <td><%= rs.getString("assigned_doctor") %></td>
			    <td><%= rs.getString("assigned_nurse") %></td>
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