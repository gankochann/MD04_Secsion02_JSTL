<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="java.util.List" %>
<%@ page import="com.data.session02.Product" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
</head>
<body>
<a href="index02.jsp" style="text-decoration: none ; width: 150px ; height: 30px ; text-align: center;
border-radius: 5px ;background-color: blue ; color:white"
>ADD PRODUCT</a>
<table border="2px">
    <tr>
        <th>ID</th>
        <th>NAME</th>
        <th>DESC</th>
        <th>PRICE</th>
        <th>IMG</th>
        <th>ACTION</th>
    </tr>
    <c:forEach items="${productList}" var="p">
        <tr>
            <td>${p.id}</td>
            <td>${p.name}</td>
            <td>${p.description}</td>
            <td>${p.price}</td>
            <td><img width="100" src="${p.url}" alt=""></td>
            <td>
                <a href="product-delete?id=${p.id}">Xóa</a>
            </td>
        </tr>
    </c:forEach>
</table>
</body>
</html>
