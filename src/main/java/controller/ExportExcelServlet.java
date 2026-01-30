package controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

import dao.SkillDao;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Skill;
import model.User;

@WebServlet("/exportExcel")
public class ExportExcelServlet extends HttpServlet {
  protected void doGet(HttpServletRequest req, HttpServletResponse res)
      throws ServletException, IOException {

    User u = (User) req.getSession().getAttribute("user");
    if (u == null) return;

    SkillDao dao = new SkillDao();
    List<Skill> skills = dao.getSkillsByUser(u.getId());

    res.setContentType("application/vnd.ms-excel");
    res.setHeader("Content-Disposition", "attachment; filename=Skill_Report.xls");

    PrintWriter out = res.getWriter();
    out.println("Skill\tLevel\tProgress\tCategory");

    for (Skill s : skills) {
      out.println(
        s.getSkillName() + "\t" +
        s.getLevel() + "\t" +
        s.getProgress() + "%\t" +
        s.getCategory()
      );
    }
  }
}

