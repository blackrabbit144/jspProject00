<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page import="java.util.Date"%>
<%@ page import="common.Person"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>JSTL - set 1</title>
</head>
<body>
	<!-- 変数宣言 -->
	<c:set var="directVar" value="100" />
	<c:set var="elVar" value="${directVar mod 5}" />
	<c:set var="expVar" value="<%= new Date() %>" />
	<c:set var="betweenVar">変数の値設定</c:set>
	
	<h4>javabeans生成１ー生成者使用</h4>
	<c:set var="personVar1" value='<%= new Person("ひろし", 50) %>' scope="request" />
	<ul>
		<li>名前：${ requestScope.personVar1.name }</li>
		<li>歳：${ personVar1.age}</li>
	</ul>
	
	<h4>javabeans生成２ー target, property 使用</h4>
	<c:set var="personVar2" value="<%= new Person() %>" scope="request" />
	<c:set target="${personVar2}" property="name" value="弘和" />
	<c:set target="${personVar2}" property="age" value="60" />
	<ul>
		<li>名前：${ personVar2.name }</li>
		<li>歳：${requestScope.personVar2.age}</li>
	</ul>
	
	<h4>Listコレクションを使用する</h4>
</body>
</html>
