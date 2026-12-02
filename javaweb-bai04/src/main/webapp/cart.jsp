<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<fmt:setLocale value="en_US" />
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Murach's Java Servlets and JSP</title>
        <link rel="stylesheet" href="styles/main.css">
        <c:url var="cartUrl" value="/cart" />
    </head>

    <body>
        <header>
            <h1>Your cart</h1>
        </header>

        <section>
            <table>
                <thead>
                    <tr>
                        <th scope="col">Quantity</th>
                        <th scope="col">Description</th>
                        <th scope="col">Price</th>
                        <th scope="col">Amount</th>
                        <th scope="col">Action</th>
                    </tr>
                </thead>

                <tbody>
                    <c:choose>
                        <c:when test="${empty cart.items}">
                            <tr>
                                <td colspan="5">Your cart is empty.</td>
                            </tr>
                        </c:when>

                        <c:otherwise>
                            <c:forEach var="item" items="${cart.items}">
                                <tr>
                                    <td>
                                        <form action="<c:out value='${cartUrl}' />" method="post" class="quantity-form">
                                            <input type="hidden" name="action" value="update">
                                            <input type="hidden" name="id" value="<c:out value='${item.product.id}' />">
                                            <input type="number" name="quantity"
                                                value="<c:out value='${item.quantity}' />" min="1">
                                            <button type="submit">Update</button>
                                        </form>
                                    </td>

                                    <td><c:out value="${item.product.description}" /></td>
                                    <td class="price">
                                        <fmt:formatNumber value="${item.product.price}" pattern="$0.00" var="formattedPrice" />
                                        <c:out value="${formattedPrice}" />
                                    </td>
                                    <td class="price">
                                        <fmt:formatNumber value="${item.amount}" pattern="$0.00" var="formattedAmount" />
                                        <c:out value="${formattedAmount}" />
                                    </td>

                                    <td>
                                        <c:url var="removeUrl" value="/cart">
                                            <c:param name="action" value="remove" />
                                            <c:param name="id" value="${item.product.id}" />
                                        </c:url>
                                        <a href="<c:out value='${removeUrl}' />">Remove Item</a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:otherwise> 
                    </c:choose>
                </tbody>
            </table>
        </section>

        <section>
            <p><strong>To change the quantity</strong>, enter the new quantity and click the Update button.</p>
            <div class="cart-buttons">
                <form action="<c:out value='${pageContext.request.contextPath}' />/loadProducts" method="get">
                    <button type="submit">Continue Shopping</button>
                </form>

                <form action="<c:out value='${pageContext.request.contextPath}' />/checkout.jsp" method="get">
                    <button type="submit">Checkout</button>
                </form>
            </div>
        </section>
    </body>
</html>