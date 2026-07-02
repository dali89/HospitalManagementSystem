<%@ page import="java.sql.*" %>
<%@ page import="com.example.DBConnection" %>

<%
try {
    Connection con = DBConnection.getConnection();

    String sql =
    "SELECT i.invoice_id, i.total_amount, i.status, i.created_at, " +
    "CONCAT(p.first_name,' ',p.last_name) AS patient_name " +
    "FROM invoice i " +
    "LEFT JOIN patient p ON i.patient_id = p.patient_id";

    PreparedStatement ps = con.prepareStatement(sql);
    ResultSet rs = ps.executeQuery();

    while(rs.next()){
%>

<tr>
    <td>INV<%= rs.getInt("invoice_id") %></td>

    <td>
        <%= rs.getString("patient_name") == null ? "Unknown" : rs.getString("patient_name") %>
    </td>

    <td>₹<%= rs.getDouble("total_amount") %></td>

    <td>
        <span class="badge 
        <%= rs.getString("status").equalsIgnoreCase("Paid") ? "confirmed" :
            rs.getString("status").equalsIgnoreCase("Pending") ? "pending" : "cancelled" %>">
            <%= rs.getString("status") %>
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
    out.print("Error: " + e.getMessage());
}
%>