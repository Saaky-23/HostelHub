<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>HostelHub - Smart Hostel Management</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body{
            font-family: Arial, sans-serif;
        }

        .hero{
            background: linear-gradient(135deg,#0d6efd,#0a58ca);
            color:white;
            padding:100px 20px;
            text-align:center;
        }

        .feature-card{
            border-radius:15px;
            box-shadow:0 4px 12px rgba(0,0,0,0.1);
            transition:0.3s;
        }

        .feature-card:hover{
            transform:translateY(-5px);
        }

        footer{
            background:#222;
            color:white;
            padding:15px;
            text-align:center;
        }
    </style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-dark bg-dark px-4">
    <span class="navbar-brand fw-bold">HostelHub</span>

    <div>
        <a href="login.jsp" class="btn btn-light me-2">Login</a>
        <a href="register.jsp" class="btn btn-warning">Register</a>
    </div>
</nav>


<!-- Hero Section -->
<section class="hero">
    <h1 class="display-4 fw-bold">Smart Hostel Management System</h1>
    <p class="lead">Manage attendance, rooms, fees, complaints & mess digitally</p>
    <a href="login.jsp" class="btn btn-light btn-lg mt-3">Get Started</a>
</section>


<!-- Features -->
<div class="container my-5">

    <h2 class="text-center mb-5">System Features</h2>

    <div class="row g-4">

        <!-- Student -->
        <div class="col-md-4">
            <div class="card feature-card p-4 text-center">
                <h4>Student</h4>
                <p>
                    Attendance<br>
                    Leave Request<br>
                    Fees Payment<br>
                    Complaints<br>
                    Mess Menu
                </p>
            </div>
        </div>

        <!-- Warden -->
        <div class="col-md-4">
            <div class="card feature-card p-4 text-center">
                <h4>Warden</h4>
                <p>
                    Monitor Attendance<br>
                    Approve Leaves<br>
                    Resolve Complaints<br>
                    Post Notices
                </p>
            </div>
        </div>

        <!-- Admin -->
        <div class="col-md-4">
            <div class="card feature-card p-4 text-center">
                <h4>Admin</h4>
                <p>
                    Manage Users<br>
                    Allocate Rooms<br>
                    Fees Structure<br>
                    Reports & Analytics
                </p>
            </div>
        </div>

    </div>
</div>


<!-- Footer -->
<footer>
    © 2026 HostelHub | BCA Final Year Project
</footer>

</body>
</html>
