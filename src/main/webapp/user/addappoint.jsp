<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
    
    <%@ page import="java.sql.*" %>
<%@ page import="com.example.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
    <title>Book Appointment</title>
</head>
<body>

<h2>Book Appointment</h2>

<!-- 🔹 Message show -->
<%
String msg = request.getParameter("msg");
if(msg != null){
%>
    <p style="color:green;"><%= msg %></p>
<%
}
%>

<!-- 🔹 Form -->
<form action="addAppointment" method="post">

    <!-- Patient Dropdown -->
    Patient:
    <select name="patientId" required>
        <option value="">--Select Patient--</option>

        <%
        try {
            Connection con = DBConnection.getConnection();
            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery("SELECT id, name FROM users");

            while(rs.next()){
        %>
            <option value="<%= rs.getInt("id") %>">
                <%= rs.getString("name") %>
            </option>
        <%
            }
        } catch(Exception e){
            e.printStackTrace();
        }
        %>
    </select>

    <br><br>

    <!-- Staff ID -->
    Staff ID:
    <input type="number" name="staffId" required>

    <br><br>

    <!-- Date Time -->
    Date & Time:
    <input type="datetime-local" name="datetime" required>

    <br><br>

    <!-- Status -->
    Status:
    <select name="status">
        <option value="Scheduled">Scheduled</option>
        <option value="Completed">Completed</option>
        <option value="Cancelled">Cancelled</option>
    </select>

    <br><br>

    <button type="submit">Book Appointment</button>

</form>

</body>
</html>
    
