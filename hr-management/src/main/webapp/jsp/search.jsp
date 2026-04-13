<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>HR Management - Search Visitor</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
</head>
<body>

<div class="navbar">
    <a href="${pageContext.request.contextPath}/person">Register</a>
    <a href="${pageContext.request.contextPath}/search" class="active">Search Visitor</a>
</div>

<div class="container">
    <div class="header-banner-placeholder"></div>

    <div class="section-title">Search Visitor</div>

    <form action="${pageContext.request.contextPath}/search" method="get" class="search-bar">
        <label for="searchInput">First name:</label>
        <input type="text" id="searchInput" name="firstName"
               value="${searchName != null ? searchName : ''}"
               placeholder="Type first name...">
        <button type="submit" class="btn btn-search">Search</button>
        <span class="search-hint">(Type First name Visitor and Click Search button)</span>
    </form>

    <c:choose>
        <c:when test="${not empty results}">
            <table class="result-table">
                <thead>
                    <tr>
                        <th>First name</th>
                        <th>Last name</th>
                        <th>Gender</th>
                        <th>Telephone</th>
                        <th>You're in</th>
                        <th>Hobbies</th>
                        <th>Description</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="p" items="${results}">
                        <tr>
                            <td>
                                <a class="link-name"
                                   href="${pageContext.request.contextPath}/person?action=edit&id=${p.personalId}">
                                    ${p.firstName}
                                </a>
                            </td>
                            <td>${p.lastName}</td>
                            <td>${p.gender}</td>
                            <td>${p.mobile}</td>
                            <td>${p.youAreIn}</td>
                            <td>${p.hobbies}</td>
                            <td>${p.description}</td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </c:when>
        <c:otherwise>
            <div class="no-result">No visitors found.</div>
        </c:otherwise>
    </c:choose>
</div>

</body>
</html>
