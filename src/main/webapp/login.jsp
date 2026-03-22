<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    String savedAccount = "";
    Cookie[] cookies = request.getCookies();
    if (cookies != null) {
        for (Cookie c : cookies) {
            if ("rememberedAccount".equals(c.getName())) {
                savedAccount = c.getValue();
                pageContext.setAttribute("savedAccount", savedAccount);
            }
        }
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sign In | AceBank Lite</title>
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
            <a href="index.jsp" class="nav-link">
                <i class="fas fa-home"></i>
                <span>Home</span>
            </a>
            <a href="sign-up.jsp" class="nav-link">
                <i class="fas fa-user-plus"></i>
                <span>Join Now</span>
            </a>
        </nav>
    </div>
</header>

<!-- Main Content -->
<main>
    <div class="form-container">
        <div class="form-header">
            <h2>Welcome Back</h2>
            <p>Enter your credentials to access your account</p>
        </div>

        <c:if test="${param.error == 'unauthorized'}">
            <div class="alert alert-warning">
                <i class="fas fa-exclamation-triangle"></i>
                Please login to continue
            </div>
        </c:if>

        <c:if test="${param.msg == 'logged_out'}">
            <div class="alert alert-success">
                <i class="fas fa-check-circle"></i>
                You have been successfully logged out
            </div>
        </c:if>

        <form action="Login" method="POST" onsubmit="return validateLoginForm()">
            <!-- Account Number -->
            <div class="form-group input-icon">
                <i class="fas fa-id-card"></i>
                <input type="text"
                       class="form-control"
                       name="accountNumber"
                       id="accountNumber"
                       value="${savedAccount}"
                       placeholder="Enter account number"
                       pattern="^\d{8}$"
                       title="Account number must be 8 digits"
                       required>
            </div>

            <!-- Password -->
            <div class="form-group input-icon">
                <i class="fas fa-lock"></i>
                <input type="password"
                       class="form-control"
                       name="password"
                       id="password"
                       placeholder="Enter your password"
                       required>
            </div>

            <!-- Remember Me & Forgot Password -->
            <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 1.5rem;">
                <div class="checkbox-group">
                    <input type="checkbox" name="rememberMe" id="remember"
                    ${not empty savedAccount ? 'checked' : ''}>
                    <label for="remember">Remember me</label>
                </div>
                <a href="ForgotPassword.jsp" style="color: var(--primary-light); font-size: 0.9rem;">
                    <i class="fas fa-question-circle"></i> Forgot Password?
                </a>
            </div>

            <button type="submit" class="btn btn-primary btn-full">
                <i class="fas fa-sign-in-alt"></i> Sign In
            </button>

            <div style="text-align: center; margin-top: 2rem; padding-top: 1rem; border-top: 1px solid var(--gray-200);">
                <p style="color: var(--gray-500);">
                    New to AceBank Lite?
                    <a href="sign-up.jsp" style="color: var(--primary-light); font-weight: 600;">
                        Create an account <i class="fas fa-arrow-right"></i>
                    </a>
                </p>
            </div>
        </form>
    </div>
</main>

<script src="${pageContext.request.contextPath}/js/main.js"></script>
<script>
    function validateLoginForm() {
        const accountNo = document.getElementById('accountNumber').value;
        const password = document.getElementById('password').value;

        if (!/^\d{8}$/.test(accountNo)) {
            AceBank.toast('Please enter a valid 8-digit account number', 'error');
            return false;
        }

        if (!password.trim()) {
            AceBank.toast('Please enter your password', 'error');
            return false;
        }

        return true;
    }

    // Add loading state
    document.querySelector('form').addEventListener('submit', function(e) {
        const btn = this.querySelector('button[type="submit"]');
        if (!btn.disabled) {
            AceBank.showLoading(btn);
        }
    });
</script>
</body>
</html>