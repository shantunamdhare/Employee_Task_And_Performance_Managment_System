<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
	<%@ page import="model.User, model.Task, model.TaskLog, model.Notification, java.util.List" %>
		<% User user=(User) session.getAttribute("user"); if (user==null || !"EMPLOYEE".equals(user.getRole())) {
			response.sendRedirect(request.getContextPath() + "/login.jsp?error=Access Denied" ); return; } List<Task>
			tasks = (List<Task>) request.getAttribute("tasks");
				List<TaskLog> taskLogs = (List<TaskLog>) request.getAttribute("taskLogs");
						Double performanceScore = (Double) request.getAttribute("performanceScore");

						int totalTasks = (tasks != null) ? tasks.size() : 0;
						int completedTasks = 0, inProgressTasks = 0, todoTasks = 0, highPriorityTasks = 0;

						if (tasks != null) {
						for (Task t : tasks) {
						if ("DONE".equals(t.getStatus())) completedTasks++;
						else if ("IN_PROGRESS".equals(t.getStatus())) inProgressTasks++;
						else if ("TO_DO".equals(t.getStatus())) todoTasks++;

						if ("HIGH".equals(t.getPriority())) highPriorityTasks++;
						}
						}

						double completionRate = (totalTasks > 0) ? (completedTasks * 100.0 / totalTasks) : 0;
						if (performanceScore == null) performanceScore = 0.0;
						%>
						<!DOCTYPE html>
						<html lang="en">

						<head>
							<meta charset="UTF-8">
							<meta name="viewport" content="width=device-width, initial-scale=1.0">
							<title>Employee Dashboard | TaskFlow Pro</title>
							<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
								rel="stylesheet">
							<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"
								rel="stylesheet">
							<link
								href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&display=swap"
								rel="stylesheet">
							<link href="<%= request.getContextPath() %>/css/modern-dashboard.css" rel="stylesheet">
							<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
						</head>

						<body>
							<div class="dashboard-container">
								<!-- Sidebar -->
								<aside class="sidebar d-none d-lg-flex">
									<div class="sidebar-header mb-4">
										<div class="brand-logo d-flex align-items-center gap-2">
											<img src="<%= request.getContextPath() %>/images/real_logo.jpg" alt="Logo"
												style="height: 40px; border-radius: 8px;">
											<span class="fs-5 fw-bold"
												style="color: #1e293b; letter-spacing: -0.5px;">GTechnoHubb</span>
										</div>
									</div>

									<nav class="nav flex-column w-100 gap-2">
										<a class="nav-link active d-flex align-items-center gap-3 px-3 py-3 rounded-3"
											href="#" id="dashboard-nav"
											onclick="showSection('dashboard'); return false;"
											style="transition: all 0.2s;">
											<i class="fas fa-th-large w-20"></i> <span
												class="fw-medium">Dashboard</span>
										</a>
										<a class="nav-link d-flex align-items-center gap-3 px-3 py-3 rounded-3" href="#"
											id="tasks-nav" onclick="showSection('tasks'); return false;">
											<i class="fas fa-tasks w-20"></i> <span class="fw-medium">My Tasks</span>
										</a>
										<a class="nav-link d-flex align-items-center gap-3 px-3 py-3 rounded-3" href="#"
											id="logs-nav" onclick="showSection('logs'); return false;">
											<i class="fas fa-clipboard-list w-20"></i> <span class="fw-medium">Work
												Logs</span>
										</a>
										<a class="nav-link d-flex align-items-center gap-3 px-3 py-3 rounded-3" href="#"
											id="performance-nav" onclick="showSection('performance'); return false;">
											<i class="fas fa-chart-line w-20"></i> <span
												class="fw-medium">Performance</span>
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

									<!-- Dashboard Section -->
									<div id="dashboard-section">
										<!-- Professional Company Banner -->


										<header
											class="top-header d-flex justify-content-between align-items-end mb-4 px-1">
											<div>
												<h2 class="fw-bold mb-1">Welcome Back, <%= user.getName() %>
												</h2>
												<p class="text-muted mb-0">Here's your performance overview</p>
											</div>
											<div class="d-flex align-items-center gap-3">
												<button class="btn btn-primary shadow-sm rounded-pill px-4"
													data-bs-toggle="modal" data-bs-target="#submitLogModal">
													<i class="fas fa-plus me-2"></i>Log Work
												</button>
												<div class="user-profile cursor-pointer" data-bs-toggle="modal"
													data-bs-target="#accountDetailsModal">
													<img src="https://ui-avatars.com/api/?name=<%= user.getName() %>&background=4F46E5&color=fff"
														class="user-avatar rounded-circle shadow-sm">
													<div class="d-none d-md-block text-start ms-2">
														<div class="fw-bold small">
															<%= user.getName() %>
														</div>
														<div class="text-muted extra-small" style="font-size: 0.75rem;">
															<%= user.getRole() %>
														</div>
													</div>
												</div>
											</div>
										</header>

										<div class="row g-4 mb-5">
											<div class="col-md-3">
												<div class="stat-card clickable" onclick="filterTasks('ALL')">
													<div class="stat-icon bg-primary bg-opacity-10 text-primary"><i
															class="fas fa-tasks"></i></div>
													<div class="stat-value">
														<%= totalTasks %>
													</div>
													<div class="stat-label">Total Tasks</div>
												</div>
											</div>
											<div class="col-md-3">
												<div class="stat-card clickable" onclick="filterTasks('DONE')">
													<div class="stat-icon bg-success bg-opacity-10 text-success"><i
															class="fas fa-check-circle"></i></div>
													<div class="stat-value">
														<%= completedTasks %>
													</div>
													<div class="stat-label">Completed</div>
												</div>
											</div>
											<div class="col-md-3">
												<div class="stat-card clickable" onclick="filterTasks('IN_PROGRESS')">
													<div class="stat-icon bg-warning bg-opacity-10 text-warning"><i
															class="fas fa-spinner"></i></div>
													<div class="stat-value">
														<%= inProgressTasks %>
													</div>
													<div class="stat-label">In Progress</div>
												</div>
											</div>
											<div class="col-md-3">
												<div class="stat-card clickable" onclick="filterTasks('HIGH')">
													<div class="stat-icon bg-danger bg-opacity-10 text-danger"><i
															class="fas fa-exclamation-circle"></i></div>
													<div class="stat-value">
														<%= highPriorityTasks %>
													</div>
													<div class="stat-label">High Priority</div>
												</div>
											</div>
										</div>

										<div class="row g-4">
											<div class="col-lg-8">
												<div class="glass-card p-4 h-100">
													<div class="d-flex justify-content-between align-items-center mb-4">
														<h5 class="fw-bold mb-0">Recent Tasks</h5>
														<a href="#" onclick="showSection('tasks'); return false;"
															class="text-primary fw-600 small">View All</a>
													</div>
													<div class="d-flex flex-column gap-3">
														<% if (tasks !=null && !tasks.isEmpty()) { int
															displayCount=Math.min(5, tasks.size()); for (int i=0; i <
															displayCount; i++) { Task t=tasks.get(i); %>
															<div
																class="p-3 border rounded-3 hover-bg-light transition-all">
																<div
																	class="d-flex justify-content-between align-items-start">
																	<div>
																		<h6 class="fw-bold mb-1">
																			<%= t.getTitle() %>
																		</h6>
																		<p class="text-muted small mb-2">
																			<%= t.getDescription() !=null ?
																				t.getDescription() : "" %>
																		</p>
																		<div class="d-flex gap-2 align-items-center">
																			<span class="badge <%= 
    " DONE".equals(t.getStatus()) ? "bg-success bg-opacity-10 text-success" : "IN_PROGRESS" .equals(t.getStatus())
																				? "bg-primary bg-opacity-10 text-primary"
																				: "bg-warning bg-opacity-10 text-warning"
																				%>">
																				<%= t.getStatus().replace("_", " " ) %>
																			</span>

																			<span class="small text-muted"><i
																					class="far fa-calendar me-1"></i>
																				<%= t.getDeadline() %>
																			</span>
																		</div>
																	</div>
																	<div class="dropdown">
																		<button
																			class="btn btn-light btn-sm rounded-circle shadow-sm"
																			type="button" data-bs-toggle="dropdown">
																			<i class="fas fa-ellipsis-v text-muted"></i>
																		</button>
																		<ul
																			class="dropdown-menu dropdown-menu-end shadow border-0 rounded-4">
																			<li><a class="dropdown-item py-2" href="#"
																					onclick="updateTaskStatus(<%= t.getId() %>, 'IN_PROGRESS'); return false;"><i
																						class="fas fa-play me-2 text-primary"></i>Start</a>
																			</li>
																			<li><a class="dropdown-item py-2" href="#"
																					onclick="updateTaskStatus(<%= t.getId() %>, 'DONE'); return false;"><i
																						class="fas fa-check me-2 text-success"></i>Complete</a>
																			</li>
																			<li><a class="dropdown-item py-2" href="#"
																					onclick="openLogModal(<%= t.getId() %>); return false;"><i
																						class="fas fa-plus me-2 text-warning"></i>Add
																					Log</a></li>
																		</ul>
																	</div>
																</div>
															</div>
															<% } } else { %>
																<div class="text-center py-5 text-muted">
																	<i class="fas fa-inbox fa-3x mb-3 opacity-25"></i>
																	<p>No tasks assigned yet</p>
																</div>
																<% } %>
													</div>
												</div>
											</div>
											<div class="col-lg-4">
												<div
													class="glass-card p-4 text-center h-100 d-flex flex-column justify-content-center">
													<h5 class="fw-bold mb-4">Performance Score</h5>
													<div class="performance-circle mb-4"
														style="--perf-percent: <%= performanceScore %>%">
														<div class="performance-value">
															<%= String.format("%.0f", performanceScore) %>%
														</div>
													</div>
													<div class="text-start w-100 px-3">
														<div class="d-flex justify-content-between small fw-bold mb-1">
															<span>Task Completion Rate</span>
															<span>
																<%= String.format("%.0f", completionRate) %>%
															</span>
														</div>
														<div class="progress mb-2" style="height: 8px;">
															<div class="progress-bar bg-success"
																style="width: <%= completionRate %>%;"></div>
														</div>
													</div>
												</div>
											</div>
										</div>
									</div>

									<!-- Tasks Section -->
									<div id="tasks-section" style="display: none;">
										<header class="top-header">
											<div>
												<h2 class="fw-bold mb-1">My Tasks</h2>
												<p class="text-muted mb-0">Manage and track your assigned tasks</p>
											</div>
										</header>

										<div class="glass-table">
											<div class="table-responsive">
												<table class="table align-middle">
													<thead>
														<tr>
															<th>TASK</th>
															<th>PRIORITY</th>
															<th>STATUS</th>
															<th>DEADLINE</th>
															<th>ACTIONS</th>
														</tr>
													</thead>
													<tbody>
														<% if (tasks !=null) { for (Task t : tasks) { %>
															<tr class="task-row" data-status="<%= t.getStatus() %>"
																data-priority="<%= t.getPriority() %>">
																<td>
																	<div class="fw-bold">
																		<%= t.getTitle() %>
																	</div>
																	<div class="small text-muted">
																		<%= t.getDescription() !=null ?
																			t.getDescription() : "" %>
																	</div>
																</td>
																<td>
																	<span class="badge <%= 
    " HIGH".equals(t.getPriority()) ? "bg-danger bg-opacity-10 text-danger" : "MEDIUM" .equals(t.getPriority())
																		? "bg-warning bg-opacity-10 text-warning"
																		: "bg-success bg-opacity-10 text-success" %>">
																		<%= t.getPriority() %>
																	</span>

																</td>
																<td>
																	<span class="badge <%= " DONE".equals(t.getStatus())
																		? "bg-success bg-opacity-10 text-success"
																		: "IN_PROGRESS" .equals(t.getStatus())
																		? "bg-primary bg-opacity-10 text-primary"
																		: "bg-warning bg-opacity-10 text-warning" %>">
																		<%= t.getStatus().replace("_", " " ) %>
																	</span>
																</td>
																<td class="small text-muted">
																	<%= t.getDeadline() %>
																</td>
																<td>
																	<div class="dropdown">
																		<button
																			class="btn btn-light btn-sm rounded-circle shadow-sm"
																			type="button" data-bs-toggle="dropdown">
																			<i class="fas fa-ellipsis-v text-muted"></i>
																		</button>
																		<ul
																			class="dropdown-menu dropdown-menu-end shadow border-0 rounded-4">
																			<li><a class="dropdown-item py-2" href="#"
																					onclick="updateTaskStatus(<%= t.getId() %>, 'IN_PROGRESS'); return false;">Start
																					Task</a></li>
																			<li><a class="dropdown-item py-2" href="#"
																					onclick="updateTaskStatus(<%= t.getId() %>, 'DONE'); return false;">Mark
																					Complete</a></li>
																			<li>
																				<hr class="dropdown-divider">
																			</li>
																			<li><a class="dropdown-item py-2" href="#"
																					onclick="openLogModal(<%= t.getId() %>); return false;">Add
																					Log</a></li>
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

									<!-- Logs Section -->
									<div id="logs-section" style="display: none;">
										<header class="top-header">
											<div>
												<h2 class="fw-bold mb-1">Work Logs</h2>
												<p class="text-muted mb-0">Your daily progress history</p>
											</div>
											<button class="btn btn-primary shadow-sm" data-bs-toggle="modal"
												data-bs-target="#submitLogModal">
												<i class="fas fa-plus me-2"></i>New Log
											</button>
										</header>

										<div class="glass-table">
											<div class="table-responsive">
												<table class="table align-middle">
													<thead>
														<tr>
															<th class="ps-4">DATE</th>
															<th>TASK</th>
															<th>DESCRIPTION</th>
															<th>TIME</th>
															<th>BLOCKERS</th>
															<th class="pe-4">ACTIONS</th>
														</tr>
													</thead>
													<tbody>
														<% if (taskLogs !=null) { for (TaskLog l : taskLogs) { %>
															<tr>
																<td class="ps-4 small fw-bold text-muted">
																	<%= l.getLogDate() %>
																</td>
																<td class="fw-bold">
																	<%= l.getTaskTitle() %>
																</td>
																<td>
																	<div class="description-box"
																		style="max-width: 300px;">
																		<%= l.getDescription() %>
																	</div>
																</td>
																<td><span
																		class="badge bg-primary bg-opacity-10 text-primary">
																		<%= l.getTimeSpent() %>h
																	</span></td>
																<td>
																	<% if (l.getBlockers() !=null &&
																		!l.getBlockers().isEmpty()) { %>
																		<span
																			class="badge bg-danger bg-opacity-10 text-danger"><i
																				class="fas fa-exclamation-triangle me-1"></i>
																			<%= l.getBlockers() %>
																		</span>
																		<% } else { %>
																			<span class="text-muted small">None</span>
																			<% } %>
																</td>
																<td class="pe-4">
																	<button
																		class="btn btn-sm btn-light text-primary rounded-circle"
																		onclick="openEditLogModal(
        <%= l.getId() %>,
        '<%= l.getDescription().replace("'", "\\'").replace(" \n", " " ).replace("\r", "" ) %>',
																		<%= l.getTimeSpent() %>,
																			'<%= l.getBlockers() !=null ?
																				l.getBlockers().replace("'", "\\'"
																				).replace("\n", " " ).replace("\r", "" )
																				: "" %>'
																				)">
																				<i class="fas fa-edit"></i>
																	</button>

																	<button
																		class="btn btn-sm btn-light text-danger rounded-circle"
																		onclick="confirmDeleteLog(<%= l.getId() %>)">
																		<i class="fas fa-trash-alt"></i>
																	</button>
																</td>
															</tr>
															<% } } %>
													</tbody>
												</table>
											</div>
										</div>
									</div>

									<!-- Performance Section -->
									<div id="performance-section" style="display: none;">
										<header class="top-header">
											<div>
												<h2 class="fw-bold mb-1">Performance Analytics</h2>
												<p class="text-muted mb-0">Deep dive into your productivity</p>
											</div>
										</header>
										<div class="row g-4">
											<div class="col-md-6">
												<div class="glass-card p-4">
													<h5 class="fw-bold mb-4">Task Status Distribution</h5>
													<div class="chart-container">
														<canvas id="statusChart"></canvas>
													</div>
												</div>
											</div>
											<div class="col-md-6">
												<div class="glass-card p-4">
													<h5 class="fw-bold mb-4">Priority Breakdown</h5>
													<div class="chart-container">
														<canvas id="priorityChart"></canvas>
													</div>
												</div>
											</div>
										</div>
									</div>

									<!-- Modals -->
									<!-- Submit Log -->
									<div class="modal fade" id="submitLogModal" tabindex="-1">
										<div class="modal-dialog modal-dialog-centered">
											<div class="modal-content">
												<div class="modal-header border-0">
													<h4 class="modal-title fw-bold">Submit Work Log</h4>
													<button type="button" class="btn-close"
														data-bs-dismiss="modal"></button>
												</div>
												<form action="dashboard" method="POST">
													<input type="hidden" name="action" value="submitLog">
													<div class="modal-body">
														<div class="mb-3">
															<label
																class="form-label fw-bold small text-muted">Task</label>
															<select name="taskId" id="logTaskId" class="form-select"
																required>
																<option value="">Select Task...</option>
																<% if (tasks !=null) { for (Task t : tasks) { %>
																	<option value="<%= t.getId() %>">
																		<%= t.getTitle() %>
																	</option>
																	<% } } %>
															</select>
														</div>
														<div class="mb-3">
															<label
																class="form-label fw-bold small text-muted">Description</label>
															<textarea name="description" class="form-control" rows="3"
																required></textarea>
														</div>
														<div class="mb-3">
															<label class="form-label fw-bold small text-muted">Time
																Spent (hrs)</label>
															<input type="number" name="timeSpent" class="form-control"
																step="0.5" min="0.5" required>
														</div>
														<div class="mb-3">
															<label
																class="form-label fw-bold small text-muted">Blockers</label>
															<textarea name="blockers" class="form-control"
																rows="2"></textarea>
														</div>
													</div>
													<div class="modal-footer border-0">
														<button type="button" class="btn btn-light"
															data-bs-dismiss="modal">Cancel</button>
														<button type="submit"
															class="btn btn-primary px-4">Submit</button>
													</div>
												</form>
											</div>
										</div>
									</div>

									<!-- Edit Log -->
									<div class="modal fade" id="editLogModal" tabindex="-1">
										<div class="modal-dialog modal-dialog-centered">
											<div class="modal-content">
												<div class="modal-header border-0">
													<h4 class="modal-title fw-bold">Edit Work Log</h4>
													<button type="button" class="btn-close"
														data-bs-dismiss="modal"></button>
												</div>
												<form action="dashboard" method="POST">
													<input type="hidden" name="action" value="editLog">
													<input type="hidden" name="logId" id="editLogId">
													<div class="modal-body">
														<div class="mb-3">
															<label
																class="form-label fw-bold small text-muted">Description</label>
															<textarea name="description" id="editLogDesc"
																class="form-control" rows="3" required></textarea>
														</div>
														<div class="mb-3">
															<label class="form-label fw-bold small text-muted">Time
																Spent</label>
															<input type="number" name="timeSpent" id="editLogTime"
																class="form-control" step="0.5" min="0.5" required>
														</div>
														<div class="mb-3">
															<label
																class="form-label fw-bold small text-muted">Blockers</label>
															<input type="text" name="blockers" id="editLogBlockers"
																class="form-control">
														</div>
													</div>
													<div class="modal-footer border-0">
														<button type="button" class="btn btn-light"
															data-bs-dismiss="modal">Cancel</button>
														<button type="submit" class="btn btn-primary px-4">Save</button>
													</div>
												</form>
											</div>
										</div>
									</div>

									<!-- Account Details -->
									<div class="modal fade" id="accountDetailsModal" tabindex="-1">
										<div class="modal-dialog modal-dialog-centered">
											<div class="modal-content shadow-lg">
												<div class="modal-body text-center p-5">
													<img src="https://ui-avatars.com/api/?name=<%= user.getName() %>&background=4F46E5&color=fff&size=120"
														class="rounded-circle mb-3 shadow-sm">
													<h3 class="fw-bold mb-1">
														<%= user.getName() %>
													</h3>
													<div class="mb-4"><span
															class="badge bg-primary bg-opacity-10 text-primary px-3 py-2 rounded-pill">
															<%= user.getRole() %>
														</span></div>

													<div class="text-start bg-light p-4 rounded-4">
														<div class="mb-3">
															<label class="small text-muted fw-bold">EMAIL</label>
															<div class="fw-bold">
																<%= user.getEmail() %>
															</div>
														</div>
														<div class="mb-3">
															<label class="small text-muted fw-bold">DEPARTMENT</label>
															<div class="fw-bold">
																<%= user.getDepartment() !=null ? user.getDepartment()
																	: "General" %>
															</div>
														</div>
														<div>
															<label class="small text-muted fw-bold">JOINED</label>
															<div class="fw-bold">
																<%= user.getCreatedAt() %>
															</div>
														</div>
													</div>
													<button type="button" class="btn btn-light mt-4 w-100 rounded-pill"
														data-bs-dismiss="modal">Close</button>
												</div>
											</div>
										</div>
									</div>

									<form id="deleteLogForm" action="dashboard" method="POST" style="display: none;">
										<input type="hidden" name="action" value="deleteLog">
										<input type="hidden" name="logId" id="deleteLogId">
									</form>

								</main>
							</div>

							<script
								src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
							<script>
								function showSection(section) {
									['dashboard', 'tasks', 'logs', 'performance'].forEach(s => {
										document.getElementById(s + '-section').style.display = 'none';
										document.getElementById(s + '-nav').classList.remove('active');
									});
									document.getElementById(section + '-section').style.display = 'block';
									document.getElementById(section + '-nav').classList.add('active');

									if (section === 'performance') renderCharts();
								}

								function filterTasks(criteria) {
									showSection('tasks');
									const rows = document.querySelectorAll('.task-row');
									rows.forEach(row => {
										const status = row.getAttribute('data-status');
										const priority = row.getAttribute('data-priority');

										let show = (criteria === 'ALL') || (status === criteria) || (priority === criteria);
										row.style.display = show ? '' : 'none';
									});
								}

								function updateTaskStatus(taskId, status) {
									if (confirm('Update status to ' + status + '?')) {
										const form = document.createElement('form');
										form.method = 'POST'; form.action = 'dashboard';

										const a = document.createElement('input'); a.type = 'hidden'; a.name = 'action'; a.value = 'updateStatus'; form.appendChild(a);
										const i = document.createElement('input'); i.type = 'hidden'; i.name = 'taskId'; i.value = taskId; form.appendChild(i);
										const s = document.createElement('input'); s.type = 'hidden'; s.name = 'status'; s.value = status; form.appendChild(s);

										document.body.appendChild(form); form.submit();
									}
								}

								function openLogModal(taskId) {
									if (taskId) {
										const select = document.getElementById('logTaskId');
										if (select) select.value = taskId;
									}
									new bootstrap.Modal(document.getElementById('submitLogModal')).show();
								}

								function openEditLogModal(id, desc, time, blockers) {
									document.getElementById('editLogId').value = id;
									document.getElementById('editLogDesc').value = desc;
									document.getElementById('editLogTime').value = time;
									document.getElementById('editLogBlockers').value = blockers;
									new bootstrap.Modal(document.getElementById('editLogModal')).show();
								}

								function confirmDeleteLog(id) {
									if (confirm("Delete this log?")) {
										document.getElementById('deleteLogId').value = id;
										document.getElementById('deleteLogForm').submit();
									}
								}

								let chartsRendered = false;
								function renderCharts() {
									if (chartsRendered) return;
									chartsRendered = true;
            
            <%
										int mediumTasks = 0, lowTasks = 0;
									if (tasks != null) {
										for (Task t : tasks) {
											if ("MEDIUM".equals(t.getPriority())) mediumTasks++;
											else if ("LOW".equals(t.getPriority())) lowTasks++;
										}
									}
            %>
            
            const ctxStatus = document.getElementById('statusChart');
									if (ctxStatus) {
										new Chart(ctxStatus, {
											type: 'bar',
											data: {
												labels: ['To Do', 'In Progress', 'Done'],
												datasets: [{
													label: 'Tasks',
													data: [<%= todoTasks %>, <%= inProgressTasks %>, <%= completedTasks %>],
													backgroundColor: ['#f59e0b', '#4361ee', '#10b981'],
													borderRadius: 6
												}]
											},
											options: { responsive: true, maintainAspectRatio: false, plugins: { legend: { display: false } } }
										});
									}

									const ctxPriority = document.getElementById('priorityChart');
									if (ctxPriority) {
										new Chart(ctxPriority, {
											type: 'doughnut',
											data: {
												labels: ['High', 'Medium', 'Low'],
												datasets: [{
													data: [<%= highPriorityTasks %>, <%= mediumTasks %>, <%= lowTasks %>],
													backgroundColor: ['#ef4444', '#f59e0b', '#10b981'],
													borderWidth: 0
												}]
											},
											options: { responsive: true, maintainAspectRatio: false, cutout: '70%', plugins: { legend: { position: 'bottom' } } }
										});
									}
								}
							</script>

							<!-- Notification Toast -->
							<div class="toast-container position-fixed bottom-0 end-0 p-3">
								<div id="notificationToast"
									class="toast align-items-center text-white bg-primary border-0" role="alert"
									aria-live="assertive" aria-atomic="true">
									<div class="d-flex">
										<div class="toast-body">
											<i class="fas fa-bell me-2"></i> <span id="toastMessage">New
												Notification</span>
										</div>
										<button type="button" class="btn-close btn-close-white me-2 m-auto"
											data-bs-dismiss="toast" aria-label="Close"></button>
									</div>
								</div>
							</div>

							<script>
								// Poll for notifications every 5 seconds
								setInterval(function () {
									fetch('dashboard?action=checkNotifications')
										.then(response => response.json())
										.then(data => {
											if (data && data.length > 0) {
												data.forEach(notif => {
													showToast(notif.message);
												});
											}
										})
										.catch(err => console.error('Error fetching notifications:', err));
								}, 5000);

								function showToast(message) {
									const toastEl = document.getElementById('notificationToast');
									const toastBody = document.getElementById('toastMessage');
									if (toastEl && toastBody) {
										toastBody.innerText = message;
										const toast = new bootstrap.Toast(toastEl);
										toast.show();
									}
								}
							</script>
						</body>

						</html>