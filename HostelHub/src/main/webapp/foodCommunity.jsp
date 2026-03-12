<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.hostelhub.util.DBConnection" %>

<%
    String userEmail = (String) session.getAttribute("user");
    String role = (String) session.getAttribute("role");

    if (userEmail == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Food Community | HostelHub</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    
    <style>
        :root { --sidebar-bg: #1a252f; --accent-blue: #3498db; }
        body { background-color: #f4f7f6; display: flex; margin: 0; font-family: 'Segoe UI', sans-serif; height: 100vh; overflow: hidden; }
        
        /* SIDEBAR */
        #sidebar { min-width: 250px; background: var(--sidebar-bg); min-height: 100vh; color: white; position: fixed; }
        #sidebar a { padding: 15px 25px; display: block; color: #adb5bd; text-decoration: none; border-left: 4px solid transparent; }
        #sidebar a.active { background: #2c3e50; color: white; border-left: 4px solid var(--accent-blue); }
        
        /* CONTENT AREA */
        #content { margin-left: 250px; width: 100%; padding: 30px; display: flex; flex-direction: column; }
        
        /* CHATBOX UI */
        .chat-container {
            background: white; border-radius: 20px; flex-grow: 1;
            display: flex; flex-direction: column; box-shadow: 0 10px 30px rgba(0,0,0,0.05);
            overflow: hidden; max-height: 80vh;
        }
        .chat-header { padding: 15px 25px; border-bottom: 1px solid #eee; background: white; }
        .chat-messages { flex-grow: 1; overflow-y: auto; padding: 20px; background: #f9fbff; }
        
        /* MESSAGE BUBBLES */
        .msg { margin-bottom: 20px; max-width: 75%; }
        .msg-content { padding: 12px 18px; border-radius: 18px; position: relative; font-size: 0.95rem; }
        .msg-received .msg-content { background: white; color: #333; border: 1px solid #eee; border-top-left-radius: 2px; }
        .msg-sent { margin-left: auto; }
        .msg-sent .msg-content { background: var(--accent-blue); color: white; border-top-right-radius: 2px; }
        
        .msg-user { font-weight: bold; font-size: 0.75rem; margin-bottom: 4px; display: block; color: #777; }
        .msg-sent .msg-user { text-align: right; }

        /* INPUT AREA */
        .chat-input { padding: 20px; background: white; border-top: 1px solid #eee; }
        .input-group { background: #f1f3f4; border-radius: 30px; padding: 5px 15px; }
        .input-group input { border: none; background: transparent; padding: 10px; box-shadow: none !important; }
        
        /* HISTORY TAB STYLE */
        .history-card { border-radius: 15px; border: none; transition: 0.3s; margin-bottom: 15px; border-left: 4px solid var(--accent-blue); }
        
        .nav-pills .nav-link { border-radius: 50px; padding: 8px 20px; font-weight: 600; }
    </style>
</head>
<body>

    <nav id="sidebar">
        <div class="p-4 text-center"><h4 class="text-primary fw-bold">HostelHub</h4></div>
        <ul class="list-unstyled mt-3">
            <li><a href="studentDashboard.jsp"><i class="bi bi-grid-1x2-fill me-2"></i> Dashboard</a></li>
            <li><a href="fees.jsp"><i class="bi bi-credit-card-fill me-2"></i> Fees</a></li>
            <li><a href="viewMessMenu.jsp"><i class="bi bi-utensils me-2"></i> Mess Menu</a></li>
            <li><a href="foodCommunity.jsp" class="active"><i class="bi bi-chat-left-dots-fill me-2"></i> Food Community</a></li>
            <li><a href="feedback.jsp"><i class="bi bi-star-fill me-2"></i> Official Feedback</a></li>
        </ul>
    </nav>

    <div id="content">
        <div class="d-flex justify-content-between align-items-center mb-3">
            <h3 class="fw-bold m-0 text-dark">Mess Experience</h3>
            <ul class="nav nav-pills bg-white p-1 rounded-pill shadow-sm" id="pills-tab" role="tablist">
                <li class="nav-item">
                    <button class="nav-link active" data-bs-toggle="pill" data-bs-target="#pills-feed"><i class="bi bi-people me-1"></i> Community Chat</button>
                </li>
                <li class="nav-item">
                    <button class="nav-link" data-bs-toggle="pill" data-bs-target="#pills-history"><i class="bi bi-clock-history me-1"></i> My History</button>
                </li>
            </ul>
        </div>

        <div class="tab-content flex-grow-1" id="pills-tabContent">
            
            <div class="tab-pane fade show active h-100" id="pills-feed">
                <div class="chat-container">
                    <div class="chat-header">
                        <span class="badge bg-success-subtle text-success border border-success-subtle rounded-pill">Live Feed</span>
                    </div>
                    
                    <div class="chat-messages" id="messageContainer">
                        <% 
                            try {
                                Connection con = DBConnection.getConnection();
                                PreparedStatement ps = con.prepareStatement("SELECT * FROM food_reviews ORDER BY created_at ASC");
                                ResultSet rs = ps.executeQuery();
                                while(rs.next()){
                                    String email = rs.getString("email");
                                    String shortName = email.split("@")[0];
                                    boolean isMe = email.equals(userEmail);
                        %>
                        <div class="msg <%= isMe ? "msg-sent" : "msg-received" %>">
                            <span class="msg-user"><%= isMe ? "You" : shortName %> • <%= rs.getInt("rating") %> ⭐</span>
                            <div class="msg-content shadow-sm">
                                <%= rs.getString("comment") %>
                            </div>
                        </div>
                        <% } con.close(); } catch(Exception e){ e.printStackTrace(); } %>
                    </div>

                    <% if ("student".equalsIgnoreCase(role)) { %>
                    <div class="chat-input">
                        <form action="postReview" method="post">
                            <div class="row g-2">
                                <div class="col-auto">
                                    <select name="rating" class="form-select border-0 bg-light rounded-pill">
                                        <option value="5">5 ⭐</option><option value="4">4 ⭐</option>
                                        <option value="3" selected>3 ⭐</option><option value="2">2 ⭐</option>
                                        <option value="1">1 ⭐</option>
                                    </select>
                                </div>
                                <div class="col">
                                    <div class="input-group">
                                        <input type="text" name="comment" class="form-control" placeholder="Share your thoughts on today's food..." required>
                                        <button type="submit" class="btn btn-primary rounded-circle ms-2 shadow-sm"><i class="bi bi-send-fill"></i></button>
                                    </div>
                                </div>
                            </div>
                        </form>
                    </div>
                    <% } %>
                </div>
            </div>

            <div class="tab-pane fade" id="pills-history">
                <div class="overflow-auto" style="max-height: 75vh; padding-right: 10px;">
                    <% 
                        try {
                            Connection con = DBConnection.getConnection();
                            PreparedStatement ps = con.prepareStatement("SELECT * FROM food_reviews WHERE email=? ORDER BY created_at DESC");
                            ps.setString(1, userEmail);
                            ResultSet rs = ps.executeQuery();
                            while(rs.next()){
                    %>
                    <div class="card history-card shadow-sm p-3">
                        <div class="d-flex justify-content-between">
                            <span class="text-muted small"><%= rs.getTimestamp("created_at") %></span>
                            <div class="text-warning">
                                <% for(int i=0; i<rs.getInt("rating"); i++) { %><i class="bi bi-star-fill small"></i><% } %>
                            </div>
                        </div>
                        <p class="mt-2 mb-0 fw-bold">"<%= rs.getString("comment") %>"</p>
                    </div>
                    <% } con.close(); } catch(Exception e){ e.printStackTrace(); } %>
                </div>
            </div>

        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Auto-scroll chat to bottom
        const msgContainer = document.getElementById('messageContainer');
        msgContainer.scrollTop = msgContainer.scrollHeight;
    </script>
</body>
</html>