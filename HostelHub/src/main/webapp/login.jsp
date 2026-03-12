<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Login | HostelHub Portal</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <style>
        body { 
            background: #1a252f; 
            height: 100vh; 
            display: flex; 
            align-items: center; 
            font-family: 'Inter', sans-serif;
        }
        .login-card { 
            border: none; 
            border-radius: 20px; 
            overflow: hidden; 
            box-shadow: 0 15px 35px rgba(0,0,0,0.5);
        }
        .login-brand { 
            background: #141c24; 
            color: white; 
            display: flex; 
            flex-direction: column; 
            justify-content: center; 
            border-right: 1px solid rgba(255,255,255,0.1);
        }

        /* --- THE "POP" ANIMATION LOGIC --- */
        .input-group {
            transition: all 0.3s ease;
            border-radius: 10px;
            border: 1px solid #eee;
            background: #f8f9fa;
        }

        /* When you hover or click the input, the whole bar "pops" */
        .input-group:focus-within {
            transform: translateY(-3px); /* Lifts the bar up */
            box-shadow: 0 10px 20px rgba(52, 152, 219, 0.2); /* Adds a blue glow */
            border-color: #3498db;
        }

        .form-control { 
            border: none !important; /* Remove default borders to let the group pop */
            background: transparent !important;
            padding: 12px; 
        }

        .form-control:focus {
            box-shadow: none !important;
        }

        .btn-theme {
            background: #3498db;
            color: white;
            border: none;
            padding: 12px;
            border-radius: 10px;
            transition: 0.3s;
        }

        .btn-theme:hover {
            background: #2980b9;
            transform: scale(1.02); /* Button pops out slightly on hover */
            box-shadow: 0 5px 15px rgba(52, 152, 219, 0.4);
        }
    </style>
</head>
<body>

<div class="container">
    <div class="row justify-content-center">
        <div class="col-lg-10">
            <div class="card login-card shadow-lg">
                <div class="row g-0">
                    <div class="col-md-5 login-brand p-5 text-center d-none d-md-flex">
                        <i class="bi bi-buildings display-1 mb-4 text-primary"></i>
                        <h2 class="fw-bold">HostelHub</h2>
                        <p class="opacity-75">Management System</p>
                    </div>
                    
                    <div class="col-md-7 p-5 bg-white">
                        <h3 class="fw-bold mb-4 text-dark">Welcome Back</h3>
                        
                        <form action="loginProcess" method="POST">
                            <div class="mb-3">
                                <label class="small fw-bold text-muted">EMAIL ADDRESS</label>
                                <div class="input-group">
                                    <span class="input-group-text bg-transparent border-0"><i class="bi bi-envelope text-primary"></i></span>
                                    <input type="email" name="email" class="form-control" placeholder="name@college.edu" required>
                                </div>
                            </div>
                            
                            <div class="mb-4">
                                <label class="small fw-bold text-muted">PASSWORD</label>
                                <div class="input-group">
                                    <span class="input-group-text bg-transparent border-0"><i class="bi bi-lock text-primary"></i></span>
                                    <input type="password" name="password" class="form-control" placeholder="••••••••" required>
                                </div>
                            </div>

                            <input type="submit" value="Login to Portal" class="btn btn-theme w-100 fw-bold shadow-sm">
                            
                            <div class="text-center mt-4">
                                <a href="signup.jsp" class="text-decoration-none small text-muted">New student? <span class="text-primary fw-bold">Request Access</span></a>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

</body>
</html>