package dao;

import model.Task;
import model.TaskLog;
import util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class TaskDAO {

    public boolean createTask(Task task, int employeeId) {
        String taskSql = "INSERT INTO tasks (title, description, priority, deadline, status, created_by) " +
                "VALUES (?, ?, ?, ?, 'TO_DO', ?)";

        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false);
            try (PreparedStatement stmt = conn.prepareStatement(taskSql, Statement.RETURN_GENERATED_KEYS)) {
                stmt.setString(1, task.getTitle());
                stmt.setString(2, task.getDescription());
                stmt.setString(3, task.getPriority());
                stmt.setDate(4, task.getDeadline());
                stmt.setInt(5, task.getCreatedBy());

                int affectedRows = stmt.executeUpdate();
                if (affectedRows == 0)
                    throw new SQLException("Creating task failed.");

                try (ResultSet generatedKeys = stmt.getGeneratedKeys()) {
                    if (generatedKeys.next()) {
                        int taskId = generatedKeys.getInt(1);
                        String assignSql = "INSERT INTO task_assignments (task_id, employee_id) VALUES (?, ?)";
                        try (PreparedStatement assignStmt = conn.prepareStatement(assignSql)) {
                            assignStmt.setInt(1, taskId);
                            assignStmt.setInt(2, employeeId);
                            assignStmt.executeUpdate();
                        }
                    }
                }
                conn.commit();
                return true;
            } catch (SQLException e) {
                conn.rollback();
                e.printStackTrace();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public List<Task> getAllTasks() {
        List<Task> tasks = new ArrayList<>();
        // Premium Query (Attempt to get all tracking dates)
        String premiumSql = "SELECT t.id, t.title, t.description, t.priority, t.deadline, t.status, t.created_by, t.created_at, t.completed_at, "
                +
                "u.name as creator_name, e.name as assignee_name, e.id as assignee_id, ta.assigned_at " +
                "FROM tasks t " +
                "LEFT JOIN users u ON t.created_by = u.id " +
                "LEFT JOIN task_assignments ta ON t.id = ta.task_id " +
                "LEFT JOIN users e ON ta.employee_id = e.id";

        // Fallback Query (Standard data only)
        String standardSql = "SELECT t.id, t.title, t.description, t.priority, t.deadline, t.status, t.created_by, t.created_at, "
                +
                "u.name as creator_name, e.name as assignee_name, e.id as assignee_id " +
                "FROM tasks t " +
                "LEFT JOIN users u ON t.created_by = u.id " +
                "LEFT JOIN task_assignments ta ON t.id = ta.task_id " +
                "LEFT JOIN users e ON ta.employee_id = e.id";

        try (Connection conn = DBConnection.getConnection()) {
            try (PreparedStatement stmt = conn.prepareStatement(premiumSql);
                    ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Task t = mapResultSetToTask(rs);
                    if (t != null)
                        tasks.add(t);
                }
            } catch (SQLException e) {
                // Fallback to standard if premium fails
                System.out.println("LOG: Missing tracking columns, falling back to standard view.");
                try (PreparedStatement stmt = conn.prepareStatement(standardSql);
                        ResultSet rs = stmt.executeQuery()) {
                    while (rs.next()) {
                        Task t = mapResultSetToTask(rs);
                        if (t != null)
                            tasks.add(t);
                    }
                } catch (SQLException e2) {
                    System.out.println("LOG: Severe database mismatch, trying emergency SQL.");
                    String emergencySql = "SELECT * FROM tasks";
                    try (PreparedStatement stmt = conn.prepareStatement(emergencySql);
                            ResultSet rs = stmt.executeQuery()) {
                        while (rs.next()) {
                            Task t = mapResultSetToTask(rs);
                            if (t != null)
                                tasks.add(t);
                        }
                    } catch (SQLException e3) {
                        e3.printStackTrace();
                    }
                }
            }
            System.out.println("DEBUG: Successfully loaded " + tasks.size() + " tasks.");
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return tasks;
    }

    public List<Task> getTasksByEmployee(int employeeId) {
        List<Task> tasks = new ArrayList<>();
        String sql = "SELECT t.*, u.name as creator_name, e.name as assignee_name, e.id as assignee_id " +
                "FROM tasks t " +
                "JOIN task_assignments ta ON t.id = ta.task_id " +
                "LEFT JOIN users u ON t.created_by = u.id " +
                "LEFT JOIN users e ON ta.employee_id = e.id " +
                "WHERE ta.employee_id = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, employeeId);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                tasks.add(mapResultSetToTask(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return tasks;
    }

    public boolean updateTaskStatus(int taskId, String status) {
        String baseSql = "UPDATE tasks SET status = ?";
        boolean isDone = "DONE".equals(status);
        String sql = isDone ? baseSql + ", completed_at = ? WHERE id = ?" : baseSql + " WHERE id = ?";

        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, status);
            if (isDone) {
                stmt.setTimestamp(2, new Timestamp(System.currentTimeMillis()));
                stmt.setInt(3, taskId);
            } else {
                stmt.setInt(2, taskId);
            }
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            // Fallback: If completed_at column doesn't exist, just update status
            String fallbackSql = "UPDATE tasks SET status = ? WHERE id = ?";
            try (Connection conn = DBConnection.getConnection();
                    PreparedStatement fallbackStmt = conn.prepareStatement(fallbackSql)) {
                fallbackStmt.setString(1, status);
                fallbackStmt.setInt(2, taskId);
                return fallbackStmt.executeUpdate() > 0;
            } catch (SQLException ex) {
                ex.printStackTrace();
            }
        }
        return false;
    }

    public boolean addTaskLog(TaskLog log) throws SQLException {
        // Ensure log_date is set to today if not provided
        if (log.getLogDate() == null) {
            log.setLogDate(new java.sql.Date(System.currentTimeMillis()));
        }

        String sql = "INSERT INTO task_logs (task_id, employee_id, description, time_spent, blockers, log_date) VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, log.getTaskId());
            stmt.setInt(2, log.getEmployeeId());
            stmt.setString(3, log.getDescription());
            stmt.setDouble(4, log.getTimeSpent());
            stmt.setString(5, log.getBlockers() != null ? log.getBlockers() : "");
            stmt.setDate(6, log.getLogDate());

            int rows = stmt.executeUpdate();
            return rows > 0;
        }
    }

    public boolean updateTaskLog(TaskLog log) throws SQLException {
        String sql = "UPDATE task_logs SET description = ?, time_spent = ?, blockers = ? WHERE id = ? AND employee_id = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, log.getDescription());
            stmt.setDouble(2, log.getTimeSpent());
            stmt.setString(3, log.getBlockers() != null ? log.getBlockers() : "");
            stmt.setInt(4, log.getId());
            stmt.setInt(5, log.getEmployeeId());

            return stmt.executeUpdate() > 0;
        }
    }

    public boolean deleteTaskLog(int logId, int employeeId) throws SQLException {
        String sql = "DELETE FROM task_logs WHERE id = ? AND employee_id = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, logId);
            stmt.setInt(2, employeeId);
            return stmt.executeUpdate() > 0;
        }
    }

    public List<TaskLog> getAllTaskLogs() {
        List<TaskLog> logs = new ArrayList<>();
        // Removed tl.created_at to prevent errors if column missing (JSP doesn't use
        // it)
        String sql = "SELECT tl.id, tl.task_id, tl.employee_id, tl.description, tl.time_spent, tl.blockers, tl.log_date, "
                + "t.title as task_title, u.name as employee_name "
                + "FROM task_logs tl "
                + "LEFT JOIN tasks t ON tl.task_id = t.id "
                + "LEFT JOIN users u ON tl.employee_id = u.id "
                + "ORDER BY tl.id DESC";

        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql);
                ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                TaskLog log = new TaskLog();
                log.setId(rs.getInt("id"));
                log.setTaskId(rs.getInt("task_id"));
                log.setEmployeeId(rs.getInt("employee_id"));
                log.setDescription(rs.getString("description"));
                log.setTimeSpent(rs.getDouble("time_spent"));
                log.setBlockers(rs.getString("blockers"));
                log.setLogDate(rs.getDate("log_date"));

                log.setTaskTitle(rs.getString("task_title"));
                log.setEmployeeName(rs.getString("employee_name"));

                if (log.getTaskTitle() == null)
                    log.setTaskTitle("Unknown Task");
                if (log.getEmployeeName() == null)
                    log.setEmployeeName("Unknown Employee");

                logs.add(log);
            }
        } catch (SQLException e) {
            System.err.println("Error getting all task logs: " + e.getMessage());
            e.printStackTrace();
        }
        return logs;
    }

    public List<TaskLog> getTaskLogsByEmployee(int employeeId) {
        List<TaskLog> logs = new ArrayList<>();
        // Removed tl.created_at to prevent errors if column missing
        String sql = "SELECT tl.id, tl.task_id, tl.employee_id, tl.description, tl.time_spent, tl.blockers, tl.log_date, "
                + "t.title as task_title, u.name as employee_name "
                + "FROM task_logs tl "
                + "LEFT JOIN tasks t ON tl.task_id = t.id "
                + "LEFT JOIN users u ON tl.employee_id = u.id "
                + "WHERE tl.employee_id = ? "
                + "ORDER BY tl.id DESC";

        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, employeeId);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                TaskLog log = new TaskLog();
                log.setId(rs.getInt("id"));
                log.setTaskId(rs.getInt("task_id"));
                log.setEmployeeId(rs.getInt("employee_id"));
                log.setDescription(rs.getString("description"));
                log.setTimeSpent(rs.getDouble("time_spent"));
                log.setBlockers(rs.getString("blockers"));
                log.setLogDate(rs.getDate("log_date"));

                log.setTaskTitle(rs.getString("task_title"));
                log.setEmployeeName(rs.getString("employee_name"));

                if (log.getTaskTitle() == null)
                    log.setTaskTitle("Unknown Task");
                if (log.getEmployeeName() == null)
                    log.setEmployeeName("Unknown Employee");

                logs.add(log);
            }
        } catch (SQLException e) {
            System.err.println("Error getting task logs: " + e.getMessage());
            e.printStackTrace();
        }
        return logs;
    }

    public int getTaskCountByStatus(String status) {
        String sql = "SELECT COUNT(*) FROM tasks WHERE status = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, status);
            ResultSet rs = stmt.executeQuery();
            if (rs.next())
                return rs.getInt(1);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public double getPerformanceScore(int employeeId) {
        String sql = "SELECT " +
                "COUNT(*) as total, " +
                "SUM(CASE WHEN status = 'DONE' THEN 1 ELSE 0 END) as completed, " +
                "SUM(CASE WHEN status = 'DONE' AND deadline >= CURRENT_DATE THEN 1 ELSE 0 END) as on_time " +
                "FROM tasks t " +
                "JOIN task_assignments ta ON t.id = ta.task_id " +
                "WHERE ta.employee_id = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, employeeId);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                int total = rs.getInt("total");
                int completed = rs.getInt("completed");
                int onTime = rs.getInt("on_time");

                if (total == 0)
                    return 0;

                double score = (completed * 100.0) / total;
                // Add bonus for on-time delivery
                if (completed > 0) {
                    score += (onTime * 10.0) / completed;
                }
                return Math.min(score, 100.0);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    private Task mapResultSetToTask(ResultSet rs) {
        Task task = new Task();
        try {
            try {
                task.setId(rs.getInt("id"));
            } catch (SQLException e) {
            }
            try {
                task.setTitle(rs.getString("title"));
            } catch (SQLException e) {
            }
            try {
                task.setDescription(rs.getString("description"));
            } catch (SQLException e) {
            }
            try {
                task.setPriority(rs.getString("priority"));
            } catch (SQLException e) {
            }
            try {
                task.setDeadline(rs.getDate("deadline"));
            } catch (SQLException e) {
            }
            try {
                task.setStatus(rs.getString("status"));
            } catch (SQLException e) {
            }
            try {
                task.setCreatedBy(rs.getInt("created_by"));
            } catch (SQLException e) {
            }
            try {
                task.setCreatedAt(rs.getTimestamp("created_at"));
            } catch (SQLException e) {
            }
            try {
                task.setCompletedAt(rs.getTimestamp("completed_at"));
            } catch (SQLException e) {
            }
            try {
                task.setCreatorName(rs.getString("creator_name"));
            } catch (SQLException e) {
            }
            try {
                task.setAssignedToId(rs.getInt("assignee_id"));
            } catch (SQLException e) {
            }
            try {
                task.setAssignedToName(rs.getString("assignee_name"));
            } catch (SQLException e) {
            }
            try {
                task.setAssignedAt(rs.getTimestamp("assigned_at"));
            } catch (SQLException e) {
            }
            return task;
        } catch (Exception e) {
            System.err.println("General error mapping result set: " + e.getMessage());
            return null;
        }
    }

    public boolean updateTask(Task task, int employeeId) {
        String updateTaskSql = "UPDATE tasks SET title = ?, description = ?, priority = ?, deadline = ? WHERE id = ?";
        String updateAssignSql = "UPDATE task_assignments SET employee_id = ? WHERE task_id = ?";

        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false);
            try {
                try (PreparedStatement stmt = conn.prepareStatement(updateTaskSql)) {
                    stmt.setString(1, task.getTitle());
                    stmt.setString(2, task.getDescription());
                    stmt.setString(3, task.getPriority());
                    stmt.setDate(4, task.getDeadline());
                    stmt.setInt(5, task.getId());
                    stmt.executeUpdate();
                }

                try (PreparedStatement stmt = conn.prepareStatement(updateAssignSql)) {
                    stmt.setInt(1, employeeId);
                    stmt.setInt(2, task.getId());
                    int rows = stmt.executeUpdate();
                    if (rows == 0) {
                        // If no assignment exists, insert one
                        String insertAssignSql = "INSERT INTO task_assignments (employee_id, task_id) VALUES (?, ?)";
                        try (PreparedStatement insertStmt = conn.prepareStatement(insertAssignSql)) {
                            insertStmt.setInt(1, employeeId);
                            insertStmt.setInt(2, task.getId());
                            insertStmt.executeUpdate();
                        }
                    }
                }

                conn.commit();
                return true;
            } catch (SQLException e) {
                conn.rollback();
                e.printStackTrace();
                return false;
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
