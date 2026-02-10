package controller;

import dao.TaskDAO;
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
import java.util.List;

@WebServlet("/employee/dashboard")
public class EmployeeServlet extends HttpServlet {
    private TaskDAO taskDAO = new TaskDAO();
    private NotificationDAO notificationDAO = new NotificationDAO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("user") : null;

        if (user == null || !"EMPLOYEE".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect("../login.jsp?error=Unauthorized");
            return;
        }

        String action = request.getParameter("action");
        if ("checkNotifications".equals(action)) {
            List<model.Notification> notifications = notificationDAO.getNotificationsByUser(user.getId());
            StringBuilder json = new StringBuilder("[");
            boolean first = true;
            boolean hasUnread = false;

            for (model.Notification n : notifications) {
                if (!n.isRead()) {
                    if (!first)
                        json.append(",");
                    json.append(String.format("{\"message\": \"%s\"}", n.getMessage().replace("\"", "\\\"")));
                    first = false;
                    hasUnread = true;
                }
            }
            json.append("]");

            if (hasUnread) {
                notificationDAO.markAsRead(user.getId());
            }

            response.setContentType("application/json");
            response.getWriter().write(json.toString());
            return;
        }

        List<Task> myTasks = taskDAO.getTasksByEmployee(user.getId());
        request.setAttribute("tasks", myTasks);

        List<TaskLog> myLogs = taskDAO.getTaskLogsByEmployee(user.getId());
        request.setAttribute("taskLogs", myLogs);

        double performanceScore = taskDAO.getPerformanceScore(user.getId());
        request.setAttribute("performanceScore", performanceScore);

        request.setAttribute("notifications", notificationDAO.getNotificationsByUser(user.getId()));

        request.getRequestDispatcher("/employee/employeeDashboard.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("user") : null;

        if (user == null || !"EMPLOYEE".equalsIgnoreCase(user.getRole())) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        String action = request.getParameter("action");
        if ("updateStatus".equals(action)) {
            try {
                int taskId = Integer.parseInt(request.getParameter("taskId"));
                String status = request.getParameter("status");
                taskDAO.updateTaskStatus(taskId, status);

                response.sendRedirect("dashboard?msg=Status updated");
            } catch (Exception e) {
                response.sendRedirect("dashboard?error=Error updating status: " + e.getMessage());
            }
        } else if ("submitLog".equals(action)) {
            TaskLog log = null;
            try {
                log = new TaskLog();

                String taskIdStr = request.getParameter("taskId");
                if (taskIdStr == null || taskIdStr.isEmpty()) {
                    throw new Exception("Task ID is missing");
                }
                log.setTaskId(Integer.parseInt(taskIdStr));

                log.setEmployeeId(user.getId());

                String desc = request.getParameter("description");
                if (desc == null || desc.trim().isEmpty()) {
                    throw new Exception("Description is required");
                }
                log.setDescription(desc);

                String timeStr = request.getParameter("timeSpent");
                if (timeStr == null || timeStr.isEmpty()) {
                    throw new Exception("Time spent is missing");
                }
                log.setTimeSpent(Double.parseDouble(timeStr));

                log.setBlockers(request.getParameter("blockers"));

                if (taskDAO.addTaskLog(log)) {
                    response.sendRedirect("dashboard?msg=Work log submitted");
                } else {
                    response.sendRedirect("dashboard?error=Database error: Failed to save log (Zero rows affected)");
                }
            } catch (NumberFormatException e) {
                response.sendRedirect("dashboard?error=Invalid number format");
            } catch (java.sql.SQLException e) {
                String errorMsg = e.getMessage().replace(" ", "%20");
                response.sendRedirect("dashboard?error=Database%20Error:%20" + errorMsg);
            } catch (Exception e) {
                String errorMsg = e.getMessage().replace(" ", "%20");
                response.sendRedirect("dashboard?error=" + errorMsg);
            }
        } else if ("editLog".equals(action)) {
            try {
                TaskLog log = new TaskLog();
                int logId = Integer.parseInt(request.getParameter("logId"));
                log.setId(logId);
                log.setEmployeeId(user.getId()); // Security check

                String desc = request.getParameter("description");
                if (desc == null || desc.trim().isEmpty()) {
                    throw new Exception("Description is required");
                }
                log.setDescription(desc);

                String timeStr = request.getParameter("timeSpent");
                log.setTimeSpent(Double.parseDouble(timeStr));

                log.setBlockers(request.getParameter("blockers"));

                if (taskDAO.updateTaskLog(log)) {
                    response.sendRedirect("dashboard?msg=Work log updated");
                } else {
                    response.sendRedirect("dashboard?error=Failed to update log or unauthorized");
                }
            } catch (Exception e) {
                response.sendRedirect("dashboard?error=Error updating log: " + e.getMessage());
            }
        } else if ("deleteLog".equals(action)) {
            try {
                int logId = Integer.parseInt(request.getParameter("logId"));
                if (taskDAO.deleteTaskLog(logId, user.getId())) {
                    response.sendRedirect("dashboard?msg=Log deleted successfully");
                } else {
                    response.sendRedirect("dashboard?error=Failed to delete log or unauthorized");
                }
            } catch (Exception e) {
                response.sendRedirect("dashboard?error=Error deleting log: " + e.getMessage());
            }
        }
    }
}
