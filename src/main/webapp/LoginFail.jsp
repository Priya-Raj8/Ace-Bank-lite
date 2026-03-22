<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login Failed | AceBank Lite</title>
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
                <span>Sign Up</span>
            </a>
        </nav>
    </div>
</header>

<!-- Main Content -->
<main>
    <div class="form-container" style="max-width: 450px;">
        <div style="text-align: center; margin-bottom: 2rem;">
            <div style="width: 80px; height: 80px; background: var(--danger-gradient); border-radius: 50%; display: flex; align-items: center; justify-content: center; margin: 0 auto 1rem;">
                <i class="fas fa-exclamation-triangle" style="font-size: 2.5rem; color: white;"></i>
            </div>
            <h2 style="color: var(--danger-color);">Login Failed</h2>
            <p style="color: var(--gray-500);">Invalid account number or password</p>
        </div>

        <div class="alert alert-error" style="margin-bottom: 2rem;">
            <i class="fas fa-exclamation-circle"></i>
            <strong>Error:</strong> The credentials you entered are incorrect. Please try again.
        </div>

        <div style="display: flex; flex-direction: column; gap: 1rem;">
            <a href="login.jsp" class="btn btn-primary btn-full">
                <i class="fas fa-redo"></i> Try Again
            </a>

            <a href="ForgotPassword.jsp" class="btn btn-outline btn-full">
                <i class="fas fa-question-circle"></i> Forgot Password?
            </a>
        </div>

        <div style="text-align: center; margin-top: 2rem;">
            <p style="color: var(--gray-500);">
                Don't have an account?
                <a href="sign-up.jsp" style="color: var(--primary-light); font-weight: 600;">
                    Create one now <i class="fas fa-arrow-right"></i>
                </a>
            </p>
        </div>
    </div>
</main>
</body>
</html>