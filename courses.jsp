<%@ page import="db.DBConnection,java.sql.*" %>

<%

if(session.getAttribute("student_id") == null){
    response.sendRedirect("login.jsp");
    return;
}

String name = (String) session.getAttribute("student_name");
%>

<html>
<head>
<title>Available Courses</title>
<link rel="stylesheet" href="css/style.css">
</head>

<body class="courses-bg">

<div class="menu">

<a href="index.jsp">Home</a>
<a href="courses.jsp">Courses</a>
<a href="logout.jsp">Logout</a>

</div>

<h2 style="color:white;text-align:center;">Available Courses</h2>


<h3 style="color:white;text-align:center;">
Welcome, <%= name %>
</h3>

<br><br>

<table border="1" align="center" 
style="color:white;background:rgba(0,0,0,0.5);padding:10px;">

<tr>
<th>Course ID</th>
<th>Course Name</th>
<th>Duration</th>
<th>Register</th>
</tr>

<%
try
{
    Connection con = DBConnection.getConnection();

    PreparedStatement ps = con.prepareStatement("SELECT * FROM courses");
    ResultSet rs = ps.executeQuery();

    while(rs.next())
    {
%>

<tr>
<td><%= rs.getInt("course_id") %></td>
<td><%= rs.getString("course_name") %></td>
<td><%= rs.getString("course_duration") %></td>

<td>
<a href="course_register.jsp?cid=<%= rs.getInt("course_id") %>" 
style="color:yellow;">
Register
</a>
</td>

</tr>

<%
    }
}
catch(Exception e)
{
%>

<tr>
<td colspan="4" style="color:red;text-align:center;">
Error: <%= e.getMessage() %>
</td>
</tr>

<%
}
%>

</table>

</body>
</html>