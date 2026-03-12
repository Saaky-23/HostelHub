<%@ page import="java.sql.*" %>
<%@ page import="com.hostelhub.util.DBConnection" %>

<h2>All Complaints</h2>

<table border="1">
<tr>
    <th>ID</th>
    <th>Email</th>
    <th>Message</th>
    <th>Status</th>
    <th>Action</th>
</tr>

<%
Connection con = DBConnection.getConnection();
Statement st = con.createStatement();
ResultSet rs = st.executeQuery("SELECT * FROM complaints");

while(rs.next()){
%>

<tr>
<td><%=rs.getInt("id")%></td>
<td><%=rs.getString("email")%></td>
<td><%=rs.getString("message")%></td>
<td><%=rs.getString("status")%></td>
<td>
    <a href="update-complaint?id=<%=rs.getInt("id")%>">Resolve</a>
</td>
</tr>

<% } %>
</table>
