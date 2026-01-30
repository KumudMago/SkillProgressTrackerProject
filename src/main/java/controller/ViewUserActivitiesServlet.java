package controller;

import java.io.IOException;
import java.util.List;

import dao.SkillDao;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import model.Skill;
import model.User;

@WebServlet("/viewUserActivities")
public class ViewUserActivitiesServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        User admin = (User) session.getAttribute("user");

        // Admin check
        if (admin == null || !"ADMIN".equalsIgnoreCase(admin.getRole())) {
            response.sendRedirect("accessDenied.jsp");
            return;
        }

        int userId = Integer.parseInt(request.getParameter("id"));

        SkillDao skillDao = new SkillDao();
        List<Skill> skills = skillDao.getSkillsByUser(userId);

        request.setAttribute("skills", skills);
        request.getRequestDispatcher("viewUsers.jsp")
               .forward(request, response);
    }
}
