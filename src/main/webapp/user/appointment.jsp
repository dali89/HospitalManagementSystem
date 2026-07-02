<%@ page import="java.sql.*" %>
<%@ page import="com.example.DBConnection" %>

<%
String searchId = request.getParameter("searchId");

try {

    Connection con = DBConnection.getConnection();

    String sql =
    "SELECT a.appointment_id, " +
    "p.first_name, p.last_name, " +
    "s.fullname AS doctor_name, " +
    "s.department, " +
    "a.appointment_datetime, " +
    "a.status " +
    "FROM appointment a " +
    "LEFT JOIN patient p ON a.patient_id = p.patient_id " +
    "LEFT JOIN staff s ON a.staff_id = s.staff_id ";

    PreparedStatement ps;

    if(searchId != null && !searchId.trim().isEmpty()){
        sql += " WHERE a.appointment_id = ?";
        ps = con.prepareStatement(sql);
        ps.setInt(1, Integer.parseInt(searchId));
    } else {
        ps = con.prepareStatement(sql);
    }

    ResultSet rs = ps.executeQuery();

    while(rs.next()){

        Timestamp ts = rs.getTimestamp("appointment_datetime");

        String date = "-";
        String time = "-";

        if(ts != null){
            date = ts.toLocalDateTime().toLocalDate().toString();
            time = ts.toLocalDateTime().toLocalTime().toString();
        }
%>

<tr>
    <td><%= rs.getInt("appointment_id") %></td>

    <td>
        <%= (rs.getString("first_name") != null ? rs.getString("first_name") : "") %>
        <%= (rs.getString("last_name") != null ? rs.getString("last_name") : "") %>
    </td>

    <td>
        <%= (rs.getString("doctor_name") != null ? rs.getString("doctor_name") : "-") %>
    </td>

    <td>
        <%= (rs.getString("department") != null ? rs.getString("department") : "-") %>
    </td>

    <td><%= date %></td>

    <td><%= time %></td>

    <td>
        <span class="
        <%= rs.getString("status").equalsIgnoreCase("Confirmed") ? "confirmed" :
            rs.getString("status").equalsIgnoreCase("Cancelled") ? "cancelled" : "pending" %>">
        <%= rs.getString("status") %>
        </span>
    </td>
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