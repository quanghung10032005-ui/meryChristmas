package com.xmas.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 * Template file for database connection configuration (safe to commit to GitHub).
 *
 * <p><b>Setup instructions after cloning this repository:</b></p>
 * <ol>
 *     <li>Copy or rename this file to {@code DBConnection.java} in the same package ({@code com.xmas.util}).</li>
 *     <li>Rename the class from {@code DBReview} to {@code DBConnection}.</li>
 *     <li>Replace {@code CHANGE_ME_LOCAL_PASSWORD} with your local MySQL password,
 *         or configure the environment variables {@code DB_URL}, {@code DB_USER}, and {@code DB_PASSWORD}.</li>
 * </ol>
 *
 * <p>Note: {@code DBConnection.java} is excluded by {@code .gitignore} so real credentials are never committed.</p>
 */
public final class DBReview {

    private static final String DEFAULT_URL =
            "jdbc:mysql://localhost:3306/christmas_db?useSSL=false&allowPublicKeyRetrieval=true"
                    + "&useUnicode=true&characterEncoding=UTF-8&serverTimezone=Asia/Ho_Chi_Minh";
    private static final String DEFAULT_USER = "root";
    private static final String DEFAULT_PASSWORD = "CHANGE_ME_LOCAL_PASSWORD";

    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new ExceptionInInitializerError("Failed to load MySQL JDBC Driver: " + e.getMessage());
        }
    }

    private DBReview() {
    }

    public static Connection getConnection() throws SQLException {
        String url = getEnvOrDefault("DB_URL", DEFAULT_URL);
        String user = getEnvOrDefault("DB_USER", DEFAULT_USER);
        String password = getEnvOrDefault("DB_PASSWORD", DEFAULT_PASSWORD);
        return DriverManager.getConnection(url, user, password);
    }

    private static String getEnvOrDefault(String key, String defaultValue) {
        String value = System.getenv(key);
        return (value != null && !value.isBlank()) ? value.trim() : defaultValue;
    }
}
