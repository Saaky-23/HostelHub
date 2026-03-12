<%@ page import="java.sql.*" %>
<%@ page import="com.hostelhub.util.DBConnection" %>

<h2>Notice Board</h2>

<table border="1" cellpadding="10">

<tr>
<th>Title</th>
<th>Message</th>
<th>Date</th>
</tr>

<%
Connection con = DBConnection.getConnection();

PreparedStatement ps = con.prepareStatement(
    "SELECT * FROM notices ORDER BY created_at DESC"
);

ResultSet rs = ps.executeQuery();

while(rs.next()){
%>

<tr>
<td><%= rs.getString("title") %></td>
<td><%= rs.getString("message") %></td>
<td><%= rs.getTimestamp("created_at") %></td>
</tr>

<%
}

rs.close();
ps.close();
con.close();
%>

</table>

<br>
<a href="studentDashboard.jsp">Back</a>
