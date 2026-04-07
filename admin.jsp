<%@ page import="db.DBConnection,java.sql.*" %>

<%

String admin = (String)session.getAttribute("admin");

if(admin == null)
{
    response.sendRedirect("adminlogin.jsp");
    return;
}

/* MESSAGE */
String message = request.getParameter("msg");

/* FORM HANDLING */
String cname = request.getParameter("cname");
String cduration = request.getParameter("cduration");

if(cname != null && !cname.trim().equals(""))
{
    try
    {
        Connection con = DBConnection.getConnection();

        PreparedStatement ps = con.prepareStatement(
        "INSERT INTO courses(course_name,course_duration) VALUES(?,?)");

        ps.setString(1, cname.trim());
        ps.setString(2, cduration.trim());

        int i = ps.executeUpdate();

        if(i > 0){
            response.sendRedirect("admin.jsp?msg=Course Added Successfully!");
        } else {
            response.sendRedirect("admin.jsp?msg=Failed to add course");
        }

        return; // IMPORTANT
    }
    catch(Exception e)
    {
        response.sendRedirect("admin.jsp?msg=Error: " + e.getMessage());
        return;
    }
}
%>

<html>
<head>
<title>Admin Panel - Add Course</title>
<link rel="stylesheet" href="css/style.css">
</head>

<body class="admin-bg">


<%@ include file="admin_navbar.jsp" %>

<h2 style="color:white;text-align:center;">Add Course</h2>


<% if(message != null) { %>
<p style="color:white;text-align:center;font-size:18px;">
<%= message %>
</p>
<% } %>

<div class="form-box">

<form method="post" action="admin.jsp">

    Course Name:
    <input type="text" name="cname" required>

    Course Duration:
    <input type="text" name="cduration" required>

    <button type="submit">Add Course</button>

</form>

</div>

</body>
</html>