<%@ page session="true" %>
<%
    String user = (String) session.getAttribute("user");
    String role = (String) session.getAttribute("role");
    if(user == null || !"admin".equals(role)) { 
        response.sendRedirect("login.jsp"); 
        return; 
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard | HostelHub</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <style>
        .sidebar { background: #2c3e50; min-height: 100vh; color: white; position: sticky; top: 0; }
        .sidebar a { color: #bdc3c7; text-decoration: none; padding: 12px 20px; display: block; border-bottom: 1px solid #34495e; transition: 0.2s; }
        .sidebar a:hover { background: #34495e; color: white; padding-left: 25px; }
        .sidebar a.active { background: #3498db; color: white; border-bottom: none; }
        .stat-card { border: none; border-radius: 15px; transition: 0.3s; height: 100%; }
        .stat-card:hover { transform: translateY(-5px); box-shadow: 0 10px 20px rgba(0,0,0,0.1); }
        .navbar { z-index: 1030; }
    </style>
</head>
<body class="bg-light">

<nav class="navbar navbar-expand-lg navbar-dark bg-dark px-4 shadow">
    <a class="navbar-brand fw-bold" href="#"><i class="bi bi-shield-lock-fill me-2"></i>HostelHub Admin</a>
    <div class="ms-auto text-white small">
        <i class="bi bi-person-circle me-1"></i> Welcome, <span class="text-info fw-bold"><%= user %></span> 
        <a href="logout" class="btn btn-sm btn-danger ms-3 shadow-sm">Logout</a>
    </div>
</nav>

<div class="container-fluid">
    <div class="row">
        <div class="col-md-2 p-0 sidebar shadow">
            <div class="p-3 text-uppercase small fw-bold text-muted border-bottom" style="letter-spacing: 1px;">Admin Command</div>
            <a href="adminDashboard.jsp" class="active"><i class="bi bi-speedometer2 me-2"></i> Overview</a>
            <a href="manageUsers.jsp"><i class="bi bi-people-fill me-2"></i> Manage Users</a>
            <a href="assignRooms.jsp"><i class="bi bi-door-open-fill me-2"></i> Assign Rooms</a>
            <a href="feeStructure.jsp"><i class="bi bi-currency-exchange me-2"></i> Fee Structure</a>
            <a href="uploadMenu.jsp"><i class="bi bi-journal-text me-2"></i> Weekly Mess Menu</a>
            <a href="reports.jsp"><i class="bi bi-graph-up-arrow me-2"></i> System Analytics</a>
        </div>

        <div class="col-md-10 p-5">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h2 class="fw-bold text-dark">Administrative Control</h2>
                <span class="badge bg-primary px-3 py-2">System Online</span>
            </div>

            <div class="row g-4">
                
                <div class="col-md-4">
                    <div class="card stat-card shadow-sm p-4 text-center">
                        <i class="bi bi-person-gear text-primary display-5"></i>
                        <h5 class="mt-3 fw-bold">User Management</h5>
                        <p class="text-muted small">Manage Students and Wardens records</p>
                        <a href="manageUsers.jsp" class="btn btn-outline-primary btn-sm mt-auto">Open Directory</a>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="card stat-card shadow-sm p-4 text-center">
                        <i class="bi bi-key text-success display-5"></i>
                        <h5 class="mt-3 fw-bold">Room Allocation</h5>
                        <p class="text-muted small">Assign rooms and manage capacity</p>
                        <a href="assignRooms.jsp" class="btn btn-outline-success btn-sm mt-auto">Manage Slots</a>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="card stat-card shadow-sm p-4 text-center">
                        <i class="bi bi-calendar-event text-warning display-5"></i>
                        <h5 class="mt-3 fw-bold">Mess Menu</h5>
                        <p class="text-muted small">Update weekly food schedule</p>
                        <a href="uploadMenu.jsp" class="btn btn-outline-warning btn-sm mt-auto">Update Menu</a>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="card stat-card shadow-sm p-4 text-center">
                        <i class="bi bi-cash-stack text-info display-5"></i>
                        <h5 class="mt-3 fw-bold">Fee Structure</h5>
                        <p class="text-muted small">Define hostel and mess fees</p>
                        <a href="feeStructure.jsp" class="btn btn-outline-info btn-sm mt-auto">Set Pricing</a>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="card stat-card shadow-sm p-4 text-center">
                        <i class="bi bi-pie-chart text-danger display-5"></i>
                        <h5 class="mt-3 fw-bold">Reports</h5>
                        <p class="text-muted small">View attendance and leave stats</p>
                        <a href="reports.jsp" class="btn btn-outline-danger btn-sm mt-auto">View Analytics</a>
                    </div>
                </div>

            </div>
        </div>
    </div>
</div>

</body>
</html>