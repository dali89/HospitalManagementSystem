<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.example.DBConnection" %>
<%

String searchId = request.getParameter("searchId");

try {

	Connection con = DBConnection.getConnection();

PreparedStatement ps;

if(searchId != null && !searchId.trim().isEmpty()){

ps = con.prepareStatement("SELECT * FROM patient WHERE patient_id=?");
ps.setInt(1, Integer.parseInt(searchId));

}else{

ps = con.prepareStatement("SELECT * FROM patient");

}

ResultSet rs = ps.executeQuery();

while(rs.next()){

%>

<tr>
<td><%= rs.getInt("patient_id") %></td>
<td><%= rs.getString("first_name") %></td>
<td><%= rs.getString("last_name") %></td>
<td><%= rs.getString("nic") %></td>
<td><%= rs.getString("email") %></td>
<td><%= rs.getString("mobile_number") %></td>
<td><%= rs.getDate("date_of_birth") %></td>
<td><%= rs.getString("gender") %></td>
<td><%= rs.getString("address") %></td>

<td>
<button onclick="alert('Edit ID: <%= rs.getInt("patient_id") %>')">
Edit
</button>
</td>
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