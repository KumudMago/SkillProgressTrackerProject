package controller;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import com.google.gson.Gson;

import dao.SkillDao;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Skill;
import model.User;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        User user = (User) request.getSession().getAttribute("user");
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String search = request.getParameter("search");
        String status = request.getParameter("status");
        String sort = request.getParameter("sort");

        int page = 1; // default page
        int pageSize = 10; // skills per page
        String pageParam = request.getParameter("page");
        if (pageParam != null) {
            page = Integer.parseInt(pageParam);
        }

        SkillDao dao = new SkillDao(); // declare only once

        // Paginated skills for table
        List<Skill> paginatedSkills = dao.getFilteredSkills(
                user.getId(),
                search,
                status,
                sort,
                page,
                pageSize
        );

        long totalSkillsCount = dao.countFilteredSkills(
                user.getId(),
                search,
                status
        );
      int totalPages = (int) Math.ceil((double) totalSkillsCount / pageSize);

        // Full skills for stats and charts
        List<Skill> allSkills = dao.getSkillsByUser(user.getId());
        long total = allSkills.size();
        long completed = allSkills.stream().filter(s -> s.getProgress() == 100).count();
        double avg = allSkills.stream().mapToInt(Skill::getProgress).average().orElse(0);

        List<String> labels = new ArrayList<>();
        List<Integer> data = new ArrayList<>();
        for (Skill s : allSkills) {
            labels.add(s.getSkillName());
            data.add(s.getProgress());
        }

        // Set attributes for JSP
        request.setAttribute("skillList", paginatedSkills);
        request.setAttribute("currentPage", page);
        request.setAttribute("totalPages", totalPages);

        request.setAttribute("totalSkills", total);
        request.setAttribute("completedSkills", completed);
        request.setAttribute("inProgressSkills", total - completed);
        request.setAttribute("avgProgress", Math.round(avg));

        request.setAttribute("chartLabels", new Gson().toJson(labels));
        request.setAttribute("chartData", new Gson().toJson(data));

        request.getRequestDispatcher("dashboard.jsp").forward(request, response);
    }
}
