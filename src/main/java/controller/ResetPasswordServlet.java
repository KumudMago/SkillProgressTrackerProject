package controller;

import java.io.IOException;
import java.sql.Timestamp;

import org.mindrot.jbcrypt.BCrypt;

import dao.UserDao;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.PasswordResetToken;
import model.User;

@WebServlet("/ResetPasswordServlet")
public class ResetPasswordServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String tokenValue = req.getParameter("token");
        String newPassword = req.getParameter("newPassword");

        UserDao dao = new UserDao();
        PasswordResetToken prt = dao.getToken(tokenValue);

        // Debugging prints
        System.out.println("Token from URL: " + tokenValue);
        if (prt != null) {
            System.out.println("Token from DB: " + prt.getToken());
            System.out.println("Token expiry: " + prt.getExpiry());
            System.out.println("Current time: " + new Timestamp(System.currentTimeMillis()));
        } else {
            System.out.println("Token not found in DB!");
        }

        // Check token existence
        if (prt == null) {
            resp.getWriter().println("Invalid or expired token.");
            return;
        }

        // Check token expiry
        if (prt.getExpiry().before(new Timestamp(System.currentTimeMillis()))) {
            dao.deleteToken(tokenValue);
            resp.getWriter().println("Token expired.");
            return;
        }

        // Update password
        User user = prt.getUser();
        if (user == null) {
            resp.getWriter().println("Invalid token: user not found.");
            return;
        }

        user.setPassword(BCrypt.hashpw(newPassword, BCrypt.gensalt()));
        dao.updateUser(user);

        // Delete token
        dao.deleteToken(tokenValue);

        resp.getWriter().println("Password reset successfully!");
    }
}
