<%@ page import="db.DBConnection,java.sql.*" %>

<html>
<body>

<h2>Database Connection Test</h2>

<%
try {

    Connection con = DBConnection.getConnection();

    if(con != null) {
        out.println("Database Connected Successfully!");
    } else {
        out.println("Connection Failed!");
    }

} catch(Exception e) {
    out.println("Error: " + e);
}
%>

</body>
</html>