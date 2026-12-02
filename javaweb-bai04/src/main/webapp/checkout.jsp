<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<fmt:setLocale value="en_US" />
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Checkout</title>
    <link rel="stylesheet"
          href="<c:out value='${pageContext.request.contextPath}' />/styles/main.css">
</head>
<body>
    <h1>Checkout</h1>

    <c:if test="${not empty sessionScope.product}">
        <h2>Selected product</h2>

        <p>
            <strong>Product code:</strong>
            <c:out value="${sessionScope.product.id}" />
        </p>

        <p>
            <strong>Description:</strong>
            <c:out value="${sessionScope.product.description}" />
        </p>

        <p>
            <strong>Price:</strong>
            <fmt:formatNumber value="${sessionScope.product.price}" pattern="$0.00" var="selectedPrice" />
            <c:out value="${selectedPrice}" />
        </p>
    </c:if>

    <c:choose>
        <c:when test="${empty sessionScope.cart.items}">
            <p>Your cart is empty.</p>
        </c:when>

        <c:otherwise>
            <table>
                <thead>
                    <tr>
                        <th scope="col">Description</th>
                        <th scope="col">Quantity</th>
                        <th scope="col">Amount</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="item" items="${sessionScope.cart.items}">
                        <tr>
                            <td><c:out value="${item.product.description}" /></td>
                            <td><c:out value="${item.quantity}" /></td>
                            <td>
                                <fmt:formatNumber value="${item.amount}" pattern="$0.00" var="formattedAmount" />
                                <c:out value="${formattedAmount}" />
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>

            <p>
                <strong>Total:</strong>
                <fmt:formatNumber value="${sessionScope.cart.total}" pattern="$0.00" var="formattedTotal" />
                <c:out value="${formattedTotal}" />
            </p>
        </c:otherwise>
    </c:choose>

    <h2>Customer information</h2>

    <c:if test="${param.error == 'firstName'}">
        <p>Please enter your first name.</p>
    </c:if>

    <c:if test="${param.error == 'email'}">
        <p>Please enter a valid email address.</p>
    </c:if>

    <c:if test="${param.saved == 'true'}">
        <p>Customer information saved successfully.</p>
    </c:if>

    <form action="<c:out value='${pageContext.request.contextPath}' />/checkout" method="post" class="customer-form">
        <p>
            <label for="firstName">First Name:</label>
            <input type="text" id="firstName" name="firstName" required>
        </p>
        <p>
            <label for="email">Email:</label>
            <input type="email" id="email" name="email" required>
        </p>
        <button type="submit">Continue</button>
    </form>

    <p>
        <a href="<c:out value='${pageContext.request.contextPath}' />/cookies">
            View All Cookies
        </a>
    </p>

    <form action="<c:out value='${pageContext.request.contextPath}' />/cart" method="get">
        <button type="submit">Back to Cart</button>
    </form>
</body>
</html>