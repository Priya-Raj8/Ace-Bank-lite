<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard | AceBank Lite</title>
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
            <a href="ChangePassword.jsp" class="nav-link">
                <i class="fas fa-key"></i>
                <span class="nav-text">Change Password</span>
            </a>
            <a href="Logout" class="nav-link logout-btn">
                <i class="fas fa-sign-out-alt"></i>
                <span class="nav-text">Logout</span>
            </a>
        </nav>
    </div>
</header>

<!-- Main Content -->
<main class="container">
    <!-- Welcome Section -->
    <div class="welcome-header mb-4">
        <h1>Welcome back, ${sessionScope.firstName}!</h1>
        <p>
                <span class="badge badge-info">
                    <i class="fas fa-id-card"></i>
                    Account: ${sessionScope.accountNumber}
                </span>
        </p>
    </div>

    <!-- Quick Action Cards -->
    <div class="dashboard-grid">
        <!-- Balance Card -->
        <div class="card balance-card">
            <div class="card-header">
                <h3><i class="fas fa-wallet"></i> Total Balance</h3>
            </div>
            <div class="card-body">
                <div class="balance-amount" id="balance-counter">
                    ${sessionScope.balance}
                </div>
                <p><i class="fas fa-check-circle"></i> Available for withdrawal</p>
            </div>
        </div>

        <!-- Quick Deposit -->
        <div class="card">
            <div class="card-header">
                <h3><i class="fas fa-plus-circle"></i> Quick Deposit</h3>
            </div>
            <div class="card-body">
                <form action="home" method="post" onsubmit="return validateDeposit(this)">
                    <div class="form-group input-icon">
                        <i class="fas fa-rupee-sign"></i>
                        <input type="text"
                               class="form-control"
                               name="deposit"
                               placeholder="Enter amount"
                               pattern="^\d+(\.\d{1,2})?$"
                               title="Please enter a valid amount (e.g., 100 or 100.50)"
                               required>
                    </div>
                    <button type="submit" class="btn btn-success btn-full">
                        <i class="fas fa-arrow-down"></i> Add to Balance
                    </button>
                </form>
            </div>
        </div>

        <!-- Transfer Money -->
        <div class="card">
            <div class="card-header">
                <h3><i class="fas fa-paper-plane"></i> Transfer Money</h3>
            </div>
            <div class="card-body">
                <form action="home" method="post" onsubmit="return validateTransfer(this)">
                    <div class="form-group">
                        <input type="text"
                               class="form-control"
                               name="toAccount"
                               placeholder="Recipient Account No"
                               pattern="^\d{8}$"
                               title="Account number must be 8 digits"
                               required>
                    </div>
                    <div class="form-group input-icon">
                        <i class="fas fa-rupee-sign"></i>
                        <input type="text"
                               class="form-control"
                               name="toAmount"
                               placeholder="Amount"
                               pattern="^\d+(\.\d{1,2})?$"
                               title="Please enter a valid amount"
                               required>
                    </div>
                    <button type="submit" class="btn btn-accent btn-full">
                        <i class="fas fa-exchange-alt"></i> Transfer Now
                    </button>
                </form>
            </div>
        </div>

        <!-- Withdraw Money -->
        <div class="card">
            <div class="card-header">
                <h3><i class="fas fa-arrow-up"></i> Withdraw Money</h3>
            </div>
            <div class="card-body">
                <form action="home" method="post" onsubmit="return validateWithdraw(this)">
                    <div class="form-group input-icon">
                        <i class="fas fa-rupee-sign"></i>
                        <input type="text"
                               class="form-control"
                               name="withdraw"
                               placeholder="Amount to withdraw"
                               pattern="^\d+(\.\d{1,2})?$"
                               title="Please enter a valid amount"
                               required>
                    </div>
                    <button type="submit" class="btn btn-danger btn-full">
                        <i class="fas fa-arrow-up"></i> Withdraw Now
                    </button>
                </form>
            </div>
        </div>
    </div>

    <!-- Transaction History -->
    <div class="table-container">
        <div class="table-header">
            <h3><i class="fas fa-history"></i> Recent Transactions</h3>
            <button class="btn btn-outline btn-sm" onclick="downloadCSV()">
                <i class="fas fa-download"></i> Export CSV
            </button>
        </div>

        <div class="table-responsive">
            <table>
                <thead>
                <tr>
                    <th>Date & Time</th>
                    <th>Type</th>
                    <th>Description</th>
                    <th>Amount</th>
                </tr>
                </thead>
                <tbody>
                <c:choose>
                    <c:when test="${not empty sessionScope.transactionDetailsList}">
                        <c:forEach var="tx" items="${sessionScope.transactionDetailsList}">
                            <tr>
                                <td>${tx.createdAt()}</td>
                                <td>
                                            <span class="badge badge-${tx.txType().toLowerCase()}">
                                                <i class="fas
                                                    ${tx.txType() == 'DEPOSIT' ? 'fa-arrow-down' :
                                                      tx.txType() == 'WITHDRAWAL' ? 'fa-arrow-up' :
                                                      'fa-exchange-alt'}">
                                                </i>
                                                ${tx.txType()}
                                            </span>
                                </td>
                                <td>
                                    <c:choose>
                                        <c:when test="${tx.txType() == 'TRANSFER'}">
                                            <i class="fas fa-user"></i>
                                            ${tx.senderAccount() == sessionScope.accountNumber ? 'To' : 'From'}
                                            <strong>${tx.senderAccount() == sessionScope.accountNumber ? tx.receiverAccount() : tx.senderAccount()}</strong>
                                        </c:when>
                                        <c:otherwise>
                                            <i class="fas ${tx.txType() == 'DEPOSIT' ? 'fa-credit-card' : 'fa-money-bill-wave'}"></i>
                                            ${tx.remark()}
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <strong style="color: ${tx.txType() == 'WITHDRAWAL' ? 'var(--danger-color)' : 'var(--success-color)'}">
                                            ${tx.txType() == 'WITHDRAWAL' ? '-' : '+'} ₹${tx.amount()}
                                    </strong>
                                </td>
                            </tr>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <tr>
                            <td colspan="4" style="text-align: center; padding: 3rem;">
                                <i class="fas fa-inbox" style="font-size: 3rem; color: var(--gray-300);"></i>
                                <p style="color: var(--gray-500); margin-top: 1rem;">No transactions yet</p>
                            </td>
                        </tr>
                    </c:otherwise>
                </c:choose>
                </tbody>
            </table>
        </div>
    </div>
</main>

<!-- Footer -->
<footer class="footer">
    <div class="container">
        <div class="footer-content">
            <div class="footer-section">
                <h4>AceBank Lite</h4>
                <p>Secure banking for everyone.</p>
            </div>
            <div class="footer-section">
                <h4>Quick Links</h4>
                <ul>
                    <li><a href="#"><i class="fas fa-question-circle"></i> Help Center</a></li>
                    <li><a href="#"><i class="fas fa-shield-alt"></i> Security</a></li>
                    <li><a href="#"><i class="fas fa-file-alt"></i> Terms of Use</a></li>
                </ul>
            </div>
            <div class="footer-section">
                <h4>Need Help?</h4>
                <p><i class="fas fa-phone"></i> 1800-123-4567</p>
                <p><i class="fas fa-envelope"></i> support@acebank.com</p>
            </div>
        </div>
        <div class="footer-bottom">
            <p>&copy; 2024 AceBank Lite. All rights reserved.</p>
        </div>
    </div>
</footer>

<script src="${pageContext.request.contextPath}/js/main.js"></script>
<script>
    // Validation functions
    function validateDeposit(form) {
        const amount = form.deposit.value;
        if (parseFloat(amount) <= 0) {
            AceBank.toast('Please enter a valid amount greater than 0', 'error');
            return false;
        }
        return true;
    }

    function validateWithdraw(form) {
        const amount = form.withdraw.value;
        const balance = parseFloat('${sessionScope.balance}');

        if (parseFloat(amount) <= 0) {
            AceBank.toast('Please enter a valid amount greater than 0', 'error');
            return false;
        }

        if (parseFloat(amount) > balance) {
            AceBank.toast('Insufficient balance', 'error');
            return false;
        }

        return true;
    }

    function validateTransfer(form) {
        const amount = form.toAmount.value;
        const balance = parseFloat('${sessionScope.balance}');
        const toAccount = form.toAccount.value;

        if (toAccount === '${sessionScope.accountNumber}') {
            AceBank.toast('You cannot transfer money to your own account', 'error');
            return false;
        }

        if (parseFloat(amount) <= 0) {
            AceBank.toast('Please enter a valid amount greater than 0', 'error');
            return false;
        }

        if (parseFloat(amount) > balance) {
            AceBank.toast('Insufficient balance', 'error');
            return false;
        }

        return true;
    }

    // Show success/error messages from URL params
    const urlParams = new URLSearchParams(window.location.search);
    const error = urlParams.get('error');
    if (error) {
        AceBank.toast(decodeURIComponent(error), 'error');
    }
</script>
</body>
</html>