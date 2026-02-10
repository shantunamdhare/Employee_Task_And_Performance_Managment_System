<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Login | Modern TaskFlow ERP</title>
        <link
            href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&display=swap"
            rel="stylesheet">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
        <link href="<%= request.getContextPath() %>/css/login-style.css?v=<%= System.currentTimeMillis() %>"
            rel="stylesheet">
    </head>

    <body>
        <div class="login-container">
            <!-- Visual Section -->
            <div class="visual-side">
                <div class="brand-showcase text-center">
                    <div class="mb-4">
                        <img src="<%= request.getContextPath() %>/images/real_logo.jpg" alt="GTechnoHubb Logo"
                            class="logo-image shadow-lg rounded-circle p-2 bg-white"
                            style="width: 120px; height: 120px; object-fit: contain;">
                    </div>
                    <h1 class="display-4 fw-bold text-white mb-3 tracking-tight">GTechnoHubb</h1>
                    <p class="h4 text-white-50 fw-light mb-4">Innovating Your Digital Future</p>

                    <div class="glass-feature-box mt-5 mx-auto" style="max-width: 400px;">
                        <div class="d-flex align-items-center mb-3">
                            <i class="fas fa-check-circle text-info me-3 fa-lg"></i>
                            <span class="text-white">Enterprise Resource Planning</span>
                        </div>
                        <div class="d-flex align-items-center mb-3">
                            <i class="fas fa-shield-alt text-info me-3 fa-lg"></i>
                            <span class="text-white">Secure Task Management</span>
                        </div>
                        <div class="d-flex align-items-center">
                            <i class="fas fa-chart-line text-info me-3 fa-lg"></i>
                            <span class="text-white">Real-time Performance Analytics</span>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Login Section -->
            <div class="login-side">
                <div class="login-header">
                    <div class="logo-text">GTechnoHubb<span class="text-primary">.</span></div>
                    <h2 class="fw-bold mb-2">Welcome Back</h2>
                    <p class="text-muted">Please enter your enterprise credentials.</p>
                </div>

                <% if(request.getParameter("error") !=null) { %>
                    <div class="alert-error">
                        <i class="fas fa-exclamation-circle me-2"></i>
                        <%= request.getParameter("error") %>
                    </div>
                    <% } %>

                        <form action="<%= request.getContextPath() %>/login" method="POST">
                            <div class="mb-4">
                                <label class="form-label">Enterprise Email</label>
                                <input type="email" name="email" class="form-control" placeholder="name@company.com"
                                    required autocomplete="email">
                            </div>
                            <div class="mb-4">
                                <div class="d-flex justify-content-between align-items-center mb-2">
                                    <label class="form-label mb-0">Password</label>
                                    <a href="#" class="text-decoration-none small fw-bold"
                                        style="color: var(--primary-color);" data-bs-toggle="modal"
                                        data-bs-target="#forgotPasswordModal">Forgot Password?</a>
                                </div>
                                <input type="password" name="password" class="form-control" placeholder="••••••••"
                                    required autocomplete="current-password">
                            </div>

                            <button type="submit" class="btn-login">Sign In to Dashboard</button>
                        </form>
            </div>
        </div>
        </div>

        <!-- Forgot Password Modal -->
        <div class="modal fade" id="forgotPasswordModal" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content border-0 shadow-lg ms-3 me-3">
                    <div class="modal-header border-0 pb-0">
                        <h5 class="modal-title fw-bold">Reset Password</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body pt-4 pb-4">
                        <form id="forgotPasswordForm" onsubmit="handleForgotSubmit(event)">
                            <!-- Step 1: Email -->
                            <div id="step1-email">
                                <p class="text-muted small mb-4">Enter your enterprise email address to receive a
                                    verification code.</p>
                                <div class="mb-3">
                                    <label class="form-label small fw-bold text-muted">ENTERPRISE EMAIL</label>
                                    <div class="input-group">
                                        <span class="input-group-text bg-light border-end-0 text-muted"><i
                                                class="fas fa-envelope"></i></span>
                                        <input type="text" id="forgotEmailInput" name="email"
                                            class="form-control border-start-0 ps-0 bg-light"
                                            placeholder="name@company.com" required>
                                    </div>
                                </div>
                                <button type="submit" class="btn btn-primary w-100 fw-bold py-2 mt-2">Send Verification
                                    Code</button>
                            </div>

                            <!-- Step 2: Code & New Password -->
                            <div id="step2-reset" class="d-none">
                                <div
                                    class="alert alert-success border-0 bg-success bg-opacity-10 text-success small mb-3">
                                    <i class="fas fa-check-circle me-2"></i> Code sent! (Demo Code: <strong
                                        id="demoCodeDisplay"></strong>)
                                </div>
                                <div class="mb-3">
                                    <label class="form-label small fw-bold text-muted">VERIFICATION CODE</label>
                                    <input type="text" id="resetCodeInput" class="form-control bg-light"
                                        placeholder="Enter 6-digit code" required>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label small fw-bold text-muted">NEW PASSWORD</label>
                                    <div class="input-group">
                                        <span class="input-group-text bg-light border-end-0 text-muted"><i
                                                class="fas fa-lock"></i></span>
                                        <input type="password" id="newPasswordInput"
                                            class="form-control border-start-0 ps-0 bg-light" placeholder="New Password"
                                            required minlength="4">
                                    </div>
                                </div>
                                <button type="submit" class="btn btn-primary w-100 fw-bold py-2 mt-2">Update
                                    Password</button>
                            </div>
                        </form>

                        <div id="resetSuccessMessage"
                            class="alert alert-success mt-3 d-none border-0 bg-success bg-opacity-10 text-success small">
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        <script>
            let currentStep = 1;

            function handleForgotSubmit(e) {
                e.preventDefault();

                // Elements
                const form = document.getElementById('forgotPasswordForm');
                const btn = form.querySelector('button[type="submit"]');
                const originalText = btn.innerHTML;
                const successMsg = document.getElementById('resetSuccessMessage');

                // Clear previous state
                if (successMsg) successMsg.classList.add('d-none');
                btn.disabled = true;
                btn.innerHTML = '<i class="fas fa-spinner fa-spin me-2"></i>Processing...';

                // Prepare Data
                const formData = new URLSearchParams();
                let isValid = false;

                try {
                    if (currentStep === 1) {
                        const emailInput = document.getElementById('forgotEmailInput');
                        if (emailInput && emailInput.value) {
                            formData.append('email', emailInput.value);
                            formData.append('action', 'send_code');
                            isValid = true;
                        } else {
                            showError("Please enter your enterprise email.");
                        }
                    } else {
                        const code = document.getElementById('resetCodeInput').value;
                        const pass = document.getElementById('newPasswordInput').value;
                        if (code && pass) {
                            formData.append('action', 'verify_code');
                            formData.append('code', code);
                            formData.append('newPassword', pass);
                            isValid = true;
                        } else {
                            showError("Please enter both the code and your new password.");
                        }
                    }

                    if (!isValid) {
                        btn.disabled = false;
                        btn.innerHTML = originalText;
                        return;
                    }

                    // Execute Request
                    fetch('forgotPasswordAction.jsp', {
                        method: 'POST',
                        headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                        body: formData
                    })
                        .then(response => {
                            if (!response.ok) {
                                throw new Error("Server communication failed (Status: " + response.status + ")");
                            }
                            return response.text().then(text => {
                                try {
                                    return JSON.parse(text.trim());
                                } catch (e) {
                                    console.error("Invalid JSON:", text);
                                    throw new Error("Server returned invalid response. Please try again.");
                                }
                            });
                        })
                        .then(data => {
                            btn.innerHTML = originalText;
                            btn.disabled = false;

                            if (data.status === 'success') {
                                if (currentStep === 1) {
                                    // Professional redirect to the new Reset Password page
                                    window.location.href = 'reset-password.jsp';
                                }
                            } else {
                                showError(data.message || "An error occurred.");
                            }
                        })
                        .catch(err => {
                            console.error(err);
                            btn.disabled = false;
                            btn.innerHTML = originalText;
                            showError(err.message || "Connection Error");
                        });

                } catch (ex) {
                    console.error("Client Error:", ex);
                    btn.disabled = false;
                    btn.innerHTML = originalText;
                    showError("Unexpected Client Error: " + ex.message);
                }
            }

            function showError(msg) {
                const el = document.getElementById('resetSuccessMessage');
                if (el) {
                    el.classList.remove('d-none');
                    el.className = 'alert alert-danger mt-3 border-0 bg-danger bg-opacity-10 text-danger small';
                    el.innerHTML = '<i class="fas fa-times-circle me-2"></i> ' + msg;
                } else {
                    alert(msg);
                }
            }

            // Reset modal state when closed
            const forgotModal = document.getElementById('forgotPasswordModal');
            if (forgotModal) {
                forgotModal.addEventListener('hidden.bs.modal', function () {
                    document.getElementById('forgotPasswordForm').reset();
                    currentStep = 1;
                    document.getElementById('step1-email').classList.remove('d-none');
                    document.getElementById('step2-reset').classList.add('d-none');
                    const msg = document.getElementById('resetSuccessMessage');
                    if (msg) msg.classList.add('d-none');
                });
            }
        </script>

    </html>