<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>HR Management - Register Visitor</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
    <script>var contextPath = '${pageContext.request.contextPath}';</script>
    <script src="${pageContext.request.contextPath}/js/validation.js"></script>
</head>
<body>

<div class="navbar">
    <a href="${pageContext.request.contextPath}/person" class="active">Register</a>
    <a href="${pageContext.request.contextPath}/search">Search Visitor</a>
</div>

<div class="container">
    <div class="header-banner-placeholder"></div>

    <div class="section-title">Visitor Information</div>

    <a href="#" id="helpLink" class="help-link" style="display:block; padding: 8px 40px;">
        Help to register
    </a>
    <div id="helpContent"></div>

    <form id="personForm" action="${pageContext.request.contextPath}/person" method="post" class="form-area">
        <input type="hidden" name="action" value="insert">

        <div class="form-row">
            <label for="firstName">First name: <span style="color:red">*</span></label>
            <div>
                <input type="text" id="firstName" name="firstName" maxlength="20">
                <span class="error-msg" id="firstNameError"></span>
            </div>
        </div>

        <div class="form-row">
            <label for="lastName">Last name: <span style="color:red">*</span></label>
            <div>
                <input type="text" id="lastName" name="lastName" maxlength="20">
                <span class="error-msg" id="lastNameError"></span>
            </div>
        </div>

        <div class="form-row">
            <label for="gender">Gender:</label>
            <select id="gender" name="gender">
                <option value="Male">Male</option>
                <option value="Female">Female</option>
                <option value="Other">Other</option>
            </select>
        </div>

        <div class="form-row">
            <label for="mobile">Telephone:</label>
            <div>
                <input type="text" id="mobile" name="mobile" maxlength="11">
                <span class="error-msg" id="mobileError"></span>
            </div>
        </div>

        <div class="form-row">
            <label for="email">Email:</label>
            <div>
                <input type="text" id="email" name="email" maxlength="50">
                <span class="error-msg" id="emailError"></span>
            </div>
        </div>

        <div class="form-row">
            <label>You are in: <span style="color:red">*</span></label>
            <div>
                <div class="radio-group">
                    <label><input type="radio" name="youAreIn" value="Europe"> Europe</label>
                    <label><input type="radio" name="youAreIn" value="Africa"> Africa</label>
                    <label><input type="radio" name="youAreIn" value="Australia"> Australia</label>
                    <label><input type="radio" name="youAreIn" value="Asia"> Asia</label>
                    <label><input type="radio" name="youAreIn" value="America"> America</label>
                </div>
                <span class="error-msg" id="youAreInError"></span>
            </div>
        </div>

        <div class="form-row">
            <label>What are your hobbies:</label>
            <div class="checkbox-group">
                <label><input type="checkbox" name="hobbies" value="Swimming"> Swimming</label>
                <label><input type="checkbox" name="hobbies" value="Cooking"> Cooking</label>
                <label><input type="checkbox" name="hobbies" value="Shopping"> Shopping</label>
                <label><input type="checkbox" name="hobbies" value="Sport"> Sport</label>
                <label><input type="checkbox" name="hobbies" value="Dance"> Dance</label>
                <label><input type="checkbox" name="hobbies" value="Sing"> Sing</label>
            </div>
        </div>

        <div class="form-row">
            <label for="description">Description:</label>
            <div>
                <textarea id="description" name="description" maxlength="200"></textarea>
                <span class="error-msg" id="descriptionError"></span>
            </div>
        </div>

        <div class="btn-row">
            <button type="submit" class="btn btn-primary">Register</button>
        </div>
    </form>
</div>

</body>
</html>
