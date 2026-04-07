<%@ page import="db.DBConnection,java.sql.*" %>

<%
String message = "";

String username = request.getParameter("username");
String password = request.getParameter("password");

if(username != null && !username.equals(""))
{
    try
    {
        Connection con = DBConnection.getConnection();

        PreparedStatement ps = con.prepareStatement(
        "SELECT * FROM students WHERE username=? AND password=?");

        ps.setString(1, username);
        ps.setString(2, password);

        ResultSet rs = ps.executeQuery();

        if(rs.next())
        {
            
            int id = rs.getInt("id");
            String name = rs.getString("name");

            
            session.setAttribute("student_id", id);
            session.setAttribute("student_name", name);

            response.sendRedirect("courses.jsp");
            return;
        }
        else
        {
            message = "Invalid Username or Password";
        }

    }
    catch(Exception e)
    {
        message = e.toString();
    }
}
%>

<html>
<head>
<title>Student Login</title>
<link rel="stylesheet" href="css/style.css">
</head>

<body class="login-bg">

<div class="menu">

<a href="index.jsp">Home</a>
<a href="register.jsp">Register</a>
<a href="login.jsp">Login</a>
<a href="courses.jsp">Courses</a>

</div>

<h2>Sign In</h2>

<% if(!message.equals("")) { %>
<p style="color:rgb(68, 177, 183);text-align:center;font-size:18px;">
<%= message %>
</p>
<% } %>

<div class="form-box">


<form method="post" action="login.jsp" autocomplete="off">

Username:
<input type="text" name="username" required autocomplete="off">

Password:
<input type="password" name="password" required autocomplete="new-password">

<button type="submit">Login</button>

<p style="text-align:center;margin-top:10px;color:white;">
Don't have an account?
<a href="register.jsp" style="color:#115a66;font-weight:bold;">Sign Up</a>
</p>

</form>

</div>

</body>
</html>