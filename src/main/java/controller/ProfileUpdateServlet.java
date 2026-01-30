package controller;

import java.io.File;
import java.io.IOException;

import dao.UserDao;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;
import model.User;

@WebServlet("/updateProfile")
@MultipartConfig   // 🔥 THIS WAS MISSING
public class ProfileUpdateServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();
        User u = (User) session.getAttribute("user");

        if (u == null) {
            resp.sendError(HttpServletResponse.SC_UNAUTHORIZED);
            return;
        }

        String name = req.getParameter("name");
        String email = req.getParameter("email");

        Part imagePart = req.getPart("image");
        String fileName = imagePart != null ? imagePart.getSubmittedFileName() : null;

        String imageName = u.getProfileImage();

        if (fileName != null && !fileName.isEmpty()) {
            String uploadPath = getServletContext().getRealPath("/uploads");
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdirs();

            imageName = System.currentTimeMillis() + "_" + fileName;
            imagePart.write(uploadPath + File.separator + imageName);
        }

        u.setName(name);
        u.setEmail(email);
        u.setProfileImage(imageName);

        new UserDao().updateUser(u);
        session.setAttribute("user", u);

        resp.getWriter().print("success");
    }
}
