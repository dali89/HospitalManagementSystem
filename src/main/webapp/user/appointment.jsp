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
  <th>Staff</th>
  <th>Date & Time</th>
  <th>Status</th>
  <th>Problem</th>
</tr>
</thead>
<tbody>

<%
String searchId = request.getParameter("searchId");

try {
Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/hospital_management",
"root",
"Root"
);

String sql =
"SELECT a.appointment_id, " +
"p.first_name AS patient_name, " +
"s.fullname AS staff_name, " +
"a.appointment_datetime, " +
"a.status, " +
"a.problem " +
"FROM appointment a " +
"LEFT JOIN patient p ON a.patient_id = p.patient_id " +
"LEFT JOIN staff s ON a.staff_id = s.staff_id ";

if(searchId != null && !searchId.trim().isEmpty()){
    sql += " WHERE a.appointment_id = ?";
}

PreparedStatement ps = con.prepareStatement(sql);

if(searchId != null && !searchId.trim().isEmpty()){
    ps.setInt(1, Integer.parseInt(searchId));
}

ResultSet rs = ps.executeQuery();

while(rs.next()){
%>

<tr>
  <td><%= rs.getInt("appointment_id") %></td>
  <td><%= rs.getString("patient_name") %></td>
  <td><%= rs.getString("staff_name") %></td>
  <td><%= rs.getTimestamp("appointment_datetime") %></td>
  <td><%= rs.getString("status") %></td>
  <td><%= rs.getString("problem") %></td>
</tr>

<%
}

rs.close();
ps.close();
con.close();

} catch(Exception e){
    out.println("Error: " + e.getMessage());
}
%>

</tbody>
</table>

</body>
</html>