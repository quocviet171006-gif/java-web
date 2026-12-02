<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<fmt:setLocale value="vi_VN" />
<%@ include file="includes/header.html" %>

<h1>Thanks for joining our email list</h1>
<p>Here is the information that you entered:</p>

<dl class="user-details">
    <dt>Email:</dt>
    <dd><c:out value="${sessionScope.user.email}" /></dd>
    <dt>First Name:</dt>
    <dd><c:out value="${sessionScope.user.firstName}" /></dd>
    <dt>Last Name:</dt>
    <dd><c:out value="${sessionScope.user.lastName}" /></dd>
</dl>

<p>
    <strong>Current date:</strong>
    <fmt:formatDate value="${requestScope.currentDate}"
                    pattern="dd/MM/yyyy HH:mm:ss" timeZone="Asia/Ho_Chi_Minh" />
</p>

<h2>First two users</h2>

<table>
    <thead>
        <tr>
            <th scope="col">First Name</th>
            <th scope="col">Last Name</th>
            <th scope="col">Email</th>
        </tr>
    </thead>
    <tbody>
        <c:if test="${not empty sessionScope.users[0]}">
            <tr>
                <td><c:out value="${sessionScope.users[0].firstName}" /></td>
                <td><c:out value="${sessionScope.users[0].lastName}" /></td>
                <td><c:out value="${sessionScope.users[0].email}" /></td>
            </tr>
        </c:if>
        <c:if test="${not empty sessionScope.users[1]}">
            <tr>
                <td><c:out value="${sessionScope.users[1].firstName}" /></td>
                <td><c:out value="${sessionScope.users[1].lastName}" /></td>
                <td><c:out value="${sessionScope.users[1].email}" /></td>
            </tr>
        </c:if>
        <c:if test="${empty sessionScope.users}">
            <tr><td colspan="3">No users have joined yet.</td></tr>
        </c:if>
    </tbody>
</table>

<p>
    <strong>Customer service email:</strong>
    <c:out value="${initParam.custServEmail}" />
</p>

<p>To enter another email address, click Return.</p>

<form action="${pageContext.request.contextPath}/emailList" method="post">
    <input type="hidden" name="action" value="join">
    <button type="submit">Return</button>
</form>

<%@ include file="includes/footer.jsp" %>