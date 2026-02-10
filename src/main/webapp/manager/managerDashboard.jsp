<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="model.User, model.Task, model.TaskLog, java.util.List" %>
        <% User user=(User) session.getAttribute("user"); if (user==null || !"MANAGER".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/login.jsp?error=Access Denied" ); return; } List<Task>
            tasks = (List<Task>) request.getAttribute("tasks");
                List<User> employees = (List<User>) request.getAttribute("employees");
                        List<TaskLog> taskLogs = (List<TaskLog>) request.getAttribute("taskLogs");
                                %>
                                <!DOCTYPE html>
                                <html lang="en">

                                <head>
                                    <meta charset="UTF-8">
                                    <meta name="viewport" content="width=device-width, initial-scale=1.0">
                                    <title>Enterprise Manager Board | TaskFlow Pro</title>
                                    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
                                        rel="stylesheet">
                                    <link
                                        href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"
                                        rel="stylesheet">
                                    <link
                                        href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&display=swap"
                                        rel="stylesheet">
                                    <link href="<%= request.getContextPath() %>/css/modern-dashboard.css"
                                        rel="stylesheet">
                                </head>

                                <body>
                                    <div class="dashboard-container">
                                        <!-- Sidebar -->
                                        <aside class="sidebar d-none d-lg-flex">
                                            <div class="sidebar-header mb-4">
                                                <div class="brand-logo d-flex align-items-center gap-2">
                                                    <img src="<%= request.getContextPath() %>/images/real_logo.jpg"
                                                        alt="Logo" style="height: 40px; border-radius: 8px;">
                                                    <span class="fs-5 fw-bold"
                                                        style="color: #1e293b; letter-spacing: -0.5px;">GTechnoHubb</span>
                                                </div>
                                            </div>

                                            <nav class="nav flex-column w-100 gap-2">
                                                <a class="nav-link active d-flex align-items-center gap-3 px-3 py-3 rounded-3"
                                                    href="#" id="board-nav" onclick="showSection('board')"
                                                    style="transition: all 0.2s;">
                                                    <i class="fas fa-columns w-20"></i> <span class="fw-medium">Team
                                                        Board</span>
                                                </a>
                                                <a class="nav-link d-flex align-items-center gap-3 px-3 py-3 rounded-3"
                                                    href="#" id="progress-nav" onclick="showSection('progress')">
                                                    <i class="fas fa-chart-line w-20"></i> <span class="fw-medium">Daily
                                                        Progress</span>
                                                </a>
                                                <a class="nav-link d-flex align-items-center gap-3 px-3 py-3 rounded-3"
                                                    href="#" id="team-nav" onclick="showSection('team')">
                                                    <i class="fas fa-users w-20"></i> <span class="fw-medium">My
                                                        Team</span>
                                                </a>
                                                <a class="nav-link d-flex align-items-center gap-3 px-3 py-3 rounded-3"
                                                    href="#" data-bs-toggle="modal" data-bs-target="#createTaskModal">
                                                    <i class="fas fa-plus-circle w-20"></i> <span
                                                        class="fw-medium">Create Task</span>
                                                </a>

                                                <a class="nav-link logout-btn mt-auto d-flex align-items-center gap-3 px-3 py-3 rounded-3"
                                                    href="<%= request.getContextPath() %>/logout">
                                                    <i class="fas fa-sign-out-alt w-20"></i> <span
                                                        class="fw-medium">Logout</span>
                                                </a>
                                            </nav>
                                        </aside>

                                        <!-- Main Content -->
                                        <main class="main-content" style="background-color: #f8fafc;">

                                            <!-- Section: Team Board -->
                                            <div id="board-section">
                                                <!-- Professional Company Banner -->


                                                <header
                                                    class="d-flex justify-content-between align-items-end mb-4 px-1">
                                                    <div>
                                                        <h4 class="fw-bold text-dark mb-1">Manager Console</h4>
                                                        <p class="text-muted mb-0 small">Orchestrating delivery and
                                                            excellence</p>
                                                    </div>
                                                    <button class="btn btn-primary shadow-sm rounded-pill px-4"
                                                        data-bs-toggle="modal" data-bs-target="#createTaskModal">
                                                        <i class="fas fa-plus me-2"></i>New Task
                                                    </button>
                                                </header>

                                                <div class="kanban-board">
                                                    <!-- TO DO -->
                                                    <div class="kanban-col">
                                                        <div class="kanban-col-header">
                                                            <h6 class="fw-bold text-muted mb-0">BACKLOG</h6>
                                                            <span class="badge bg-white text-dark shadow-sm">
                                                                <%= (tasks !=null) ? tasks.stream().filter(t ->
                                                                    "TO_DO".equals(t.getStatus())).count() : 0 %>
                                                            </span>
                                                        </div>
                                                        <div class="task-list">
                                                            <% if (tasks !=null) { for (Task t : tasks) { if
                                                                ("TO_DO".equals(t.getStatus())) { %>
                                                                <div class="task-card">
                                                                    <div class="d-flex justify-content-between mb-2">
                                                                        <span class="small fw-bold text-primary">
                                                                            <i class="fas fa-user-circle me-1"></i>
                                                                            <%= t.getAssignedToName() %>
                                                                        </span>
                                                                        <div class="d-flex align-items-center">
                                                                            <button
    class="btn btn-link p-0 me-2 text-muted btn-edit-task"
    data-id="<%= t.getId() %>"
    data-title="<%= t.getTitle() != null ? t.getTitle().replace("\"", "&quot;").replace("\n", " ").replace("\r", "") : "" %>"
    data-desc="<%= t.getDescription() != null ? t.getDescription().replace("\"", "&quot;").replace("\n", " ").replace("\r", "") : "" %>"
    data-priority="<%= t.getPriority() %>"
    data-deadline="<%= t.getDeadline() %>"
    data-assignee="<%= t.getAssignedToId() %>"
>
    <i class="fas fa-pencil-alt small"></i>
</button>


                                                                            <div class="priority-dot bg-<%= t.getPriority().toLowerCase() %>"
                                                                                title="<%= t.getPriority() %>"></div>
                                                                        </div>
                                                                    </div>
                                                                    <h6 class="fw-bold mb-1">
                                                                        <%= t.getTitle() %>
                                                                    </h6>
                                                                    <p class="small text-muted mb-3">
                                                                        <%= t.getDescription() %>
                                                                    </p>
                                                                    <div
                                                                        class="d-flex justify-content-between align-items-center mt-3">
                                                                        <div class="small text-muted">
                                                                            <i class="far fa-calendar-alt me-1"></i>
                                                                            <%= t.getDeadline() %>
                                                                        </div>
                                                                        <img src="https://ui-avatars.com/api/?name=<%= t.getAssignedToName() %>&size=24"
                                                                            class="rounded-circle">
                                                                    </div>
                                                                </div>
                                                                <% } } } %>
                                                        </div>
                                                    </div>

                                                    <!-- IN PROGRESS -->
                                                    <div class="kanban-col">
                                                        <div class="kanban-col-header">
                                                            <h6 class="fw-bold text-primary mb-0">IN PROGRESS</h6>
                                                            <span class="badge bg-primary bg-opacity-10 text-primary">
                                                                <%= (tasks !=null) ? tasks.stream().filter(t ->
                                                                    "IN_PROGRESS".equals(t.getStatus())).count() : 0 %>
                                                            </span>
                                                        </div>
                                                        <div class="task-list">
                                                            <% if (tasks !=null) { for (Task t : tasks) { if
                                                                ("IN_PROGRESS".equals(t.getStatus())) { %>
                                                                <div class="task-card"
                                                                    style="border-left: 4px solid var(--primary);">
                                                                    <div class="d-flex justify-content-between mb-2">
                                                                        <span class="small fw-bold text-primary">
                                                                            <i class="fas fa-user-circle me-1"></i>
                                                                            <%= t.getAssignedToName() %>
                                                                        </span>
                                                                        <div class="d-flex align-items-center">
                                                                            <button
    class="btn btn-link p-0 me-2 text-muted btn-edit-task"
    data-id="<%= t.getId() %>"
    data-title="<%= t.getTitle() != null ? t.getTitle().replace("\"", "&quot;").replace("\n", " ").replace("\r", "") : "" %>"
    data-desc="<%= t.getDescription() != null ? t.getDescription().replace("\"", "&quot;").replace("\n", " ").replace("\r", "") : "" %>"
    data-priority="<%= t.getPriority() %>"
    data-deadline="<%= t.getDeadline() %>"
    data-assignee="<%= t.getAssignedToId() %>"
>
    <i class="fas fa-pencil-alt small"></i>
</button>


                                                                            <div
                                                                                class="priority-dot bg-<%= t.getPriority().toLowerCase() %>">
                                                                            </div>
                                                                        </div>
                                                                    </div>
                                                                    <h6 class="fw-bold mb-1">
                                                                        <%= t.getTitle() %>
                                                                    </h6>
                                                                    <p class="small text-muted mb-3">
                                                                        <%= t.getDescription() %>
                                                                    </p>
                                                                    <div
                                                                        class="d-flex justify-content-between align-items-center mt-3">
                                                                        <span
                                                                            class="badge bg-primary bg-opacity-10 text-primary extra-small">Active</span>
                                                                        <img src="https://ui-avatars.com/api/?name=<%= t.getAssignedToName() %>&size=24"
                                                                            class="rounded-circle">
                                                                    </div>
                                                                </div>
                                                                <% } } } %>
                                                        </div>
                                                    </div>

                                                    <!-- DONE -->
                                                    <div class="kanban-col">
                                                        <div class="kanban-col-header">
                                                            <h6 class="fw-bold text-success mb-0">COMPLETED</h6>
                                                            <span class="badge bg-success bg-opacity-10 text-success">
                                                                <%= (tasks !=null) ? tasks.stream().filter(t ->
                                                                    "DONE".equals(t.getStatus())).count() : 0 %>
                                                            </span>
                                                        </div>
                                                        <div class="task-list">
                                                            <% if (tasks !=null) { for (Task t : tasks) { if
                                                                ("DONE".equals(t.getStatus())) { %>
                                                                <div class="task-card opacity-75">
                                                                    <div class="d-flex justify-content-between mb-2">
                                                                        <span class="small fw-bold text-success">
                                                                            <i class="fas fa-check-circle me-1"></i>
                                                                            <%= t.getAssignedToName() %>
                                                                        </span>
                                                                        <div class="d-flex align-items-center">
                                                                            <button
    class="btn btn-link p-0 me-2 text-muted btn-edit-task"
    data-id="<%= t.getId() %>"
    data-title="<%= t.getTitle() != null ? t.getTitle().replace("\"", "&quot;").replace("\n", " ").replace("\r", "") : "" %>"
    data-desc="<%= t.getDescription() != null ? t.getDescription().replace("\"", "&quot;").replace("\n", " ").replace("\r", "") : "" %>"
    data-priority="<%= t.getPriority() %>"
    data-deadline="<%= t.getDeadline() %>"
    data-assignee="<%= t.getAssignedToId() %>"
>
    <i class="fas fa-pencil-alt small"></i>
</button>

                                                                            <span
                                                                                class="badge bg-success bg-opacity-10 text-success extra-small">Done</span>
                                                                        </div>
                                                                    </div>
                                                                    <h6
                                                                        class="fw-bold text-decoration-line-through mb-1">
                                                                        <%= t.getTitle() %>
                                                                    </h6>
                                                                    <div class="mt-3">
                                                                        <div class="progress" style="height: 4px;">
                                                                            <div class="progress-bar bg-success"
                                                                                style="width: 100%"></div>
                                                                        </div>
                                                                        <div
                                                                            class="d-flex justify-content-between align-items-center mt-2">
                                                                            <span
                                                                                class="small text-muted">Completed</span>
                                                                            <img src="https://ui-avatars.com/api/?name=<%= t.getAssignedToName() %>&size=24"
                                                                                class="rounded-circle">
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                                <% } } } %>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>

                                            <!-- Section: Progress -->
                                            <div id="progress-section" style="display: none;">
                                                <header class="top-header">
                                                    <div>
                                                        <h2 class="fw-bold mb-1">Daily Progress Stream</h2>
                                                        <p class="text-muted mb-0">Real-time updates from your
                                                            engineering team</p>
                                                    </div>
                                                    <span
                                                        class="badge bg-white border text-dark p-2 px-3 shadow-sm rounded-pill">
                                                        <i class="fas fa-calendar-day me-2 text-primary"></i>Today: <%=
                                                            new java.sql.Date(System.currentTimeMillis()) %>
                                                    </span>
                                                </header>

                                                <% double totalHours=0; int obstacles=0; int todayLogs=(taskLogs !=null)
                                                    ? taskLogs.size() : 0; if (taskLogs !=null) { for (TaskLog l :
                                                    taskLogs) { totalHours +=l.getTimeSpent(); if (l.getBlockers()
                                                    !=null && !l.getBlockers().isEmpty()) obstacles++; } } %>

                                                    <div class="row g-4 mb-5">
                                                        <div class="col-md-4">
                                                            <div class="stat-card">
                                                                <div
                                                                    class="stat-icon bg-primary bg-opacity-10 text-primary">
                                                                    <i class="fas fa-clock"></i>
                                                                </div>
                                                                <div class="stat-value">
                                                                    <%= totalHours %> <span
                                                                            class="fs-6 fw-normal text-muted">hours</span>
                                                                </div>
                                                                <div class="stat-label">Total Hours Logged</div>
                                                            </div>
                                                        </div>
                                                        <div class="col-md-4">
                                                            <div class="stat-card">
                                                                <div
                                                                    class="stat-icon bg-success bg-opacity-10 text-success">
                                                                    <i class="fas fa-file-invoice"></i>
                                                                </div>
                                                                <div class="stat-value">
                                                                    <%= todayLogs %> <span
                                                                            class="fs-6 fw-normal text-muted">logs</span>
                                                                </div>
                                                                <div class="stat-label">Daily Contributions</div>
                                                            </div>
                                                        </div>
                                                        <div class="col-md-4">
                                                            <div class="stat-card">
                                                                <div
                                                                    class="stat-icon bg-danger bg-opacity-10 text-danger">
                                                                    <i class="fas fa-exclamation-triangle"></i>
                                                                </div>
                                                                <div class="stat-value">
                                                                    <%= obstacles %> <span
                                                                            class="fs-6 fw-normal text-muted">blockers</span>
                                                                </div>
                                                                <div class="stat-label">Obstacles Identified</div>
                                                            </div>
                                                        </div>
                                                    </div>

                                                    <div class="glass-table">
                                                        <div class="table-responsive">
                                                            <table class="table align-middle">
                                                                <thead>
                                                                    <tr>
                                                                        <th>DATE</th>
                                                                        <th>EMPLOYEE</th>
                                                                        <th>TASK / PROJECT</th>
                                                                        <th style="width: 30%;">DESCRIPTION</th>
                                                                        <th>HOURS</th>
                                                                        <th>BLOCKERS</th>
                                                                    </tr>
                                                                </thead>
                                                                <tbody>
                                                                    <% if (taskLogs !=null && !taskLogs.isEmpty()) { for
                                                                        (TaskLog l : taskLogs) { %>
                                                                        <tr>
                                                                            <td class="small fw-bold ps-4">
                                                                                <%= l.getLogDate() %>
                                                                            </td>
                                                                            <td>
                                                                                <div class="d-flex align-items-center">
                                                                                    <img src="https://ui-avatars.com/api/?name=<%= l.getEmployeeName() %>&background=random&size=32"
                                                                                        class="rounded-circle me-2">
                                                                                    <span
                                                                                        class="small fw-bold text-dark">
                                                                                        <%= l.getEmployeeName() %>
                                                                                    </span>
                                                                                </div>
                                                                            </td>
                                                                            <td>
                                                                                <div class="small fw-bold text-primary">
                                                                                    <%= l.getTaskTitle() %>
                                                                                </div>
                                                                                <div class="extra-small text-muted">ID:
                                                                                    #<%= l.getTaskId() %>
                                                                                </div>
                                                                            </td>
                                                                            <td>
                                                                                <div class="description-box">
                                                                                    <%= l.getDescription() %>
                                                                                </div>
                                                                            </td>
                                                                            <td>
                                                                                <div class="d-flex align-items-center"
                                                                                    style="min-width: 100px;">
                                                                                    <div class="progress flex-grow-1 me-2"
                                                                                        style="height: 6px;">
                                                                                        <div class="progress-bar bg-primary rounded-pill"
                                                                                            style="width: <%= (int)Math.min((l.getTimeSpent()/8.0)*100, 100) %>%;">
                                                                                        </div>
                                                                                    </div>
                                                                                    <span
                                                                                        class="small fw-bold text-dark">
                                                                                        <%= String.format("%.1f",
                                                                                            l.getTimeSpent()) %>h
                                                                                    </span>
                                                                                </div>
                                                                            </td>
                                                                            <td class="pe-4">
                                                                                <% if (l.getBlockers() !=null &&
                                                                                    !l.getBlockers().isEmpty()) { %>
                                                                                    <span
                                                                                        class="badge bg-danger bg-opacity-10 text-danger"><i
                                                                                            class="fas fa-exclamation-triangle me-1"></i>
                                                                                        <%= l.getBlockers() %>
                                                                                    </span>
                                                                                    <% } else { %>
                                                                                        <span
                                                                                            class="badge bg-success bg-opacity-10 text-success"><i
                                                                                                class="fas fa-check-circle me-1"></i>
                                                                                            Clear</span>
                                                                                        <% } %>
                                                                            </td>
                                                                        </tr>
                                                                        <% } } else { %>
                                                                            <tr>
                                                                                <td colspan="6"
                                                                                    class="text-center py-5">
                                                                                    <div
                                                                                        class="text-muted opacity-50 mb-2">
                                                                                        <i
                                                                                            class="fas fa-inbox fa-3x"></i>
                                                                                    </div>
                                                                                    <h6 class="fw-bold text-muted">No
                                                                                        Activity Stream Yet</h6>
                                                                                </td>
                                                                            </tr>
                                                                            <% } %>
                                                                </tbody>
                                                            </table>
                                                        </div>
                                                    </div>
                                            </div>

                                            <!-- Section: My Team -->
                                            <div id="team-section" style="display: none;">
                                                <header class="top-header">
                                                    <div>
                                                        <h2 class="fw-bold mb-1">My Team Directory</h2>
                                                        <p class="text-muted mb-0">Overview of your team members and
                                                            roles</p>
                                                    </div>
                                                    <button class="btn btn-outline-primary btn-sm rounded-pill px-3"
                                                        onclick="window.location.search = '?section=team'">
                                                        <i class="fas fa-sync-alt me-2"></i>Refresh Team
                                                    </button>
                                                </header>

                                                <div class="glass-table">
                                                    <div class="table-responsive">
                                                        <table class="table align-middle">
                                                            <thead>
                                                                <tr>
                                                                    <th class="ps-4">S.NO</th>
                                                                    <th>ID</th>
                                                                    <th>EMPLOYEE</th>
                                                                    <th>ROLE</th>
                                                                    <th>DEPARTMENT</th>
                                                                    <th class="text-end pe-4">ACTIONS</th>
                                                                </tr>
                                                            </thead>
                                                            <tbody>
                                                                <% int sNo=1; if (employees !=null) { for (User e :
                                                                    employees) { %>
                                                                    <tr>
                                                                        <td class="fw-bold text-muted ps-4">
                                                                            <%= sNo++ %>
                                                                        </td>
                                                                        <td class="fw-bold text-muted">#<%= e.getId() %>
                                                                        </td>
                                                                        <td>
                                                                            <div class="d-flex align-items-center">
                                                                                <img src="https://ui-avatars.com/api/?name=<%= e.getName() %>&background=random"
                                                                                    class="rounded-circle me-3"
                                                                                    width="40">
                                                                                <div>
                                                                                    <div class="fw-bold">
                                                                                        <%= e.getName() %>
                                                                                    </div>
                                                                                    <div class="small text-muted">
                                                                                        <%= e.getEmail() %>
                                                                                    </div>
                                                                                </div>
                                                                            </div>
                                                                        </td>
                                                                        <td>
                                                                           <span class="badge <%= "MANAGER".equalsIgnoreCase(e.getRole()) ? "badge-manager" : "badge-employee" %>">
    <%= e.getRole() %>
</span>






                                                                        </td>
                                                                        <td>
                                                                            <%= e.getDepartment() !=null ?
                                                                                e.getDepartment() : "General" %>
                                                                        </td>
                                                                        <td class="text-end pe-4">
                                                                            <div class="dropdown">
                                                                                <button
                                                                                    class="btn btn-light btn-sm rounded-circle shadow-sm"
                                                                                    type="button"
                                                                                    data-bs-toggle="dropdown">
                                                                                    <i
                                                                                        class="fas fa-ellipsis-v text-muted"></i>
                                                                                </button>
                                                                                <ul
                                                                                    class="dropdown-menu dropdown-menu-end shadow-lg border-0 rounded-4">
                                                                                    <li><a class="dropdown-item py-2 btn-edit-user"
                                                                                            href="#"
                                                                                            data-id="<%= e.getId() %>"
                                                                                            data-name="<%= e.getName().replace("'", "\\'") %>"
                                                                                            data-email="<%= e.getEmail() %>"
                                                                                            data-role="<%= e.getRole() %>"
                                                                                            data-dept="<%= e.getDepartment() != null ? e.getDepartment().replace("'", "\\'") : "" %>">
                                                                                            <i
                                                                                                class="fas fa-user-edit me-2 text-primary"></i>Edit
                                                                                            Details</a></li>
                                                                                    <li><a class="dropdown-item py-2 btn-view-status"
                                                                                            href="#"
                                                                                            data-id="<%= e.getId() %>"
                                                                                            data-name="<%= e.getName().replace("'", "\\'") %>">
                                                                                            <i
                                                                                                class="fas fa-chart-bar me-2 text-success"></i>View
                                                                                            Status</a></li>
                                                                                    <li>
                                                                                        <hr class="dropdown-divider">
                                                                                    </li>
                                                                                    <li><a class="dropdown-item py-2 text-danger"
                                                                                            href="dashboard?action=deleteUser&id=<%= e.getId() %>"
                                                                                            onclick="return confirm('Remove this employee?')">
                                                                                            <i
                                                                                                class="fas fa-trash-alt me-2"></i>Remove
                                                                                            Access</a></li>
                                                                                </ul>
                                                                            </div>
                                                                        </td>
                                                                    </tr>
                                                                    <% } } %>
                                                            </tbody>
                                                        </table>
                                                    </div>
                                                </div>
                                            </div>

                                            <!-- Create Task Modal -->
                                            <div class="modal fade" id="createTaskModal" tabindex="-1">
                                                <div class="modal-dialog modal-dialog-centered">
                                                    <div class="modal-content">
                                                        <div class="modal-header border-0">
                                                            <h4 class="modal-title fw-bold">Designate New Task</h4>
                                                            <button type="button" class="btn-close"
                                                                data-bs-dismiss="modal"></button>
                                                        </div>
                                                        <form action="dashboard" method="POST">
                                                            <input type="hidden" name="action" value="createTask">
                                                            <div class="modal-body">
                                                                <div class="mb-3">
                                                                    <label
                                                                        class="form-label fw-bold small text-muted">Task
                                                                        Title</label>
                                                                    <input type="text" name="title" class="form-control"
                                                                        placeholder="e.g. Implement Oauth2" required>
                                                                </div>
                                                                <div class="mb-3">
                                                                    <label
                                                                        class="form-label fw-bold small text-muted">Directives</label>
                                                                    <textarea name="description" class="form-control"
                                                                        rows="3"
                                                                        placeholder="Provide clear instructions..."></textarea>
                                                                </div>
                                                                <div class="row">
                                                                    <div class="col-md-6 mb-3">
                                                                        <label
                                                                            class="form-label fw-bold small text-muted">Priority</label>
                                                                        <select name="priority" class="form-select">
                                                                            <option value="LOW">Low</option>
                                                                            <option value="MEDIUM" selected>Medium
                                                                            </option>
                                                                            <option value="HIGH">High</option>
                                                                        </select>
                                                                    </div>
                                                                    <div class="col-md-6 mb-3">
                                                                        <label
                                                                            class="form-label fw-bold small text-muted">Deadline</label>
                                                                        <input type="date" name="deadline"
                                                                            class="form-control" required>
                                                                    </div>
                                                                </div>
                                                                <div class="mb-3">
                                                                    <label
                                                                        class="form-label fw-bold small text-muted">Assignee</label>
                                                                    <select name="employeeId" class="form-select"
                                                                        required>
                                                                        <option value="">Select Employee...</option>
                                                                        <% if (employees !=null) { for (User e :
                                                                            employees) { %>
                                                                            <option value="<%= e.getId() %>">
                                                                                <%= e.getName() %> | <%=
                                                                                        e.getDepartment() %>
                                                                            </option>
                                                                            <% } } %>
                                                                    </select>
                                                                </div>
                                                            </div>
                                                            <div class="modal-footer border-0">
                                                                <button type="button" class="btn btn-light"
                                                                    data-bs-dismiss="modal">Discard</button>
                                                                <button type="submit"
                                                                    class="btn btn-primary px-4">Assign Task</button>
                                                            </div>
                                                        </form>
                                                    </div>
                                                </div>
                                            </div>

                                            <!-- Edit Task Modal -->
                                            <div class="modal fade" id="editTaskModal" tabindex="-1">
                                                <div class="modal-dialog modal-dialog-centered">
                                                    <div class="modal-content">
                                                        <div class="modal-header border-0">
                                                            <h4 class="modal-title fw-bold">Update Task</h4>
                                                            <button type="button" class="btn-close"
                                                                data-bs-dismiss="modal"></button>
                                                        </div>
                                                        <form action="dashboard" method="POST">
                                                            <input type="hidden" name="action" value="editTask">
                                                            <input type="hidden" name="id" id="editTaskId">
                                                            <div class="modal-body">
                                                                <div class="mb-3">
                                                                    <label
                                                                        class="form-label fw-bold small text-muted">Task
                                                                        Title</label>
                                                                    <input type="text" name="title" id="editTaskTitle"
                                                                        class="form-control" required>
                                                                </div>
                                                                <div class="mb-3">
                                                                    <label
                                                                        class="form-label fw-bold small text-muted">Directives</label>
                                                                    <textarea name="description" id="editTaskDesc"
                                                                        class="form-control" rows="3"></textarea>
                                                                </div>
                                                                <div class="row">
                                                                    <div class="col-md-6 mb-3">
                                                                        <label
                                                                            class="form-label fw-bold small text-muted">Priority</label>
                                                                        <select name="priority" id="editTaskPriority"
                                                                            class="form-select">
                                                                            <option value="LOW">Low</option>
                                                                            <option value="MEDIUM">Medium</option>
                                                                            <option value="HIGH">High</option>
                                                                        </select>
                                                                    </div>
                                                                    <div class="col-md-6 mb-3">
                                                                        <label
                                                                            class="form-label fw-bold small text-muted">Deadline</label>
                                                                        <input type="date" name="deadline"
                                                                            id="editTaskDeadline" class="form-control"
                                                                            required>
                                                                    </div>
                                                                </div>
                                                                <div class="mb-3">
                                                                    <label
                                                                        class="form-label fw-bold small text-muted">Assignee</label>
                                                                    <select name="employeeId" id="editTaskAssignee"
                                                                        class="form-select" required>
                                                                        <% if (employees !=null) { for (User e :
                                                                            employees) { %>
                                                                            <option value="<%= e.getId() %>">
                                                                                <%= e.getName() %> | <%=
                                                                                        e.getDepartment() %>
                                                                            </option>
                                                                            <% } } %>
                                                                    </select>
                                                                </div>
                                                            </div>
                                                            <div class="modal-footer border-0">
                                                                <button type="button" class="btn btn-light"
                                                                    data-bs-dismiss="modal">Discard</button>
                                                                <button type="submit"
                                                                    class="btn btn-primary px-4">Update Task</button>
                                                            </div>
                                                        </form>
                                                    </div>
                                                </div>
                                            </div>

                                            <!-- Edit User Modal -->
                                            <div class="modal fade" id="editUserModal" tabindex="-1">
                                                <div class="modal-dialog modal-dialog-centered">
                                                    <div class="modal-content">
                                                        <div class="modal-header border-0">
                                                            <h4 class="modal-title fw-bold">Update Employee</h4>
                                                            <button type="button" class="btn-close"
                                                                data-bs-dismiss="modal"></button>
                                                        </div>
                                                        <form action="dashboard" method="POST">
                                                            <input type="hidden" name="action" value="editUser">
                                                            <input type="hidden" name="id" id="editUserId">
                                                            <div class="modal-body">
                                                                <div class="mb-3">
                                                                    <label
                                                                        class="form-label fw-bold small text-muted">Full
                                                                        Name</label>
                                                                    <input type="text" name="name" id="editName"
                                                                        class="form-control" required>
                                                                </div>
                                                                <div class="mb-3">
                                                                    <label
                                                                        class="form-label fw-bold small text-muted">Email</label>
                                                                    <input type="email" name="email" id="editEmail"
                                                                        class="form-control" required>
                                                                </div>
                                                                <div class="row">
                                                                    <div class="col-md-6 mb-3">
                                                                        <label
                                                                            class="form-label fw-bold small text-muted">Role</label>
                                                                        <select name="role" id="editRole"
                                                                            class="form-select">
                                                                            <option value="EMPLOYEE">Employee</option>
                                                                            <option value="MANAGER">Manager</option>
                                                                        </select>
                                                                    </div>
                                                                    <div class="col-md-6 mb-3">
                                                                        <label
                                                                            class="form-label fw-bold small text-muted">Department</label>
                                                                        <input type="text" name="department"
                                                                            id="editDept" class="form-control">
                                                                    </div>
                                                                </div>
                                                                <div class="mb-3">
                                                                    <label
                                                                        class="form-label fw-bold small text-muted">Password
                                                                        (optional)</label>
                                                                    <input type="password" name="password"
                                                                        class="form-control"
                                                                        placeholder="Leave blank to keep current">
                                                                </div>
                                                            </div>
                                                            <div class="modal-footer border-0">
                                                                <button type="button" class="btn btn-light"
                                                                    data-bs-dismiss="modal">Discard</button>
                                                                <button type="submit" class="btn btn-primary px-4">Save
                                                                    Changes</button>
                                                            </div>
                                                        </form>
                                                    </div>
                                                </div>
                                            </div>

                                        </main>
                                    </div>

                                    <script
                                        src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
                                    <script>
                                        function editUser(id, name, email, role, dept) {
                                            document.getElementById('editUserId').value = id;
                                            document.getElementById('editName').value = name;
                                            document.getElementById('editEmail').value = email;
                                            document.getElementById('editRole').value = role;
                                            document.getElementById('editDept').value = dept;
                                            new bootstrap.Modal(document.getElementById('editUserModal')).show();
                                        }

                                        function viewStatus(id, name) {
                                            alert("Performance Metric for " + name + ":\nStatus: Active\nEfficiency: 92%\nTasks Pending: 2");
                                        }

                                        // Event Delegation
                                        document.addEventListener('click', function (e) {
                                            if (e.target.closest('.btn-edit-user')) {
                                                const btn = e.target.closest('.btn-edit-user');
                                                e.preventDefault();
                                                editUser(btn.dataset.id, btn.dataset.name, btn.dataset.email, btn.dataset.role, btn.dataset.dept);
                                            }
                                            if (e.target.closest('.btn-view-status')) {
                                                const btn = e.target.closest('.btn-view-status');
                                                e.preventDefault();
                                                viewStatus(btn.dataset.id, btn.dataset.name);
                                            }
                                            if (e.target.closest('.btn-edit-task')) {
                                                const btn = e.target.closest('.btn-edit-task');
                                                e.preventDefault();
                                                document.getElementById('editTaskId').value = btn.dataset.id;
                                                document.getElementById('editTaskTitle').value = btn.dataset.title;
                                                document.getElementById('editTaskDesc').value = btn.dataset.desc;
                                                document.getElementById('editTaskPriority').value = btn.dataset.priority;
                                                document.getElementById('editTaskDeadline').value = btn.dataset.deadline;
                                                document.getElementById('editTaskAssignee').value = btn.dataset.assignee;
                                                new bootstrap.Modal(document.getElementById('editTaskModal')).show();
                                            }
                                        });

                                        function showSection(section) {
                                            document.getElementById('board-section').style.display = 'none';
                                            document.getElementById('progress-section').style.display = 'none';
                                            document.getElementById('team-section').style.display = 'none';

                                            document.getElementById('board-nav').classList.remove('active');
                                            document.getElementById('progress-nav').classList.remove('active');
                                            document.getElementById('team-nav').classList.remove('active');

                                            document.getElementById(section + '-section').style.display = 'block';
                                            document.getElementById(section + '-nav').classList.add('active');

                                            const url = new URL(window.location);
                                            url.searchParams.set('section', section);
                                            window.history.pushState({}, '', url);
                                        }

                                        document.addEventListener("DOMContentLoaded", function () {
                                            const urlParams = new URLSearchParams(window.location.search);
                                            const section = urlParams.get('section');
                                            if (section) {
                                                showSection(section);
                                            }
                                        });
                                    </script>
                                </body>

                                </html>