package com.xmas.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;

@WebServlet("/admin/login")
public class AdminLoginServlet extends HttpServlet {

    private static final String DEFAULT_ADMIN_USER = "admin";
    private static final String DEFAULT_ADMIN_PASSWORD = "HungNoel@2026";

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session != null && Boolean.TRUE.equals(session.getAttribute("isAdmin"))) {
            resp.sendRedirect(req.getContextPath() + "/admin");
            return;
        }
        req.getRequestDispatcher("/WEB-INF/views/admin/login.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");

        String username = req.getParameter("username");
        String password = req.getParameter("password");

        String expectedUser = getEnvOrDefault("ADMIN_USER", DEFAULT_ADMIN_USER);
        String expectedPassword = getEnvOrDefault("ADMIN_PASSWORD", DEFAULT_ADMIN_PASSWORD);

        boolean userMatches = safeEquals(username == null ? "" : username.trim(), expectedUser);
        boolean passMatches = safeEquals(password == null ? "" : password, expectedPassword);

        if (userMatches && passMatches) {
            HttpSession oldSession = req.getSession(false);
            if (oldSession != null) {
                oldSession.invalidate();
            }
            HttpSession newSession = req.getSession(true);
            newSession.setAttribute("isAdmin", Boolean.TRUE);
            newSession.setAttribute("adminUser", expectedUser);
            resp.sendRedirect(req.getContextPath() + "/admin");
            return;
        }

        req.setAttribute("loginError", "Tên đăng nhập hoặc mật khẩu không chính xác.");
        req.setAttribute("oldUsername", username == null ? "" : username.trim());
        req.getRequestDispatcher("/WEB-INF/views/admin/login.jsp").forward(req, resp);
    }

    private String getEnvOrDefault(String key, String fallback) {
        String val = System.getenv(key);
        return (val != null && !val.isBlank()) ? val.trim() : fallback;
    }

    private boolean safeEquals(String a, String b) {
        return MessageDigest.isEqual(
                a.getBytes(StandardCharsets.UTF_8),
                b.getBytes(StandardCharsets.UTF_8)
        );
    }
}
