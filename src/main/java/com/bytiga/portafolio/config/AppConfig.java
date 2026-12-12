package com.bytiga.portafolio.config;

public final class AppConfig {

    private AppConfig() {
    }

    public static String getDbUrl() {
        return envOrDefault("DB_URL",
                "jdbc:mysql://localhost:3306/portafolio?useSSL=false&serverTimezone=UTC");
    }

    public static String getDbUser() {
        return envOrDefault("DB_USER", "root");
    }

    public static String getDbPassword() {
        String pass = System.getenv("DB_PASS");
        if (pass != null && !pass.isBlank()) {
            return pass;
        }
        return envOrDefault("DB_PASSWORD", "");
    }

    public static String getCloudinaryCloudName() {
        return envOrDefault("CLOUDINARY_CLOUD_NAME", "");
    }

    public static String getCloudinaryApiKey() {
        return envOrDefault("CLOUDINARY_API_KEY", "");
    }

    public static String getCloudinaryApiSecret() {
        return envOrDefault("CLOUDINARY_API_SECRET", "");
    }

    public static String getCloudinaryUploadPreset() {
        return envOrDefault("CLOUDINARY_UPLOAD_PRESET", "");
    }

    private static String envOrDefault(String key, String fallback) {
        String val = System.getenv(key);
        return (val != null && !val.isBlank()) ? val.trim() : fallback;
    }
}