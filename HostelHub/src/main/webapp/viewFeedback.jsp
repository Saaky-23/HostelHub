<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.hostelhub.util.DBConnection" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Official Feedback | Warden Portal</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
    <style>
        :root { --sidebar-bg: #1a252f; --accent-blue: #3498db; --body-bg: #f4f7f6; }
        body { background-color: var(--body-bg); font-family: 'Inter', sans-serif; }
        
        #sidebar { min-width: 250px; background: var(--sidebar-bg); min-height: 100vh; color: white; position: fixed; }
        #sidebar a { padding: 15px 25px; display: block; color: #adb5bd; text-decoration: none; border-left: 4px solid transparent; transition: 0.3s; }
        #sidebar a:hover { background: #2c3e50; color: white; }
        #sidebar a.active { background: #2c3e50; color: white; border-left: 4px solid var(--accent-blue); }

        #content { margin-left: 250px; width: calc(100% - 250px); padding: 40px; }

        .feedback-card {
            background: white; border: none; border-radius: 15px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.05); margin-bottom: 15px;
        }
        .table thead { background: #f8f9fa; border-radius: 15px; }
        .student-avatar { width: 40px; height: 40px; background: #e9ecef; border-radius: 50%; display: flex; align-items: center; justify-content: center; color: var(--accent-blue); }
    </style>
</head>
<body>

    <nav id="sidebar">
        <div class="p-4 text-center"><h4 class="text-primary fw-bold">HostelHub</h4><small class="text-white-50 text-uppercase">Warden Portal</small></div>
        <ul class="list-unstyled mt-3">
            <li><a href="wardenDashboard.jsp"><i class="fas fa-th-large me-2"></i> Dashboard</a></li>
            <li><a href="wardenComplaints.jsp"><i class="fas fa-exclamation-circle me-2"></i> Complaints</a></li>
            <li><a href="wardenLeaves.jsp"><i class="fas fa-paper-plane me-2"></i> Leave Requests</a></li>
            <li><a href="viewFeedback.jsp" class="active"><i class="fas fa-star me-2"></i> Mess Feedback</a></li>
            <li><a href="logout" class="text-danger mt-5"><i class="fas fa-sign-out-alt me-2"></i> Logout</a></li>
        </ul>
    </nav>

    <div id="content">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2 class="fw-bold m-0 text-dark">Mess Feedback Reports</h2>
            <div class="badge bg-primary rounded-pill px-3 py-2">Official Records</div>
        </div>
        
        <div class="card feedback-card p-0 overflow-hidden">
            <table class="table table-hover align-middle mb-0">
                <thead class="table-light">
                    <tr>
                        <th class="ps-4 py-3">Student Info</th>
                        <th class="py-3">Message</th>
                        <th class="py-3 text-end pe-4">Date Submitted</th>
                    </tr>
                </thead>
                <tbody>
                    <% 
                        try {
                            Connection con = DBConnection.getConnection();
                            // Using your ACTUAL columns: email, message, created_at
                            PreparedStatement ps = con.prepareStatement("SELECT * FROM feedback ORDER BY created_at DESC");
                            ResultSet rs = ps.executeQuery();
                            while(rs.next()){
                                String shortName = rs.getString("email").split("@")[0];
                    %>
                    <tr>
                        <td class="ps-4">
                            <div class="d-flex align-items-center">
                                <div class="student-avatar me-3"><i class="fas fa-user"></i></div>
                                <div>
                                    <div class="fw-bold text-dark"><%= shortName %></div>
                                    <div class="text-muted small"><%= rs.getString("email") %></div>
                                </div>
                            </div>
                        </td>
                        <td><p class="mb-0 text-secondary" style="max-width: 500px;"><%= rs.getString("message") %></p></td>
                        <td class="text-end pe-4">
                            <span class="badge bg-light text-dark fw-normal"><%= rs.getTimestamp("created_at") %></span>
                        </td>
                    </tr>
                    <% } con.close(); } catch(Exception e){ e.printStackTrace(); } %>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>