<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Mess Menu | HostelHub</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
    <style>
        :root { --sidebar-bg: #1a252f; --accent-blue: #3498db; }
        body { background-color: #f4f7f6; display: flex; margin: 0; }
        #sidebar { min-width: 250px; background: var(--sidebar-bg); min-height: 100vh; color: white; position: fixed; }
        #sidebar a { padding: 15px 25px; display: block; color: #adb5bd; text-decoration: none; }
        #sidebar a.active { background: #2c3e50; color: white; border-left: 4px solid var(--accent-blue); }
        #content { margin-left: 250px; width: 100%; padding: 40px; }
        .menu-card { background: white; border-radius: 20px; padding: 25px; border: none; box-shadow: 0 8px 20px rgba(0,0,0,0.05); transition: 0.3s; height: 100%; }
        .menu-card:hover { transform: translateY(-5px); border-bottom: 4px solid var(--accent-blue); }
        .meal-icon { font-size: 2rem; color: var(--accent-blue); margin-bottom: 15px; }
    </style>
</head>
<body>
    <div id="sidebar">
        <div class="p-4 text-center"><h4 class="text-primary fw-bold">HostelHub</h4></div>
        <a href="studentDashboard.jsp"><i class="fas fa-home me-2"></i> Dashboard</a>
        <a href="payFees.jsp"><i class="fas fa-credit-card me-2"></i> Pay Fees</a>
        <a href="viewFees.jsp"><i class="fas fa-history me-2"></i> Fee History</a>
        <a href="viewMessMenu.jsp" class="active"><i class="fas fa-utensils me-2"></i> Mess Menu</a>
    </div>
    <div id="content">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2 class="fw-bold">Today's Mess Menu</h2>
            <span class="badge bg-primary px-3 py-2 rounded-pill">Thursday, Feb 12</span>
        </div>
        <div class="row g-4">
            <div class="col-md-4">
                <div class="menu-card text-center">
                    <i class="fas fa-coffee meal-icon"></i>
                    <h5 class="fw-bold">Breakfast</h5>
                    <hr>
                    <p>Aloo Paratha + Curd<br>Tea / Coffee</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="menu-card text-center">
                    <i class="fas fa-sun meal-icon"></i>
                    <h5 class="fw-bold">Lunch</h5>
                    <hr>
                    <p>Jeera Rice + Dal Tadka<br>Mix Veg Sabzi + Roti</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="menu-card text-center">
                    <i class="fas fa-moon meal-icon"></i>
                    <h5 class="fw-bold">Dinner</h5>
                    <hr>
                    <p>Paneer Butter Masala<br>Butter Naan + Gulab Jamun</p>
                </div>
            </div>
        </div>
    </div>
</body>
</html>