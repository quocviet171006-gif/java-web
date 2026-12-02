package murach.cart;

import java.io.IOException;
import java.util.ArrayList;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import murach.business.Cart;
import murach.business.Product;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {
    private ProductCatalog productCatalog = new ProductCatalog();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        doPost(request, response);
    }

    @Override
    @SuppressWarnings("unchecked")
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        Cart cart = (Cart) session.getAttribute("cart");
        if (cart == null) {
            cart = new Cart();
            session.setAttribute("cart", cart);
        }

        ArrayList<Product> products =
            (ArrayList<Product>) session.getAttribute("products");
        if (products == null) {
            products = productCatalog.readProducts(getServletContext());
            session.setAttribute("products", products);
        }

        String action = request.getParameter("action");
        String productId = request.getParameter("id");
        Product product = productCatalog.findProductById(productId, products);

        if (product != null) {
            if ("add".equals(action)) {
                cart.addItem(product);
                session.setAttribute("product", product);
            } else if ("update".equals(action)) {
                int quantity = Integer.parseInt(request.getParameter("quantity"));
                cart.updateItem(product, quantity);
            } else if ("remove".equals(action)) {
                cart.removeItem(product);

                Product selectedProduct =
                    (Product) session.getAttribute("product");

                if (selectedProduct != null
                        && selectedProduct.getId().equals(product.getId())) {
                    if (cart.getItems().isEmpty()) {
                        session.removeAttribute("product");
                    } else {
                        Product remainingProduct =
                            cart.getItems().get(0).getProduct();
                        session.setAttribute("product", remainingProduct);
                    }
                }
            }
        }

        if ("POST".equalsIgnoreCase(request.getMethod())) {
            response.sendRedirect(request.getContextPath() + "/cart");
            return;
        }

        request.setAttribute("cart", cart);
        request.getRequestDispatcher("/cart.jsp").forward(request, response);
    }

}