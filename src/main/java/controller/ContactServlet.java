package controller;

import java.io.IOException;

import dao.ContactDao;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/contact")
public class ContactServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String fname = req.getParameter("fname");
        String lname = req.getParameter("lname");
        String email = req.getParameter("email");
        String message = req.getParameter("message");

        ContactDao dao = new ContactDao();
        boolean saved = dao.saveMessage(fname, lname, email, message);

        if (saved) {
            resp.sendRedirect("contactus.jsp?msg=success");
        } else {
            resp.sendRedirect("contactus.jsp?msg=error");
        }
    }
}
