<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create Account | AceBank Lite</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<!-- Header -->
<header class="header">
    <div class="container header-content">
        <a href="index.jsp" class="logo">Ace<span>Bank</span> Lite</a>
        <nav class="nav">
            <a href="login.jsp" class="nav-link">
                <i class="fas fa-sign-in-alt"></i>
                <span>Sign In</span>
            </a>
        </nav>
    </div>
</header>

<!-- Main Content -->
<main>
    <div class="form-container">
        <div class="form-header">
            <h2>Create Account</h2>
            <p>Join thousands of users managing money smarter</p>
        </div>

        <form action="signup" method="POST" id="signupForm" onsubmit="return validateSignupForm()">
            <!-- First Name -->
            <div class="form-group">
                <label for="firstName">
                    <i class="fas fa-user"></i> First Name
                </label>
                <input type="text"
                       class="form-control"
                       id="firstName"
                       name="firstName"
                       placeholder="Enter your first name"
                       pattern="^[A-Za-z]{2,30}$"
                       title="First name should contain only letters (2-30 characters)"
                       required>
            </div>

            <!-- Last Name -->
            <div class="form-group">
                <label for="lastName">
                    <i class="fas fa-user"></i> Last Name
                </label>
                <input type="text"
                       class="form-control"
                       id="lastName"
                       name="lastName"
                       placeholder="Enter your last name"
                       pattern="^[A-Za-z]{2,30}$"
                       title="Last name should contain only letters (2-30 characters)"
                       required>
            </div>

            <!-- Aadhar Number -->
            <div class="form-group">
                <label for="aadharNumber">
                    <i class="fas fa-id-card"></i> Aadhar Number
                </label>
                <input type="text"
                       class="form-control"
                       id="aadharNumber"
                       name="aadharNumber"
                       placeholder="12-digit Aadhar number"
                       pattern="^\d{12}$"
                       title="Please enter a valid 12-digit Aadhar number"
                       maxlength="12"
                       required>
            </div>

            <!-- Email -->
            <div class="form-group">
                <label for="email">
                    <i class="fas fa-envelope"></i> Email Address
                </label>
                <input type="email"
                       class="form-control"
                       id="email"
                       name="email"
                       placeholder="you@example.com"
                       pattern="^[^\s@]+@[^\s@]+\.[^\s@]+$"
                       title="Please enter a valid email address"
                       required>
            </div>

            <!-- Password -->
            <div class="form-group">
                <label for="password">
                    <i class="fas fa-lock"></i> Password
                </label>
                <input type="password"
                       class="form-control"
                       id="password"
                       name="password"
                       placeholder="Create a strong password"
                       pattern="^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$"
                       title="Password must be at least 8 characters and include uppercase, lowercase, number, and special character"
                       required>
                <div class="password-requirements" style="font-size: 0.85rem; color: var(--gray-500); margin-top: 0.5rem;">
                    <div><i class="fas fa-circle" style="font-size: 0.5rem;"></i> At least 8 characters</div>
                    <div><i class="fas fa-circle" style="font-size: 0.5rem;"></i> One uppercase letter</div>
                    <div><i class="fas fa-circle" style="font-size: 0.5rem;"></i> One lowercase letter</div>
                    <div><i class="fas fa-circle" style="font-size: 0.5rem;"></i> One number</div>
                    <div><i class="fas fa-circle" style="font-size: 0.5rem;"></i> One special character (@$!%*?&)</div>
                </div>
            </div>

            <!-- Confirm Password -->
            <div class="form-group">
                <label for="confirmPassword">
                    <i class="fas fa-check-circle"></i> Confirm Password
                </label>
                <input type="password"
                       class="form-control"
                       id="confirmPassword"
                       placeholder="Re-enter your password"
                       required>
            </div>

            <!-- Terms and Conditions -->
            <div class="checkbox-group" style="margin: 1.5rem 0;">
                <input type="checkbox" id="terms" required>
                <label for="terms">
                    I agree to the <a href="#" style="color: var(--primary-light);">Terms of Service</a> and
                    <a href="#" style="color: var(--primary-light);">Privacy Policy</a>
                </label>
            </div>

            <button type="submit" class="btn btn-primary btn-full">
                <i class="fas fa-user-plus"></i> Create Account
            </button>

            <div style="text-align: center; margin-top: 1.5rem;">
                <p style="color: var(--gray-500);">
                    Already have an account?
                    <a href="login.jsp" style="color: var(--primary-light); font-weight: 600;">
                        Sign In <i class="fas fa-arrow-right"></i>
                    </a>
                </p>
            </div>
        </form>
    </div>
</main>

<script src="${pageContext.request.contextPath}/js/main.js"></script>
<script>
    function validateSignupForm() {
        const form = document.getElementById('signupForm');
        const firstName = document.getElementById('firstName').value;
        const lastName = document.getElementById('lastName').value;
        const aadhar = document.getElementById('aadharNumber').value;
        const email = document.getElementById('email').value;
        const password = document.getElementById('password').value;
        const confirmPassword = document.getElementById('confirmPassword').value;
        const terms = document.getElementById('terms').checked;

        // Validate names
        if (!/^[A-Za-z]{2,30}$/.test(firstName)) {
            AceBank.toast('Please enter a valid first name', 'error');
            return false;
        }

        if (!/^[A-Za-z]{2,30}$/.test(lastName)) {
            AceBank.toast('Please enter a valid last name', 'error');
            return false;
        }

        // Validate Aadhar
        if (!/^\d{12}$/.test(aadhar)) {
            AceBank.toast('Please enter a valid 12-digit Aadhar number', 'error');
            return false;
        }

        // Validate email
        if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) {
            AceBank.toast('Please enter a valid email address', 'error');
            return false;
        }

        // Validate password strength
        if (!/^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$/.test(password)) {
            AceBank.toast('Password does not meet security requirements', 'error');
            return false;
        }

        // Check password match
        if (password !== confirmPassword) {
            AceBank.toast('Passwords do not match', 'error');
            return false;
        }

        // Check terms
        if (!terms) {
            AceBank.toast('Please accept the terms and conditions', 'error');
            return false;
        }

        return true;
    }

    // Live password strength indicator
    document.getElementById('password').addEventListener('input', function() {
        const password = this.value;
        const requirements = [
            { regex: /.{8,}/, message: 'At least 8 characters' },
            { regex: /[A-Z]/, message: 'One uppercase letter' },
            { regex: /[a-z]/, message: 'One lowercase letter' },
            { regex: /\d/, message: 'One number' },
            { regex: /[@$!%*?&]/, message: 'One special character' }
        ];

        const reqElements = document.querySelectorAll('.password-requirements div');
        requirements.forEach((req, index) => {
            if (reqElements[index]) {
                const isValid = req.regex.test(password);
                reqElements[index].innerHTML = `<i class="fas fa-${isValid ? 'check-circle' : 'circle'}" style="color: ${isValid ? 'var(--success-color)' : 'var(--gray-400)'}; font-size: 0.5rem;"></i> ${req.message}`;
            }
        });
    });
</script>
</body>
</html>