<!-- =========================
1. login.jsp
========================= -->

<%@ page import="java.sql.*" %>

<html>
<head>
    <title>Online Exam Login</title>
</head>

<body>

<h2>Student Login</h2>

<form method="post">

    Username:
    <input type="text" name="username" required>
    <br><br>

    Password:
    <input type="password" name="password" required>
    <br><br>

    <input type="submit" value="Login">

</form>

<%

String uname = request.getParameter("username");
String pass = request.getParameter("password");

if(uname != null && pass != null)
{
    try
    {
        Class.forName("com.mysql.cj.jdbc.Driver");

        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/onlineexam",
            "root",
            "1234"
        );

        PreparedStatement ps = con.prepareStatement(
            "select * from students where username=? and password=?"
        );

        ps.setString(1, uname);
        ps.setString(2, pass);

        ResultSet rs = ps.executeQuery();

        if(rs.next())
        {
            session.setAttribute("user", uname);

            response.sendRedirect("exam.jsp");
        }
        else
        {
            out.println("<h3>Invalid Login</h3>");
        }

        con.close();
    }
    catch(Exception e)
    {
        out.println(e);
    }
}

%>

</body>
</html>