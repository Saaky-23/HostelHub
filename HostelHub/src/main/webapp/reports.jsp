<%@ page import="java.sql.*" %>
<%@ page import="com.hostelhub.util.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
    <title>Reports Dashboard | HostelHub</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        /* This prevents the "Big Circle" issue */
        .chart-container {
            position: relative;
            margin: auto;
            height: 250px;
            width: 100%;
            max-width: 300px; /* Limits the size of Pie/Doughnut charts */
        }
        .card { border-radius: 15px; border: none; }
    </style>
</head>
<body class="bg-light">

<%
    // Database Logic (Keep your existing logic)
    Connection con = DBConnection.getConnection();
    
    // Attendance
    PreparedStatement att = con.prepareStatement("SELECT status, COUNT(*) c FROM attendance GROUP BY status");
    ResultSet attRs = att.executeQuery();
    int present = 0, absent = 0;
    while(attRs.next()){
        if("Present".equals(attRs.getString("status"))) present = attRs.getInt("c");
        else absent = attRs.getInt("c");
    }

    // Leaves
    PreparedStatement leave = con.prepareStatement("SELECT status, COUNT(*) c FROM leaves GROUP BY status");
    ResultSet leaveRs = leave.executeQuery();
    int approved = 0, pending = 0;
    while(leaveRs.next()){
        if("Approved".equals(leaveRs.getString("status"))) approved = leaveRs.getInt("c");
        else pending = leaveRs.getInt("c");
    }

    // Complaints
    PreparedStatement comp = con.prepareStatement("SELECT status, COUNT(*) c FROM complaints GROUP BY status");
    ResultSet compRs = comp.executeQuery();
    int resolved = 0, open = 0;
    while(compRs.next()){
        if("Resolved".equals(compRs.getString("status"))) resolved = compRs.getInt("c");
        else open = compRs.getInt("c");
    }
    con.close();
%>

<div class="container py-5">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2 class="fw-bold text-dark"><i class="bi bi-graph-up-arrow me-2"></i>Analytics Dashboard</h2>
        <div>
            <a href="downloadAttendanceCSV" class="btn btn-success btn-sm me-2"><i class="bi bi-download"></i> CSV Report</a>
            <a href="adminDashboard.jsp" class="btn btn-secondary btn-sm">Back</a>
        </div>
    </div>

    <div class="row g-4">
        <div class="col-md-4">
            <div class="card shadow-sm h-100">
                <div class="card-body text-center">
                    <h5 class="card-title fw-bold">Attendance</h5>
                    <div class="chart-container">
                        <canvas id="attendanceChart"></canvas>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card shadow-sm h-100">
                <div class="card-body text-center">
                    <h5 class="card-title fw-bold">Leaves</h5>
                    <div class="chart-container" style="max-width: 100%;"> <canvas id="leaveChart"></canvas>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card shadow-sm h-100">
                <div class="card-body text-center">
                    <h5 class="card-title fw-bold">Complaints</h5>
                    <div class="chart-container">
                        <canvas id="complaintChart"></canvas>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    // Common options to keep charts looking professional
    const chartOptions = {
        responsive: true,
        maintainAspectRatio: false,
        plugins: {
            legend: { position: 'bottom' }
        }
    };

    /* Attendance (Pie) */
    new Chart(document.getElementById("attendanceChart"), {
        type: "pie",
        data: {
            labels: ["Present", "Absent"],
            datasets: [{
                data: [<%=present%>, <%=absent%>],
                backgroundColor: ["#0d6efd", "#dc3545"]
            }]
        },
        options: chartOptions
    });

    /* Leaves (Bar) */
    new Chart(document.getElementById("leaveChart"), {
        type: "bar",
        data: {
            labels: ["Approved", "Pending"],
            datasets: [{
                label: 'Count',
                data: [<%=approved%>, <%=pending%>],
                backgroundColor: ["#198754", "#ffc107"]
            }]
        },
        options: chartOptions
    });

    /* Complaints (Doughnut) */
    new Chart(document.getElementById("complaintChart"), {
        type: "doughnut",
        data: {
            labels: ["Resolved", "Open"],
            datasets: [{
                data: [<%=resolved%>, <%=open%>],
                backgroundColor: ["#0dcaf0", "#6c757d"]
            }]
        },
        options: chartOptions
    });
</script>

</body>
</html>