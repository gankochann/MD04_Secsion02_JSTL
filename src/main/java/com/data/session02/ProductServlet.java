package com.data.session02;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet(name = "product" , value = "/product")


public class ProductServlet extends HttpServlet {
 public static List<Product> productList = new ArrayList<>();
    public void init(){
        Product product1 = new Product(1, "gao nut" , "mo ta gao nut" , 20000, "https://media.2dep.vn/upload/thanhle/2021/09/08/gao-lut-gao-luc-hay-gao-nut-cach-goi-nao-dung-1631068381-1.jpg");
        Product product2 = new Product(2, "lac rang" , "mo ta lac rang" , 50000, "https://bau.vn/wp-content/uploads/2021/11/cach-bien-tau-mon-lac-rang-vo-cung-thom-ngon-hap-dan-4-e1638262270542.jpg");
        Product product3 = new Product(3, "chan ga rut xuong" , "mo ta chan ga" , 40000, "https://media.vov.vn/sites/default/files/styles/large/public/2020-12/cach-rut-xuong-chan-ga-nhanh-de-chi-voi-3-buoc-52.jpg");

        productList.add(product1);
        productList.add(product2);
        productList.add(product3);
    }
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
   req.setAttribute("productList" , productList);
        RequestDispatcher requestDispatcher = req.getRequestDispatcher("product.jsp");
        requestDispatcher.forward(req,resp);

    }
}
