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
<html>
<head>
    <title>Complaints | HostelHub</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
    <style>
        :root { --nav-dark: #1a252f; --pop-blue: #3498db; }
        body { background: #f4f7f6; display: flex; margin: 0; font-family: sans-serif; }
        
        /* SIDEBAR */
        .sidebar { min-width: 250px; height: 100vh; background: var(--nav-dark); color: white; position: fixed; }
        .sidebar a { padding: 15px 25px; display: block; color: #adb5bd; text-decoration: none; transition: 0.3s; }
        .sidebar a:hover, .sidebar a.active { background: #2c3e50; color: white; border-left: 4px solid var(--pop-blue); }

        /* CONTENT */
        .main-content { margin-left: 250px; width: 100%; padding: 40px; }
        .card { border-radius: 15px; border: none; box-shadow: 0 10px 20px rgba(0,0,0,0.05); background: white; padding: 30px; }

        /* THE POP EFFECT */
        .pop-box {
            transition: 0.3s;
            background: #f8f9fa;
            border: 1px solid #dee2e6;
            border-radius: 10px;
            margin-bottom: 20px;
        }
        .pop-box:focus-within {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(52, 152, 219, 0.2);
            border-color: var(--pop-blue);
        }
        .form-control { border: none !important; background: transparent !important; padding: 12px; box-shadow: none !important; }
        
        .btn-send { background: var(--pop-blue); color: white; width: 100%; padding: 12px; border: none; border-radius: 10px; font-weight: bold; transition: 0.3s; }
        .btn-send:hover { transform: scale(1.02); background: #2980b9; }
    </style>
</head>
<body>

    <div class="sidebar">
        <div class="p-4 text-center"><h3 class="text-primary fw-bold">HostelHub</h3></div>
        <a href="studentDashboard.jsp"><i class="fas fa-home me-2"></i> Dashboard</a>
        <a href="attendance.jsp"><i class="fas fa-calendar-check me-2"></i> Attendance</a>
        <a href="complaints.jsp" class="active"><i class="fas fa-tools me-2"></i> Complaints</a>
        <a href="logout.jsp" class="text-danger mt-5"><i class="fas fa-sign-out-alt me-2"></i> Logout</a>
    </div>

    <div class="main-content">
        <h2 class="fw-bold mb-4">Register a Complaint</h2>
        <div class="card">
            <form action="submitComplaint" method="POST">
                <div class="row">
                    <div class="col-md-6">
                        <label class="small fw-bold text-muted">CATEGORY</label>
                        <div class="pop-box">
                            <select name="category" class="form-control" required>
                                <option value="Electricity">Electricity</option>
                                <option value="Plumbing">Plumbing</option>
                                <option value="Internet">Internet</option>
                            </select>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <label class="small fw-bold text-muted">ROOM NO</label>
                        <div class="pop-box">
                            <input type="text" name="roomNum" class="form-control" placeholder="e.g. 101" required>
                        </div>
                    </div>
                </div>

                <label class="small fw-bold text-muted">DESCRIPTION</label>
                <div class="pop-box">
                    <textarea name="description" class="form-control" rows="4" required></textarea>
                </div>

                <button type="submit" class="btn-send">Submit Ticket</button>
            </form>
        </div>
    </div>

</body>
</html>