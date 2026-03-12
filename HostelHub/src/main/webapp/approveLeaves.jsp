<%@ page import="java.sql.*" %>
<%@ page import="com.hostelhub.util.DBConnection" %>

<h2>All Leave Requests</h2>

<table border="1">
<tr>
<th>Email</th>
<th>Reason</th>
<th>Status</th>
<th>Action</th>
</tr>

<%
Connection con = DBConnection.getConnection();
Statement st = con.createStatement();
ResultSet rs = st.executeQuery("SELECT * FROM leaves");

while(rs.next()){
%>

<tr>
<td><%= rs.getString("email") %></td>
<td><%= rs.getString("reason") %></td>
<td><%= rs.getString("status") %></td>

<td>
<a href="approve?id=<%=rs.getInt("id")%>">Approve</a> |
<a href="reject?id=<%=rs.getInt("id")%>">Reject</a>
</td>
</tr>

<%
}
%>

</table>
