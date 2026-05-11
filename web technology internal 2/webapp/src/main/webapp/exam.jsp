<!-- =========================
2. exam.jsp
========================= -->

<%@ page import="java.sql.*" %>

<html>
<head>
    <title>Online Exam</title>
</head>

<body>

<%

if(session.getAttribute("user") == null)
{
    response.sendRedirect("login.jsp");
}

%>

<h2>Online Examination</h2>

<form action="result.jsp" method="post">

<%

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

%>

<p>

<b>
<%= rs.getInt("qid") %>.
<%= rs.getString("question") %>
</b>

</p>

<input type="radio"
name="q<%= rs.getInt("qid") %>"
value="<%= rs.getString("option1") %>">

<%= rs.getString("option1") %>

<br>

<input type="radio"
name="q<%= rs.getInt("qid") %>"
value="<%= rs.getString("option2") %>">

<%= rs.getString("option2") %>

<br>

<input type="radio"
name="q<%= rs.getInt("qid") %>"
value="<%= rs.getString("option3") %>">

<%= rs.getString("option3") %>

<br>

<input type="radio"
name="q<%= rs.getInt("qid") %>"
value="<%= rs.getString("option4") %>">

<%= rs.getString("option4") %>

<br><br>

<%

    }

    con.close();
}
catch(Exception e)
{
    out.println(e);
}

%>

<input type="submit" value="Submit Exam">

</form>

</body>
</html>