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
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Dashboard | HostelHub</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
    
    <style>
        :root {
            --sidebar-width: 250px;
            --sidebar-bg: #1a252f;
            --header-bg: #141c24;
            --accent-color: #3498db;
            --body-bg: #f4f7f6;
        }

        body {
            background-color: var(--body-bg);
            font-family: 'Inter', sans-serif;
            overflow-x: hidden;
        }

        .wrapper { display: flex; width: 100%; align-items: stretch; }

        /* SIDEBAR */
        #sidebar {
            min-width: var(--sidebar-width);
            max-width: var(--sidebar-width);
            height: 100vh;
            position: fixed;
            background: var(--sidebar-bg);
            color: white;
            transition: all 0.3s ease;
            z-index: 1000;
        }

        #sidebar.active { margin-left: calc(-1 * var(--sidebar-width)); }

        .sidebar-header {
            padding: 25px 20px;
            background: var(--header-bg);
            border-bottom: 1px solid #2c3e50;
        }

        .nav-link {
            color: #95a5a6;
            padding: 12px 25px;
            display: flex;
            align-items: center;
            transition: 0.3s;
            border-left: 4px solid transparent;
            text-decoration: none;
        }

        .nav-link:hover {
            color: white;
            background: #2c3e50;
            padding-left: 30px;
        }

        .nav-link.active {
            color: var(--accent-color);
            background: rgba(52, 152, 219, 0.1);
            border-left: 4px solid var(--accent-color);
        }

        .nav-link i { width: 25px; margin-right: 15px; font-size: 1.1em; }

        /* MAIN CONTENT AREA */
        #content {
            width: 100%;
            padding: 20px;
            min-height: 100vh;
            transition: all 0.3s ease;
            margin-left: var(--sidebar-width);
        }

        #content.active { margin-left: 0; width: 100%; }

        .top-navbar {
            background: white;
            padding: 15px 30px;
            border-radius: 10px;
            box-shadow: 0 4px 6px rgba(0,0,0,0.05);
            margin-bottom: 30px;
        }

        .logout-container { padding: 20px; position: absolute; bottom: 0; width: 100%; }

        .btn-logout-red {
            background: #e74c3c; color: white; width: 100%; padding: 12px;
            border-radius: 8px; border: none; font-weight: bold; transition: 0.3s;
        }

        .btn-logout-red:hover { background: #c0392b; }

        #sidebarCollapse { background: var(--sidebar-bg); border: none; color: white; padding: 8px 15px; border-radius: 5px; }

        .stat-card { border: none; border-radius: 15px; transition: transform 0.3s; }

        /* CHAT BUBBLE STYLE */
        .chat-preview {
            background: #f8f9fa;
            border-radius: 10px;
            padding: 10px;
            margin-bottom: 10px;
            border-left: 3px solid var(--accent-color);
        }

        .user-avatar {
            width: 40px; height: 40px; background: var(--accent-color);
            color: white; border-radius: 50%; display: flex;
            align-items: center; justify-content: center; font-weight: bold;
        }
    </style>
</head>
<body>

<div class="wrapper">
    <nav id="sidebar">
        <div class="sidebar-header text-center">
            <h3><i class="fas fa-hotel"></i> HostelHub</h3>
            <small class="text-primary fw-bold text-uppercase">Student Portal</small>
        </div>
        
       <div class="mt-3">
    <a href="studentDashboard.jsp" class="nav-link active"><i class="fas fa-th-large"></i> Overview</a>
    <a href="profile.jsp" class="nav-link"><i class="fas fa-user-circle"></i> Profile</a>
    <a href="room.jsp" class="nav-link"><i class="fas fa-door-open"></i> Room Info</a>
    <a href="attendance.jsp" class="nav-link"><i class="fas fa-calendar-check"></i> Mark Attendance</a>
    <a href="complaints.jsp" class="nav-link"><i class="fas fa-exclamation-triangle"></i> Complaints</a>
    <a href="applyLeave.jsp" class="nav-link"><i class="fas fa-paper-plane"></i> Apply Leave</a>
    <a href="studentFees.jsp" class="nav-link"><i class="fas fa-credit-card"></i> Pay Fees</a>
    <a href="viewMessMenu.jsp" class="nav-link"><i class="fas fa-utensils"></i> Mess Menu</a>
    <a href="foodCommunity.jsp" class="nav-link"><i class="fas fa-comments"></i> Food Community</a>
    <a href="feedback.jsp" class="nav-link"><i class="fas fa-star"></i> Feedback</a>
</div>

        <div class="logout-container">
            <a href="logout" class="btn btn-logout-red text-center text-decoration-none d-block">
                <i class="fas fa-sign-out-alt me-2"></i> Logout
            </a>
        </div>
    </nav>

    <div id="content">
        <div class="top-navbar d-flex justify-content-between align-items-center">
            <button type="button" id="sidebarCollapse" class="btn"><i class="fas fa-bars"></i></button>
            <div class="d-flex align-items-center">
                <span class="me-3 d-none d-md-block text-muted">Welcome, <strong><%= user %></strong></span>
                <div class="user-avatar shadow-sm"><%= user.substring(0,1).toUpperCase() %></div>
            </div>
        </div>

        <div class="row g-4">
            <div class="col-md-4">
                <div class="card stat-card bg-white p-4 shadow-sm h-100">
                    <div class="d-flex justify-content-between align-items-center">
                        <div><p class="text-muted mb-1">Attendance Rate</p><h2 class="fw-bold">88%</h2></div>
                        <div class="bg-light p-3 rounded text-primary"><i class="fas fa-chart-line fa-2x"></i></div>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card stat-card bg-white p-4 shadow-sm h-100">
                    <div class="d-flex justify-content-between align-items-center">
                        <div><p class="text-muted mb-1">Active Complaints</p><h2 class="fw-bold">01</h2></div>
                        <div class="bg-light p-3 rounded text-warning"><i class="fas fa-tools fa-2x"></i></div>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card stat-card bg-white p-4 shadow-sm h-100">
                    <div class="d-flex justify-content-between align-items-center">
                        <div><p class="text-muted mb-1">Fee Status</p><h2 class="fw-bold text-success">Clear</h2></div>
                        <div class="bg-light p-3 rounded text-success"><i class="fas fa-check-double fa-2x"></i></div>
                    </div>
                </div>
            </div>
        </div>

        <div class="row mt-4 g-4">
            <div class="col-lg-6">
                <div class="card border-0 shadow-sm p-4 h-100">
                    <h5 class="fw-bold mb-4"><i class="fas fa-bullhorn text-primary me-2"></i> Hostel Notices</h5>
                    <div class="alert alert-info border-0 shadow-sm mb-3 small">
                        <strong>Room Inspection:</strong> Scheduled for Feb 20th.
                    </div>
                    <div class="alert alert-light border-0 shadow-sm small">
                        <strong>Mess Update:</strong> Special dinner tonight!
                    </div>
                </div>
            </div>

            <div class="col-lg-6">
                <div class="card border-0 shadow-sm p-4 h-100">
                    <div class="d-flex justify-content-between align-items-center mb-3">
                        <h5 class="fw-bold m-0"><i class="fas fa-users text-success me-2"></i> Food Community</h5>
                        <a href="foodCommunity.jsp" class="btn btn-sm btn-outline-primary">Open Chat</a>
                    </div>
                    <div class="chat-preview">
                        <small class="fw-bold text-primary">Rahul:</small>
                        <p class="mb-0 small text-muted">Is the Paneer good today? Thinking of heading down.</p>
                    </div>
                    <div class="chat-preview">
                        <small class="fw-bold text-primary">Sneha:</small>
                        <p class="mb-0 small text-muted">Yes! It's fresh. Don't miss it.</p>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script>
    $(document).ready(function () {
        $('#sidebarCollapse').on('click', function () {
            $('#sidebar').toggleClass('active');
            $('#content').toggleClass('active');
        });
    });
</script>
</body>
</html>