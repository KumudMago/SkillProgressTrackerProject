package controller;

import java.io.IOException;

import dao.SkillDao;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import model.Skill;

@WebServlet("/updateSkill")
public class UpdateSkillServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        String level = request.getParameter("level");
        int progress = Integer.parseInt(request.getParameter("progress"));

        SkillDao dao = new SkillDao();
        Skill skill = dao.getSkillById(id);

        skill.setLevel(level);
        skill.setProgress(progress);

        dao.updateSkill(skill);

        response.sendRedirect("dashboard");
    }
}
