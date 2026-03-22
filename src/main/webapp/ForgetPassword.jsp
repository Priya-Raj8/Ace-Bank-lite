<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Forgot Password | AceBank Lite</title>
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
            <h2>Forgot Password?</h2>
            <p>Don't worry, we'll help you recover your account</p>
        </div>

        <div class="alert alert-info" style="margin-bottom: 2rem;">
            <i class="fas fa-info-circle"></i>
            Enter your registered email address and we'll send you instructions to recover your account.
        </div>

        <form action="recover-account" method="POST" onsubmit="return validateEmailForm()">
            <div class="form-group input-icon">
                <i class="fas fa-envelope"></i>
                <input type="email"
                       class="form-control"
                       name="email"
                       id="email"
                       placeholder="Enter your registered email"
                       pattern="^[^\s@]+@[^\s@]+\.[^\s@]+$"
                       title="Please enter a valid email address"
                       required>
            </div>

            <button type="submit" class="btn btn-primary btn-full">
                <i class="fas fa-paper-plane"></i> Send Recovery Email
            </button>

            <div style="text-align: center; margin-top: 1.5rem;">
                <a href="login.jsp" style="color: var(--gray-500);">
                    <i class="fas fa-arrow-left"></i> Back to Sign In
                </a>
            </div>
        </form>
    </div>
</main>

<script>
    function validateEmailForm() {
        const email = document.getElementById('email').value;

        if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) {
            AceBank.toast('Please enter a valid email address', 'error');
            return false;
        }

        return true;
    }
</script>
</body>
</html>