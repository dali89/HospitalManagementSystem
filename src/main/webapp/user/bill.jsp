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

/* status styling */
.paid { color: green; font-weight: bold; }
.pending { color: orange; font-weight: bold; }
</style>
</head>
<body>

<table>
<thead>
<tr>
  <th>Bill ID</th>
  <th>Patient</th>
  <th>Appointment</th>
  <th>Amount</th>
  <th>Status</th>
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
    "SELECT b.bill_id, " +
    "u.first_name AS patient_name, " +
    "b.appointment_id, " +
    "b.total_amount, " +
    "b.payment_status, " +
    "b.created_at " +
    "FROM bill b " +
    "LEFT JOIN users u ON b.patient_id = u.user_id";

    if(searchId != null && !searchId.trim().isEmpty()){
        sql += " WHERE b.bill_id = ?";
    }



    PreparedStatement ps = con.prepareStatement(sql);

    if(searchId != null && !searchId.trim().isEmpty()){
        ps.setInt(1, Integer.parseInt(searchId));
    }

    ResultSet rs = ps.executeQuery();

    while(rs.next()){
%>

<tr>
  <td>B<%= rs.getInt("bill_id") %></td>
  <td><%= rs.getString("patient_name") %></td>
  <td><%= rs.getInt("appointment_id") %></td>
  <td>₹ <%= rs.getDouble("total_amount") %></td>

  <td>
    <span class="<%= rs.getString("payment_status").equals("Paid") ? "paid" : "pending" %>">
      <%= rs.getString("payment_status") %>
    </span>
  </td>

  <td><%= rs.getTimestamp("created_at") %></td>
</tr>

<%
    }

    rs.close();
    ps.close();
    con.close();

} catch(Exception e){
    out.println("<tr><td colspan='6'>Error: " + e.getMessage() + "</td></tr>");
}
%>

</tbody>
</table>

</body>
</html>