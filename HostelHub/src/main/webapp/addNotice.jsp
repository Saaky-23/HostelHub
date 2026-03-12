<!DOCTYPE html>
<html>
<head>
    <title>Post Notice</title>
</head>
<body>

<h2>Post Notice</h2>

<form action="add-notice" method="post">

    Title:<br>
    <input type="text" name="title" required><br><br>

    Message:<br>
    <textarea name="message" rows="5" cols="40" required></textarea><br><br>

    <button type="submit">Post Notice</button>

</form>

<br>
<a href="adminDashboard.jsp">Back</a>

</body>
</html>
