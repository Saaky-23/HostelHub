<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Hostel Fees | HostelHub</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
    <style>
        :root { --sidebar-bg: #1a252f; --accent-blue: #3498db; }
        body { background: #f4f7f6; display: flex; margin: 0; font-family: 'Segoe UI', sans-serif; }
        #sidebar { min-width: 250px; background: var(--sidebar-bg); min-height: 100vh; color: white; position: fixed; }
        #sidebar a { padding: 15px 25px; display: block; color: #adb5bd; text-decoration: none; border-left: 4px solid transparent; }
        #sidebar a.active { background: #2c3e50; color: white; border-left: 4px solid var(--accent-blue); }
        #content { margin-left: 250px; width: 100%; padding: 40px; }
        
        .pop-card { background: white; border-radius: 20px; padding: 30px; border: none; box-shadow: 0 10px 30px rgba(0,0,0,0.05); margin-bottom: 30px; }
        .pop-input { transition: 0.3s; background: #f8f9fa; border: 1px solid #dee2e6; border-radius: 10px; margin-bottom: 15px; }
        .pop-input:focus-within { transform: translateY(-3px); border-color: var(--accent-blue); background: white; }
        .form-control { border: none !important; background: transparent !important; padding: 12px; box-shadow: none !important; }
        .btn-pay { background: var(--accent-blue); color: white; width: 100%; padding: 12px; border-radius: 10px; font-weight: bold; border: none; }
    </style>
</head>
<body>
    <div id="sidebar">
        <div class="p-4 text-center"><h4 class="text-primary fw-bold">HostelHub</h4></div>
        <a href="studentDashboard.jsp"><i class="fas fa-home me-2"></i> Dashboard</a>
        <a href="fees.jsp" class="active"><i class="fas fa-wallet me-2"></i> Fees & Payments</a>
        <a href="viewMessMenu.jsp"><i class="fas fa-utensils me-2"></i> Mess Menu</a>
    </div>

    <div id="content">
        <h2 class="fw-bold mb-4">Fee Management</h2>

        <div class="pop-card">
            <h5 class="fw-bold mb-3"><i class="fas fa-credit-card text-primary me-2"></i> Pay Outstanding Fees</h5>
            <form action="PaymentServlet" method="POST">
                <div class="row">
                    <div class="col-md-6">
                        <label class="small fw-bold text-muted">SELECT CATEGORY</label>
                        <div class="pop-input">
                            <select name="type" class="form-control"><option>Hostel Sem 2 Fee</option><option>Mess Monthly Fee</option></select>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <label class="small fw-bold text-muted">AMOUNT (INR)</label>
                        <div class="pop-input"><input type="text" class="form-control" value="45000" readonly></div>
                    </div>
                </div>
                <button type="submit" class="btn-pay">Proceed to Payment</button>
            </form>
        </div>

        <div class="pop-card">
            <h5 class="fw-bold mb-3"><i class="fas fa-history text-primary me-2"></i> Recent Transactions</h5>
            <table class="table table-hover">
                <thead class="table-light">
                    <tr><th>Date</th><th>ID</th><th>Description</th><th>Amount</th><th>Status</th></tr>
                </thead>
                <tbody>
                    <tr><td>01 Feb 2026</td><td>#TRX101</td><td>Hostel Sem 1</td><td>₹ 45,000</td><td><span class="badge bg-success">Paid</span></td></tr>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>