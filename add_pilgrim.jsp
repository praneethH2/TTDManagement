<%@ page import="com.ttd.model.Pilgrim" %>
<%
    Pilgrim p = (Pilgrim) request.getAttribute("pilgrim");
    boolean edit = (p != null);
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title><%= edit ? "Edit Pilgrim" : "Add Pilgrim" %></title>
</head>
<body style="text-align:center; margin-top:50px;">
    <h2><%= edit ? "Edit Pilgrim" : "Add New Pilgrim" %></h2>
    <form action="../pilgrim" method="post">
        <input type="hidden" name="id" value="<%= edit ? p.getId() : "" %>">
        Name: <input type="text" name="name" value="<%= edit ? p.getName() : "" %>" required><br><br>
        Age: <input type="number" name="age" value="<%= edit ? p.getAge() : "" %>" required><br><br>
        Gender: <input type="text" name="gender" value="<%= edit ? p.getGender() : "" %>"><br><br>
        Phone: <input type="text" name="phone" value="<%= edit ? p.getPhone() : "" %>"><br><br>
        Email: <input type="email" name="email" value="<%= edit ? p.getEmail() : "" %>"><br><br>
        City: <input type="text" name="city" value="<%= edit ? p.getCity() : "" %>"><br><br>
        <input type="submit" value="Save">
    </form>
    <br><a href="../pilgrim?action=list">Back</a>
</body>
</html>
