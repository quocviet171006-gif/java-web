package murach.email;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.GregorianCalendar;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import murach.business.User;

public class EmailListServlet extends HttpServlet {

    @Override
    @SuppressWarnings("unchecked")
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        GregorianCalendar calendar = new GregorianCalendar();
        request.setAttribute("currentDate", calendar.getTime());
        request.setAttribute("currentYear", calendar.get(Calendar.YEAR));

        HttpSession session = request.getSession();
        ArrayList<User> users =
            (ArrayList<User>) session.getAttribute("users");

        if (users == null) {
            users = new ArrayList<>();
            session.setAttribute("users", users);
        }

        String action = request.getParameter("action");
        String url = "/index.jsp";

        if ("add".equals(action)) {
            String firstName = request.getParameter("firstName");
            String lastName = request.getParameter("lastName");
            String email = request.getParameter("email");

            User user = new User(
                firstName == null ? "" : firstName.trim(),
                lastName == null ? "" : lastName.trim(),
                email == null ? "" : email.trim()
            );

            request.setAttribute("user", user);

            if (user.getFirstName().isEmpty()
                    || user.getLastName().isEmpty()
                    || user.getEmail().isEmpty()) {
                request.setAttribute(
                    "message", "Please fill out all three text boxes."
                );
            } else {
                session.setAttribute("user", user);
                users.add(user);
                url = "/thanks.jsp";
            }
        }

        getServletContext().getRequestDispatcher(url)
                           .forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }
}