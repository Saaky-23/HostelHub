<%@ page import="java.sql.*, com.hostelhub.util.DBConnection" %>
<!DOCTYPE html>
<html>
<head>
    <title>Room Allocation | HostelHub</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <style>
        .keycard { 
            background: linear-gradient(145deg, #2c3e50, #000000); 
            color: white; 
            border-radius: 25px; 
            position: relative; 
            overflow: hidden; 
        }
        .keycard::after {
            content: ""; position: absolute; top: -50%; right: -20%;
            width: 200px; height: 400px; background: rgba(255,255,255,0.05);
            transform: rotate(45deg);
        }
        .room-number { font-size: 4rem; font-weight: 800; letter-spacing: -2px; }
        .roommate-pill { background: rgba(255,255,255,0.1); border-radius: 10px; }
    </style>
</head>
<body class="bg-light">

<div class="container py-5">
    <div class="row justify-content-center">
        <div class="col-md-5">
            <h5 class="fw-bold mb-4 text-center">Your Housing Details</h5>
            
            <%
                String currentUser = (String) session.getAttribute("user");
                String myRoom = "";
                try {
                    Connection con = DBConnection.getConnection();
                    // 1. Get current student's room
                    PreparedStatement ps = con.prepareStatement("SELECT room_no FROM users WHERE email = ?");
                    ps.setString(1, currentUser);
                    ResultSet rs = ps.executeQuery();
                    if(rs.next()) { myRoom = rs.getString("room_no"); }
            %>

            <div class="card keycard shadow-lg p-4 mb-4">
                <div class="d-flex justify-content-between align-items-start">
                    <div>
                        <small class="text-uppercase opacity-50 fw-bold">Hostel Block A</small>
                        <h2 class="fw-bold mb-0">Premium Wing</h2>
                    </div>
                    <i class="bi bi-person-badge-fill h1 opacity-25"></i>
                </div>
                
                <div class="my-5">
                    <div class="room-number"><%= (myRoom != null) ? myRoom : "N/A" %></div>
                    <span class="badge bg-primary px-3">Standard Occupancy</span>
                </div>

                <div class="d-flex justify-content-between align-items-center mt-4">
                    <div>
                        <small class="d-block opacity-50">Resident</small>
                        <span class="fw-bold"><%= currentUser.split("@")[0] %></span>
                    </div>
                    <div class="text-end">
                        <small class="d-block opacity-50">Floor</small>
                        <span class="fw-bold"><%= (myRoom != null && myRoom.length() > 0) ? myRoom.charAt(0) : "0" %></span>
                    </div>
                </div>
            </div>

            <div class="card border-0 shadow-sm p-4 rounded-4">
                <h6 class="fw-bold mb-3"><i class="bi bi-people me-2"></i>Your Roommates</h6>
                <%
                    if(myRoom != null) {
                        PreparedStatement ps2 = con.prepareStatement("SELECT name FROM users WHERE room_no = ? AND email != ?");
                        ps2.setString(1, myRoom);
                        ps2.setString(2, currentUser);
                        ResultSet rs2 = ps2.executeQuery();
                        boolean hasRoommates = false;
                        while(rs2.next()) {
                            hasRoommates = true;
                %>
                    <div class="roommate-pill p-2 mb-2 d-flex align-items-center">
                        <div class="bg-primary-subtle text-primary rounded-circle p-2 me-3"><i class="bi bi-person"></i></div>
                        <span class="fw-semibold text-dark"><%= rs2.getString("name") %></span>
                    </div>
                <% 
                        }
                        if(!hasRoommates) { out.println("<p class='small text-muted'>No roommates assigned yet.</p>"); }
                    }
                    con.close();
                } catch(Exception e) { out.println("Error: " + e.getMessage()); }
                %>
            </div>
            
            <div class="text-center mt-4">
                <a href="studentDashboard.jsp" class="btn btn-outline-secondary btn-sm rounded-pill px-4">Return to Dashboard</a>
            </div>
        </div>
    </div>
</div>

</body>
</html>