<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<fmt:setLocale value="en_US" />
<c:if test="${sessionScope.products == null}">
    <c:redirect url="/loadProducts" />
</c:if>
<c:url var="cartUrl" value="/cart" />
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Murach's Java Servlet and JSP</title>
        <link rel="stylesheet" href="styles/main.css">
    </head>

    <body>
        <header>
            <h1>CD list</h1>

            <c:if test="${not empty cookie.firstName.value and not empty requestScope.welcomeFirstName}">
                <p>
                    Welcome,
                    <c:out value="${requestScope.welcomeFirstName}" />!
                </p>
            </c:if>

            <c:if test="${not empty cookie.userEmail.value}">
                <p>
                    <strong>User Email:</strong>
                    <c:out value="${cookie.userEmail.value}" />
                </p>
            </c:if>
        </header>

        <section>
            <table>
                <thead>
                    <tr>
                        <th scope="col">Description</th>
                        <th scope="col">Price</th>
                        <th scope="col">Action</th>
                    </tr>
                </thead>

                <tbody>
                    <c:forEach var="product" items="${sessionScope.products}">
                        <tr>
                            <td><c:out value="${product.description}" /></td>
                            <td class="price">
                                <fmt:formatNumber value="${product.price}" pattern="$0.00" var="formattedPrice" />
                                <c:out value="${formattedPrice}" />
                            </td>
                            <td class="action">
                                <form action="<c:out value='${cartUrl}' />" method="post">
                                    <input type="hidden" name="action" value="add">
                                    <input type="hidden" name="id" value="<c:out value='${product.id}' />">
                                    <button type="submit">Add to Cart</button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty sessionScope.products}">
                        <tr>
                            <td colspan="3">No products are available.</td>
                        </tr>
                    </c:if>
                </tbody>
                
            </table>
        </section>
    </body>
</html>