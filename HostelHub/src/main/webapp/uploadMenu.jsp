<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Update Mess Menu | HostelHub Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
</head>
<body class="bg-light">

<div class="container py-5">
    <div class="card shadow border-0 mx-auto" style="max-width: 900px;">
        <div class="card-header bg-dark text-white d-flex justify-content-between align-items-center py-3">
            <h5 class="mb-0"><i class="bi bi-calendar3 me-2"></i>Update Weekly Mess Menu</h5>
            <a href="adminDashboard.jsp" class="btn btn-sm btn-outline-light border-0">
                <i class="bi bi-x-lg"></i>
            </a>
        </div>
        <div class="card-body p-4">
            
            <%-- Success/Error Alerts --%>
            <% String status = request.getParameter("status"); 
               if("success".equals(status)) { %>
                <div class="alert alert-success alert-dismissible fade show" role="alert">
                    <i class="bi bi-check-circle-fill me-2"></i> Menu updated successfully!
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            <% } else if("error".equals(status)) { %>
                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                    <i class="bi bi-exclamation-triangle-fill me-2"></i> Error updating menu.
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            <% } %>

            <form action="UpdateMenuServlet" method="POST">
                <div class="table-responsive">
                    <table class="table table-hover align-middle border">
                        <thead class="table-light">
                            <tr>
                                <th style="width: 15%;">Day</th>
                                <th>Breakfast</th>
                                <th>Lunch</th>
                                <th>Dinner</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% 
                                String[] days = {"Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"};
                                for(String day : days) {
                                    String prefix = day.toLowerCase().substring(0, 3); // mon, tue, etc.
                            %>
                            <tr>
                                <td class="fw-bold text-secondary"><%= day %></td>
                                <td><input type="text" name="<%= prefix %>_brk" class="form-control form-control-sm border-0 bg-light" placeholder=" "></td>
                                <td><input type="text" name="<%= prefix %>_lun" class="form-control form-control-sm border-0 bg-light" placeholder=" "></td>
                                <td><input type="text" name="<%= prefix %>_din" class="form-control form-control-sm border-0 bg-light" placeholder=" "></td>
                            </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
                
                <div class="mt-4 row">
                    <div class="col-md-6">
                        <a href="adminDashboard.jsp" class="btn btn-outline-secondary w-100">Cancel</a>
                    </div>
                    <div class="col-md-6">
                        <button type="submit" class="btn btn-primary w-100 fw-bold shadow-sm">
                            <i class="bi bi-cloud-upload me-2"></i>Publish Weekly Menu
                        </button>
                    </div>
                </div>
            </form>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>