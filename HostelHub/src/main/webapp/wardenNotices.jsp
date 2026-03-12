<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.hostelhub.util.DBConnection" %>
<%
    String user = (String) session.getAttribute("user");
    if(user == null){ response.sendRedirect("login.jsp"); return; }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Post Notice | Warden Portal</title>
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

        .notice-form-card { background: white; border-radius: 15px; border: none; box-shadow: 0 4px 12px rgba(0,0,0,0.05); }
        .history-card { background: white; border-radius: 12px; border: none; margin-bottom: 10px; border-left: 4px solid #3498db; }
    </style>
</head>
<body>

    <nav id="sidebar">
        <div class="p-4 text-center"><h4 class="text-primary fw-bold">HostelHub</h4><small class="text-white-50">WARDEN PORTAL</small></div>
        <ul class="list-unstyled mt-3">
            <li><a href="wardenDashboard.jsp"><i class="fas fa-th-large me-2"></i> Dashboard</a></li>
            <li><a href="wardenComplaints.jsp"><i class="fas fa-exclamation-circle me-2"></i> Complaints</a></li>
            <li><a href="wardenLeaves.jsp"><i class="fas fa-paper-plane me-2"></i> Leave Requests</a></li>
            <li><a href="viewFeedback.jsp"><i class="fas fa-star me-2"></i> Mess Feedback</a></li>
            <li><a href="wardenNotices.jsp" class="active"><i class="fas fa-bullhorn me-2"></i> Post Notice</a></li>
            <li><a href="logout" class="text-danger mt-5"><i class="fas fa-sign-out-alt me-2"></i> Logout</a></li>
        </ul>
    </nav>

    <div id="content">
        <div class="row">
            <div class="col-md-5">
                <h2 class="fw-bold mb-4">Broadcast Notice</h2>
                <div class="card notice-form-card p-4">
                    <form action="AddNoticeServlet" method="post">
                        <div class="mb-3">
                            <label class="form-label fw-bold">Notice Title</label>
                            <input type="text" name="title" class="form-control" placeholder="e.g., Mess Timing Change" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-bold">Message Content</label>
                            <textarea name="message" class="form-control" rows="5" placeholder="Detailed information for students..." required></textarea>
                        </div>
                        <button type="submit" class="btn btn-primary w-100 rounded-pill">
                            <i class="fas fa-paper-plane me-2"></i> Publish Notice
                        </button>
                    </form>
                </div>
            </div>

            <div class="col-md-7">
                <h2 class="fw-bold mb-4">Previous Notices</h2>
                <div class="pe-3" style="max-height: 500px; overflow-y: auto;">
                    <% 
                        try {
                            Connection con = DBConnection.getConnection();
                            // Using your table columns: id, title, message, created_at
                            PreparedStatement ps = con.prepareStatement("SELECT * FROM notices ORDER BY created_at DESC");
                            ResultSet rs = ps.executeQuery();
                            while(rs.next()){
                    %>
                    <div class="card history-card p-3 shadow-sm">
                        <div class="d-flex justify-content-between align-items-start">
                            <h6 class="fw-bold mb-1 text-dark"><%= rs.getString("title") %></h6>
                            <small class="text-muted"><%= rs.getTimestamp("created_at") %></small>
                        </div>
                        <p class="small text-secondary mb-0"><%= rs.getString("message") %></p>
                    </div>
                    <% } con.close(); } catch(Exception e){ e.printStackTrace(); } %>
                </div>
            </div>
        </div>
    </div>

</body>
</html>