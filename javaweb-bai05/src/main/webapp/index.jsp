<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="includes/header.html" %>

<h1>Join our email list</h1>
<p>To join our email list, enter your name and email address below:</p>

<c:if test="${not empty requestScope.message}">
    <p class="error" role="alert"><c:out value="${requestScope.message}" /></p>
</c:if>

<form action="${pageContext.request.contextPath}/emailList" method="post">
    <input type="hidden" name="action" value="add">

    <div class="form-row">
        <label for="email">Email:</label>
        <input type="email" id="email" name="email"
               value="<c:out value='${user.email}' />">
    </div>

    <div class="form-row">
        <label for="firstName">First Name:</label>
        <input type="text" id="firstName" name="firstName"
               value="<c:out value='${user.firstName}' />">
    </div>

    <div class="form-row">
        <label for="lastName">Last Name:</label>
        <input type="text" id="lastName" name="lastName"
               value="<c:out value='${user.lastName}' />">
    </div>

    <button type="submit">Join Now</button>
</form>

<%@ include file="includes/footer.jsp" %>