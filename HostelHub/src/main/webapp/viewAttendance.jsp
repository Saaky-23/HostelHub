<%@ page import="java.sql.*" %>
<%@ page import="com.hostelhub.util.DBConnection" %>

<h2>Attendance Report</h2>

<table border="1" cellpadding="10">

<tr>
<th>Email</th>
<th>Type</th>
<th>Date</th>
<th>Status</th>
</tr>

<%
Connection con = DBConnection.getConnection();

PreparedStatement ps = con.prepareStatement(
    "SELECT * FROM attendance ORDER BY date DESC"
);

ResultSet rs = ps.executeQuery();

while(rs.next()){
%>

<tr>
<td><%= rs.getString("email") %></td>
<td><%= rs.getString("type") %></td>
<td><%= rs.getDate("date") %></td>
<td><%= rs.getString("status") %></td>
</tr>

<%
}

rs.close();
ps.close();
con.close();
%>

</table>

<br>
<a href="wardenDashboard.jsp">Back</a>
