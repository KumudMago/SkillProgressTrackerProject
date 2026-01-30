package controller;

import java.io.IOException;
import java.util.List;

import com.itextpdf.text.Document;
import com.itextpdf.text.Paragraph;
import com.itextpdf.text.pdf.PdfPTable;
import com.itextpdf.text.pdf.PdfWriter;

import dao.SkillDao;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Skill;
import model.User;

@WebServlet("/exportPdf")
public class ExportPdfServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        User u = (User) req.getSession().getAttribute("user");
        if (u == null) {
            res.sendRedirect("login.jsp");
            return;
        }

        SkillDao dao = new SkillDao();
        List<Skill> skills = dao.getSkillsByUser(u.getId());

        res.setContentType("application/pdf");
        res.setHeader("Content-Disposition", "attachment; filename=Skill_Report.pdf");

        try {
            Document doc = new Document();
            PdfWriter.getInstance(doc, res.getOutputStream());
            doc.open();

            doc.add(new Paragraph("Skill Progress Report"));
            doc.add(new Paragraph("User: " + u.getName()));
            doc.add(new Paragraph(" "));

            PdfPTable table = new PdfPTable(3);
            table.addCell("Skill");
            table.addCell("Level");
            table.addCell("Progress");

            for (Skill s : skills) {
                table.addCell(s.getSkillName());
                table.addCell(s.getLevel());
                table.addCell(s.getProgress() + "%");
            }

            doc.add(table);
            doc.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
