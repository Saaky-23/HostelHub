<%@ page import="java.sql.*" %>
<%@ page import="com.hostelhub.util.DBConnection" %>

<h2>Room Allocation</h2>

<h3>Add Room</h3>

<form action="addRoom" method="post">
Room No: <input type="text" name="room"><br>
Capacity: <input type="number" name="cap"><br>
<button>Add</button>
</form>

<hr>

<h3>Allocate Room</h3>

<form action="allocateRoom" method="post">
Student Email: <input type="text" name="email"><br>
Room No: <input type="text" name="room"><br>
<button>Allocate</button>
</form>
