<%@ page import="java.sql.*, com.hostelhub.util.DBConnection" %>
<%
    String role = (String) session.getAttribute("role");
    if(role == null || !"warden".equals(role)) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Attendance | Warden Hub</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <style>
        .student-row { background: #fff; border-radius: 12px; transition: 0.2s; border: 1px solid #eee; }
        .student-row:hover { border-color: #3498db; background: #fdfdfd; }
        .avatar { width: 45px; height: 45px; background: #3498db; color: white; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-weight: bold; }
        .btn-check-in { border-radius: 20px; font-weight: 600; font-size: 0.85rem; }
    </style>
</head>
<body class="bg-light">

<div class="container py-5">
    <div class="row mb-4 align-items-center">
        <div class="col-md-6">
            <h3 class="fw-bold mb-0">Daily Roll Call</h3>
            <p class="text-muted small">Mark attendance for <%= new java.util.Date() %></p>
        </div>
        <div class="col-md-6">
            <div class="input-group shadow-sm">
                <span class="input-group-text bg-white border-end-0"><i class="bi bi-search"></i></span>
                <input type="text" id="studentSearch" class="form-control border-start-0" placeholder="Search student name or room...">
            </div>
        </div>
    </div>

    <div class="row g-3">
        <%
            try {
                Connection con = DBConnection.getConnection();
                // Logic: Fetch students and their current room numbers
                String query = "SELECT full_name, email, room_no FROM users WHERE role='student' ORDER BY room_no";
                PreparedStatement ps = con.prepareStatement(query);
                ResultSet rs = ps.executeQuery();
                
                while(rs.next()) {
                    String name = rs.getString("full_name");
                    String email = rs.getString("email");
                    String room = rs.getString("room_no");
                    String initial = (name != null && !name.isEmpty()) ? name.substring(0,1).toUpperCase() : "?";
        %>
            <div class="col-12 student-item">
                <div class="student-row p-3 shadow-sm d-flex align-items-center justify-content-between">
                    <div class="d-flex align-items-center">
                        <div class="avatar me-3"><%= initial %></div>
                        <div>
                            <h6 class="mb-0 fw-bold"><%= name %></h6>
                            <small class="text-muted"><i class="bi bi-door-open me-1"></i>Room: <%= (room != null) ? room : "Not Assigned" %></small>
                        </div>
                    </div>
                    
                    <div class="d-flex gap-2">
                        <form action="SaveAttendance" method="POST" class="d-inline">
                            <input type="hidden" name="email" value="<%= email %>">
                            <input type="hidden" name="status" value="Present">
                            <button class="btn btn-outline-success btn-check-in px-4">
                                <i class="bi bi-check-circle me-1"></i> Present
                            </button>
                        </form>
                        <form action="SaveAttendance" method="POST" class="d-inline">
                            <input type="hidden" name="email" value="<%= email %>">
                            <input type="hidden" name="status" value="Absent">
                            <button class="btn btn-outline-danger btn-check-in px-4">
                                <i class="bi bi-x-circle me-1"></i> Absent
                            </button>
                        </form>
                    </div>
                </div>
            </div>
        <%
                }
                con.close();
            } catch(Exception e) {
                out.print("<div class='alert alert-danger'>Error loading students: " + e.getMessage() + "</div>");
            }
        %>
    </div>
</div>

<script>
    // Simple frontend filter
    document.getElementById('studentSearch').addEventListener('keyup', function() {
        let value = this.value.toLowerCase();
        let items = document.querySelectorAll('.student-item');
        items.forEach(item => {
            if(item.textContent.toLowerCase().includes(value)) {
                item.style.display = "block";
            } else {
                item.style.display = "none";
            }
        });
    });
</script>

</body>
</html>