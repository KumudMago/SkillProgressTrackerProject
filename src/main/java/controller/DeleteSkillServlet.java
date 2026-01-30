package controller;

import java.io.IOException;
import dao.SkillDao;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/deleteSkill")
public class DeleteSkillServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        SkillDao dao = new SkillDao();
        dao.deleteSkill(id);

        response.sendRedirect("dashboard");
    }
}
