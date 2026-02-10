<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Set New Password | TaskFlow Pro</title>
        <link
            href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&display=swap"
            rel="stylesheet">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
        <style>
            :root {
                --primary-color: #0f172a;
                --accent-color: #22c55e;
                /* Green accent like Image 2 */
                --text-color: #ffffff;
            }

            body {
                background-color: #000000;
                font-family: 'Plus Jakarta Sans', sans-serif;
                height: 100vh;
                display: flex;
                align-items: center;
                justify-content: center;
                margin: 0;
            }

            .reset-card {
                background-color: #111111;
                border: 1px solid #333;
                border-radius: 12px;
                padding: 40px;
                width: 100%;
                max-width: 450px;
                box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
            }

            .brand-text {
                color: var(--accent-color);
                font-weight: 800;
                font-size: 24px;
                text-align: center;
                margin-bottom: 30px;
                letter-spacing: -0.5px;
            }

            .page-title {
                color: #ffffff;
                font-weight: 700;
                font-size: 20px;
                text-align: center;
                margin-bottom: 30px;
                text-transform: uppercase;
                letter-spacing: 1px;
            }

            .form-label {
                color: #a0a0a0;
                font-size: 0.875rem;
                margin-bottom: 8px;
            }

            .form-control {
                background-color: #222;
                border: 1px solid #333;
                color: #fff;
                padding: 12px;
                border-radius: 6px;
            }

            .form-control:focus {
                background-color: #222;
                border-color: var(--accent-color);
                color: #fff;
                box-shadow: none;
            }

            .btn-update {
                background-color: var(--accent-color);
                color: #000;
                font-weight: 700;
                width: 100%;
                padding: 12px;
                border-radius: 6px;
                border: none;
                text-transform: uppercase;
                margin-top: 20px;
                transition: all 0.2s;
            }

            .btn-update:hover {
                background-color: #16a34a;
                transform: translateY(-1px);
            }

            .btn-update:disabled {
                opacity: 0.7;
                cursor: not-allowed;
            }

            .alert-custom {
                background-color: rgba(34, 197, 94, 0.1);
                color: var(--accent-color);
                border: 1px solid rgba(34, 197, 94, 0.2);
                font-size: 0.875rem;
                border-radius: 6px;
            }

            .alert-error {
                background-color: rgba(239, 68, 68, 0.1);
                color: #ef4444;
                border: 1px solid rgba(239, 68, 68, 0.2);
                font-size: 0.875rem;
                border-radius: 6px;
                padding: 10px;
                margin-bottom: 20px;
            }
        </style>
    </head>

    <body>

        <div class="reset-card">
            <div class="brand-text">TaskFlow Pro</div>
            <div class="page-title">Set New Password</div>

            <div id="error-message" class="alert-error d-none"></div>

           <% 
    // Display demo code if it's in the session
    String demoCode = (String) session.getAttribute("reset_code"); 
    if (demoCode != null) { 
%>
    <div class="alert alert-custom mb-4 text-center">
        <i class="fas fa-info-circle me-2"></i> 
        Demo Code: <strong><%= demoCode %></strong>
    </div>
<% 
    } 
%>


                    <form id="resetPasswordForm" onsubmit="handleResetSubmit(event)">
                        <div class="mb-3">
                            <label class="form-label">Verification Code</label>
                            <input type="text" id="code" class="form-control" placeholder="Enter 6-digit code" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">New Password</label>
                            <input type="password" id="newPassword" class="form-control"
                                placeholder="Enter new password" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Confirm Password</label>
                            <input type="password" id="confirmPassword" class="form-control"
                                placeholder="Confirm new password" required>
                        </div>

                        <button type="submit" class="btn-update">Update Password</button>
                    </form>
        </div>

        <script>
            function handleResetSubmit(e) {
                e.preventDefault();
                const btn = document.querySelector('.btn-update');
                const errorEl = document.getElementById('error-message');
                const code = document.getElementById('code').value;
                const pass = document.getElementById('newPassword').value;
                const confirm = document.getElementById('confirmPassword').value;

                errorEl.classList.add('d-none');

                if (pass !== confirm) {
                    showError("Passwords do not match!");
                    return;
                }

                btn.disabled = true;
                btn.innerHTML = 'Updating...';

                const formData = new URLSearchParams();
                formData.append('action', 'verify_code');
                formData.append('code', code);
                formData.append('newPassword', pass);

                fetch('forgotPasswordAction.jsp', {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                    body: formData
                })
                    .then(response => response.json())
                    .then(data => {
                        if (data.status === 'success') {
                            btn.innerHTML = 'Success!';
                            btn.style.backgroundColor = '#16a34a'; // Darker green
                            setTimeout(() => {
                                window.location.href = 'login.jsp?success=Password updated successfully';
                            }, 1500);
                        } else {
                            showError(data.message);
                            btn.disabled = false;
                            btn.innerHTML = 'Update Password';
                        }
                    })
                    .catch(err => {
                        showError("Connection failed. Please try again.");
                        btn.disabled = false;
                        btn.innerHTML = 'Update Password';
                    });
            }

            function showError(msg) {
                const el = document.getElementById('error-message');
                el.innerText = msg;
                el.classList.remove('d-none');
            }
        </script>
    </body>

    </html>