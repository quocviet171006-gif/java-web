package murach.cart;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;

import jakarta.servlet.ServletContext;

import murach.business.Product;

public class ProductCatalog {
    public ArrayList<Product> readProducts(ServletContext context) throws IOException {
        InputStream input = context.getResourceAsStream("/WEB-INF/products.txt");
        if (input == null) {
            throw new IOException("Cannot find /WEB-INF/products.txt");
        }

        ArrayList<Product> products = new ArrayList<>();

        try (BufferedReader reader = new BufferedReader(
                new InputStreamReader(input, StandardCharsets.UTF_8))) {
            String line;
            int lineNumber = 0;

            while ((line = reader.readLine()) != null) {
                lineNumber++;
                if (line.isBlank()) {
                    continue;
                }

                String[] fields = line.split("\\|", -1);
                if (fields.length != 3 || fields[0].isBlank() || fields[1].isBlank()) {
                    throw new IOException("Invalid product at line " + lineNumber);
                }

                double price;
                try {
                    price = Double.parseDouble(fields[2].trim());
                } catch (NumberFormatException exception) {
                    throw new IOException("Invalid price at line " + lineNumber, exception);
                }

                if (!Double.isFinite(price) || price < 0) {
                    throw new IOException("Invalid price at line " + lineNumber);
                }

                products.add(new Product(fields[0].trim(), fields[1].trim(), price));
            }
        }

        return products;
    }

    public Product findProductById(String id, List<Product> products) {
        for (Product product : products) {
            if (product.getId().equals(id)) {
                return product;
            }
        }
        
        return null;
    }   
}