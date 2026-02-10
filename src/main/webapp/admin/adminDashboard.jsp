<%@ page import="model.User, model.Task, java.util.List" %>
    <% User user=(User) session.getAttribute("user"); if (user==null || !"ADMIN".equals(user.getRole())) {
        response.sendRedirect(request.getContextPath() + "/login.jsp?error=Access Denied" ); return; } List<User>
        userList = (List<User>) request.getAttribute("users");
            List<Task> tasks = (List<Task>) request.getAttribute("tasks");
                    %>
                    <!DOCTYPE html>
                    <html lang="en">

                    <head>
                        <meta charset="UTF-8">
                        <meta name="viewport" content="width=device-width, initial-scale=1.0">
                        <title>Enterprise Admin Console | TaskFlow Pro</title>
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
                                        href="#" id="overview-nav" onclick="showSection('overview')"
                                        style="transition: all 0.2s;">
                                        <i class="fas fa-th-large w-20"></i> <span class="fw-medium">Dashboard</span>
                                    </a>
                                    <a class="nav-link d-flex align-items-center gap-3 px-3 py-3 rounded-3" href="#"
                                        data-bs-toggle="modal" data-bs-target="#addUserModal">
                                        <i class="fas fa-user-plus w-20"></i> <span class="fw-medium">Add
                                            Personnel</span>
                                    </a>
                                    <a class="nav-link d-flex align-items-center gap-3 px-3 py-3 rounded-3" href="#"
                                        id="analytics-nav" onclick="showSection('analytics')">
                                        <i class="fas fa-chart-line w-20"></i> <span class="fw-medium">Analytics</span>
                                    </a>

                                    <a class="nav-link logout-btn mt-auto d-flex align-items-center gap-3 px-3 py-3 rounded-3"
                                        href="<%= request.getContextPath() %>/logout">
                                        <i class="fas fa-sign-out-alt w-20"></i> <span class="fw-medium">Logout</span>
                                    </a>
                                </nav>
                            </aside>

                            <!-- Main Content -->
                            <main class="main-content" style="background-color: #f8fafc;">
                                <!-- Section: Overview -->
                                <div id="overview-section">
                                    <!-- Professional Company Banner -->


                                    <!-- Top Header -->
                                    <header class="top-header">
                                        <div>
                                            <h2 class="fw-bold mb-1">System Overview</h2>
                                            <p class="text-muted mb-0">Welcome back, Admin</p>
                                        </div>
                                        <div class="d-flex align-items-center gap-3">
                                            <button class="btn btn-primary shadow-sm" data-bs-toggle="modal"
                                                data-bs-target="#addUserModal">
                                                <i class="fas fa-plus me-2"></i>New Account
                                            </button>
                                            <div class="user-profile"
                                                onclick="viewUserProfile('<%= user.getId() %>', '<%= user.getName().replace("'", "\\'") %>', '<%= user.getEmail() %>', '<%= user.getRole() %>', '<%= user.getDepartment() != null ? user.getDepartment().replace("'", "\\'") : "" %>', '<%= user.getCreatedAt() %>')">
                                                <img src="https://ui-avatars.com/api/?name=<%= user.getName() %>&background=4F46E5&color=fff"
                                                    class="user-avatar" alt="Profile">
                                            </div>
                                        </div>
                                    </header>

                                    <!-- Stats Grid -->
                                    <div class="row g-4 mb-5">
                                        <div class="col-md-3">
                                            <div class="stat-card" data-bs-toggle="modal"
                                                data-bs-target="#personnelDetailModal">
                                                <div class="stat-icon bg-primary bg-opacity-10 text-primary">
                                                    <i class="fas fa-users"></i>
                                                </div>
                                                <div class="stat-value">
                                                    <%= request.getAttribute("totalUsers") %>
                                                </div>
                                                <div class="stat-label">Total Personnel</div>
                                                <i
                                                    class="fas fa-chevron-right position-absolute top-0 end-0 m-4 text-muted opacity-25"></i>
                                            </div>
                                        </div>
                                        <div class="col-md-3">
                                            <div class="stat-card" data-bs-toggle="modal"
                                                data-bs-target="#projectDetailModal">
                                                <div class="stat-icon bg-warning bg-opacity-10 text-warning">
                                                    <i class="fas fa-tasks"></i>
                                                </div>
                                                <div class="stat-value">
                                                    <%= request.getAttribute("totalTasks") %>
                                                </div>
                                                <div class="stat-label">Total Projects</div>
                                            </div>
                                        </div>
                                        <div class="col-md-3">
                                            <div class="stat-card" data-bs-toggle="modal"
                                                data-bs-target="#deliveredDetailModal">
                                                <div class="stat-icon bg-success bg-opacity-10 text-success">
                                                    <i class="fas fa-check-circle"></i>
                                                </div>
                                                <div class="stat-value">
                                                    <%= request.getAttribute("completedTasks") %>
                                                </div>
                                                <div class="stat-label">Delivered</div>
                                            </div>
                                        </div>
                                        <div class="col-md-3">
                                            <div class="stat-card" data-bs-toggle="modal"
                                                data-bs-target="#ongoingDetailModal">
                                                <div class="stat-icon bg-info bg-opacity-10 text-info">
                                                    <i class="fas fa-clock"></i>
                                                </div>
                                                <div class="stat-value">
                                                    <%= request.getAttribute("pendingTasks") %>
                                                </div>
                                                <div class="stat-label">Ongoing</div>
                                            </div>
                                        </div>
                                    </div>

                                    <!-- User Table -->
                                    <div class="glass-table">
                                        <div class="table-header">
                                            <h5 class="fw-bold mb-0">Enterprise Directory</h5>
                                            <button class="btn btn-sm btn-outline-primary rounded-pill">View
                                                All</button>
                                        </div>
                                        <div class="table-responsive">
                                            <table class="table align-middle">
                                                <thead>
                                                    <tr>
                                                        <th>#</th>
                                                        <th>User Profile</th>
                                                        <th>Role</th>
                                                        <th>Department</th>
                                                        <th>Joined Date</th>
                                                        <th class="text-end">Actions</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <% if (userList !=null) { int sno=1; for (User u : userList) { %>
                                                        <tr>
                                                            <td class="fw-bold text-muted ps-4">
                                                                <%= sno++ %>
                                                            </td>
                                                            <td>
                                                                <div class="d-flex align-items-center">
                                                                    <% String picPath=(u.getProfilePicture() !=null &&
                                                                        !u.getProfilePicture().isEmpty()) ?
                                                                        request.getContextPath() + "/images/profiles/" +
                                                                        u.getProfilePicture()
                                                                        : "https://ui-avatars.com/api/?name=" +
                                                                        u.getName().replace(" ", " +")
                                                                        + "&background=random" ; %>
                                                                        <img src="<%= picPath %>"
                                                                            class="rounded-circle me-3 border"
                                                                            width="40" height="40"
                                                                            style="cursor: pointer; object-fit: cover;"
                                                                            onclick="viewUserProfile(
                                                                    '<%= u.getId() %>',
                                                                    <%= u.getName()
      .replace("'", "\\'")
      .replace("\n", " ")
      .replace("\r", "") %>

                                                                        '<%= u.getEmail().replace("'", "\\'" ) %>',
                                                                            '<%= u.getRole().replace("'", "\\'" ) %>',
                                                                                '<%= u.getDepartment() !=null ?
                                                                                    u.getDepartment().replace("'", "\\'"
                                                                                    ).replace("\n", " " ) : "" %>',
                                                                                    '<%= u.getCreatedAt() %>',
                                                                                        '<%= u.getProfilePicture()
                                                                                            !=null ?
                                                                                            u.getProfilePicture().replace("'", "\\'"
                                                                                            ) : "" %>'
                                                                                            )"
                                                                                           onerror="this.src='https://ui-avatars.com/api/?name=<%= u.getName().replace(" ", "+") %>'"

                                                                                                &background=random'"
                                                                                                />

                                                                                                <div>
                                                                                                    <strong>
                                                                                                        <%= u.getName()
                                                                                                            %>
                                                                                                    </strong><br>
                                                                                                    <small>
                                                                                                        <%= u.getEmail()
                                                                                                            %>
                                                                                                    </small>
                                                                                                </div>
                                                                </div>

                                        </div>

                                    </div>

                                </div>




                                </td>
                                <td>
                                    <span class="badge <%= " ADMIN".equals(u.getRole()) ? "badge-admin" :
                                        ("MANAGER".equals(u.getRole()) ? "badge-manager" : "badge-employee" ) %>">
                                        <%= u.getRole() %>
                                    </span>
                                </td>
                                <td>
                                    <%= u.getDepartment() !=null ? u.getDepartment() : "General" %>
                                </td>
                                <td class="text-muted small">
                                    <%= u.getCreatedAt() %>
                                </td>
                                <td class="text-end pe-4">
                                    <div class="dropdown">
                                        <button class="btn btn-light btn-sm rounded-circle shadow-sm"
                                            data-bs-toggle="dropdown">
                                            <i class="fas fa-ellipsis-v"></i>
                                        </button>
                                        <ul class="dropdown-menu dropdown-menu-end shadow-lg border-0 rounded-4 p-2">
                                            <li>
                                                <a class="dropdown-item py-2 rounded-3" href="#" onclick="editUser(
           <%= u.getId() %>,
           '<%= u.getName().replace("'", "\\'").replace(" \n", " " ).replace("\r", "" ) %>',
                                                    '<%= u.getEmail().replace("'", "\\'" ) %>',
                                                        '<%= u.getRole().replace("'", "\\'" ) %>',
                                                            '<%= u.getDepartment() !=null ?
                                                                u.getDepartment().replace("'", "\\'" ).replace("\n", " "
                                                                ).replace("\r", "" ) : "" %>'
                                                                )">
                                                                <i class="fas fa-user-edit me-2 text-primary"></i> Edit
                                                </a>
                                            </li>


                                            <% if ("EMPLOYEE".equals(u.getRole())) { %>
                                                <li>
                                                    <a class="dropdown-item py-2 rounded-3" href="#" onclick="viewStatus(
           <%= u.getId() %>, 
           '<%= u.getName().replace("'", "\\'").replace(" \n", " " ).replace("\r", "" ) %>'
                                                        )">
                                                        <i class="fas fa-chart-bar me-2 text-success"></i>Performance
                                                    </a>
                                                </li>

                                                <% } %>
                                                    <li>
                                                        <hr class="dropdown-divider">
                                                    </li>
                                                    <li><a class="dropdown-item py-2 rounded-3 text-danger"
                                                            href="dashboard?action=deleteUser&id=<%= u.getId() %>"
                                                            onclick="return confirm('Delete this user?')"><i
                                                                class="fas fa-trash-alt me-2"></i>Delete</a>
                                                    </li>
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

                        <!-- Analytics Section -->
                        <div id="analytics-section" style="display: none;">
                            <header class="top-header">
                                <div>
                                    <h2 class="fw-bold mb-1">Operational Analytics</h2>
                                    <p class="text-muted mb-0">Enterprise-wide performance metrics</p>
                                </div>
                                <button class="btn btn-primary" onclick="showSection('overview')">
                                    <i class="fas fa-arrow-left me-2"></i>Back to Overview
                                </button>
                            </header>

                            <div class="row g-4">
                                <div class="col-lg-8">
                                    <div class="glass-table h-100">
                                        <div class="table-header mb-4">
                                            <h5 class="fw-bold mb-0">Task Completion Trends</h5>
                                        </div>
                                        <div style="height: 300px;">
                                            <canvas id="statusChart"></canvas>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-lg-4">
                                    <div class="glass-table h-100">
                                        <div class="table-header mb-4">
                                            <h5 class="fw-bold mb-0">Priority Distribution</h5>
                                        </div>
                                        <div style="height: 300px;">
                                            <canvas id="priorityChart"></canvas>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-lg-6">
                                    <div class="glass-table h-100">
                                        <div class="table-header mb-4">
                                            <h5 class="fw-bold mb-0">Personnel by Role</h5>
                                        </div>
                                        <div style="height: 300px;">
                                            <canvas id="roleChart"></canvas>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-lg-6">
                                    <div class="glass-table h-100">
                                        <div class="table-header mb-4">
                                            <h5 class="fw-bold mb-0">Staff by Department</h5>
                                        </div>
                                        <div style="height: 300px;">
                                            <canvas id="deptChart"></canvas>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- User Profile Modal -->
                        <div class="modal fade" id="userProfileModal" tabindex="-1">
                            <div class="modal-dialog modal-dialog-centered">
                                <div class="modal-content">
                                    <div class="modal-header border-0 pb-0">
                                        <h5 class="modal-title fw-bold ms-2">Profile Details</h5>
                                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                                    </div>
                                    <div class="modal-body text-center pt-2 px-4">
                                        <img id="profileModalImg" src="" class="rounded-circle shadow-sm mb-3"
                                            width="96" height="96" style="border: 4px solid #fff;">
                                        <h4 class="fw-bold mb-1" id="profileModalName"></h4>
                                        <div class="mb-4">
                                            <span id="profileModalRole" class="badge rounded-pill fw-bold"></span>
                                        </div>

                                        <div class="card bg-light border-0 rounded-4 text-start mb-2">
                                            <div class="card-body p-4">
                                                <div class="row g-3">
                                                    <div class="col-12 d-flex align-items-center">
                                                        <div class="p-2 bg-white rounded-3 me-3 text-primary shadow-sm">
                                                            <i class="fas fa-id-card"></i>
                                                        </div>
                                                        <div>
                                                            <div class="small text-muted fw-bold text-uppercase"
                                                                style="font-size: 0.7rem;">ID</div>
                                                            <div class="fw-bold text-dark" id="profileModalId">
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="col-12 d-flex align-items-center">
                                                        <div class="p-2 bg-white rounded-3 me-3 text-primary shadow-sm">
                                                            <i class="fas fa-envelope"></i>
                                                        </div>
                                                        <div>
                                                            <div class="small text-muted fw-bold text-uppercase"
                                                                style="font-size: 0.7rem;">Email</div>
                                                            <div class="fw-bold text-dark" id="profileModalEmail"></div>
                                                        </div>
                                                    </div>
                                                    <div class="col-12 d-flex align-items-center">
                                                        <div class="p-2 bg-white rounded-3 me-3 text-primary shadow-sm">
                                                            <i class="fas fa-building"></i>
                                                        </div>
                                                        <div>
                                                            <div class="small text-muted fw-bold text-uppercase"
                                                                style="font-size: 0.7rem;">Department</div>
                                                            <div class="fw-bold text-dark" id="profileModalDept"></div>
                                                        </div>
                                                    </div>
                                                    <div class="col-12 d-flex align-items-center">
                                                        <div class="p-2 bg-white rounded-3 me-3 text-primary shadow-sm">
                                                            <i class="fas fa-calendar-alt"></i>
                                                        </div>
                                                        <div>
                                                            <div class="small text-muted fw-bold text-uppercase"
                                                                style="font-size: 0.7rem;">Joined</div>
                                                            <div class="fw-bold text-dark" id="profileModalJoined">
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="modal-footer border-0 justify-content-center pb-4">
                                        <button type="button" class="btn btn-primary rounded-pill px-5"
                                            data-bs-dismiss="modal">Close Profile</button>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Profession Add User Modal -->
                        <div class="modal fade" id="addUserModal" tabindex="-1">
                            <div class="modal-dialog modal-dialog-centered">
                                <div class="modal-content">
                                    <div class="modal-header border-0">
                                        <h4 class="modal-title fw-bold">Provision New Account</h4>
                                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                                    </div>
                                    <form action="dashboard" method="POST" enctype="multipart/form-data">
                                        <input type="hidden" name="action" value="addUser">
                                        <div class="modal-body">
                                            <div class="mb-3">
                                                <label class="form-label fw-bold small text-muted">Full
                                                    Name</label>
                                                <input type="text" name="name" class="form-control"
                                                    placeholder="e.g. Robert Fox" required>
                                            </div>
                                            <div class="mb-3">
                                                <label class="form-label fw-bold small text-muted">Enterprise
                                                    Email</label>
                                                <input type="email" name="email" class="form-control"
                                                    placeholder="robert@company.com" required>
                                            </div>
                                            <div class="row">
                                                <div class="col-md-6 mb-3">
                                                    <label class="form-label fw-bold small text-muted">Assign
                                                        Role</label>
                                                    <select name="role" class="form-select">
                                                        <option value="EMPLOYEE">Employee (Developer/Designer)
                                                        </option>
                                                        <option value="MANAGER">Manager (Team Lead)</option>
                                                        <option value="ADMIN">System Administrator</option>
                                                    </select>
                                                </div>
                                                <div class="col-md-6 mb-3">
                                                    <label
                                                        class="form-label fw-bold small text-muted">Department</label>
                                                    <input type="text" name="department" class="form-control"
                                                        placeholder="Engineering">
                                                </div>
                                            </div>
                                            <div class="mb-3">
                                                <label class="form-label fw-bold small text-muted">Access
                                                    Password</label>
                                                <input type="password" name="password" class="form-control"
                                                    placeholder="••••••••" required>
                                            </div>
                                            <div class="mb-3">
                                                <label class="form-label fw-bold small text-muted">Profile
                                                    Picture</label>
                                                <input type="file" name="profilePicture" class="form-control"
                                                    accept="image/*">
                                            </div>
                                        </div>
                                        <div class="modal-footer border-0">
                                            <button type="button" class="btn btn-light"
                                                data-bs-dismiss="modal">Cancel</button>
                                            <button type="submit" class="btn btn-primary px-4">Create
                                                Personnel</button>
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
                                        <h4 class="modal-title fw-bold">Update Personnel</h4>
                                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                                    </div>
                                    <form action="dashboard" method="POST" enctype="multipart/form-data">
                                        <input type="hidden" name="action" value="editUser">
                                        <input type="hidden" name="id" id="editUserId">
                                        <div class="modal-body">
                                            <div class="mb-3">
                                                <label class="form-label fw-bold small text-muted">Full
                                                    Name</label>
                                                <input type="text" name="name" id="editName" class="form-control"
                                                    required>
                                            </div>
                                            <div class="mb-3">
                                                <label class="form-label fw-bold small text-muted">Enterprise
                                                    Email</label>
                                                <input type="email" name="email" id="editEmail" class="form-control"
                                                    required>
                                            </div>
                                            <div class="row">
                                                <div class="col-md-6 mb-3">
                                                    <label class="form-label fw-bold small text-muted">Update
                                                        Role</label>
                                                    <select name="role" id="editRole" class="form-select">
                                                        <option value="EMPLOYEE">Employee</option>
                                                        <option value="MANAGER">Manager</option>
                                                        <option value="ADMIN">Administrator</option>
                                                    </select>
                                                </div>
                                                <div class="col-md-6 mb-3">
                                                    <label
                                                        class="form-label fw-bold small text-muted">Department</label>
                                                    <input type="text" name="department" id="editDept"
                                                        class="form-control">
                                                </div>
                                            </div>
                                            <div class="mb-3">
                                                <label class="form-label fw-bold small text-muted">New Password
                                                    (optional)</label>
                                                <input type="password" name="password" class="form-control"
                                                    placeholder="Leave blank to keep current">
                                            </div>
                                            <div class="mb-3">
                                                <label class="form-label fw-bold small text-muted">Update Profile
                                                    Picture</label>
                                                <input type="file" name="profilePicture" class="form-control"
                                                    accept="image/*">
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

                        <!-- Personnel Detail Modal -->
                        <div class="modal fade" id="personnelDetailModal" tabindex="-1">
                            <div class="modal-dialog modal-dialog-centered modal-lg">
                                <div class="modal-content">
                                    <div class="modal-header border-0">
                                        <h4 class="modal-title fw-bold">Enterprise Personnel List</h4>
                                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                                    </div>
                                    <div class="modal-body">
                                        <div class="table-responsive">
                                            <table class="table align-middle">
                                                <thead>
                                                    <tr>
                                                        <th>NAME</th>
                                                        <th>ROLE</th>
                                                        <th>DEPT</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <% if (userList !=null) { for (User u : userList) { %>
                                                        <tr>
                                                            <td>
                                                                <div class="fw-bold">
                                                                    <%= u.getName() %>
                                                                </div>
                                                                <div class="small text-muted">
                                                                    <%= u.getEmail() %>
                                                                </div>
                                                            </td>
                                                            <td>
                                                                <span class="badge <%= 
    " ADMIN".equals(u.getRole()) ? "badge-admin" : ("MANAGER".equals(u.getRole()) ? "badge-manager" : "badge-employee"
                                                                    ) %>">
                                                                    <%= u.getRole() %>
                                                                </span>

                                                            </td>
                                                            <td>
                                                                <%= u.getDepartment() !=null ? u.getDepartment()
                                                                    : "General" %>
                                                            </td>
                                                        </tr>
                                                        <% } } %>
                                                </tbody>
                                            </table>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Project Detail Modals -->
                        <% String[] modalIds={ "projectDetailModal" , "deliveredDetailModal" , "ongoingDetailModal" };
                            String[] modalTitles={ "All Active Projects" , "Delivered Projects" , "Ongoing Projects" };
                            String[] targetStatuses={ null, "DONE" , "TO_DO" }; for (int i=0; i < 3; i++) { %>

                            <div class="modal fade" id="<%= modalIds[i] %>" tabindex="-1">
                                <div class="modal-dialog modal-dialog-centered modal-lg">
                                    <div class="modal-content">
                                        <div class="modal-header border-0">
                                            <h4 class="modal-title fw-bold">
                                                <%= modalTitles[i] %>
                                            </h4>
                                            <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                                        </div>
                                        <div class="modal-body p-0">
                                            <div class="table-responsive">
                                                <table class="table table-hover align-middle mb-0">
                                                    <thead class="bg-light">
                                                        <tr>
                                                            <th class="ps-4">PROJECT / TASK</th>
                                                            <th>ASSIGNEE</th>
                                                            <th>STATUS</th>
                                                            <th class="pe-4">PRIORITY</th>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                        <% if (tasks !=null) { for (Task t : tasks) { if
                                                            (targetStatuses[i]==null ||
                                                            targetStatuses[i].equals(t.getStatus())) { %>
                                                            <tr>
                                                                <td class="ps-4">
                                                                    <div class="fw-bold text-dark">
                                                                        <%= t.getTitle() %>
                                                                    </div>
                                                                    <div class="small text-muted">
                                                                        <%= t.getDeadline() %>
                                                                    </div>
                                                                </td>
                                                                <td>
                                                                    <div class="d-flex align-items-center">
                                                                        <img src="https://ui-avatars.com/api/?name=<%= t.getAssignedToName() %>&size=24"
                                                                            class="rounded-circle me-2">
                                                                        <span class="small">
                                                                            <%= t.getAssignedToName() %>
                                                                        </span>
                                                                    </div>
                                                                </td>
                                                                <td>
                                                                    <span class="badge rounded-pill 
    bg-<%= " DONE".equals(t.getStatus()) ? "success" : ("IN_PROGRESS".equals(t.getStatus()) ? "primary" : "warning" )
                                                                        %>
                                                                        bg-opacity-10
                                                                        text-<%= "DONE" .equals(t.getStatus())
                                                                            ? "success" :
                                                                            ("IN_PROGRESS".equals(t.getStatus())
                                                                            ? "primary" : "warning" ) %>">
                                                                            <%= t.getStatus() %>
                                                                    </span>

                                                                </td>
                                                                <td class="pe-4">
                                                                    <span class="small fw-600 <%= 
        " HIGH".equals(t.getPriority()) ? "text-danger" : "MEDIUM" .equals(t.getPriority()) ? "text-warning"
                                                                        : "text-success" %>">
                                                                        <i class="fas fa-circle extra-small me-1"></i>
                                                                        <%= t.getPriority() %>
                                                                    </span>


                                                                </td>
                                                            </tr>
                                                            <% } } } %>
                                                    </tbody>
                                                </table>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <% } %>

                                </main>
                                </div>

                                <script
                                    src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
                                <script>
                                    function viewUserProfile(id, name, email, role, dept, joined, profilePic) {
                                        document.getElementById('profileModalId').innerText = '#' + id;
                                        document.getElementById('profileModalName').innerText = name;
                                        document.getElementById('profileModalEmail').innerText = email;
                                        document.getElementById('profileModalRole').innerText = role;

                                        // Set badge color based on role
                                        const roleBadge = document.getElementById('profileModalRole');
                                        roleBadge.className = 'badge rounded-pill fw-bold'; // reset
                                        if (role === 'ADMIN') {
                                            roleBadge.classList.add('badge-admin');
                                        } else if (role === 'MANAGER') {
                                            roleBadge.classList.add('badge-manager');
                                        } else {
                                            roleBadge.classList.add('badge-employee');
                                        }

                                        document.getElementById('profileModalDept').innerText = dept || 'General';
                                        document.getElementById('profileModalJoined').innerText = joined;

                                        const defaultSrc = 'https://ui-avatars.com/api/?name=' + encodeURIComponent(name) + '&background=random&size=128';
                                        const realSrc = (profilePic && profilePic.trim() !== '') ? '<%= request.getContextPath() %>/images/profiles/' + profilePic : defaultSrc;

                                        const imgEl = document.getElementById('profileModalImg');
                                        imgEl.src = realSrc;
                                        imgEl.onerror = function () {
                                            this.src = defaultSrc;
                                        };

                                        new bootstrap.Modal(document.getElementById('userProfileModal')).show();
                                    }

                                    function editUser(id, name, email, role, dept) {
                                        document.getElementById('editUserId').value = id;
                                        document.getElementById('editName').value = name;
                                        document.getElementById('editEmail').value = email;
                                        document.getElementById('editRole').value = role;
                                        document.getElementById('editDept').value = dept;
                                        new bootstrap.Modal(document.getElementById('editUserModal')).show();
                                    }

                                    function viewStatus(id, name) {
                                        alert("Performance Metric for " + name + ":\nStatus: Active\nEfficiency: 94%\nTasks Pending: 3");
                                    }

                                    function showSection(section) {
                                        if (section === 'overview') {
                                            document.getElementById('overview-section').style.display = 'block';
                                            document.getElementById('analytics-section').style.display = 'none';
                                            document.getElementById('overview-nav').classList.add('active');
                                            document.getElementById('analytics-nav').classList.remove('active');
                                        } else {
                                            document.getElementById('overview-section').style.display = 'none';
                                            document.getElementById('analytics-section').style.display = 'block';
                                            document.getElementById('analytics-nav').classList.add('active');
                                            document.getElementById('overview-nav').classList.remove('active');
                                            renderCharts();
                                        }
                                    }

                                    let charts = {};

                                    function renderCharts() {
                                        const ctxStatus = document.getElementById('statusChart').getContext('2d');
                                        const ctxPriority = document.getElementById('priorityChart').getContext('2d');
                                        const ctxRole = document.getElementById('roleChart').getContext('2d');
                                        const ctxDept = document.getElementById('deptChart').getContext('2d');

                                        // Cleanup existing charts
                                        Object.values(charts).forEach(chart => chart.destroy());

            // Data preparation from server-side JSP
            <%
                                            int todo = 0, inprog = 0, done = 0;
                int high = 0, med = 0, low = 0;
                int admin = 0, manager = 0, employee = 0;
                                        java.util.Map < String, Integer > deptCounts = new java.util.HashMap <> ();

                                        if (tasks != null) {
                                            for (Task t : tasks) {
                                                if ("TO_DO".equals(t.getStatus())) todo++;
                                                else if ("IN_PROGRESS".equals(t.getStatus())) inprog++;
                                                else if ("DONE".equals(t.getStatus())) done++;

                                                if ("HIGH".equals(t.getPriority())) high++;
                                                else if ("MEDIUM".equals(t.getPriority())) med++;
                                                else if ("LOW".equals(t.getPriority())) low++;
                                            }
                                        }

                                        if (userList != null) {
                                            for (User u : userList) {
                                                if ("ADMIN".equals(u.getRole())) admin++;
                                                else if ("MANAGER".equals(u.getRole())) manager++;
                                                else if ("EMPLOYEE".equals(u.getRole())) employee++;
                        
                        String d = u.getDepartment() != null ? u.getDepartment() : "General";
                                                deptCounts.put(d, deptCounts.getOrDefault(d, 0) + 1);
                                            }
                                        }
            %>

                                            charts.status = new Chart(ctxStatus, {
                                                type: 'bar',
                                                data: {
                                                    labels: ['To Do', 'In Progress', 'Completed'],
                                                    datasets: [{
                                                        label: 'Tasks',
                                                        data: [<%= todo %>, <%= inprog %>, <%= done %>],
                                                        backgroundColor: ['#f59e0b', '#4F46E5', '#10b981'],
                                                        borderRadius: 8,
                                                        barThickness: 40
                                                    }]
                                                },
                                                options: {
                                                    responsive: true,
                                                    maintainAspectRatio: false,
                                                    plugins: { legend: { display: false } },
                                                    scales: {
                                                        y: { beginAtZero: true, grid: { borderDash: [5, 5] } },
                                                        x: { grid: { display: false } }
                                                    }
                                                }
                                            });

                                        charts.priority = new Chart(ctxPriority, {
                                            type: 'doughnut',
                                            data: {
                                                labels: ['High', 'Medium', 'Low'],
                                                datasets: [{
                                                    data: [<%= high %>, <%= med %>, <%= low %>],
                                                    backgroundColor: ['#ef4444', '#f59e0b', '#10b981'],
                                                    borderWidth: 0,
                                                    hoverOffset: 4
                                                }]
                                            },
                                            options: {
                                                cutout: '75%',
                                                responsive: true,
                                                maintainAspectRatio: false,
                                                plugins: { legend: { position: 'bottom', labels: { usePointStyle: true, padding: 20 } } }
                                            }
                                        });

                                        charts.role = new Chart(ctxRole, {
                                            type: 'pie',
                                            data: {
                                                labels: ['Admin', 'Manager', 'Employee'],
                                                datasets: [{
                                                    data: [<%= admin %>, <%= manager %>, <%= employee %>],
                                                    backgroundColor: ['#ef4444', '#3b82f6', '#10b981'],
                                                    borderWidth: 0
                                                }]
                                            },
                                            options: {
                                                responsive: true,
                                                maintainAspectRatio: false,
                                                plugins: { legend: { position: 'right', labels: { usePointStyle: true, padding: 20 } } }
                                            }
                                        });

                                        charts.dept = new Chart(ctxDept, {
                                            type: 'bar',
                                            data: {
                                                labels: [<% for(String d: deptCounts.keySet()) { %> '<%= d %>', <% } %>],
                                        datasets: [{
                                            label: 'Staff Count',
                                            data: [
                                            <%
                                                java.util.Iterator < Integer > it = deptCounts.values().iterator();
                                                while(it.hasNext()) {
                                            Integer count = it.next();
                                            %>
                                                <%= count %><%= it.hasNext() ? "," : "" %>
                                            <%
                                                }
                                            %>
                                            ],
                                    backgroundColor: '#4F46E5',
                                        borderRadius: 8,
                                            barThickness: 30
                                        }]

                },
                                    options: {
                                        indexAxis: 'y',
                                            responsive: true,
                                                maintainAspectRatio: false,
                                                    plugins: { legend: { display: false } },
                                        scales: {
                                            x: { beginAtZero: true, grid: { borderDash: [5, 5] } },
                                            y: { grid: { display: false } }
                                        }
                                    }
            });
        }
                                </script>
                    </body>

                    </html>