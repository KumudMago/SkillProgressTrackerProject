package controller;

import java.io.IOException;
import java.util.UUID;

import dao.UserDao;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.User;
import util.EmailUtility;

@WebServlet("/ForgotPasswordServlet")
public class ForgetPasswordServlet extends HttpServlet {

    private String someGeneratedToken;

	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        String email = req.getParameter("email");

        // 1. Fetch user from DB
        User user = UserDao.getUserByEmail(email);
        if (user == null) {
            req.setAttribute("error", "User not found!");
            req.getRequestDispatcher("/forgetPassword.jsp").forward(req, resp);
            return;
        }

        // 2. Generate unique token
        String tokenStr = UUID.randomUUID().toString();

        // 3. Save token in DB (with 15 min expiry)
        UserDao userDao = new UserDao();
        userDao.savePasswordResetToken(user, tokenStr);

        // 4. Build reset link
        String resetLink = "http://localhost:8081/SkillProgressTrackerProject/ResetPassword.jsp?token=" + tokenStr;

        // 5. Prepare email content
        String subject = "Password Reset Request";
        String message = "Hi " + user.getName() + ",\n\n"
                + "Click the link below to reset your password:\n"
                + resetLink + "\n\n"
                + "This link will expire in 15 minutes.\n\n"
                + "Regards,\nYour App Team";

        // 6. Send email
        try {
            EmailUtility.sendEmail(user.getEmail(), subject, message);
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "Failed to send email. Please try again.");
            req.getRequestDispatcher("/forgetPassword.jsp").forward(req, resp);
            return;
        }

        // 7. Forward success message
        req.setAttribute("message", "Password reset link sent to your email.");
        req.getRequestDispatcher("/forgetPassword.jsp").forward(req, resp);
    }
}
