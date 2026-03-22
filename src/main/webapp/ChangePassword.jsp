<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Change Password | AceBank Lite</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<!-- Header -->
<header class="header">
    <div class="container header-content">
        <a href="home" class="logo">Ace<span>Bank</span> Lite</a>
        <nav class="nav">
            <a href="home" class="nav-link">
                <i class="fas fa-tachometer-alt"></i>
                <span>Dashboard</span>
            </a>
            <a href="Logout" class="nav-link logout-btn">
                <i class="fas fa-sign-out-alt"></i>
                <span>Logout</span>
            </a>
        </nav>
    </div>
</header>

<!-- Main Content -->
<main>
    <div class="form-container">
        <div class="form-header">
            <h2>Change Password</h2>
            <p>Choose a strong password you don't use elsewhere</p>
        </div>

        <form action="change-password" method="POST" onsubmit="return validatePasswordForm()">
            <!-- Current Password -->
            <div class="form-group input-icon">
                <i class="fas fa-lock"></i>
                <input type="password"
                       class="form-control"
                       name="currentPassword"
                       id="currentPassword"
                       placeholder="Current Password"
                       required>
            </div>

            <!-- New Password -->
            <div class="form-group input-icon">
                <i class="fas fa-key"></i>
                <input type="password"
                       class="form-control"
                       name="newPassword"
                       id="newPassword"
                       placeholder="New Password"
                       pattern="^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$"
                       title="Password must be at least 8 characters and include uppercase, lowercase, number, and special character"
                       required>
            </div>

            <!-- Confirm New Password -->
            <div class="form-group input-icon">
                <i class="fas fa-check-circle"></i>
                <input type="password"
                       class="form-control"
                       name="confirmPassword"
                       id="confirmPassword"
                       placeholder="Confirm New Password"
                       required>
            </div>

            <!-- Password Requirements -->
            <div class="password-requirements" style="background: var(--gray-50); padding: 1rem; border-radius: var(--radius-md); margin: 1rem 0;">
                <p style="font-weight: 600; margin-bottom: 0.5rem;">Password must contain:</p>
                <div><i class="fas fa-circle" style="font-size: 0.5rem; color: var(--gray-400);"></i> At least 8 characters</div>
                <div><i class="fas fa-circle" style="font-size: 0.5rem; color: var(--gray-400);"></i> One uppercase letter</div>
                <div><i class="fas fa-circle" style="font-size: 0.5rem; color: var(--gray-400);"></i> One lowercase letter</div>
                <div><i class="fas fa-circle" style="font-size: 0.5rem; color: var(--gray-400);"></i> One number</div>
                <div><i class="fas fa-circle" style="font-size: 0.5rem; color: var(--gray-400);"></i> One special character (@$!%*?&)</div>
            </div>

            <button type="submit" class="btn btn-primary btn-full">
                <i class="fas fa-save"></i> Update Password
            </button>

            <div style="text-align: center; margin-top: 1.5rem;">
                <a href="home" style="color: var(--gray-500);">
                    <i class="fas fa-arrow-left"></i> Back to Dashboard
                </a>
            </div>
        </form>
    </div>
</main>

<script>
    function validatePasswordForm() {
        const currentPassword = document.getElementById('currentPassword').value;
        const newPassword = document.getElementById('newPassword').value;
        const confirmPassword = document.getElementById('confirmPassword').value;

        if (!currentPassword.trim()) {
            AceBank.toast('Please enter your current password', 'error');
            return false;
        }

        // Validate new password strength
        if (!/^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$/.test(newPassword)) {
            AceBank.toast('New password does not meet security requirements', 'error');
            return false;
        }

        // Check if new password matches confirm
        if (newPassword !== confirmPassword) {
            AceBank.toast('New passwords do not match', 'error');
            return false;
        }

        // Check if new password is different from current
        if (newPassword === currentPassword) {
            AceBank.toast('New password must be different from current password', 'error');
            return false;
        }

        return true;
    }
</script>
</body>
</html>