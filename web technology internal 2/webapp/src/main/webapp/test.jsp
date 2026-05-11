<%@ page import="java.sql.*" %>

<html>
<body>

<%

try
{
    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/onlineexam",
    "root",
    "1234"
    );

    out.println("Database Connected Successfully");

    con.close();
}
catch(Exception e)
{
    out.println(e);
}

%>

</body>
</html>