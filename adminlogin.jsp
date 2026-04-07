<%@ page import="db.DBConnection,java.sql.*" %>

<%
String message = "";

String username = request.getParameter("username");
String password = request.getParameter("password");

if(username != null && password != null)
{
    try
    {
        // TEMP (if still hardcoded)
        if(username.equals("admin") && password.equals("admin123"))
        {
            session.setAttribute("admin", username);
            response.sendRedirect("admin.jsp");
            return;
        }
        else
        {
            message = "Invalid Username or Password!";
        }

    }
    catch(Exception e)
    {
        message = "Error: " + e.getMessage();
    }
}
%>

<html>
<head>
<title>Admin Login</title>
<link rel="stylesheet" href="css/style.css">
</head>

<body class="admin-bg">


<div class="menu">
    <span style="color:white;font-weight:bold;">Admin Login</span>
</div>

<h2 style="color:white;text-align:center;">Admin Login</h2>


<% if(!message.equals("")) { %>
<p style="color:red;text-align:center;font-size:18px;">
<%= message %>
</p>
<% } %>

<div class="form-box">

<form method="post" action="adminlogin.jsp" autocomplete="off">

    Username:
   <input type="text" name="username" required autocomplete="off">

    Password:
    <input type="password" name="password" required autocomplete="new-password">

    <button type="submit">Login</button>

</form>

</div>

</body>
</html>