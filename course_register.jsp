<%@ page import="db.DBConnection,java.sql.*" %>

<%

if(session.getAttribute("student_id") == null){
    response.sendRedirect("login.jsp");
    return;
}

int student_id = (int) session.getAttribute("student_id");
String student_name = (String) session.getAttribute("student_name");

String cid = request.getParameter("cid");
String message = "";
String courseName = "";
%>

<html>
<head>
<title>Course Registration</title>
<link rel="stylesheet" href="css/style.css">
</head>

<body class="courses-bg">

<div class="menu">
<a href="index.jsp">Home</a>
<a href="courses.jsp">Courses</a>
<a href="logout.jsp">Logout</a>
</div>

<h2 style="text-align:center;color:white;">Course Registration</h2>


<h3 style="text-align:center;color:white;">
Welcome, <%= student_name %>
</h3>

<%
try
{
    Connection con = DBConnection.getConnection();

    
    PreparedStatement ps1 = con.prepareStatement(
    "SELECT course_name FROM courses WHERE course_id=?");

    ps1.setInt(1, Integer.parseInt(cid));
    ResultSet rs = ps1.executeQuery();

    if(rs.next())
    {
        courseName = rs.getString("course_name");
    }

    
    if(request.getParameter("submit") != null)
    {
        PreparedStatement ps2 = con.prepareStatement(
        "INSERT INTO registrations(student_id,course_id) VALUES(?,?)");

        ps2.setInt(1, student_id);  
        ps2.setInt(2, Integer.parseInt(cid));

        ps2.executeUpdate();

        message = "Course Registered Successfully!";
    }

}
catch(Exception e)
{
    message = "Error: " + e.getMessage();
}
%>

<div class="form-box">

<form method="post">

Course ID:
<input type="text" value="<%= cid %>" readonly>

Course Name:
<input type="text" value="<%= courseName %>" readonly>

<button type="submit" name="submit">Confirm Registration</button>

</form>

</div>


<% if(!message.equals("")) { %>
<p style="text-align:center;color:white;font-size:18px;">
<%= message %>
</p>
<% } %>

</body>
</html>