<%-- 
    Document   : login_page
    Created on : Apr 25, 2026, 12:24:28 PM
    Author     : ALEXANDRA ALUAD
--%>

<!-- Set the content type to HTML and encoding to UTF-8 for special characters -->
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>Gordon College Students Attendance Tracker</title>
<!-- Include SweetAlert2 library for beautiful popup alerts -->
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<style>
    /* Global page styling */
    body { 
        font-family: Arial, sans-serif; 
        background-image: url('image_9.png'); /* Background image for the landing page */
        background-size: cover; 
        background-position: center; 
        display: flex; 
        flex-direction: column; 
        justify-content: center; 
        align-items: center; 
        height: 100vh; 
        margin: 0; 
    }
    
    /* Top green header bar styling */
    .header-section { 
        position: absolute;
        top: 0;
        left: 0;
        width: 100%;
        display: flex; 
        align-items: center; 
        gap: 20px; 
        background: #28a745; /* Gordon College Green */
        padding: 15px 40px;
        backdrop-filter: blur(5px);
        box-sizing: border-box;
    }
    
    /* Logo styling */
    .gc-logo { width: 120px; height: auto; }
    
    /* Main title text inside header */
    .main-title { 
        color: white; 
        font-weight: bold; 
        font-size: 26px; 
        margin: 0; 
        white-space: nowrap; 
    }
    
    /* Center container for the login form */
    .login-container { 
        background: transparent; 
        padding: 30px; 
        text-align: center; 
        width: 750px; 
        margin-top: 100px;
    }

    /* Subtitle text below the title */
    .subtitle { color: white; font-size: 18px; display: block; margin-bottom: 25px; font-weight: bold; text-shadow: 2px 2px 4px rgba(0,0,0,0.5);}
    
    /* Row styling for labels and inputs */
    .input-group { 
        display: flex; 
        align-items: center; 
        margin-bottom: 15px; 
        justify-content: center; 
    }
    
    /* Login labels */
    .input-group label { 
        width: 130px; 
        color: white; 
        font-weight: bold; 
        text-align: left;
        text-shadow: 2px 2px 4px rgba(0,0,0,0.5);
    }
    
    /* Input fields (Username/Password) */
    .input-group input { 
        width: 300px; 
        padding: 12px; 
        border-radius: 5px; 
        border: 1px solid rgba(255, 255, 255, 0.3); 
        background: #28a745; 
        color: white; 
        box-sizing: border-box; 
        outline: none;
    }
    /* Placeholder text color */
    .input-group input::placeholder { color: white; opacity: 0.8; }
    
    /* Highlight effect when clicking input fields */
    .input-group input:focus { 
        border: 2px solid #ffffff; 
        box-shadow: 0 0 8px rgba(255, 255, 255, 0.8);
    }
    
    /* Container for buttons and forgot password link */
    .action-container {
        padding: 0px;
        width: 300px; 
        margin-left: 130px; 
        display: flex;
        flex-direction: column;
        align-items: flex-start;
        background: transparent;
    }

    /* Forgot Password link styling */
    .forgot-link { 
        color: #003366; 
        text-decoration: none; 
        font-size: 14px; 
        font-weight: bold; 
        margin-bottom: 15px;
        background: transparent;
        text-shadow: 2px 2px 5px rgba(255, 255, 255, 0.8);
    }
    .forgot-link:hover { text-decoration: underline; color: #003366; }

    /* Button alignment */
    .btn-row {
        display: flex;
        justify-content: space-between;
        width: 100%;
        gap: 12px;
    }
    
    /* Login and Sign-up buttons */
    button { 
        flex: 1;
        padding: 12px; 
        cursor: pointer; 
        font-weight: bold; 
        border: none;
        border-radius: 5px;
        color: white;
        background-color: #28a745; 
        text-transform: uppercase;
        outline: none;
    }
    
    /* Button click animation */
    button:active { 
        border: 2px solid #ffffff;
        background-color: #28a745;
        box-shadow: 0 0 8px rgba(255, 255, 255, 0.8);
    }

    /* Custom styles for SweetAlert2 (Registration Popups) */
    .swal-reg-title { color: #28a745 !important; font-weight: bold !important; }
    
    .swal-reg-input {
        background-color: #28a745 !important;
        color: white !important;
        border-radius: 5px !important;
        border: 1px solid rgba(255, 255, 255, 0.4) !important; 
        box-shadow: none !important; 
        outline: none !important;
        margin: 10px auto !important;
        width: 90% !important;
        display: block !important;
        height: 45px !important;
        padding: 0 10px !important;
        transition: all 0.3s ease;
    }
    
    .swal-reg-input:focus {
        border: 2px solid #ffffff !important;
        box-shadow: 0 0 12px #28a745 !important; 
        outline: none !important;
    }
    
    .swal-reg-input::placeholder { color: rgba(255, 255, 255, 0.6) !important; }
    
    .swal-reg-btn {
        background-color: #28a745 !important;
        color: white !important;
        font-weight: bold !important;
        text-transform: uppercase !important;
        padding: 12px 25px !important;
        border-radius: 5px !important;
        margin: 10px 10px !important;
        border: 2px solid transparent !important;
        outline: none !important;
        transition: all 0.1s ease;
    }
</style>
</head>
<body>

<!-- Header Display -->
<div class="header-section">
    <img src="image_8.png" alt="Logo" class="gc-logo">
    <h2 class="main-title">GORDON COLLEGE STUDENTS ATTENDANCE TRACKER</h2>
</div>

<!-- Login Form Section -->
<div class="login-container">
    <span class="subtitle">PLEASE LOGIN TO YOUR ACCOUNT</span>
    
    <!-- Form sends data to Attendance_Bridge servlet via POST -->
    <form action="Attendance_Bridge" method="POST">
        <!-- Hidden input to tell the servlet we are performing a login -->
        <input type="hidden" name="action" value="login">
        
        <div class="input-group">
            <label>USERNAME/ID</label>
            <input type="text" name="username" placeholder="Enter Username/ID" required>
        </div>
        
        <div class="input-group">
            <label>PASSWORD</label>
            <input type="password" name="password" placeholder="Enter Password" required>
        </div>

        <div style="display: flex; justify-content: center;">
            <div class="action-container">
                <!-- Trigger forgot password function -->
                <a href="#" class="forgot-link" onclick="forgotPassword()">Forgot Password?</a>
                <div class="btn-row">
                    <button type="submit">LOGIN</button>
                    <!-- Trigger registration popup -->
                    <button type="button" onclick="registerUser()">SIGN-UP</button>
                </div>
            </div>
        </div>
    </form>
</div>

<script>
/**
 * Function to handle User Registration using SweetAlert2
 */
async function registerUser() {
    // HTML structure for the registration popup form
    let htmlContent = '<div style="display: flex; flex-direction: column; align-items: center;">' +
                      '<input id="reg-id" class="swal2-input swal-reg-input" placeholder="ID Number">' +
                      '<input id="reg-user" class="swal2-input swal-reg-input" placeholder="Username">' +
                      '<input id="reg-role" class="swal2-input swal-reg-input" placeholder="Role (Admin/Student)">' + 
                      '<input id="reg-pass" type="password" class="swal2-input swal-reg-input" placeholder="Password">' +
                      '<input id="reg-year" class="swal2-input swal-reg-input" placeholder="Year (For Student)">' +
                      '<input id="reg-course" class="swal2-input swal-reg-input" placeholder="Course (For Student)">' +
                      '<input id="reg-block" class="swal2-input swal-reg-input" placeholder="Block (For Student)">' +
                      '</div>';

    // Show the popup and wait for user input
    const { value: formValues } = await Swal.fire({
        title: 'REGISTRATION',
        html: htmlContent,
        showCancelButton: true,
        confirmButtonText: 'REGISTER',
        cancelButtonText: 'CANCEL',
        customClass: {
            title: 'swal-reg-title',
            confirmButton: 'swal-reg-btn',
            cancelButton: 'swal-reg-btn'
        },
        buttonsStyling: false,
        preConfirm: () => {
            // Retrieve values from the popup inputs
            const id = document.getElementById('reg-id').value;
            const user = document.getElementById('reg-user').value;
            const role = document.getElementById('reg-role').value;
            const pass = document.getElementById('reg-pass').value;
            const year = document.getElementById('reg-year').value;
            const course = document.getElementById('reg-course').value;
            const block = document.getElementById('reg-block').value;

            // Validate that required fields are not empty
            if (!id || !user || !role || !pass) {
                Swal.showValidationMessage('Please fill in the basics fields!');
                return false;
            }
            return { id, user, role, pass, year, course, block };
        }
    });

    // If user clicked Register, send data to the backend
    if (formValues) {
        const formData = new URLSearchParams();
        formData.append('action', 'register');
        formData.append('id', formValues.id);
        formData.append('username', formValues.user);
        formData.append('role', formValues.role);
        formData.append('pass', formValues.pass);
        formData.append('year', formValues.year);
        formData.append('course', formValues.course);
        formData.append('block', formValues.block);

        // Fetch API to post data without refreshing the whole page immediately
        fetch('Attendance_Bridge', {
            method: 'POST',
            headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
            body: formData.toString()
        }).then(response => {
            // Redirect based on the response URL (handled by servlet)
            if (response.url.includes("status=duplicate")) {
                window.location.href = "Login_Page.jsp?status=duplicate";
            } else if (response.url.includes("status=reg_success")) {
                window.location.href = "Login_Page.jsp?status=reg_success";
            } else {
                window.location.href = "Login_Page.jsp?status=error";
            }
        }).catch(() => {
            window.location.href = "Login_Page.jsp?status=error";
        });
    }
}

/**
 * Function to handle Password Reset (2-phase process)
 */
async function forgotPassword() {
    // Phase 1: Ask for the Username
    const { value: user } = await Swal.fire({
        title: 'FORGOT PASSWORD',
        html: '<input id="forgot-user" class="swal2-input swal-reg-input" placeholder="Enter Username">',
        showCancelButton: true,
        confirmButtonText: 'OK',
        cancelButtonText: 'CANCEL',
        customClass: {
            title: 'swal-reg-title',
            confirmButton: 'swal-reg-btn',
            cancelButton: 'swal-reg-btn'
        },
        buttonsStyling: false,
        preConfirm: () => {
            const input = document.getElementById('forgot-user').value;
            if (!input) {
                Swal.showValidationMessage('Please enter the username!');
                return false;
            }
            return input;
        }
    });
    
    if (user) {
        // Phase 2: Ask for the New Password
        const { value: newPass } = await Swal.fire({
            title: 'FORGOT PASSWORD',
            html: '<input id="forgot-pass" type="password" class="swal2-input swal-reg-input" placeholder="Enter New Password">',
            showCancelButton: true,
            confirmButtonText: 'OK',
            cancelButtonText: 'CANCEL',
            customClass: {
                title: 'swal-reg-title',
                confirmButton: 'swal-reg-btn',
                cancelButton: 'swal-reg-btn'
            },
            buttonsStyling: false,
            preConfirm: () => {
                const input = document.getElementById('forgot-pass').value;
                if (!input) {
                    Swal.showValidationMessage('Please enter the new password!');
                    return false;
                }
                return input;
            }
        });
        
        if (newPass) {
            // Redirect to bridge to process the reset
            window.location.href = "Attendance_Bridge?action=reset&username=" + encodeURIComponent(user) + "&newPass=" + newPass;
        }
    }
}

/**
 * Handle success/error feedback based on URL parameters when the page loads
 */
window.onload = function() {
    const p = new URLSearchParams(window.location.search);
    const status = p.get('status');
    if (status === 'reg_success') Swal.fire('Success!', 'Account Registered Successfully!', 'success');
    else if (status === 'duplicate') Swal.fire('Error!', 'Username or ID is already exists!', 'error');
    else if (status === 'reset_success') Swal.fire('Success!', 'Password Updated!', 'success');
    else if (status === 'failed') Swal.fire('Error!', 'Invalid Username/ID or Password', 'error');
    else if (status === 'user_not_found') Swal.fire('Error!', 'Username not found!', 'error');
    else if (status === 'error') Swal.fire('Error!', 'Something went wrong with the database.', 'error');
};
</script>
</body>
</html>