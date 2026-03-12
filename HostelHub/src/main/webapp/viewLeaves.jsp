<%@ page import="java.sql.*" %>
<%@ page import="com.hostelhub.util.DBConnection" %>

<%
String user = (String) session.getAttribute("user");

Connection con = DBConnection.getConnection();

PreparedStatement ps = con.prepareStatement(
    "SELECT * FROM leaves WHERE email=?"
);

ps.setString(1, user);

ResultSet rs = ps.executeQuery();
%>

<h2>My Leave Requests</h2>

<table border="1">
<tr>
<th>From</th>
<th>To</th>
<th>Reason</th>
<th>Status</th>
</tr>

<%
while(rs.next()){
%>
<tr>
<td><%= rs.getString("from_date") %></td>
<td><%= rs.getString("to_date") %></td>
<td><%= rs.getString("reason") %></td>
<td><%= rs.getString("status") %></td>
</tr>
<%
}
%>

</table>

<br>
<a href="applyLeave.jsp">Apply New Leave</a>
<br>
<a href="index.jsp">Back</a>

