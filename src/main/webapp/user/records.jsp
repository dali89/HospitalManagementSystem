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
            <th>Report ID</th>
            <th>Patient</th>
            <th>Type</th>
            <th>Date</th>
            <th>Created By</th>
            <th>Status</th>
            <th>Download</th>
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
"SELECT r.report_id, " +
"u.first_name AS patient_name, " +
"r.report_type, " +
"r.created_at, " +
"s.fullname AS doctor_name, " +
"r.status, " +
"r.file_path " +
"FROM report r " +
"LEFT JOIN users u ON r.patient_id = u.user_id " + 
"LEFT JOIN staff s ON r.created_by = s.staff_id";

if(searchId != null && !searchId.trim().isEmpty()){
    sql += " WHERE r.report_id = ?";
}



PreparedStatement ps = con.prepareStatement(sql);

if(searchId != null && !searchId.trim().isEmpty()){
    ps.setInt(1, Integer.parseInt(searchId));
}

ResultSet rs = ps.executeQuery();

while(rs.next()){
%>

<tr>
  <td><%= rs.getInt("report_id") %></td>
  <td><%= rs.getString("patient_name") %></td>
  <td><%= rs.getString("report_type") %></td>
  <td><%= rs.getTimestamp("created_at") %></td>
  <td><%= rs.getString("doctor_name") %></td>

  <td>
    <span class="<%= (rs.getString("status") == null ? "processing" : "ready") %>">
      <%= (rs.getString("status") == null ? "Processing" : rs.getString("status")) %>
    </span>
  </td>

  <td>
    <a href="<%= rs.getString("file_path") %>" target="_blank">
      Download
    </a>
  </td>
</tr>

<%
    }

    rs.close();
    ps.close();
    con.close();

} catch(Exception e){
    out.println("<tr><td colspan='7'>Error: " + e.getMessage() + "</td></tr>");
}
%>

</tbody>
</table>

</body>
</html>










