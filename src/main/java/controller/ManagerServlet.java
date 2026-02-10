package controller;

import dao.TaskDAO;
import dao.UserDAO;
import dao.NotificationDAO;
import model.User;
import model.Task;
import model.TaskLog;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Date;
import java.util.List;

@WebServlet("/manager/dashboard")
public class ManagerServlet extends HttpServlet {
    private TaskDAO taskDAO = new TaskDAO();
    private UserDAO userDAO = new UserDAO();
    private NotificationDAO notificationDAO = new NotificationDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("user") : null;

        if (user == null || !"MANAGER".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect("../login.jsp?error=Unauthorized");
            return;
        }

        String action = request.getParameter("action");
        if ("deleteUser".equals(action)) {
            try {
                int userId = Integer.parseInt(request.getParameter("id"));
                if (userDAO.deleteUser(userId)) {
                    response.sendRedirect("dashboard?msg=Employee removed successfully");
                    return;
                } else {
                    response.sendRedirect("dashboard?error=Failed to remove employee");
                    return;
                }
            } catch (Exception e) {
                response.sendRedirect("dashboard?error=Invalid Employee ID");
                return;
            }
        }

        List<Task> allTasks = taskDAO.getAllTasks();
        request.setAttribute("tasks", allTasks);

        List<User> employees = userDAO.getUsersByRole("EMPLOYEE");
        request.setAttribute("employees", employees);

        List<TaskLog> logs = taskDAO.getAllTaskLogs();
        request.setAttribute("taskLogs", logs);

        request.getRequestDispatcher("/manager/managerDashboard.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User manager = (session != null) ? (User) session.getAttribute("user") : null;

        if (manager == null || !"MANAGER".equalsIgnoreCase(manager.getRole())) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        String action = request.getParameter("action");
        if ("createTask".equals(action)) {
            try {
                Task task = new Task();
                task.setTitle(request.getParameter("title"));
                task.setDescription(request.getParameter("description"));
                task.setPriority(request.getParameter("priority"));
                task.setDeadline(Date.valueOf(request.getParameter("deadline")));
                task.setCreatedBy(manager.getId());
                task.setStatus("TO_DO");

                int employeeId = Integer.parseInt(request.getParameter("employeeId"));

                if (taskDAO.createTask(task, employeeId)) {
                    notificationDAO.addNotification(employeeId, "New Task Assigned: " + task.getTitle());
                    response.sendRedirect("dashboard?msg=Task created and assigned");
                } else {
                    response.sendRedirect("dashboard?error=Failed to create task");
                }
            } catch (Exception e) {
                response.sendRedirect("dashboard?error=Invalid task data");
            }
        } else if ("editUser".equals(action)) {
            try {
                User u = new User();
                u.setId(Integer.parseInt(request.getParameter("id")));
                u.setName(request.getParameter("name"));
                u.setEmail(request.getParameter("email"));
                u.setRole(request.getParameter("role"));
                u.setDepartment(request.getParameter("department"));
                u.setPassword(request.getParameter("password"));

                if (userDAO.updateUser(u)) {
                    response.sendRedirect("dashboard?msg=Employee details updated");
                } else {
                    response.sendRedirect("dashboard?error=Update failed");
                }
            } catch (Exception e) {
                response.sendRedirect("dashboard?error=Invalid data");
            }
        } else if ("editTask".equals(action)) {
            try {
                Task task = new Task();
                task.setId(Integer.parseInt(request.getParameter("id")));
                task.setTitle(request.getParameter("title"));
                task.setDescription(request.getParameter("description"));
                task.setPriority(request.getParameter("priority"));
                task.setDeadline(Date.valueOf(request.getParameter("deadline")));

                int employeeId = Integer.parseInt(request.getParameter("employeeId"));

                if (taskDAO.updateTask(task, employeeId)) {
                    response.sendRedirect("dashboard?msg=Task updated successfully");
                } else {
                    response.sendRedirect("dashboard?error=Task update failed");
                }
            } catch (Exception e) {
                e.printStackTrace();
                response.sendRedirect("dashboard?error=Invalid task data for update");
            }
        }
    }
}
