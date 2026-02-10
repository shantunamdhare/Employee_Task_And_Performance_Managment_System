package controller;

import dao.UserDAO;
import dao.TaskDAO;
import model.User;
import model.Task;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/admin/dashboard")
@jakarta.servlet.annotation.MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, // 2MB
        maxFileSize = 1024 * 1024 * 10, // 10MB
        maxRequestSize = 1024 * 1024 * 50) // 50MB
public class AdminServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();
    private TaskDAO taskDAO = new TaskDAO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("user") : null;

        if (user == null || !"ADMIN".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/login.jsp?error=Please login as Admin");
            return;
        }

        String action = request.getParameter("action");
        if ("deleteUser".equals(action)) {
            try {
                int userId = Integer.parseInt(request.getParameter("id"));
                if (userDAO.deleteUser(userId)) {
                    response.sendRedirect("dashboard?msg=User deleted successfully");
                    return;
                } else {
                    response.sendRedirect("dashboard?error=Failed to delete user");
                    return;
                }
            } catch (Exception e) {
                response.sendRedirect("dashboard?error=Invalid User ID");
                return;
            }
        }

        try {
            List<Task> allTasks = taskDAO.getAllTasks();
            int totalTasks = (allTasks != null) ? allTasks.size() : 0;

            request.setAttribute("totalUsers", userDAO.getUserCount());
            request.setAttribute("totalTasks", totalTasks);
            request.setAttribute("pendingTasks", taskDAO.getTaskCountByStatus("TO_DO"));
            request.setAttribute("completedTasks", taskDAO.getTaskCountByStatus("DONE"));

            List<User> allUsers = userDAO.getAllUsers();
            request.setAttribute("users", allUsers);
            request.setAttribute("tasks", allTasks);

            request.getRequestDispatcher("/admin/adminDashboard.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/login.jsp?error=System error occurred");
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User currentAdmin = (session != null) ? (User) session.getAttribute("user") : null;

        if (currentAdmin == null || !"ADMIN".equalsIgnoreCase(currentAdmin.getRole())) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        String action = request.getParameter("action");
        if ("addUser".equals(action)) {
            User newUser = new User();
            newUser.setName(request.getParameter("name"));
            newUser.setEmail(request.getParameter("email"));
            newUser.setPassword(request.getParameter("password"));
            newUser.setRole(request.getParameter("role"));
            newUser.setDepartment(request.getParameter("department"));

            // File Upload
            try {
                jakarta.servlet.http.Part filePart = request.getPart("profilePicture");
                String fileName = saveProfilePicture(filePart, request);
                if (fileName != null) {
                    newUser.setProfilePicture(fileName);
                }
            } catch (Exception e) {
                e.printStackTrace();
            }

            if (userDAO.addUser(newUser)) {
                response.sendRedirect("dashboard?msg=User added successfully");
            } else {
                response.sendRedirect("dashboard?error=Failed to add user (Email might exist)");
            }
        } else if ("deleteUser".equals(action)) {
            int userId = Integer.parseInt(request.getParameter("id"));
            if (userDAO.deleteUser(userId)) {
                response.sendRedirect("dashboard?msg=User deleted successfully");
            } else {
                response.sendRedirect("dashboard?error=Failed to delete user");
            }
        } else if ("editUser".equals(action)) {
            User updatedUser = new User();
            updatedUser.setId(Integer.parseInt(request.getParameter("id")));
            updatedUser.setName(request.getParameter("name"));
            updatedUser.setEmail(request.getParameter("email"));
            updatedUser.setRole(request.getParameter("role"));
            updatedUser.setDepartment(request.getParameter("department"));
            updatedUser.setPassword(request.getParameter("password"));

            // File Upload
            try {
                jakarta.servlet.http.Part filePart = request.getPart("profilePicture");
                String fileName = saveProfilePicture(filePart, request);
                if (fileName != null) {
                    updatedUser.setProfilePicture(fileName);
                }
            } catch (Exception e) {
                e.printStackTrace();
            }

            if (userDAO.updateUser(updatedUser)) {
                response.sendRedirect("dashboard?msg=User updated successfully");
            } else {
                response.sendRedirect("dashboard?error=Failed to update user");
            }
        }
    }

    private String saveProfilePicture(jakarta.servlet.http.Part part, HttpServletRequest request) {
        if (part == null || part.getSize() == 0)
            return null;

        try {
            String fileName = java.nio.file.Paths.get(part.getSubmittedFileName()).getFileName().toString();
            // Sanitize filename
            fileName = System.currentTimeMillis() + "_" + fileName.replaceAll("\\s", "_");

            String uploadPath = request.getServletContext().getRealPath("") + "images" + java.io.File.separator
                    + "profiles";
            java.io.File uploadDir = new java.io.File(uploadPath);
            if (!uploadDir.exists())
                uploadDir.mkdir();

            part.write(uploadPath + java.io.File.separator + fileName);
            return fileName;
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
}
