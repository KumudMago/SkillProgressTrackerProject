package controller;

import java.io.IOException;
import java.util.Date;

import dao.ProgressDao;
import dao.SkillDao;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Progress;
import model.Skill;
import model.User;

@WebServlet("/updateSkillAndProgress")
public class UpdateSkillAndProgressServlet extends HttpServlet {

protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

    User u = (User) request.getSession().getAttribute("user");
    if(u == null){
        response.sendRedirect("login.jsp");
        return;
    }

    int skillId = Integer.parseInt(request.getParameter("skillId"));
    String level = request.getParameter("level");
    int progressValue = Integer.parseInt(request.getParameter("progress"));
    String notes = request.getParameter("notes");

    SkillDao skillDao = new SkillDao();
    Skill skill = skillDao.getSkillById(skillId);

    if(skill == null){
        response.sendRedirect("dashboard");
        return;
    }

    /* 1️⃣ UPDATE SKILL TABLE */
    skill.setLevel(level);
    skill.setProgress(progressValue);
    skillDao.updateSkill(skill);

    /* 2️⃣ INSERT PROGRESS HISTORY */
    Progress p = new Progress();
    p.setSkill(skill);
    p.setUser(u);
    p.setProgressValue(progressValue);
    p.setNotes(notes);
    p.setDate(new Date());

    ProgressDao progressDao = new ProgressDao();
    progressDao.addProgress(p);

    /* 3️⃣ BACK TO DASHBOARD */
    response.sendRedirect("dashboard");
}
}

