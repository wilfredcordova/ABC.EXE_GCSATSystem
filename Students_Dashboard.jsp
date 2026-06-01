<%-- 
    Document   : Student_Dashboard
    Created on : Apr 25, 2026, 12:32:03 PM
    Author     : ALEXANDRA ALUAD
--%>

<!-- Set the content type to HTML and character encoding to UTF-8 -->
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Gordon College Students Attendance Tracker</title>
    <!-- Include Bootstrap CSS for layout responsiveness -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <!-- Include QRCode.js library to generate QR codes on the client side -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/qrcodejs/1.0.0/qrcode.min.js"></script>
    <style>
        /* Center everything on the page and set the background image */
        body { 
            font-family: Arial, sans-serif; 
            background-image: url('image_9.png'); 
            background-size: cover; 
            background-position: center; 
            display: flex; 
            flex-direction: column; 
            justify-content: center; 
            align-items: center; 
            height: 100vh; 
            margin: 0; 
        }

        /* Container for the dashboard elements */
        .dashboard-container {
            background: transparent;
            text-align: center;
            width: 100%;
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        /* Header styling with shadow for better visibility against background */
        h2 {
            color: white;
            font-weight: bold;
            margin-bottom: 20px;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.5);
        }

        /* Styling for the QR code display area */
        #qrcode {
            padding: 15px;
            background: white;
            border-radius: 10px;
            margin-bottom: 30px;
            box-shadow: 0 0 15px rgba(0,0,0,0.3);
        }

        /* Button group layout */
        .btn-container {
            display: flex;
            flex-direction: column;
            gap: 10px;
            width: 280px; 
        }

        /* Side-by-side layout for Login and Logout buttons */
        .btn-row {
            display: flex;
            justify-content: space-between;
            gap: 10px;
            width: 100%;
        }

        /* General styling for custom green buttons */
        .custom-btn { 
            flex: 1;
            padding: 10px; 
            cursor: pointer; 
            font-weight: bold; 
            border: 2px solid transparent; 
            border-radius: 5px;
            color: white;
            background-color: #28a745; 
            text-transform: uppercase;
            outline: none;
            transition: all 0.2s;
        }
        
        /* Visual feedback when a button is selected or active */
        .active-btn {
            border: 2px solid #ffffff !important;
            box-shadow: 0 0 8px rgba(255, 255, 255, 0.8);
        }

        /* Specific styling for the exit button to take full width */
        .exit-btn {
            width: 100%;
            background-color: #28a745; 
        }
    </style>
</head>
<body>

<div class="dashboard-container">
    <h2 class="fw-bold">QR CODE</h2>
    <!-- This div is where the QR code will be injected by JavaScript -->
    <div id="qrcode"></div>
    
    <div class="btn-container">
        <div class="btn-row">
            <!-- Buttons to trigger QR generation for Login (IN) or Logout (OUT) -->
            <button class="custom-btn" onclick="generateQR('IN', this)">LOGIN</button>
            <button class="custom-btn" onclick="generateQR('OUT', this)">LOGOUT</button>
        </div>
        <!-- Button to return to the login page -->
        <button class="custom-btn exit-btn" onclick="exitDashboard(this)">EXIT</button>
    </div>
</div>

<script>
    // Initialize the QRCode object on the 'qrcode' div
    var qrcode = new QRCode(document.getElementById("qrcode"), { width: 250, height: 250 });

    /**
     * Generates a QR code containing user ID, log type, and a timestamp
     * @param {string} logType - Either 'IN' or 'OUT'
     * @param {HTMLElement} btn - The button element that was clicked
     */
    function generateQR(logType, btn) {
        // Remove active styling from all buttons and add it to the clicked one
        document.querySelectorAll('.custom-btn').forEach(b => b.classList.remove('active-btn'));
        btn.classList.add('active-btn');

        // Retrieve the logged-in user's ID from the JSP session
        let id = "<%= session.getAttribute("user_id") %>";

        // Security check: If session is null, stop the process
        if (id === "null" || id === "") { 
            alert("Session expired!"); 
            return; 
        }

        // Format data as "ID:TYPE:TIMESTAMP" to ensure the QR code is unique and trackable
        let qrData = id + ":" + logType + ":" + new Date().getTime();
        
        // Clear previous QR and generate the new one
        qrcode.clear(); 
        qrcode.makeCode(qrData); 
    }

    /**
     * Handles the UI state change and redirects user to Login page
     * @param {HTMLElement} btn - The button element that was clicked
     */
    function exitDashboard(btn) {
        document.querySelectorAll('.custom-btn').forEach(b => b.classList.remove('active-btn'));
        btn.classList.add('active-btn');
        // Small delay to allow the user to see the button click effect
        setTimeout(() => { window.location.href = "Login_Page.jsp"; }, 200);
    }
</script>
</body>
</html>