<%@ page import="java.sql.*" %>
<%@ page import="com.hostelhub.util.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
    <title>Manage Users | HostelHub</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
</head>
<body class="bg-light">
    <div class="container mt-5">
        <div class="card shadow border-0 p-4">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h4 class="fw-bold text-primary"><i class="bi bi-people-fill me-2"></i>User Directory</h4>
                <a href="adminDashboard.jsp" class="btn btn-secondary btn-sm shadow-sm">
                    <i class="bi bi-arrow-left"></i> Back to Dashboard
                </a>
            </div>
            
            <div class="table-responsive">
                <table class="table table-hover align-middle">
                    <thead class="table-dark">
                        <tr>
                            <th>Email Address</th>
                            <th>Role</th>
                            <th class="text-center">Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            try {
                                Connection con = DBConnection.getConnection();
                                PreparedStatement ps = con.prepareStatement("SELECT email, role FROM users");
                                ResultSet rs = ps.executeQuery();

                                while(rs.next()) {
                                    String email = rs.getString("email");
                                    String role = rs.getString("role");
                                    // Determine badge color based on role
                                    String badgeClass = role.equalsIgnoreCase("admin") ? "bg-danger" : 
                                                       role.equalsIgnoreCase("warden") ? "bg-success" : "bg-info";
                        %>
                        <tr>
                            <td class="fw-semibold"><%= email %></td>
                            <td><span class="badge <%= badgeClass %> text-uppercase"><%= role %></span></td>
                            <td class="text-center">
                                <a href="editUser.jsp?email=<%= email %>" class="btn btn-sm btn-outline-primary me-1">
                                    <i class="bi bi-pencil"></i>
                                </a>
                                <a href="DeleteUserServlet?email=<%= email %>" 
                                   class="btn btn-sm btn-outline-danger" 
                                   onclick="return confirm('Are you sure you want to remove this user?')">
                                    <i class="bi bi-trash"></i>
                                </a>
                            </td>
                        </tr>
                        <%
                                }
                                con.close();
                            } catch(Exception e) {
                                out.println("<tr><td colspan='3' class='text-danger'>Error: " + e.getMessage() + "</td></tr>");
                            }
                        %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</body>
</html>