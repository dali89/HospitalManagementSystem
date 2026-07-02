<%@ page import="java.sql.*" %>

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
    "SELECT b.bill_id, " +
    "u.first_name AS patient_name, " +
    "b.appointment_id, " +
    "b.total_amount, " +
    "b.payment_status, " +
    "b.created_at " +
    "FROM bill b " +
    "LEFT JOIN users u ON b.patient_id = u.user_id";

    PreparedStatement ps;

    if(searchId != null && !searchId.trim().isEmpty()){
        sql += " WHERE b.bill_id = ?";
        ps = con.prepareStatement(sql);
        ps.setInt(1, Integer.parseInt(searchId));
    } else {
        ps = con.prepareStatement(sql);
    }

    ResultSet rs = ps.executeQuery();

    while(rs.next()){
%>

<tr>

<td style="text-align:center;">B<%= rs.getInt("bill_id") %></td>

<td style="text-align:center;">
    <%= rs.getString("patient_name") %>
</td>

<td style="text-align:center;">
    <%= rs.getInt("appointment_id") %>
</td>

<td style="text-align:center;">
    ₹ <%= rs.getDouble("total_amount") %>
</td>

<td style="text-align:center;">
    <span class="<%= 
        (rs.getString("payment_status") != null && rs.getString("payment_status").equalsIgnoreCase("Paid"))
        ? "paid" : "pending" %>">
        <%= rs.getString("payment_status") %>
    </span>
</td>

<td style="text-align:center;">
    <%= rs.getTimestamp("created_at") %>
</td>

</tr>

<%
    }

    rs.close();
    ps.close();
    con.close();

} catch(Exception e){
%>
<tr>
  <td colspan="6" style="text-align:center;color:red;">
    Error: <%= e.getMessage() %>
  </td>
</tr>
<%
}
%>