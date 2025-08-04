<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
</head>
<body>
<form action="/computer" method="post" style="border: 1px solid black ;width: 300px ; text-align: center ;
padding: 10px ; margin: 10px">
    <label>FIRST NUMBER </label><br>
    <input name="first_number" style="width: 280px ; height: 30px ; padding: 10px; margin: 10px"><br>
    <label>SECOND NUMBER</label><br>
    <input name="second_number" style="width: 280px ; height: 30px ; padding: 10px; margin: 10px">
    <label>PHEP TINH</label><br>
    <select name="operator" style="width: 280px ; height: 30px">
        <option value="+">CONG</option>
        <option value="-">TRU</option>
        <option value="*">NHAN</option>
        <option value=":">CHIA</option>
    </select>
    <button style="width: 280px ; text-align: center ; margin: 10px; border: none; height: 30px;
background-color: green ; color: white ; border-radius: 5px" >TINH TOAN</button>
</form>
<div>
    <b>KET QUA TINH TOAN</b>
    <p>ket qua :<c:out value="${result}" /></p>
</div>
</body>
</html>
