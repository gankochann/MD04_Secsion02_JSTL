<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
</head>
<body>
<a href="/product" style="text-decoration: none ; width: 200px ; height: 30px ; text-align: center;
border-radius: 5px ;background-color: blue ; color:white"
>BACK</a>
<form action="/productAdd" method="post" style="border: 1px solid black ;width: 300px ; text-align: center ;
padding: 10px ; margin: 10px">
    <label>MA SAN PHAM </label><br>
    <input name="id" style="width: 280px ; height: 30px ; padding: 10px; margin: 10px"><br>
    <label>TEN SAN PHAM</label><br>
    <input name="name" style="width: 280px ; height: 30px ; padding: 10px; margin: 10px">
    <label>MO TA SAN PHAM</label><br>
    <input name="desc" style="width: 280px ; height: 30px ; padding: 10px; margin: 10px"><br>
    <label>GIA</label><br>
    <input name="price" style="width: 280px ; height: 30px ; padding: 10px; margin: 10px"><br>
    <label>URL</label><br>
    <input name="url" style="width: 280px ; height: 30px ; padding: 10px; margin: 10px">
    <button style="width: 280px ; text-align: center ; margin: 10px; border: none; height: 30px;
background-color: green ; color: white ; border-radius: 5px" >THEM SAN PHAM</button>
</form>
</body>
</html>
