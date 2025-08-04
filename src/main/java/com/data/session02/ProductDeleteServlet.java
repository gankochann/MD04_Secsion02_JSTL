package com.data.session02;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "ProductDeleteServlet",value="/product-delete")
public class ProductDeleteServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String id = req.getParameter("id");
        ProductServlet.productList.remove(getIndexById(Integer.parseInt(id)));
        resp.sendRedirect(req.getContextPath() + "/product");
    }
    public int getIndexById(int id) {
        for (int i = 0; i < ProductServlet.productList.size(); i++) {
            if(ProductServlet.productList.get(i).getId() == id){
                return i;
            }
        }
        return -1;
    }
}
