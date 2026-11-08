document.addEventListener('DOMContentLoaded', () => {
    const loginForm = document.getElementById('loginForm');
    const logoutBtn = document.getElementById('logoutBtn');

    // Handle Login Logic
    if (loginForm) {
        loginForm.addEventListener('submit', (e) => {
            e.preventDefault();
            const user = document.getElementById('username').value;
            const pass = document.getElementById('password').value;

            // Simple login simulation
            if (user === 'superadmin' && pass === 'admin123') {
                sessionStorage.setItem('isLoggedIn', 'true');
                window.location.replace('dashboard.php');
            } else {
                alert('Invalid credentials! Try: superadmin / admin123');
            }
        });
    }

    // Handle Logout Logic
    if (logoutBtn) {
        logoutBtn.addEventListener('click', () => {
            sessionStorage.removeItem('isLoggedIn');
            window.location.replace('index.html');
        });
    }

    // Protect Dashboard - Force redirect to index.html if not logged in
    if (window.location.pathname.includes('dashboard.php')) {
        if (sessionStorage.getItem('isLoggedIn') !== 'true') {
            window.location.replace('index.html');
        }
    }
});
