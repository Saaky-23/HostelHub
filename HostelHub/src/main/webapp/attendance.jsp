<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<%
    String user = (String) session.getAttribute("user");
    if(user == null){
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Attendance | HostelHub</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
    <style>
        :root { --sidebar-bg: #1a252f; --accent-blue: #3498db; }
        body { background-color: #f4f7f6; font-family: 'Segoe UI', sans-serif; display: flex; margin: 0; }
        
        /* SIDEBAR */
        #sidebar { min-width: 250px; background: var(--sidebar-bg); min-height: 100vh; color: white; position: fixed; }
        .sidebar-header { padding: 25px; background: #141c24; text-align: center; border-bottom: 1px solid rgba(255,255,255,0.1); }
        #sidebar ul li a { padding: 15px 25px; display: block; color: #adb5bd; text-decoration: none; transition: 0.3s; }
        #sidebar ul li a:hover, #sidebar ul li a.active { color: white; background: #2c3e50; border-left: 4px solid var(--accent-blue); }
        
        /* CONTENT */
        #content { margin-left: 250px; width: 100%; padding: 40px; }
        
        /* POP CARDS */
        .stat-card {
            background: white;
            border-radius: 15px;
            padding: 25px;
            transition: 0.3s;
            border: none;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
        }
        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(52, 152, 219, 0.2);
        }

        /* TABLE DESIGN */
        .attendance-table {
            background: white;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
        }
        .thead-dark { background: var(--sidebar-bg); color: white; }
        .status-present { color: #2ecc71; font-weight: bold; }
        .status-absent { color: #e74c3c; font-weight: bold; }
    </style>
</head>
<body>

    <nav id="sidebar">
        <div class="sidebar-header"><h4 class="m-0 text-primary">HostelHub</h4></div>
        <ul class="list-unstyled mt-3">
            <li><a href="studentDashboard.jsp"><i class="fas fa-home me-2"></i> Dashboard</a></li>
            <li><a href="attendance.jsp" class="active"><i class="fas fa-check-circle me-2"></i> Attendance</a></li>
            <li><a href="complaints.jsp"><i class="fas fa-tools me-2"></i> Complaints</a></li>
            <li><a href="logout.jsp" class="text-danger mt-5"><i class="fas fa-power-off me-2"></i> Logout</a></li>
        </ul>
    </nav>

    <div id="content">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2 class="fw-bold">My Attendance</h2>
            <div class="text-end">
                <p class="text-muted mb-0">Student: <strong><%= user %></strong></p>
            </div>
        </div>

        <div class="row mb-4">
            <div class="col-md-4">
                <div class="stat-card text-center">
                    <h6 class="text-muted">Total Days</h6>
                    <h2 class="fw-bold text-dark">30</h2>
                </div>
            </div>
            <div class="col-md-4">
                <div class="stat-card text-center">
                    <h6 class="text-muted">Days Present</h6>
                    <h2 class="fw-bold text-success">28</h2>
                </div>
            </div>
            <div class="col-md-4">
                <div class="stat-card text-center">
                    <h6 class="text-muted">Attendance %</h6>
                    <h2 class="fw-bold text-primary">93.3%</h2>
                </div>
            </div>
        </div>

        <div class="attendance-table">
            <table class="table table-hover m-0">
                <thead class="thead-dark">
                    <tr>
                        <th class="ps-4">Date</th>
                        <th>Day</th>
                        <th>Status</th>
                        <th class="pe-4 text-end">Remark</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td class="ps-4">12 Feb 2026</td>
                        <td>Thursday</td>
                        <td><span class="status-present">Present</span></td>
                        <td class="pe-4 text-end">On-time</td>
                    </tr>
                    <tr>
                        <td class="ps-4">11 Feb 2026</td>
                        <td>Wednesday</td>
                        <td><span class="status-present">Present</span></td>
                        <td class="pe-4 text-end">On-time</td>
                    </tr>
                    <tr>
                        <td class="ps-4">10 Feb 2026</td>
                        <td>Tuesday</td>
                        <td><span class="status-absent">Absent</span></td>
                        <td class="pe-4 text-end">Sick Leave</td>
                    </tr>
                </tbody>
            </table>
        </div>
    </div>

</body>
</html>