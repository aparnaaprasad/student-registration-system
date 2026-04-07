<%
session.invalidate();   // destroy session
response.sendRedirect("login.jsp");  // go to login page
%>