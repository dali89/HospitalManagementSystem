<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<html>
<head>
<style>
table {
  width: 100%;
  border-collapse: collapse;
}

thead {
  background: #000;
  color: #fff;
}

th, td {
  padding: 10px;
  text-align: center;
  border-bottom: 1px solid #eee;
}

th {
  color: #13c5dd;
}
</style>
</head>
<body>

<table>
<thead>
<tr>
  <th>ID</th>
  <th>Patient</th>
  <th>Doctor</th>
  <th>Notes</th>
  <th>Date</th>
</tr>
</thead>

<tbody>

<%
try {
	
	String searchId = request.getParameter("searchId");
	
    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/hospital_management",
        "root",
        "Root"
    );

    String sql =
    "SELECT p.prescription_id, " +
    "u.first_name AS patient_name, " +
    "s.fullname AS doctor_name, " +
    "p.notes, " +
    "p.prescribed_on " +
    "FROM prescription p " +
    "LEFT JOIN users u ON p.patient_id = u.user_id " +
    "LEFT JOIN staff s ON p.staff_id = s.staff_id";

   
    if(searchId != null && !searchId.trim().isEmpty()){
        sql += " WHERE p.prescription_id = ?";
    }



    PreparedStatement ps = con.prepareStatement(sql);

    if(searchId != null && !searchId.trim().isEmpty()){
        ps.setInt(1, Integer.parseInt(searchId));
    }

    ResultSet rs = ps.executeQuery();

    while(rs.next()){
%>

<tr>
  <td><%= rs.getInt("prescription_id") %></td>
  <td><%= rs.getString("patient_name") %></td>
  <td><%= rs.getString("doctor_name") %></td>
  <td><%= rs.getString("notes") %></td>
  <td><%= rs.getTimestamp("prescribed_on") %></td>
</tr>

<%
    }

    rs.close();
    ps.close();
    con.close();

} catch(Exception e){
    out.println("<tr><td colspan='5'>Error: " + e.getMessage() + "</td></tr>");
}
%>

</tbody>
</table>

</body>
</html>