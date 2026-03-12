<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Request Leave | HostelHub</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <style>
        .booking-card { border: none; border-radius: 20px; overflow: hidden; }
        .date-input { border: 1px solid #eee; border-radius: 10px; padding: 12px; }
        .reason-box { border: 1px solid #eee; border-radius: 10px; resize: none; }
    </style>
</head>
<body class="bg-light">

<div class="container py-5">
    <div class="card booking-card shadow-lg mx-auto" style="max-width: 600px;">
        <div class="card-header bg-primary text-white p-4 border-0">
            <h4 class="mb-0 fw-bold"><i class="bi bi-calendar2-check me-2"></i>Apply for Leave</h4>
            <p class="small mb-0 opacity-75">Your request will be sent to the Warden for approval.</p>
        </div>
        <div class="card-body p-4">
            <form action="SubmitLeaveServlet" method="POST">
                <div class="row g-3 mb-4">
                    <div class="col-md-6">
                        <label class="small fw-bold text-muted">FROM DATE</label>
                        <input type="date" name="from_date" class="form-control date-input bg-light" required>
                    </div>
                    <div class="col-md-6">
                        <label class="small fw-bold text-muted">TO DATE</label>
                        <input type="date" name="to_date" class="form-control date-input bg-light" required>
                    </div>
                </div>

                <div class="mb-4">
                    <label class="small fw-bold text-muted">REASON FOR LEAVE</label>
                    <textarea name="reason" class="form-control reason-box bg-light" rows="4" placeholder="e.g. Going home for festival / Medical emergency..." required></textarea>
                </div>

                <button type="submit" class="btn btn-primary w-100 py-3 fw-bold rounded-pill shadow">
                    Submit Request <i class="bi bi-send-fill ms-2"></i>
                </button>
                <a href="studentDashboard.jsp" class="btn btn-link w-100 text-muted text-decoration-none mt-2">Go Back</a>
            </form>
        </div>
    </div>
</div>
</body>
</html>