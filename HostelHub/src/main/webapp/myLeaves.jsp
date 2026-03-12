<% if(session.getAttribute("msg") != null) { %>
    <div class="alert alert-success mt-3 mx-auto" style="max-width: 500px;">
        <%= session.getAttribute("msg") %>
        <% session.removeAttribute("msg"); %>
    </div>
<% } %>

<%@ page import="java.sql.*" %>
<%@ page import="com.hostelhub.util.DBConnection" %>

<h2>My Leaves</h2>

<table border="1">
<tr>
<th>Reason</th>
<th>From</th>
<th>To</th>
<th>Status</th>
</tr>

<%
String email = (String) session.getAttribute("user");

Connection con = DBConnection.getConnection();
PreparedStatement ps = con.prepareStatement(
"SELECT * FROM leaves WHERE email=?"
);

ps.setString(1, email);

ResultSet rs = ps.executeQuery();

while(rs.next()){
%>

<tr>
<td><%= rs.getString("reason") %></td>
<td><%= rs.getString("from_date") %></td>
<td><%= rs.getString("to_date") %></td>
<td><%= rs.getString("status") %></td>
</tr>

<%
}
%>

</table>

<br>
<a href="index.jsp">Back</a>
