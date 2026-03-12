<%@ page import="java.sql.*" %>
<%@ page import="com.hostelhub.util.DBConnection" %>

<h2>All Payments</h2>

<table border="1" cellpadding="8">
<tr>
    <th>Email</th>
    <th>Amount</th>
    <th>Date</th>
    <th>Status</th>
</tr>

<%
Connection con = DBConnection.getConnection();

PreparedStatement ps = con.prepareStatement("SELECT * FROM payments");

ResultSet rs = ps.executeQuery();

while(rs.next()){
%>

<tr>
    <td><%=rs.getString("email")%></td>
    <td><%=rs.getDouble("amount")%></td>
    <td><%=rs.getTimestamp("payment_date")%></td>
    <td><%=rs.getString("status")%></td>
</tr>

<%
}
con.close();
%>

</table>

<br>
<a href="adminDashboard.jsp">Back</a>
