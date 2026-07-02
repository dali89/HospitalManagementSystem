<%@ page import="java.sql.*" %>
<%@ page import="com.example.DBConnection" %>

<%
String searchId = request.getParameter("searchId");

try {
    Connection con = DBConnection.getConnection();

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
    "LEFT JOIN staff s ON r.created_by = s.staff_id ";

    PreparedStatement ps;

    if(searchId != null && !searchId.trim().isEmpty()){
        sql += " WHERE r.report_id = ?";
        ps = con.prepareStatement(sql);
        ps.setInt(1, Integer.parseInt(searchId));
    } else {
        ps = con.prepareStatement(sql);
    }

    ResultSet rs = ps.executeQuery();

    while(rs.next()){
%>

<tr>

<td style="text-align:center;"><%= rs.getInt("report_id") %></td>

<td style="text-align:center;">
    <%= rs.getString("patient_name") %>
</td>

<td style="text-align:center;">
    <%= rs.getString("report_type") %>
</td>

<td style="text-align:center;">
    <%= rs.getTimestamp("created_at") %>
</td>

<td style="text-align:center;">
    <%= rs.getString("doctor_name") %>
</td>

<td style="text-align:center;">
    <span class="<%= (rs.getString("status") != null && rs.getString("status").equalsIgnoreCase("Completed")) ? "confirmed" : "pending" %>">
        <%= (rs.getString("status") != null ? rs.getString("status") : "Processing") %>
    </span>
</td>

<td style="text-align:center;">
    <a href="<%= rs.getString("file_path") %>" target="_blank">Download</a>
</td>

</tr>

<%
    }

    rs.close();
    ps.close();
    con.close();

} catch(Exception e){
    out.print("<tr><td colspan='7'>Error: " + e.getMessage() + "</td></tr>");
}
%>