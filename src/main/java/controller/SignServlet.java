package controller;
import org.mindrot.jbcrypt.BCrypt;
import dao.UserDao;
import model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/signup")
public class SignServlet extends HttpServlet {

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {

	    String name = request.getParameter("name");
	    String email = request.getParameter("email");
	    String password = request.getParameter("password");

	    if(name == null || name.trim().isEmpty() ||
	    		   email == null || email.trim().isEmpty() ||
	    		   password == null || password.trim().isEmpty()) {

	    		    request.setAttribute("error", "All fields are required");
	    		    request.getRequestDispatcher("signup.jsp").forward(request, response);
	    		    return;
	    		}


	    if(UserDao.emailExists(email)) {
	        request.setAttribute("msg", "Email already registered");
	        request.getRequestDispatcher("signup.jsp").forward(request, response);
	        return;
	    }

	    String hashedPassword = BCrypt.hashpw(password, BCrypt.gensalt());

	    User user = new User();
	    user.setName(name);
	    user.setEmail(email);
	    user.setPassword(hashedPassword);
	    user.setRole("user"); // ✅ important for NOT NULL column

	    boolean saved = new UserDao().saveUser(user);

	    if(saved) {
	        System.out.println("User saved: " + email);
	        response.sendRedirect("dashboard");
	    } else {
	        request.setAttribute("error", "Something went wrong, try again.");
	        request.getRequestDispatcher("signup.jsp").forward(request, response);
	    }
	}

}
