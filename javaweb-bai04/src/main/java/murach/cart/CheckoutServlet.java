package murach.cart;

import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import murach.business.Product;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);
        Product product = null;

        if (session != null) {
            product = (Product) session.getAttribute("product");
        }

        if (product == null) {
            response.sendRedirect(request.getContextPath() + "/cart");
            return;
        }

        String firstName = request.getParameter("firstName");

        if (firstName == null || firstName.trim().isEmpty()) {
            response.sendRedirect(
                request.getContextPath() + "/checkout.jsp?error=firstName"
            );
            return;
        }

        firstName = firstName.trim();
        String email = request.getParameter("email");

        if (email == null) {
            response.sendRedirect(
                request.getContextPath() + "/checkout.jsp?error=email"
            );
            return;
        }

        email = email.trim();

        boolean validEmail = email.matches(
            "^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$"
        );

        if (!validEmail) {
            response.sendRedirect(
                request.getContextPath() + "/checkout.jsp?error=email"
            );
            return;
        }

        Cookie emailCookie = new Cookie("userEmail", email);
        emailCookie.setMaxAge(3 * 365 * 24 * 60 * 60);

        String cookiePath = request.getContextPath();
        if (cookiePath.isEmpty()) {
            cookiePath = "/";
        }
        emailCookie.setPath(cookiePath);

        response.addCookie(emailCookie);

        String encodedFirstName = URLEncoder.encode(
            firstName, StandardCharsets.UTF_8
        );
        Cookie firstNameCookie = new Cookie("firstName", encodedFirstName);
        firstNameCookie.setMaxAge(3 * 365 * 24 * 60 * 60);
        firstNameCookie.setPath(cookiePath);
        response.addCookie(firstNameCookie);

        response.sendRedirect(
            request.getContextPath() + "/checkout.jsp?saved=true"
        );
    }
}