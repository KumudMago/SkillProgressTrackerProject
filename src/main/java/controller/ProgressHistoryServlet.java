package controller;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import dao.ProgressDao;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Progress;
import model.ProgressHistory;
import model.User;

@WebServlet("/progressHistory")
public class ProgressHistoryServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        User u = (User) request.getSession().getAttribute("user");
        if(u == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int skillId = 0;
        String skillParam = request.getParameter("skillId");
        if(skillParam != null) skillId = Integer.parseInt(skillParam);

        ProgressDao pdao = new ProgressDao();
        List<Progress> progressList;

        if(skillId > 0) {
            progressList = pdao.getProgressByUserSkill(u.getId(), skillId);
        } else {
            progressList = pdao.getAllProgressByUser(u.getId());
        }

        // Convert Progress -> ProgressHistory if you still use that model
        List<ProgressHistory> historyList = new ArrayList<>();
        for(Progress p : progressList) {
            ProgressHistory ph = new ProgressHistory();
            ph.setProgress_date(p.getDate());
            ph.setSkill(p.getSkill());
            ph.setProgressValue(p.getProgressValue());
            ph.setNotes(p.getNotes());
            historyList.add(ph);
        }

        request.setAttribute("historyList", historyList);
        request.getRequestDispatcher("progressHistory.jsp").forward(request, response);
    }
}
