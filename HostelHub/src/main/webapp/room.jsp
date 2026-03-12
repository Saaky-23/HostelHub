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
    <title>Room Details | HostelHub</title>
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
        
        /* ROOM CARD POP EFFECT */
        .room-main-card {
            background: linear-gradient(135deg, #3498db, #2980b9);
            color: white;
            border-radius: 20px;
            padding: 40px;
            border: none;
            box-shadow: 0 10px 30px rgba(52, 152, 219, 0.3);
            transition: 0.3s;
        }
        .room-main-card:hover { transform: translateY(-8px); }

        .mate-card {
            background: white;
            border-radius: 15px;
            padding: 20px;
            margin-bottom: 15px;
            border: none;
            display: flex;
            align-items: center;
            box-shadow: 0 4px 10px rgba(0,0,0,0.03);
            transition: 0.3s;
        }
        .mate-card:hover { 
            transform: translateX(10px); 
            box-shadow: 0 10px 20px rgba(0,0,0,0.08);
            border-left: 5px solid var(--accent-blue);
        }

        .avatar {
            width: 50px; height: 50px;
            background: #eef2f7;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
            color: var(--accent-blue);
            margin-right: 15px;
        }
    </style>
</head>
<body>

    <nav id="sidebar">
        <div class="sidebar-header"><h4 class="m-0 text-primary">HostelHub</h4></div>
        <ul class="list-unstyled mt-3">
            <li><a href="studentDashboard.jsp"><i class="fas fa-home me-2"></i> Dashboard</a></li>
            <li><a href="attendance.jsp"><i class="fas fa-check-circle me-2"></i> Attendance</a></li>
            <li><a href="room.jsp" class="active"><i class="fas fa-door-open me-2"></i> Room Details</a></li>
            <li><a href="complaints.jsp"><i class="fas fa-tools me-2"></i> Complaints</a></li>
            <li><a href="logout.jsp" class="text-danger mt-5"><i class="fas fa-power-off me-2"></i> Logout</a></li>
        </ul>
    </nav>

    <div id="content">
        <h2 class="fw-bold mb-4">Accommodation Details</h2>

        <div class="row">
            <div class="col-lg-7 mb-4">
                <div class="room-main-card mb-4">
                    <div class="d-flex justify-content-between align-items-start">
                        <div>
                            <p class="text-white-50 mb-1">Assigned Room</p>
                            <h1 class="display-4 fw-bold">B-204</h1>
                        </div>
                        <i class="fas fa-hotel fa-3x opacity-25"></i>
                    </div>
                    <hr class="bg-white opacity-25 my-4">
                    <div class="row">
                        <div class="col-6">
                            <small class="text-white-50">Floor</small>
                            <p class="h5">2nd Floor (Wing B)</p>
                        </div>
                        <div class="col-6">
                            <small class="text-white-50">Type</small>
                            <p class="h5">3-Sharing (AC)</p>
                        </div>
                    </div>
                </div>

                <div class="card p-4 border-0 shadow-sm" style="border-radius: 15px;">
                    <h5 class="fw-bold mb-3">Room Amenities</h5>
                    <div class="row text-muted">
                        <div class="col-6 mb-2"><i class="fas fa-wifi text-primary me-2"></i> High Speed Wi-Fi</div>
                        <div class="col-6 mb-2"><i class="fas fa-snowflake text-primary me-2"></i> Air Conditioning</div>
                        <div class="col-6 mb-2"><i class="fas fa-bed text-primary me-2"></i> Extra Bedding</div>
                        <div class="col-6 mb-2"><i class="fas fa-plug text-primary me-2"></i> 24/7 Power Backup</div>
                    </div>
                </div>
            </div>

