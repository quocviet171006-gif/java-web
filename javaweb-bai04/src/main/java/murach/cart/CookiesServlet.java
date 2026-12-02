package murach.cart;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/cookies")
public class CookiesServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        Cookie[] cookies = request.getCookies();

        if (cookies == null) {
            cookies = new Cookie[0];
        }

        request.setAttribute("cookies", cookies);
        request.getRequestDispatcher("/cookies.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                        HttpServletResponse response)
            throws ServletException, IOException {

        String cookiePath = request.getContextPath();
        if (cookiePath.isEmpty()) {
            cookiePath = "/";
        }
        String[] cookieNames = {"userEmail", "firstName"};

        for (String cookieName : cookieNames) {
            Cookie cookie = new Cookie(cookieName, "");
            cookie.setMaxAge(0);
            cookie.setPath(cookiePath);
            response.addCookie(cookie);
        }

        response.sendRedirect(
            request.getContextPath() + "/cookies?deleted=true"
        );
    }
}