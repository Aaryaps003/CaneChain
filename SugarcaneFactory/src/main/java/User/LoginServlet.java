package User;

 

import User.UserDAO;
import User.User;

import java.io.IOException;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UserDAO userDAO;

    public void init() {
        userDAO = new UserDAO();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String uName = request.getParameter("username");
        String pWord = request.getParameter("password");

        try {
            User loggedInUser = userDAO.validateLogin(uName, pWord);

            if (loggedInUser != null) {
                // Login Success: Create a Session
                HttpSession session = request.getSession();
                session.setAttribute("activeUser", loggedInUser.getUsername());
                session.setAttribute("userRole", loggedInUser.getRole());

                // Route based on Role
                switch (loggedInUser.getRole()) {
                    case "SUPER_ADMIN":
                        response.sendRedirect("Dashboard"); // Has access to everything
                        break;
                    case "MANAGER":
                        response.sendRedirect("Dashboard"); // We will hide worker info in the JSP later based on this role
                        break;
                    case "FARMER":
                        // Save farmer ID in session to fetch their specific data
                        session.setAttribute("farmerId", loggedInUser.getFarmerId()); 
                        response.sendRedirect("farmerProfile.jsp"); 
                        break;
                    default:
                        response.sendRedirect("login.jsp?error=invalid_role");
                }
            } else {
                // Login Failed
                response.sendRedirect("login.jsp?error=true");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("login.jsp?error=db");
        }
    }
}