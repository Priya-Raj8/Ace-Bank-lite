// =====================================
// AceBank Lite - Main JavaScript
// =====================================

// Global Utilities
const AceBank = {
    // Format currency (INR)
    formatCurrency(amount) {
        return new Intl.NumberFormat('en-IN', {
            style: 'currency',
            currency: 'INR',
            minimumFractionDigits: 2,
            maximumFractionDigits: 2
        }).format(amount);
    },

    // Show loading state on button
    showLoading(button) {
        if (!button) return;
        const originalText = button.innerHTML;
        button.dataset.originalText = originalText;
        button.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Processing...';
        button.disabled = true;
        return originalText;
    },

    // Hide loading state
    hideLoading(button) {
        if (!button || !button.dataset.originalText) return;
        button.innerHTML = button.dataset.originalText;
        button.disabled = false;
    },

    // Toast notification system
    toast(message, type = 'success', duration = 3000) {
        let container = document.querySelector('.toast-container');
        if (!container) {
            container = document.createElement('div');
            container.className = 'toast-container';
            document.body.appendChild(container);
        }

        const toast = document.createElement('div');
        toast.className = `toast toast-${type}`;

        const icons = {
            success: 'fa-check-circle',
            error: 'fa-exclamation-circle',
            warning: 'fa-exclamation-triangle',
            info: 'fa-info-circle'
        };

        toast.innerHTML = `
            <i class="fas ${icons[type] || icons.info}"></i>
            <span>${message}</span>
        `;

        container.appendChild(toast);

        // Auto remove
        setTimeout(() => {
            toast.style.animation = 'slideOutRight 0.3s ease';
            setTimeout(() => toast.remove(), 300);
        }, duration);
    },

    // Form validation
    validateForm(form) {
        let isValid = true;
        const inputs = form.querySelectorAll('input[required]');

        inputs.forEach(input => {
            if (!input.value.trim()) {
                this.showError(input, 'This field is required');
                isValid = false;
            } else if (input.type === 'email' && !this.isValidEmail(input.value)) {
                this.showError(input, 'Please enter a valid email');
                isValid = false;
            } else if (input.pattern && !new RegExp(input.pattern).test(input.value)) {
                this.showError(input, input.title || 'Invalid format');
                isValid = false;
            } else {
                this.clearError(input);
            }
        });

        return isValid;
    },

    // Show error on input
    showError(input, message) {
        input.classList.add('error');
        let errorDiv = input.parentElement.querySelector('.error-message');
        if (!errorDiv) {
            errorDiv = document.createElement('div');
            errorDiv.className = 'error-message';
            errorDiv.style.color = 'var(--danger-color)';
            errorDiv.style.fontSize = '0.875rem';
            errorDiv.style.marginTop = '0.25rem';
            input.parentElement.appendChild(errorDiv);
        }
        errorDiv.textContent = message;
    },

    // Clear error
    clearError(input) {
        input.classList.remove('error');
        const errorDiv = input.parentElement.querySelector('.error-message');
        if (errorDiv) errorDiv.remove();
    },

    // Email validation
    isValidEmail(email) {
        return /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email);
    },

    // Aadhar validation
    isValidAadhar(aadhar) {
        return /^\d{12}$/.test(aadhar);
    },

    // Password validation
    isValidPassword(password) {
        return /^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$/.test(password);
    },

    // Modal
    Modal: {
        open(modalId) {
            const modal = document.getElementById(modalId);
            if (!modal) return;
            modal.classList.add('active');
            document.body.style.overflow = 'hidden';
        },

        close(modalId) {
            const modal = document.getElementById(modalId);
            if (!modal) return;
            modal.classList.remove('active');
            document.body.style.overflow = '';
        }
    },

    // Counter animation
    animateCounter(element, target, duration = 1000) {
        if (!element) return;

        const start = 0;
        const increment = target / (duration / 16);
        let current = start;

        const animate = () => {
            current += increment;
            if (current < target) {
                element.textContent = this.formatCurrency(current);
                requestAnimationFrame(animate);
            } else {
                element.textContent = this.formatCurrency(target);
            }
        };

        animate();
    },

    // Download CSV
    downloadCSV(data, filename = 'transactions.csv') {
        if (!data || !data.length) {
            this.toast('No data to download', 'warning');
            return;
        }

        const headers = Object.keys(data[0]);
        const csv = [
            headers.join(','),
            ...data.map(row => headers.map(header => JSON.stringify(row[header] || '')).join(','))
        ].join('\n');

        const blob = new Blob([csv], { type: 'text/csv' });
        const url = window.URL.createObjectURL(blob);
        const a = document.createElement('a');
        a.href = url;
        a.download = filename;
        a.click();
        window.URL.revokeObjectURL(url);

        this.toast('Download started', 'success');
    }
};

// Initialize on DOM load
document.addEventListener('DOMContentLoaded', function() {
    console.log('AceBank Lite initialized');

    // Auto-hide alerts
    document.querySelectorAll('.alert').forEach(alert => {
        setTimeout(() => {
            alert.style.animation = 'fadeOut 0.5s ease';
            setTimeout(() => alert.remove(), 500);
        }, 5000);
    });

    // Input validation on the fly
    document.querySelectorAll('input[pattern]').forEach(input => {
        input.addEventListener('input', function() {
            const isValid = new RegExp(this.pattern).test(this.value);
            this.classList.toggle('success', isValid);
            this.classList.toggle('error', !isValid && this.value);
        });
    });

    // Password match validation
    const password = document.getElementById('password');
    const confirmPassword = document.getElementById('confirmPassword');

    if (password && confirmPassword) {
        confirmPassword.addEventListener('input', function() {
            if (this.value !== password.value) {
                AceBank.showError(this, 'Passwords do not match');
            } else {
                AceBank.clearError(this);
            }
        });
    }

    // Form submissions
    document.querySelectorAll('form').forEach(form => {
        form.addEventListener('submit', function(e) {
            const submitBtn = this.querySelector('button[type="submit"]');
            if (submitBtn && !submitBtn.disabled) {
                AceBank.showLoading(submitBtn);
            }
        });
    });

    // Balance counter animation on dashboard
    const balanceElement = document.getElementById('balance-counter');
    if (balanceElement) {
        const targetBalance = parseFloat(balanceElement.textContent) || 0;
        AceBank.animateCounter(balanceElement, targetBalance);
    }

    // CSV download
    window.downloadCSV = function() {
        const table = document.querySelector('table');
        if (!table) {
            AceBank.toast('No data to download', 'warning');
            return;
        }

        const data = [];
        const rows = table.querySelectorAll('tbody tr');

        rows.forEach(row => {
            const rowData = {};
            const cells = row.querySelectorAll('td');
            if (cells.length >= 4) {
                rowData['Date'] = cells[0].textContent.trim();
                rowData['Type'] = cells[1].textContent.trim();
                rowData['Description'] = cells[2].textContent.trim();
                rowData['Amount'] = cells[3].textContent.trim().replace('₹', '');
            }
            data.push(rowData);
        });

        AceBank.downloadCSV(data, `transactions_${new Date().toISOString().split('T')[0]}.csv`);
    };
});

// Add fadeOut animation
const style = document.createElement('style');
style.textContent = `
    @keyframes fadeOut {
        from { opacity: 1; }
        to { opacity: 0; }
    }
    
    @keyframes slideOutRight {
        from {
            transform: translateX(0);
            opacity: 1;
        }
        to {
            transform: translateX(100%);
            opacity: 0;
        }
    }
`;
document.head.appendChild(style);