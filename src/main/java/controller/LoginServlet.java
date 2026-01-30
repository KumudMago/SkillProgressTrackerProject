package controller;

import java.io.IOException;

import org.mindrot.jbcrypt.BCrypt;

import dao.UserDao;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.User;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {

        String email = request.getParameter("email");
        String enteredPassword = request.getParameter("password");

        UserDao userDao = new UserDao();
        User user = userDao.getUserByEmail(email);

        if (user == null) {
            request.setAttribute("error", "User not found");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        if (!BCrypt.checkpw(enteredPassword, user.getPassword())) {
            request.setAttribute("error", "Invalid password");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        // ✅ success
        HttpSession session = request.getSession(true);
        session.setAttribute("user", user);

        if ("ADMIN".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect("adminDashboard");
        } else {
            response.sendRedirect("dashboard");
        }
    }
}
