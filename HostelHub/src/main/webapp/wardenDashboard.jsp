<%@ page session="true" %>
<%
    String user = (String) session.getAttribute("user");
    String role = (String) session.getAttribute("role");
    if(user == null || !"warden".equals(role)) { 
        response.sendRedirect("login.jsp"); 
        return; 
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Warden Control | HostelHub</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <style>
        .sidebar { background: #1a252f; min-height: 100vh; color: white; position: fixed; width: 240px; }
        .sidebar a { color: #95a5a6; text-decoration: none; padding: 15px 25px; display: block; transition: 0.3s; }
        .sidebar a:hover, .sidebar a.active { background: #2c3e50; color: #3498db; border-left: 4px solid #3498db; }
        .main-content { margin-left: 240px; padding: 40px; }
        .status-card { border: none; border-radius: 12px; transition: 0.3s; }
        .status-card:hover { transform: translateY(-5px); box-shadow: 0 10px 20px rgba(0,0,0,0.08); }
    </style>
</head>
<body class="bg-light">

<div class="sidebar shadow">
    <div class="p-4 mb-3 border-bottom border-secondary">
        <h5 class="fw-bold mb-0 text-white"><i class="bi bi-shield-shaded me-2"></i>Warden Hub</h5>
    </div>
    <a href="wardenDashboard.jsp" class="active"><i class="bi bi-grid-1x2 me-2"></i> Overview</a>
    <a href="markAttendance.jsp"><i class="bi bi-check2-square me-2"></i> Attendance</a>
    <a href="wardenLeaves.jsp"><i class="bi bi-envelope-paper me-2"></i> Leave Requests</a>
    <a href="wardenComplaints.jsp"><i class="bi bi-exclamation-octagon me-2"></i> Complaints</a>
    <a href="wardenNotices.jsp"><i class="bi bi-megaphone me-2"></i> Post Notice</a>
    <a href="foodCommunity.jsp"><i class="bi bi-chat-heart me-2"></i> Mess Feedback</a>
    <div class="mt-5 p-3">
        <a href="logout" class="btn btn-danger btn-sm w-100 text-white">Logout</a>
    </div>
</div>

<div class="main-content">
    <div class="d-flex justify-content-between align-items-center mb-5">
        <div>
            <h2 class="fw-bold">Warden Operations</h2>
            <p class="text-muted">Welcome back, <%= user %></p>
        </div>
        <div class="text-end">
            <span class="badge bg-success p-2 px-3 rounded-pill">System Active</span>
        </div>
    </div>

    <div class="row g-4">
        <div class="col-md-6 col-lg-4">
            <div class="card status-card h-100 p-4 shadow-sm border-start border-primary border-4">
                <div class="d-flex justify-content-between">
                    <div>
                        <h6 class="text-uppercase text-muted small fw-bold">Attendance</h6>
                        <h4 class="fw-bold">Live Monitoring</h4>
                    </div>
                    <i class="bi bi-person-check text-primary display-6"></i>
                </div>
                <p class="small text-muted mt-3">Verify daily presence for Hostel & Mess.</p>
                <a href="markAttendance.jsp" class="btn btn-sm btn-primary mt-auto">Mark Attendance</a>
            </div>
        </div>

        <div class="col-md-6 col-lg-4">
            <div class="card status-card h-100 p-4 shadow-sm border-start border-warning border-4">
                <div class="d-flex justify-content-between">
                    <div>
                        <h6 class="text-uppercase text-muted small fw-bold">Leave Requests</h6>
                        <h4 class="fw-bold">Action Needed</h4>
                    </div>
                    <i class="bi bi-card-checklist text-warning display-6"></i>
                </div>
                <p class="small text-muted mt-3">Review and approve/reject student out-passes.</p>
                <a href="wardenLeaves.jsp" class="btn btn-sm btn-warning mt-auto text-white">Review Requests</a>
            </div>
        </div>

        <div class="col-md-6 col-lg-4">
            <div class="card status-card h-100 p-4 shadow-sm border-start border-danger border-4">
                <div class="d-flex justify-content-between">
                    <div>
                        <h6 class="text-uppercase text-muted small fw-bold">Complaints</h6>
                        <h4 class="fw-bold">Fixing Issues</h4>
                    </div>
                    <i class="bi bi-tools text-danger display-6"></i>
                </div>
                <p class="small text-muted mt-3">Resolve maintenance or disciplinary issues.</p>
                <a href="wardenComplaints.jsp" class="btn btn-sm btn-danger mt-auto">View Complaints</a>
            </div>
        </div>
    </div>

    <div class="row mt-5">
        <div class="col-12">
            <div class="card border-0 shadow-sm p-4 rounded-4">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h5 class="fw-bold mb-0"><i class="bi bi-megaphone-fill text-info me-2"></i>Recent Notices</h5>
                    <a href="wardenNotices.jsp" class="btn btn-info btn-sm text-white px-4">+ Post New</a>
                </div>
                <ul class="list-group list-group-flush">
                    <li class="list-group-item d-flex justify-content-between align-items-center py-3">
                        <div>
                            <span class="badge bg-light text-dark me-2">Feb 11</span>
                            <strong>Mess Timing Update:</strong> Dinner will be served until 10:30 PM tonight.
                        </div>
                        <i class="bi bi-three-dots-vertical text-muted"></i>
                    </li>
                </ul>
            </div>
        </div>
    </div>
</div>

</body>
</html>