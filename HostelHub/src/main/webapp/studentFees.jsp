<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.hostelhub.util.DBConnection" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Payments | HostelHub</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <style>
        .fee-card { border: none; border-radius: 20px; background: white; }
        .receipt-line { border-bottom: 1px dashed #dee2e6; padding: 12px 0; }
        .pay-btn { background: linear-gradient(45deg, #1a2a6c, #b21f1f); border: none; color: white; }
    </style>
</head>
<body class="bg-light">

<div class="container py-5">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card fee-card shadow-lg p-4">
                <div class="text-center mb-4">
                    <div class="bg-primary-subtle text-primary rounded-circle d-inline-flex p-3 mb-2">
                        <i class="bi bi-wallet2 h3 mb-0"></i>
                    </div>
                    <h4 class="fw-bold">Payment Summary</h4>
                    <p class="text-muted small">Student: <%= session.getAttribute("user") %></p>
                </div>

                <div class="receipt-line d-flex justify-content-between">
                    <span class="text-secondary">Hostel Accommodation Fee(Spring <%= java.time.Year.now().getValue() %>)</span>
                    <span class="fw-bold text-dark">₹45,000</span>
                </div>
                <div class="receipt-line d-flex justify-content-between">
                    <span class="text-secondary">Mess Charges (Monthly)</span>
                    <span class="fw-bold text-dark">₹4,500</span>
                </div>
                <div class="receipt-line d-flex justify-content-between border-0">
                    <span class="text-secondary">Security Deposit</span>
                    <span class="fw-bold text-dark">₹5,000</span>
                </div>

                <div class="bg-light p-3 rounded-3 mt-3 mb-4 d-flex justify-content-between align-items-center">
                    <span class="fw-bold text-muted small">TOTAL DUE</span>
                    <h3 class="fw-bold text-primary mb-0">₹54,500</h3>
                </div>

                <form action="fees" method="post">
                    <input type="hidden" name="email" value="<%= session.getAttribute("user") %>">
                    <input type="hidden" name="amount" value="54500">
                    <input type="hidden" name="status" value="Paid">
                    <button type="submit" class="btn pay-btn w-100 py-3 fw-bold rounded-pill shadow">
                        Pay via UPI / Card <i class="bi bi-shield-lock ms-2"></i>
                    </button>
                </form>
            </div>

            <div class="mt-5">
                <h6 class="fw-bold text-uppercase small text-muted mb-3">Transaction History</h6>
                <div class="list-group shadow-sm rounded-4 border-0">
                <%
                    try {
                        Connection con = DBConnection.getConnection();
                        // Query uses your confirmed 'payments' table structure
                        String sql = "SELECT amount, payment_date, status FROM payments WHERE email=? ORDER BY payment_date DESC";
                        PreparedStatement ps = con.prepareStatement(sql);
                        ps.setString(1, (String)session.getAttribute("user"));
                        ResultSet rs = ps.executeQuery();

                        boolean hasData = false;
                        while(rs.next()) {
                            hasData = true;
                %>
                    <div class="list-group-item d-flex justify-content-between align-items-center p-3">
                        <div>
                            <p class="mb-0 fw-bold">₹<%= rs.getDouble("amount") %></p>
                            <small class="text-muted"><%= rs.getTimestamp("payment_date") %></small>
                        </div>
                        <span class="badge bg-success-subtle text-success rounded-pill px-3 py-2">
                            <%= rs.getString("status").toUpperCase() %>
                        </span>
                    </div>
                <% 
                        }
                        if(!hasData) {
                            out.print("<div class='list-group-item text-center py-4 text-muted small'>No transactions found.</div>");
                        }
                        con.close();
                    } catch(Exception e) {
                        out.print("<div class='alert alert-danger small'>Error loading history.</div>");
                    }
                %>
                </div>
            </div>
        </div>
    </div>
</div>

</body>
</html>