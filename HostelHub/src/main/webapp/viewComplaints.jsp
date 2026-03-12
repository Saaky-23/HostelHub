<%@ page import="java.sql.*" %>
<%@ page import="com.hostelhub.util.DBConnection" %>

<h2>My Complaints</h2>

<table border="1">
<tr>
    <th>ID</th>
    <th>Message</th>
    <th>Status</th>
</tr>

<%
Connection con = DBConnection.getConnection();
PreparedStatement ps = con.prepareStatement(
    "SELECT * FROM complaints WHERE email=?"
);

ps.setString(1, (String)session.getAttribute("user"));
ResultSet rs = ps.executeQuery();

while(rs.next()){
%>
<tr>
    <td><%= rs.getInt("id") %></td>
    <td><%= rs.getString("message") %></td>
    <td><%= rs.getString("status") %></td>
</tr>
<% } %>

</table>
