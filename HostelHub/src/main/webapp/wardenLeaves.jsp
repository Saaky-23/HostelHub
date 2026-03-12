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
    <title>Leave Requests | Warden Portal</title>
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

        .leave-card {
            background: white; border: none; border-radius: 15px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.05); margin-bottom: 20px;
            transition: 0.3s; border-top: 4px solid var(--accent-blue);
        }
        .date-badge { background: #f8f9fa; padding: 8px 15px; border-radius: 10px; border: 1px solid #dee2e6; }
    </style>
</head>
<body>

    <nav id="sidebar">
        <div class="p-4 text-center"><h4 class="text-primary fw-bold">HostelHub</h4><small class="text-white-50">WARDEN PORTAL</small></div>
        <ul class="list-unstyled mt-3">
            <li><a href="wardenDashboard.jsp"><i class="fas fa-th-large me-2"></i> Dashboard</a></li>
            <li><a href="wardenComplaints.jsp"><i class="fas fa-exclamation-circle me-2"></i> Complaints</a></li>
            <li><a href="wardenLeaves.jsp" class="active"><i class="fas fa-paper-plane me-2"></i> Leave Requests</a></li>
            <li><a href="viewFeedback.jsp"><i class="fas fa-star me-2"></i> Mess Feedback</a></li>
            <li><a href="logout" class="text-danger mt-5"><i class="fas fa-sign-out-alt me-2"></i> Logout</a></li>
        </ul>
    </nav>

    <div id="content">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2 class="fw-bold m-0">Leave Approvals</h2>
            <span class="text-muted">Review student exit requests</span>
        </div>

        <div class="row">
            <% 
                try {
                    Connection con = DBConnection.getConnection();
                    // Using your table: leave_applications
                    PreparedStatement ps = con.prepareStatement("SELECT * FROM leave_applications WHERE status='Pending' ORDER BY created_at DESC");
                    ResultSet rs = ps.executeQuery();
                    
                    boolean found = false;
                    while(rs.next()){
                        found = true;
            %>
            <div class="col-12">
                <div class="card leave-card p-4">
                    <div class="row align-items-center">
                        <div class="col-md-3">
                            <h6 class="text-uppercase text-muted small fw-bold mb-2">Student Email</h6>
                            <p class="fw-bold mb-0 text-primary"><%= rs.getString("student_email") %></p>
                        </div>
                        <div class="col-md-4">
                            <h6 class="text-uppercase text-muted small fw-bold mb-2">Duration</h6>
                            <div class="d-flex align-items-center">
                                <span class="date-badge small"><%= rs.getDate("from_date") %></span>
                                <i class="fas fa-arrow-right mx-2 text-muted"></i>
                                <span class="date-badge small"><%= rs.getDate("to_date") %></span>
                            </div>
                        </div>
                        <div class="col-md-3">
                            <h6 class="text-uppercase text-muted small fw-bold mb-2">Reason</h6>
                            <p class="text-secondary small mb-0"><%= rs.getString("reason") %></p>
                        </div>
                        <div class="col-md-2 text-end">
                            <form action="AdminLeaveAction" method="post" class="d-inline">
                                <input type="hidden" name="leaveId" value="<%= rs.getInt("id") %>">
                                <button type="submit" name="action" value="Approved" class="btn btn-success btn-sm rounded-pill px-3 mb-1 w-100">Approve</button>
                                <button type="submit" name="action" value="Rejected" class="btn btn-outline-danger btn-sm rounded-pill px-3 w-100">Reject</button>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
            <% 
                    } 
                    if(!found) {
                        out.println("<div class='col-12 text-center py-5'><h4 class='text-muted'>No pending leave requests!</h4></div>");
                    }
                    con.close(); 
                } catch(Exception e){ e.printStackTrace(); } 
            %>
        </div>
    </div>
</body>
</html>