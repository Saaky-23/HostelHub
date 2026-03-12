<%@ page import="java.sql.*" %>
<%@ page import="com.hostelhub.util.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
    <title>Attendance Report</title>

    <!-- Chart.js -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

    <style>
        body{
            font-family: Arial;
            margin: 30px;
        }
        table{
            border-collapse: collapse;
        }
        th,td{
            padding:8px 12px;
        }
    </style>
</head>
<body>

<h2>Attendance Report</h2>

<table border="1">
<tr>
    <th>Email</th>
    <th>Present</th>
    <th>Absent</th>
    <th>Percentage</th>
</tr>

<%
Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

int totalPresent = 0;
int totalAbsent = 0;

try {

    con = DBConnection.getConnection();

    String sql =
        "SELECT email, " +
        "SUM(CASE WHEN status='Present' THEN 1 ELSE 0 END) AS present, " +
        "SUM(CASE WHEN status='Absent' THEN 1 ELSE 0 END) AS absent " +
        "FROM attendance GROUP BY email";

    ps = con.prepareStatement(sql);

    rs = ps.executeQuery();

    while(rs.next()){

        int p = rs.getInt("present");
        int a = rs.getInt("absent");

        totalPresent += p;
        totalAbsent += a;

        int total = p + a;
        int percent = (total == 0) ? 0 : (p * 100 / total);
%>

<tr>
    <td><%= rs.getString("email") %></td>
    <td><%= p %></td>
    <td><%= a %></td>
    <td><%= percent %>%</td>
</tr>

<%
    }

} catch(Exception e){
    e.printStackTrace();
}
finally{
    if(rs!=null) rs.close();
    if(ps!=null) ps.close();
    if(con!=null) con.close();
}
%>

</table>

<br><br>

<!-- ===== Chart ===== -->
<h3>Overall Attendance Chart</h3>

<canvas id="attendanceChart" width="500" height="250"></canvas>

<script>
const ctx = document.getElementById('attendanceChart');

new Chart(ctx, {
    type: 'bar',
    data: {
        labels: ['Present', 'Absent'],
        datasets: [{
            label: 'Total Attendance',
            data: [<%= totalPresent %>, <%= totalAbsent %>]
        }]
    }
});
</script>

<br><br>

<a href="downloadAttendanceCSV">Download CSV</a>
<br><br>
<a href="adminDashboard.jsp">Back</a>

</body>
</html>
