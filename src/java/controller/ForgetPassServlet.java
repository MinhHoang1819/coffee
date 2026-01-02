/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import data.dao.UserDao;
import data.impl.UserImpl;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.User;

/**
 *
 * @author USER
 */
@WebServlet(name = "ForgetPassServlet", urlPatterns = {"/forgetpass"})
public class ForgetPassServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("title", "Forget Password Page");
        request.getRequestDispatcher("./views/forgetpass.jsp").include(request, response);
    }
    
    private UserDao userDao = new UserImpl();
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        User user = userDao.findUser(email);

        if (user == null) {
            request.setAttribute("error", "Email không tồn tại!");
            response.sendRedirect("forgetpass");
        }

        userDao.updatePassword(email, password);

        request.setAttribute("success", "Đặt lại mật khẩu thành công!");
        request.getRequestDispatcher("./views/forgetpass.jsp").include(request, response);
    }
}
