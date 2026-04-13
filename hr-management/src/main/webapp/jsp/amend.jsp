<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>HR Management - Amend Visitor</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
    <script>var contextPath = '${pageContext.request.contextPath}';</script>
    <script src="${pageContext.request.contextPath}/js/validation.js"></script>
</head>
<body>

<div class="navbar">
    <a href="${pageContext.request.contextPath}/person">Register</a>
    <a href="${pageContext.request.contextPath}/search">Search Visitor</a>
</div>

<div class="container">
    <div class="header-banner-placeholder"></div>

    <div class="section-title">Visitor Information</div>

    <form id="personForm" action="${pageContext.request.contextPath}/person" method="post" class="form-area">
        <input type="hidden" name="personalId" value="${person.personalId}">

        <div class="form-row">
            <label for="firstName">First name: <span style="color:red">*</span></label>
            <div>
                <input type="text" id="firstName" name="firstName"
                       value="${person.firstName}" maxlength="20">
                <span class="error-msg" id="firstNameError"></span>
            </div>
        </div>

        <div class="form-row">
            <label for="lastName">Last name: <span style="color:red">*</span></label>
            <div>
                <input type="text" id="lastName" name="lastName"
                       value="${person.lastName}" maxlength="20">
                <span class="error-msg" id="lastNameError"></span>
            </div>
        </div>

        <div class="form-row">
            <label for="gender">Gender:</label>
            <select id="gender" name="gender">
                <option value="Male" ${person.gender == 'Male' ? 'selected' : ''}>Male</option>
                <option value="Female" ${person.gender == 'Female' ? 'selected' : ''}>Female</option>
                <option value="Other" ${person.gender == 'Other' ? 'selected' : ''}>Other</option>
            </select>
        </div>

        <div class="form-row">
            <label for="mobile">Telephone:</label>
            <div>
                <input type="text" id="mobile" name="mobile"
                       value="${person.mobile}" maxlength="11">
                <span class="error-msg" id="mobileError"></span>
            </div>
        </div>

        <div class="form-row">
            <label for="email">Email:</label>
            <div>
                <input type="text" id="email" name="email"
                       value="${person.email}" maxlength="50">
                <span class="error-msg" id="emailError"></span>
            </div>
        </div>

        <div class="form-row">
            <label>You are in: <span style="color:red">*</span></label>
            <div>
                <div class="radio-group">
                    <label><input type="radio" name="youAreIn" value="Europe"
                        ${person.youAreIn == 'Europe' ? 'checked' : ''}> Europe</label>
                    <label><input type="radio" name="youAreIn" value="Africa"
                        ${person.youAreIn == 'Africa' ? 'checked' : ''}> Africa</label>
                    <label><input type="radio" name="youAreIn" value="Australia"
                        ${person.youAreIn == 'Australia' ? 'checked' : ''}> Australia</label>
                    <label><input type="radio" name="youAreIn" value="Asia"
                        ${person.youAreIn == 'Asia' ? 'checked' : ''}> Asia</label>
                    <label><input type="radio" name="youAreIn" value="America"
                        ${person.youAreIn == 'America' ? 'checked' : ''}> America</label>
                </div>
                <span class="error-msg" id="youAreInError"></span>
            </div>
        </div>

        <div class="form-row">
            <label>What are your hobbies:</label>
            <div class="checkbox-group">
                <c:set var="hobbies" value="${person.hobbies != null ? person.hobbies : ''}"/>
                <label><input type="checkbox" name="hobbies" value="Swimming"
                    ${fn:containsIgnoreCase(hobbies, 'Swimming') ? 'checked' : ''}> Swimming</label>
                <label><input type="checkbox" name="hobbies" value="Cooking"
                    ${fn:containsIgnoreCase(hobbies, 'Cooking') ? 'checked' : ''}> Cooking</label>
                <label><input type="checkbox" name="hobbies" value="Shopping"
                    ${fn:containsIgnoreCase(hobbies, 'Shopping') ? 'checked' : ''}> Shopping</label>
                <label><input type="checkbox" name="hobbies" value="Sport"
                    ${fn:containsIgnoreCase(hobbies, 'Sport') ? 'checked' : ''}> Sport</label>
                <label><input type="checkbox" name="hobbies" value="Dance"
                    ${fn:containsIgnoreCase(hobbies, 'Dance') ? 'checked' : ''}> Dance</label>
                <label><input type="checkbox" name="hobbies" value="Sing"
                    ${fn:containsIgnoreCase(hobbies, 'Sing') ? 'checked' : ''}> Sing</label>
            </div>
        </div>

        <div class="form-row">
            <label for="description">Description:</label>
            <div>
                <textarea id="description" name="description" maxlength="200">${person.description}</textarea>
                <span class="error-msg" id="descriptionError"></span>
            </div>
        </div>

        <div class="btn-row">
            <!-- Save button -->
            <button type="submit" name="action" value="update" class="btn btn-primary">Save</button>

            <!-- Delete button -->
            <button type="submit" name="action" value="delete" class="btn btn-danger"
                    onclick="return confirm('Are you sure you want to delete this person?');">Delete</button>

            <!-- Cancel button -->
            <a href="${pageContext.request.contextPath}/search" class="btn btn-secondary"
               style="text-decoration:none; display:inline-block; line-height:1.6;">Cancel</a>
        </div>
    </form>
</div>

</body>
</html>
