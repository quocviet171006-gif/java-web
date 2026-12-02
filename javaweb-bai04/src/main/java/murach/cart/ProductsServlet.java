package murach.cart;

import java.io.IOException;
import java.util.ArrayList;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import murach.business.Product;

public class ProductsServlet extends HttpServlet {
    private final ProductCatalog productCatalog = new ProductCatalog();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        ArrayList<Product> products =
            productCatalog.readProducts(getServletContext());

        request.getSession().setAttribute("products", products);
        request.getRequestDispatcher("/index.jsp").forward(request, response);
    }
}