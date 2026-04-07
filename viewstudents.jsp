<%@ page import="db.DBConnection,java.sql.*" %>

<%

String admin = (String)session.getAttribute("admin");

if(admin == null)
{
    response.sendRedirect("adminlogin.jsp");
    return;
}
%>

<html>
<head>
<title>Registered Students</title>
<link rel="stylesheet" href="css/style.css">
</head>

<body class="admin-bg">


<%@ include file="admin_navbar.jsp" %>

<h2 style="color:white;text-align:center;">Registered Students</h2>

<table border="1" align="center" 
style="color:white;background:rgba(0,0,0,0.6);padding:10px;">

<tr>
<th>Student ID</th>
<th>Student Name</th>
<th>Course Name</th>
</tr>

<%
try
{
    Connection con = DBConnection.getConnection();

    PreparedStatement ps = con.prepareStatement(
    "SELECT s.id, s.name, c.course_name " +
    "FROM registrations r " +
    "JOIN students s ON r.student_id = s.id " +
    "JOIN courses c ON r.course_id = c.course_id");

    ResultSet rs = ps.executeQuery();

    while(rs.next())
    {
%>

<tr>
    <td><%= rs.getInt("id") %></td>
    <td><%= rs.getString("name") %></td>
    <td><%= rs.getString("course_name") %></td>
</tr>

<%
    }
}
catch(Exception e)
{
%>

<tr>
<td colspan="3" style="text-align:center;color:red;">
Error: <%= e.getMessage() %>
</td>
</tr>

<%
}
%>

</table>

</body>
</html>