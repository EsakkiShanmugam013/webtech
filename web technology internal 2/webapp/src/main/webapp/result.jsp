<!-- =========================
3. result.jsp
========================= -->

<%@ page import="java.sql.*" %>

<html>
<head>
    <title>Exam Result</title>
</head>

<body>

<%

if(session.getAttribute("user") == null)
{
    response.sendRedirect("login.jsp");
}

int score = 0;

try
{
    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/onlineexam",
        "root",
        "1234"
    );

    Statement st = con.createStatement();

    ResultSet rs = st.executeQuery("select * from questions");

    while(rs.next())
    {
        int qid = rs.getInt("qid");

        String correctAnswer = rs.getString("answer");

        String studentAnswer =
        request.getParameter("q" + qid);

        if(studentAnswer != null &&
           studentAnswer.equals(correctAnswer))
        {
            score++;
        }
    }

    con.close();
}
catch(Exception e)
{
    out.println(e);
}

%>

<h2>Exam Finished</h2>

<h3>
Student:
<%= session.getAttribute("user") %>
</h3>

<h3>
Your Score:
<%= score %>
</h3>

<%

session.invalidate();

%>

<a href="login.jsp">
Logout
</a>

</body>
</html>