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
    <title>My Profile | HostelHub</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
    <style>
        :root { --sidebar-bg: #1a252f; --accent-blue: #3498db; }
        body { background-color: #f4f7f6; font-family: 'Inter', sans-serif; display: flex; margin: 0; }
        
        /* SIDEBAR */
        #sidebar { min-width: 250px; background: var(--sidebar-bg); min-height: 100vh; color: white; position: fixed; }
        .sidebar-header { padding: 25px; background: #141c24; text-align: center; border-bottom: 1px solid rgba(255,255,255,0.1); }
        #sidebar ul li a { padding: 15px 25px; display: block; color: #adb5bd; text-decoration: none; transition: 0.3s; }
        #sidebar ul li a:hover, #sidebar ul li a.active { color: white; background: #2c3e50; border-left: 4px solid var(--accent-blue); }
        
        /* CONTENT */
        #content { margin-left: 250px; width: 100%; padding: 40px; }
        
        /* PROFILE HEADER */
        .profile-header {
            background: white;
            border-radius: 20px;
            padding: 30px;
            display: flex;
            align-items: center;
            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
            margin-bottom: 30px;
        }
        .profile-img {
            width: 100px; height: 100px;
            background: var(--accent-blue);
            color: white;
            font-size: 40px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 25px;
            box-shadow: 0 8px 15px rgba(52, 152, 219, 0.3);
        }

        /* DATA CARD POP */
        .info-card {
            background: white;
            border-radius: 15px;
            padding: 20px;
            border: none;
            transition: 0.3s;
            box-shadow: 0 4px 10px rgba(0,0,0,0.02);
        }
        .info-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.08);
            border-bottom: 3px solid var(--accent-blue);
        }
        .label-text { color: #adb5bd; font-size: 0.8rem; font-weight: bold; text-transform: uppercase; }
    </style>
</head>
<body>

    <nav id="sidebar">
        <div class="sidebar-header"><h4 class="m-0 text-primary">HostelHub</h4></div>
        <ul class="list-unstyled mt-3">
            <li><a href="studentDashboard.jsp"><i class="fas fa-home me-2"></i> Dashboard</a></li>
            <li><a href="attendance.jsp"><i class="fas fa-check-circle me-2"></i> Attendance</a></li>
            <li><a href="room.jsp"><i class="fas fa-door-open me-2"></i> Room Details</a></li>
            <li><a href="profile.jsp" class="active"><i class="fas fa-user me-2"></i> My Profile</a></li>
            <li><a href="complaints.jsp"><i class="fas fa-tools me-2"></i> Complaints</a></li>
            <li><a href="logout.jsp" class="text-danger mt-5"><i class="fas fa-power-off me-2"></i> Logout</a></li>
        </ul>
    </nav>

    <div id="content">
        <h2 class="fw-bold mb-4">Student Profile</h2>

        <div class="profile-header">
            <div class="profile-img">
                <%= user.substring(0,1).toUpperCase() %>
            </div>
            <div>
                <h3 class="fw-bold mb-1"><%= user.split("@")[0].toUpperCase() %></h3>
                <span class="badge bg-soft-primary text-primary" style="background: rgba(52,152,219,0.1)">Student ID: HH-2024-089</span>
            </div>
        </div>

        <div class="row g-4">
            <div class="col-md-6">
                <div class="info-card">
                    <label class="label-text">Full Name</label>
                    <p class="h5 mb-0 fw-bold"><%= user.split("@")[0] %></p>
                </div>
            </div>
            <div class="col-md-6">
                <div class="info-card">
                    <label class="label-text">Email Address</label>
                    <p class="h5 mb-0 fw-bold"><%= user %></p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="info-card">
                    <label class="label-text">Course</label>
                    <p class="h6 mb-0">Computer Science</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="info-card">
                    <label class="label-text">Mobile</label>
                    <p class="h6 mb-0">+91 98765 43210</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="info-card">
                    <label class="label-text">Emergency Contact</label>
                    <p class="h6 mb-0">+91 99887 76655</p>
                </div>
            </div>
        </div>

        <div class="mt-4">
            <button class="btn btn-primary px-4 py-2" style="border-radius: 10px;">
                <i class="fas fa-edit me-2"></i> Edit Profile
            </button>
        </div>
    </div>

</body>
</html>