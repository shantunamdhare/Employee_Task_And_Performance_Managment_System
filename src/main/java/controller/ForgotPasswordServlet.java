package controller;

import dao.UserDAO;
import model.User;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;
import java.util.Random;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/forgotPassword")
public class ForgotPasswordServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        response.setContentType("application/json");
        PrintWriter out = response.getWriter();

        if ("verify_code".equals(action)) {
            // Step 2: Verify Code and Reset Password
            String email = (String) request.getSession().getAttribute("reset_email");
            String sessionCode = (String) request.getSession().getAttribute("reset_code");
            String inputCode = request.getParameter("code");
            String newPassword = request.getParameter("newPassword");

            if (email == null || sessionCode == null) {
                out.write("{\"status\":\"error\", \"message\":\"Session expired. Please try again.\"}");
                return;
            }

            if (!sessionCode.equals(inputCode)) {
                out.write("{\"status\":\"error\", \"message\":\"Invalid verification code.\"}");
                return;
            }

            // Update Password
            List<User> users = userDAO.getAllUsers();
            User targetUser = null;
            for (User u : users) {
                if (u.getEmail().equalsIgnoreCase(email)) {
                    targetUser = u;
                    break;
                }
            }

            if (targetUser != null) {
                targetUser.setPassword(newPassword);
                if (userDAO.updateUser(targetUser)) {
                    request.getSession().removeAttribute("reset_email");
                    request.getSession().removeAttribute("reset_code");
                    out.write("{\"status\":\"success\", \"message\":\"Password updated successfully!\"}");
                } else {
                    out.write("{\"status\":\"error\", \"message\":\"Database error occurred.\"}");
                }
            } else {
                out.write("{\"status\":\"error\", \"message\":\"User not found.\"}");
            }

        } else {
            // Step 1: Send Code
            String email = request.getParameter("email");

            if (email == null || email.trim().isEmpty()) {
                out.write("{\"status\":\"error\", \"message\":\"Email is required\"}");
                return;
            }

            List<User> users = userDAO.getAllUsers();
            boolean exists = false;
            for (User u : users) {
                if (u.getEmail().equalsIgnoreCase(email)) {
                    exists = true;
                    break;
                }
            }

            if (exists) {
                String code = String.format("%06d", new Random().nextInt(999999));
                request.getSession().setAttribute("reset_code", code);
                request.getSession().setAttribute("reset_email", email);

                // In a real app, send email here. For this request, we return it to
                // display/demo.
                System.out.println("Generated Reset Code: " + code);
                out.write("{\"status\":\"success\", \"message\":\"Code sent\", \"demo_code\":\"" + code + "\"}");
            } else {
                out.write("{\"status\":\"error\", \"message\":\"Email address not found\"}");
            }
        }
    }
}
