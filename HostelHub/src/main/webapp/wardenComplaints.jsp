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
    <title>Manage Complaints | Warden Portal</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
    <style>
        :root {
            --sidebar-bg: #1a252f;
            --accent-blue: #3498db;
            --body-bg: #f4f7f6;
            --danger-red: #e74c3c;
        }
        body { background-color: var(--body-bg); font-family: 'Inter', sans-serif; }
        
        #sidebar { min-width: 250px; background: var(--sidebar-bg); min-height: 100vh; color: white; position: fixed; }
        #sidebar a { padding: 15px 25px; display: block; color: #adb5bd; text-decoration: none; border-left: 4px solid transparent; transition: 0.3s; }
        #sidebar a:hover { background: #2c3e50; color: white; }
        #sidebar a.active { background: #2c3e50; color: white; border-left: 4px solid var(--accent-blue); }

        #content { margin-left: 250px; width: calc(100% - 250px); padding: 40px; }

        .complaint-card {
            background: white; border: none; border-radius: 15px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.05); transition: 0.3s;
            margin-bottom: 20px; border-left: 5px solid var(--danger-red);
        }
        .complaint-card:hover { transform: translateY(-3px); box-shadow: 0 8px 15px rgba(0,0,0,0.1); }
        .status-badge { font-size: 0.75rem; text-uppercase: uppercase; padding: 5px 12px; border-radius: 50px; }
    </style>
</head>
<body>

    <nav id="sidebar">
        <div class="p-4 text-center">
            <h4 class="text-primary fw-bold">HostelHub</h4>
            <small class="text-uppercase text-white-50">Warden Portal</small>
        </div>
        <ul class="list-unstyled mt-3">
            <li><a href="wardenDashboard.jsp"><i class="fas fa-th-large me-2"></i> Dashboard</a></li>
            <li><a href="wardenComplaints.jsp" class="active"><i class="fas fa-exclamation-circle me-2"></i> Complaints</a></li>
            <li><a href="wardenLeaves.jsp"><i class="fas fa-paper-plane me-2"></i> Leave Requests</a></li>
            <li><a href="viewFeedback.jsp"><i class="fas fa-star me-2"></i> Mess Feedback</a></li>
            <li><a href="logout" class="text-danger mt-5"><i class="fas fa-sign-out-alt me-2"></i> Logout</a></li>
        </ul>
    </nav>

    <div id="content">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <div>
                <h2 class="fw-bold m-0">Student Grievances</h2>
                <p class="text-muted small mb-0">Review and resolve reported issues</p>
            </div>
            <span class="badge bg-white text-dark shadow-sm p-2 px-3 rounded-pill">
                <i class="fas fa-user-tie me-2 text-primary"></i>Warden Mode
            </span>
        </div>

        <div class="row">
            <% 
                try {
                    Connection con = DBConnection.getConnection();
                    // Using YOUR table columns: id, email, message, created_at, status
                    PreparedStatement ps = con.prepareStatement("SELECT * FROM complaints WHERE status='Pending' ORDER BY created_at DESC");
                    ResultSet rs = ps.executeQuery();
                    
                    boolean hasComplaints = false;
                    while(rs.next()){
                        hasComplaints = true;
                        String studentId = rs.getString("email").split("@")[0]; // Extracts 'student' from 'student@gmail.com'
            %>
            <div class="col-12">
                <div class="card complaint-card p-4">
                    <div class="d-flex justify-content-between align-items-start mb-3">
                        <div>
                            <span class="badge bg-danger-subtle text-danger status-badge mb-2">Pending Issue</span>
                            <h5 class="fw-bold mb-1">Complaint from <%= studentId.toUpperCase() %></h5>
                            <small class="text-muted">
                                <i class="fas fa-envelope me-1"></i> <%= rs.getString("email") %> 
                                <span class="mx-2">|</span> 
                                <i class="fas fa-clock me-1"></i> <%= rs.getTimestamp("created_at") %>
                            </small>
                        </div>
                        <form action="resolveComplaint" method="post">
                            <input type="hidden" name="complaintId" value="<%= rs.getInt("id") %>">
                            <button type="submit" class="btn btn-outline-success btn-sm rounded-pill px-3 fw-bold">
                                <i class="fas fa-check-circle me-1"></i> Mark Resolved
                            </button>
                        </form>
                    </div>
                    <div class="bg-light p-3 rounded-3">
                        <p class="text-dark mb-0" style="white-space: pre-wrap;"><%= rs.getString("message") %></p>
                    </div>
                </div>
            </div>
            <% 
                    } 
                    if(!hasComplaints) {
            %>
                <div class="col-12 text-center py-5">
                    <i class="fas fa-check-circle fa-4x text-success mb-3 opacity-25"></i>
                    <h4 class="text-muted">All clear! No pending complaints.</h4>
                </div>
            <%
                    }
                    con.close(); 
                } catch(Exception e){ 
                    out.println("<div class='alert alert-danger'>Error: " + e.getMessage() + "</div>");
                } 
            %>
        </div>
    </div>

</body>
</html>