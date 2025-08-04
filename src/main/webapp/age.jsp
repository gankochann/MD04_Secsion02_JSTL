<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
</head>
<body>
<p>Tuoi cua ban la : <c:out value="${age}"/> </p>
<c:if test="${age < 12}">
    <p>ban la tre em</p>
</c:if>
<c:if test="${age >=12 && age <= 18}">
    <p>ban la thieu nien</p>
</c:if>
<c:if test="${age >18}">
    <p>ban la tre vi thanh nien</p>
</c:if>
</body>
</html>
