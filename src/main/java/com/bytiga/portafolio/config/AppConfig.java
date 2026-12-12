package com.bytiga.portafolio.config;

public final class AppConfig {

    private static final String DEFAULT_DB_NAME = "db_nuevo_portafolio";

    private AppConfig() {
    }

    public static String getDbUrl() {
        String envUrl = readEnv("DB_URL");
        if (envUrl != null && !envUrl.isBlank()) {
            return envUrl.trim();
        }
        String host = readEnv("DB_HOST");
        String port = readEnv("DB_PORT");
        String name = readEnv("DB_NAME");

        String resolvedHost = (host != null && !host.isBlank()) ? host.trim() : "localhost";
        String resolvedPort = (port != null && !port.isBlank()) ? port.trim() : "4000";
        String resolvedName = (name != null && !name.isBlank()) ? name.trim() : DEFAULT_DB_NAME;

        return "jdbc:mysql://" + resolvedHost + ":" + resolvedPort + "/" + resolvedName
                + "?sslMode=VERIFY_IDENTITY&useUnicode=true&characterEncoding=UTF-8&serverTimezone=UTC";
    }

    public static String getDbUser() {
        String user = readEnv("DB_USER");
        return (user != null) ? user.trim() : "";
    }

    public static String getDbPassword() {
        String pass = readEnv("DB_PASS");
        return (pass != null) ? pass : "";
    }

    private static String readEnv(String key) {
        String value = System.getenv(key);
        if (value == null || value.isBlank()) {
            value = System.getProperty(key);
        }
        return value;
    }
}