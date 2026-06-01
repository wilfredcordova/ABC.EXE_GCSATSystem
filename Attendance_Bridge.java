/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */ 
package attendance;

/**
 *
 * @author ALEXANDRA ALUAD
 */

import java.io.*;
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

// Define the URL pattern for this servlet
@WebServlet("/Attendance_Bridge")
public class Attendance_Bridge extends HttpServlet {

    // Database connection details
    private final String DB_URL = "jdbc:mysql://localhost:3307/gcsat_db"; 
    private final String DB_USER = "root";
    private final String DB_PASS = "";

    // Central method to process both GET and POST requests
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Ensure request encoding supports special characters
        request.setCharacterEncoding("UTF-8"); 
        
        // Determine what action the user wants to perform (login, register, etc.)
        String action = request.getParameter("action");

        try {
            // Load the MySQL JDBC Driver
            Class.forName("com.mysql.cj.jdbc.Driver");
            
            // Establish a connection to the database using a try-with-resources block
            try (Connection con = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS)) {
                con.setAutoCommit(true);

                // Route the request to the appropriate handler method based on the 'action' parameter
                if ("login".equals(action)) {
                    handleLogin(request, response, con);
                } else if ("register".equals(action)) {
                    handleRegister(request, response, con);
                } else if ("reset".equals(action)) {
                    handleReset(request, response, con);
                } else if ("scan_qr".equals(action)) {
                    handleQRScan(request, response, con);
                } else {
                    // Default to the login page if no valid action is found
                    response.sendRedirect("Login_Page.jsp");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            // Redirect to login page with an error status if a database/system exception occurs
            response.sendRedirect("Login_Page.jsp?status=error");
        }
    }

    /**
     * Logic for User Authentication
     */
    private void handleLogin(HttpServletRequest req, HttpServletResponse res, Connection con) throws Exception {
        String loginInput = req.getParameter("username"); // Can be an ID or a Username
        String pass = req.getParameter("password");

        // SQL Query: Check if the input matches a plain ID OR a hashed Username, and matches the hashed Password
        String sql = "SELECT ID, Role FROM login_a WHERE (ID = ? OR Username = SHA2(?, 256)) AND Password = SHA2(?, 256)";
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, loginInput); // Check against plain ID
            ps.setString(2, loginInput); // Check against hashed Username
            ps.setString(3, pass);       // Check against hashed Password
            
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    // Success: Create a session and store the user's ID
                    HttpSession session = req.getSession();
                    session.setAttribute("user_id", rs.getString("ID"));
                    String role = rs.getString("Role").trim(); 

                    // Redirect based on the user's role (Admin vs Student)
                    if ("Admin".equalsIgnoreCase(role)) {
                        res.sendRedirect("Admins_Dashboard.jsp");
                    } else {
                        res.sendRedirect("Students_Dashboard.jsp");
                    }
                } else {
                    // Failure: Redirect with failed status
                    res.sendRedirect("Login_Page.jsp?status=failed");
                }
            }
        }
    }

    /**
     * Logic for New User Registration
     */
    private void handleRegister(HttpServletRequest req, HttpServletResponse res, Connection con) throws Exception {
        String id = req.getParameter("id");
        String user = req.getParameter("username");
        String role = req.getParameter("role");
        String pass = req.getParameter("pass");
        String year = req.getParameter("year");
        String course = req.getParameter("course");
        String block = req.getParameter("block");

        // STEP 1: Validation - Check if ID or Username already exists in the database
        String checkSql = "SELECT ID FROM login_a WHERE ID = ? OR Username = SHA2(?, 256)";
        try (PreparedStatement checkPs = con.prepareStatement(checkSql)) {
            checkPs.setString(1, id);
            checkPs.setString(2, user);
            
            try (ResultSet rs = checkPs.executeQuery()) {
                if (rs.next()) {
                    // Duplicate found: Redirect with duplicate status
                    res.sendRedirect("Login_Page.jsp?status=duplicate");
                    return; 
                }
            }
        }

        // STEP 2: Insertion - Save the new user record with hashed Username and Password
        String insertSql = "INSERT INTO login_a (ID, Username, Role, Year, Course, Block, Password) VALUES (?, SHA2(?, 256), ?, ?, ?, ?, SHA2(?, 256))";
        try (PreparedStatement insertPs = con.prepareStatement(insertSql)) {
            insertPs.setString(1, id);
            insertPs.setString(2, user);
            insertPs.setString(3, role);
            insertPs.setString(4, year);   
            insertPs.setString(5, course); 
            insertPs.setString(6, block);  
            insertPs.setString(7, pass);
            
            if (insertPs.executeUpdate() > 0) {
                res.sendRedirect("Login_Page.jsp?status=reg_success");
            } else {
                res.sendRedirect("Login_Page.jsp?status=error");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            res.sendRedirect("Login_Page.jsp?status=error");
        }
    }

    /**
     * Logic for Password Reset
     */
    private void handleReset(HttpServletRequest req, HttpServletResponse res, Connection con) throws Exception {
        String user = req.getParameter("username");
        String newPass = req.getParameter("newPass");

        // Update the password by matching the hashed username
        String sql = "UPDATE login_a SET Password = SHA2(?, 256) WHERE Username = SHA2(?, 256)";
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, newPass);
            ps.setString(2, user);
            int updated = ps.executeUpdate();
            if (updated > 0) {
                res.sendRedirect("Login_Page.jsp?status=reset_success");
            } else {
                res.sendRedirect("Login_Page.jsp?status=user_not_found");
            }
        }
    }

    /**
     * Logic for processing QR Code Scans from the Admin scanner
     */
    private void handleQRScan(HttpServletRequest req, HttpServletResponse res, Connection con) throws Exception {
        String rawData = req.getParameter("qr_data");
        PrintWriter out = res.getWriter();
        
        // Basic data validation (expects "ID:Type")
        if (rawData == null || !rawData.contains(":")) return;

        // Split the scanned data to extract Student ID and the Log Type (IN/OUT)
        String scannedId = rawData.split(":")[0].trim();
        String currentLogType = rawData.split(":")[1].trim();

        // STEP 1: Verify that the student exists in the records
        String sqlSelect = "SELECT * FROM students_qr WHERE student_id = ?";
        try (PreparedStatement psSelect = con.prepareStatement(sqlSelect)) {
            psSelect.setString(1, scannedId);
            try (ResultSet rs = psSelect.executeQuery()) {
                if (rs.next()) {
                    // STEP 2: Student found, now record the attendance with current server time and date
                    String sqlInsert = "INSERT INTO attendance_r (student_id, name, year, course, block, log_type, log_time, log_date) VALUES (?, ?, ?, ?, ?, ?, CURTIME(), CURDATE())";
                    try (PreparedStatement psInsert = con.prepareStatement(sqlInsert)) {
                        psInsert.setString(1, scannedId);
                        psInsert.setString(2, rs.getString("name"));
                        psInsert.setString(3, rs.getString("year"));
                        psInsert.setString(4, rs.getString("course"));
                        psInsert.setString(5, rs.getString("block"));
                        psInsert.setString(6, currentLogType);
                        
                        // If successful, send "success" response back to the JavaScript fetch call
                        if (psInsert.executeUpdate() > 0) out.write("success");
                    }
                } else {
                    // Student ID was not found in the reference table
                    out.write("Error: Student ID not found");
                }
            }
        }
    }
    
    // Boilerplate overrides to ensure both GET and POST are handled by processRequest
    @Override protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException { processRequest(req, res); }
    @Override protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException { processRequest(req, res); }
}