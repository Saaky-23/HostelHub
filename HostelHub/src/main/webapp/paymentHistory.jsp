<%@ page import="java.sql.*" %>
<%@ page import="com.hostelhub.util.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
    <title>Payment History</title>
</head>
<body>

<h2>My Payments</h2>

<table border="1" cellpadding="8">
<tr>
    <th>ID</th>
    <th>Amount</th>
    <th>Date</th>
    <th>Status</th>
</tr>

<%
String email = (String) session.getAttribute("user");

Connection con = DBConnection.getConnection();

PreparedStatement ps = con.prepareStatement(
    "SELECT * FROM payments WHERE email=?"
);

ps.setString(1, email);

ResultSet rs = ps.executeQuery();

while(rs.next()){
%>

<tr>
    <td><%=rs.getInt("id")%></td>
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
<a href="payFees.jsp">Pay Again</a>
<br><br>
<a href="studentDashboard.jsp">Back</a>

</body>
</html>
