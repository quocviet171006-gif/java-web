package murach.cart;

import java.io.IOException;
import java.net.URLDecoder;
import java.nio.charset.StandardCharsets;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServletRequest;

@WebFilter("/*")
public class WelcomeCookieFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request,
                         ServletResponse response,
                         FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest httpRequest = (HttpServletRequest) request;
        String firstName = "";
        Cookie[] cookies = httpRequest.getCookies();

        if (cookies != null) {
            for (Cookie cookie : cookies) {
                if ("firstName".equals(cookie.getName())) {
                    try {
                        firstName = URLDecoder.decode(
                            cookie.getValue(), StandardCharsets.UTF_8
                        );
                    } catch (IllegalArgumentException exception) {
                        firstName = "";
                    }
                    break;
                }
            }
        }

        request.setAttribute("welcomeFirstName", firstName);
        chain.doFilter(request, response);
    }
}