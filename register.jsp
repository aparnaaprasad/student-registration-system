<%@ page import="db.DBConnection,java.sql.*" %>

<%
String message = "";

String name = request.getParameter("name");
String email = request.getParameter("email");
String username = request.getParameter("username");
String password = request.getParameter("password");

if(name != null && !name.equals(""))
{
    try
    {
        Connection con = DBConnection.getConnection();

        PreparedStatement ps = con.prepareStatement(
        "INSERT INTO students(name,email,username,password) VALUES(?,?,?,?)");

        ps.setString(1,name);
        ps.setString(2,email);
        ps.setString(3,username);
        ps.setString(4,password);

        ps.executeUpdate();

        message = "Registration Successful!";
        

    }
    catch(Exception e)
    {
        message = e.toString();
    }
}
%>

<html>
<head>
<title>Student Registration</title>

<link rel="stylesheet" href="css/style.css">

</head>

<body class="register-bg">

<div class="menu">

<a href="index.jsp">Home</a>
<a href="register.jsp">Register</a>
<a href="login.jsp">Login</a>
<a href="courses.jsp">Courses</a>

</div>

<h2>Sign Up</h2>

<% if(!message.equals("")) { %>
<p style="color:rgb(233, 237, 239);text-align:center;font-size:18px;"><%= message %></p>
<% } %>

<div class="form-box">

<form method="post" action="register.jsp" autocomplete="off">

Name:
<input type="text" name="name" required autocomplete="off">

Email:
<input type="email" name="email" required autocomplete="off">

Username:
<input type="text" name="username" required autocomplete="off">

Password:
<input type="password" name="password" required autocomplete="new-password">

<button type="submit">Register</button>


<p style="text-align:center;margin-top:10px;color:white;">
Already have an account?
<a href="login.jsp" style="color:#9ad3d3;font-weight:bold;">Sign In</a>
</p>

</form>

</div>

</body>
</html>