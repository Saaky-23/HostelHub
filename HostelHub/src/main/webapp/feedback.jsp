<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Mess Feedback | HostelHub</title>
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
        .btn-submit { background: var(--accent-blue); color: white; border: none; padding: 12px; border-radius: 10px; font-weight: bold; width: 100%; transition: 0.3s; }
        .btn-submit:hover { transform: scale(1.02); background: #2980b9; }
        .star-rating { color: #f1c40f; font-size: 1.2rem; }
    </style>
</head>
<body>
    <div id="sidebar">
        <div class="p-4 text-center"><h4 class="text-primary fw-bold">HostelHub</h4></div>
        <a href="studentDashboard.jsp"><i class="fas fa-home me-2"></i> Dashboard</a>
        <a href="feedback.jsp" class="active"><i class="fas fa-star me-2"></i> Food Feedback</a>
        <a href="foodCommunity.jsp"><i class="fas fa-users me-2"></i> Food Community</a>
        <a href="viewMessMenu.jsp"><i class="fas fa-utensils me-2"></i> Mess Menu</a>
    </div>

    <div id="content">
        <h2 class="fw-bold mb-4">Official Mess Feedback</h2>
        <div class="row">
            <div class="col-md-5">
                <div class="pop-card">
                    <h6 class="fw-bold mb-3">Rate Today's Meal</h6>
                    <form action="FeedbackServlet" method="POST">
                        <label class="small fw-bold text-muted">MEAL TYPE</label>
                        <div class="pop-input">
                            <select name="meal" class="form-control"><option>Breakfast</option><option>Lunch</option><option>Dinner</option></select>
                        </div>
                        <label class="small fw-bold text-muted">RATING (1-5)</label>
                        <div class="pop-input"><input type="number" name="rating" min="1" max="5" class="form-control" placeholder="Enter 1 to 5"></div>
                        <label class="small fw-bold text-muted">COMMENTS</label>
                        <div class="pop-input"><textarea name="comment" class="form-control" rows="3"></textarea></div>
                        <button type="submit" class="btn-submit">Submit Review</button>
                    </form>
                </div>
            </div>
            <div class="col-md-7">
                <div class="pop-card">
                    <h6 class="fw-bold mb-3">Your Feedback History</h6>
                    <table class="table table-sm">
                        <thead><tr><th>Date</th><th>Meal</th><th>Rating</th></tr></thead>
                        <tbody>
                            <tr><td>12 Feb</td><td>Lunch</td><td><span class="star-rating">★★★★☆</span></td></tr>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</body>
</html>