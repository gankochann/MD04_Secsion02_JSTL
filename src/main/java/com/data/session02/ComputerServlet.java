package com.data.session02;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "computer" , value = "/computer")
public class ComputerServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        RequestDispatcher requestDispatcher = req.getRequestDispatcher("computer.jsp");
        requestDispatcher.forward(req,resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
    int number1 = Integer.parseInt(req.getParameter("first_number"));
    int number2 = Integer.parseInt(req.getParameter("second_number"));
    double total = 0 ;
    String masage = "";
    String operation = req.getParameter("operator");
    switch (operation){
        case "+" :
            total = number1 + number2;
            break;
        case "-":
            total = number1 - number2;
            break;
        case "*":
            total = number1 * number2;
            break;
        case ":" :
            if(number2 == 0 ){
                masage = "You don’t divide for 0";
            }else {
                total =(double) number1 / number2;
                break;
            }
    }
    req.setAttribute("result" , masage.isEmpty() ? total : masage);
    RequestDispatcher requestDispatcher = req.getRequestDispatcher("computer.jsp");
    requestDispatcher.forward(req,resp);
    }
}
