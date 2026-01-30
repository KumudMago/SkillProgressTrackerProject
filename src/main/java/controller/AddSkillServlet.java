package controller;

import java.io.IOException;
import java.util.Date;

import dao.SkillDao;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.Skill;
import model.User;

@WebServlet("/addSkill")
public class AddSkillServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        HttpSession session = request.getSession();
        User u = (User) session.getAttribute("user");
        String targetDateStr = request.getParameter("targetDate");
        Date targetDate = java.sql.Date.valueOf(targetDateStr);


        Skill skill = new Skill();
        skill.setSkillName(request.getParameter("skillName"));
        skill.setCategory(request.getParameter("category")); // ✅ IMPORTANT
        skill.setLevel(request.getParameter("level"));
        skill.setProgress(Integer.parseInt(request.getParameter("progress")));
        skill.setUser(u);
        skill.setTargetDate(targetDate);

        new SkillDao().addSkill(skill);

        response.sendRedirect("dashboard?msg=skillAdded");
    }
}

