<%@ page import="java.util.*" %>
<%@ page import="com.ttd.model.Pilgrim" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Pilgrim List</title>
</head>
<body>
<h2 align="center">Pilgrim List</h2>
<div align="center">
    <a href="pilgrims/add_pilgrim.jsp">Add New Pilgrim</a>
    <br><br>
    <table border="1" cellpadding="8" cellspacing="0">
        <tr>
            <th>ID</th><th>Name</th><th>Age</th><th>Gender</th>
            <th>Phone</th><th>Email</th><th>City</th><th>Actions</th>
        </tr>
        <%
            List<Pilgrim> list = (List<Pilgrim>) request.getAttribute("pilgrims");
            if (list != null && !list.isEmpty()) {
                for (Pilgrim p : list) {
        %>
        <tr>
            <td><%=p.getId()%></td>
            <td><%=p.getName()%></td>
            <td><%=p.getAge()%></td>
            <td><%=p.getGender()%></td>
            <td><%=p.getPhone()%></td>
            <td><%=p.getEmail()%></td>
            <td><%=p.getCity()%></td>
            <td>
                <a href="../pilgrim?action=edit&id=<%=p.getId()%>">Edit</a> |
                <a href="../pilgrim?action=delete&id=<%=p.getId()%>" onclick="return confirm('Are you sure?');">Delete</a>
            </td>
        </tr>
        <%
                }
            } else {
        %>
        <tr><td colspan="8" align="center">No pilgrims found.</td></tr>
        <% } %>
    </table>
    <br><a href="../dashboard.jsp">Back to Dashboard</a>
</div>
</body>
</html>
