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
    "SELECT p.prescription_id, " +
    "u.first_name AS patient_name, " +
    "s.fullname AS doctor_name, " +
    "p.notes, " +
    "p.prescribed_on " +
    "FROM prescription p " +
    "LEFT JOIN users u ON p.patient_id = u.user_id " +
    "LEFT JOIN staff s ON p.staff_id = s.staff_id";

    PreparedStatement ps;

    if(searchId != null && !searchId.trim().isEmpty()){
        sql += " WHERE p.prescription_id = ?";
        ps = con.prepareStatement(sql);
        ps.setInt(1, Integer.parseInt(searchId));
    } else {
        ps = con.prepareStatement(sql);
    }

    ResultSet rs = ps.executeQuery();

    while(rs.next()){
%>

<tr>

<td style="text-align:center;">
    <%= rs.getInt("prescription_id") %>
</td>

<td style="text-align:center;">
    <%= (rs.getString("patient_name") != null ? rs.getString("patient_name") : "-") %>
</td>

<td style="text-align:center;">
    <%= (rs.getString("doctor_name") != null ? rs.getString("doctor_name") : "-") %>
</td>

<td style="text-align:center;">
    <%= (rs.getString("notes") != null ? rs.getString("notes") : "-") %>
</td>

<td style="text-align:center;">
    <%= (rs.getTimestamp("prescribed_on") != null ? rs.getTimestamp("prescribed_on") : "-") %>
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
  <td colspan="5">Error: <%= e.getMessage() %></td>
</tr>
<%
}
%>