package controller;

import dao.UserDAO;
import model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // Basic validation
        if (email == null || email.trim().isEmpty() || password == null || password.trim().isEmpty()) {
            response.sendRedirect("login.jsp?error=Please enter both email and password");
            return;
        }

        User user = userDAO.login(email.trim(), password.trim());

        if (user != null) {
            // Create a new session for the user
            HttpSession session = request.getSession(true);
            session.setAttribute("user", user);
            session.setMaxInactiveInterval(30 * 60); // 30 minutes session timeout

            // Redirect based on role
            String role = (user.getRole() != null) ? user.getRole().trim().toUpperCase() : "";

            if ("ADMIN".equals(role)) {
                response.sendRedirect(request.getContextPath() + "/admin/dashboard");
            } else if ("MANAGER".equals(role)) {
                response.sendRedirect(request.getContextPath() + "/manager/dashboard");
            } else if ("EMPLOYEE".equals(role)) {
                response.sendRedirect(request.getContextPath() + "/employee/dashboard");
            } else {
                response.sendRedirect("login.jsp?error=Access Denied: Unknown Role assigned");
            }
        } else {
            response.sendRedirect("login.jsp?error=Invalid email or password");
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("login.jsp");
    }
}
