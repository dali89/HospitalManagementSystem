<%@ page import="java.sql.*" %>
<%@ page import="com.example.DBConnection" %>

<%
String searchId = request.getParameter("searchId");

try {
    Connection con = DBConnection.getConnection();

    String sql = "SELECT * FROM staff";
    PreparedStatement ps;

    // 🔍 SEARCH BY STAFF ID
    if(searchId != null && !searchId.trim().isEmpty()){
        sql += " WHERE staff_id = ?";
        ps = con.prepareStatement(sql);
        ps.setInt(1, Integer.parseInt(searchId));
    } else {
        ps = con.prepareStatement(sql);
    }

    ResultSet rs = ps.executeQuery();

    while(rs.next()){
%>

<tr>
    <td><%= rs.getInt("staff_id") %></td>
    <td><%= rs.getInt("user_id") %></td>
    <td><%= rs.getString("fullname") %></td>
    <td><%= rs.getString("department") %></td>
    <td><%= rs.getString("position") %></td>
    <td><%= rs.getTimestamp("created_at") %></td>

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