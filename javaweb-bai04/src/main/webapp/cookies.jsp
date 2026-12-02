<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Cookies</title>
    <link rel="stylesheet"
          href="<c:out value='${pageContext.request.contextPath}' />/styles/main.css">
</head>
<body>
    <h1>Cookies</h1>

    <c:if test="${param.deleted == 'true'}">
        <p>Persistent cookies have been deleted.</p>
    </c:if>

    <c:choose>
        <c:when test="${empty requestScope.cookies}">
            <p>No cookies were sent with this request.</p>
        </c:when>

        <c:otherwise>
            <table class="cookies-table">
                <thead>
                    <tr>
                        <th scope="col">Name</th>
                        <th scope="col">Value</th>
                    </tr>
                </thead>

                <tbody>
                    <c:forEach var="item" items="${requestScope.cookies}">
                        <tr>
                            <td><c:out value="${item.name}" /></td>
                            <td><c:out value="${item.value}" /></td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>

            <form action="<c:out value='${pageContext.request.contextPath}' />/cookies" method="post">
                <button type="submit">Delete All Persistent Cookies</button>
            </form>
        </c:otherwise>
    </c:choose>

    <p>
        <a href="<c:out value='${pageContext.request.contextPath}' />/loadProducts">
            Back to Products
        </a>
    </p>
</body>
</html>