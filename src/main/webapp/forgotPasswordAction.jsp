<%@ page language="java" contentType="application/json; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="dao.UserDAO" %>
<%@ page import="model.User" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Random" %>

<%
    response.setContentType("application/json");
    response.setCharacterEncoding("UTF-8");

    if (session == null) {
        out.print("{\"status\":\"error\",\"message\":\"Session expired. Please refresh the page.\"}");
        return;
    }

    try {
        String action = request.getParameter("action");
        UserDAO userDAO = new UserDAO();

        if ("verify_code".equals(action)) {
            // --- Verify Code Logic ---
            String email = (String) session.getAttribute("reset_email");
            String sessionCode = (String) session.getAttribute("reset_code");
            String inputCode = request.getParameter("code");
            String newPassword = request.getParameter("newPassword");

            if (email == null || sessionCode == null) {
                out.print("{\"status\":\"error\",\"message\":\"Verification session expired. Please start over.\"}");
            } else if (inputCode == null || !sessionCode.equals(inputCode.trim())) {
                out.print("{\"status\":\"error\",\"message\":\"Invalid verification code.\"}");
            } else {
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
                        session.removeAttribute("reset_email");
                        session.removeAttribute("reset_code");
                        out.print("{\"status\":\"success\",\"message\":\"Password updated successfully!\"}");
                    } else {
                        out.print("{\"status\":\"error\",\"message\":\"Database error: Could not update password.\"}");
                    }
                } else {
                    out.print("{\"status\":\"error\",\"message\":\"User account not found.\"}");
                }
            }

        } else {
            // --- Send Code Logic ---
            String email = request.getParameter("email");

            if (email == null || email.trim().isEmpty()) {
                out.print("{\"status\":\"error\",\"message\":\"Email address is required.\"}");
            } else {
                List<User> users = userDAO.getAllUsers();
                boolean exists = false;

                for (User u : users) {
                    if (u.getEmail() != null && u.getEmail().equalsIgnoreCase(email)) {
                        exists = true;
                        break;
                    }
                }

                if (exists) {
                    String code = String.format("%06d", new Random().nextInt(999999));
                    session.setAttribute("reset_code", code);
                    session.setAttribute("reset_email", email);

                    // Demo response (email sending not included)
                    out.print("{\"status\":\"success\",\"message\":\"Code sent.\",\"demo_code\":\"" + code + "\"}");
                } else {
                    out.print("{\"status\":\"error\",\"message\":\"No account found with this email address.\"}");
                }
            }
        }

    } catch (Exception e) {
        String error = e.getMessage() != null ? e.getMessage().replace("\"", "'") : "Unknown Error";
        out.print("{\"status\":\"error\",\"message\":\"System Error: " + error + "\"}");
    }
%>
