<%@ page import="java.sql.*" %>
<%@ page import="com.example.DBConnection" %>

<%
try {
    Connection con = DBConnection.getConnection();

    String sql = "SELECT * FROM doctor";
    PreparedStatement ps = con.prepareStatement(sql);
    ResultSet rs = ps.executeQuery();

    while(rs.next()){
%>

<tr>
    <td>D<%= rs.getInt("doctor_id") %></td>

    <td>Doctor <%= rs.getInt("user_id") %></td>

    <td><%= rs.getString("specialization") %></td>

    <td>--</td>

    <td><%= rs.getInt("experience") %> Years</td>

    <td>
        <span class="badge 
        <%= rs.getString("availability").equalsIgnoreCase("Available") ? "confirmed" :
            rs.getString("availability").equalsIgnoreCase("Busy") ? "cancelled" : "pending" %>">
            <%= rs.getString("availability") %>
        </span>
    </td>

    <td>
        <button class="table-btn">View</button>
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