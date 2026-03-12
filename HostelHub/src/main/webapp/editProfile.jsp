<%@ page import="java.sql.*" %>
<%@ page import="com.hostelhub.util.DBConnection" %>

<%
String email = (String) session.getAttribute("user");

Connection con = DBConnection.getConnection();
PreparedStatement ps = con.prepareStatement("SELECT * FROM users WHERE email=?");
ps.setString(1, email);
ResultSet rs = ps.executeQuery();
rs.next();
%>

<h2>Edit Profile</h2>

<form action="updateProfile" method="post">

Name:
<input type="text" name="name" value="<%= rs.getString("name") %>"><br><br>

Phone:
<input type="text" name="phone" value="<%= rs.getString("phone") %>"><br><br>

Room:
<input type="text" name="room_no" value="<%= rs.getString("room_no") %>"><br><br>

<button type="submit">Update</button>

</form>
