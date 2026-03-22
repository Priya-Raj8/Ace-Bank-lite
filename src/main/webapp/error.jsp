<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${errorTitle} - AceBank Lite</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .error-container {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 2rem;
        }

        .error-card {
            max-width: 500px;
            width: 100%;
            text-align: center;
            animation: fadeInUp 0.5s ease;
        }

        .error-code {
            font-size: 8rem;
            font-weight: 800;
            background: linear-gradient(135deg, var(--danger-color), var(--warning-color));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            line-height: 1;
            margin-bottom: 1rem;
        }

        .error-icon {
            width: 120px;
            height: 120px;
            margin: 0 auto 2rem;
            background: var(--danger-gradient);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .error-icon i {
            font-size: 4rem;
            color: white;
        }

        .error-message-box {
            background: var(--gray-50);
            padding: 2rem;
            border-radius: var(--radius-lg);
            margin: 2rem 0;
            text-align: left;
        }

        .error-message-box h3 {
            color: var(--gray-700);
            margin-bottom: 1rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .error-message-box p {
            color: var(--gray-500);
            margin-bottom: 1rem;
            padding: 0.5rem;
            background: var(--white);
            border-radius: var(--radius-sm);
            border-left: 3px solid var(--danger-color);
        }

        .help-links {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
            gap: 1rem;
            margin-top: 2rem;
        }

        .help-link {
            padding: 1rem;
            background: var(--gray-50);
            border-radius: var(--radius-md);
            text-decoration: none;
            color: var(--gray-700);
            transition: var(--transition-base);
        }

        .help-link:hover {
            background: var(--primary-light);
            color: white;
            transform: translateY(-2px);
        }
    </style>
</head>
<body>
<div class="error-container">
    <div class="error-card">
        <div class="error-icon">
            <i class="fas fa-exclamation-triangle"></i>
        </div>

        <div class="error-code">${errorCode}</div>
        <h2 style="color: var(--gray-700); margin-bottom: 0.5rem;">${errorTitle}</h2>
        <p style="color: var(--gray-500); margin-bottom: 2rem;">${errorMessage}</p>

        <div class="error-message-box">
            <h3><i class="fas fa-info-circle" style="color: var(--info-color);"></i> What happened?</h3>
            <p>
                <c:choose>
                    <c:when test="${errorCode == 404}">
                        The page you're looking for doesn't exist or has been moved.
                    </c:when>
                    <c:when test="${errorCode == 500}">
                        Our servers are experiencing technical difficulties. Our team has been notified.
                    </c:when>
                    <c:when test="${errorCode == 403}">
                        You don't have permission to access this resource.
                    </c:when>
                    <c:otherwise>
                        An unexpected error occurred. Please try again later.
                    </c:otherwise>
                </c:choose>
            </p>
        </div>

        <div class="help-links">
            <a href="${pageContext.request.contextPath}/home" class="help-link">
                <i class="fas fa-tachometer-alt"></i>
                <div>Dashboard</div>
            </a>
            <a href="${pageContext.request.contextPath}/index.jsp" class="help-link">
                <i class="fas fa-home"></i>
                <div>Home</div>
            </a>
            <a href="javascript:history.back()" class="help-link">
                <i class="fas fa-arrow-left"></i>
                <div>Go Back</div>
            </a>
            <a href="mailto:support@acebank.com" class="help-link">
                <i class="fas fa-envelope"></i>
                <div>Contact Support</div>
            </a>
        </div>

        <p style="color: var(--gray-400); font-size: 0.875rem; margin-top: 2rem;">
            If this problem persists, please contact our support team.
        </p>
    </div>
</div>
</body>
</html>