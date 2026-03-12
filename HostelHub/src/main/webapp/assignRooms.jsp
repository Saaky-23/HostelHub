<%@ page import="java.sql.*, com.hostelhub.util.DBConnection" %>
<!DOCTYPE html>
<html>
<head>
    <title>Assign Rooms | HostelHub</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
</head>
<body class="bg-light">
    <div class="container py-5">
        <div class="row">
            <div class="col-md-4">
                <div class="card shadow-sm border-0 mb-4">
                    <div class="card-header bg-success text-white">New Assignment</div>
                    <div class="card-body">
                        <form action="assignRoomAction" method="post">
                            <label class="small fw-bold">Student Email</label>
                            <input type="email" name="email" class="form-control mb-3" required>
                            
                            <label class="small fw-bold">Floor</label>
                            <select name="floor" class="form-select mb-3">
                                <option>1st Floor</option>
                                <option>2nd Floor</option>
                                <option>3rd Floor</option>
                                <option>4rd Floor</option>
                                <option>5rd Floor</option>
                            </select>
                            
                            <label class="small fw-bold">Room Number</label>
                            <input type="text" name="roomNo" class="form-control mb-3" placeholder=" ">
                            
                            <button class="btn btn-success w-100 fw-bold">Assign Room</button>
                        </form>
                    </div>
                </div>
            </div>

            <div class="col-md-8">
                <div class="card shadow-sm border-0 p-4">
                    <h5 class="fw-bold mb-3">Current Occupancy</h5>
                    <table class="table table-striped small">
                        <thead>
                            <tr>
                                <th>Email</th>
                                <th>Room</th>
                                <th>Floor</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td>abc123@gmail.com</td>
                                <td>101</td>
                                <td>1st</td>
                                <td><span class="badge bg-success">Occupied</span></td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</body>
</html>