<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Fee Settings | HostelHub</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light p-5">
    <div class="container" style="max-width: 800px;">
        <div class="card shadow border-0 p-4">
            <h4 class="fw-bold mb-4 text-center">System Fee Settings</h4>
            <form action="updateFees" method="post">
                <div class="row g-3">
                    <div class="col-md-6">
                        <label class="form-label">Hostel Rent (Per Sem)</label>
                        <div class="input-group">
                            <span class="input-group-text">₹</span>
                            <input type="number" name="rent" class="form-control" value="45000">
                        </div>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Mess Charges (Monthly)</label>
                        <div class="input-group">
                         <span class="input-group-text">₹</span>
                           <input type="number" class="form-control" value="45000">
                      </div>
                    </div>
                    <div class="col-md-12">
                        <label class="form-label">Security Deposit (Refundable)</label>
                        <div class="input-group">
                            <span class="input-group-text">₹</span>
                            <input type="number" name="deposit" class="form-control" value="5000">
                        </div>
                    </div>
                </div>
                <hr class="my-4">
                <div class="d-flex justify-content-between">
                    <a href="adminDashboard.jsp" class="btn btn-outline-secondary">Back</a>
                    <button type="submit" class="btn btn-warning px-5 fw-bold">Save Changes</button>
                </div>
            </form>
        </div>
    </div>
</body>
</html>