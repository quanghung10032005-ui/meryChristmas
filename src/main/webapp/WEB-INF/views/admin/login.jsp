<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng nhập Quản trị — Noël ’26</title>

    <!-- Google Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Be+Vietnam+Pro:wght@300;400;500;600&family=JetBrains+Mono:wght@400;500&family=Orbitron:wght@600;700&family=Playfair+Display:ital,wght@0,600;0,700;1,500;1,600&display=swap" rel="stylesheet">

    <!-- Bootstrap 5.3 & Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">

    <!-- Luxury Dark Editorial Stylesheet -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/christmas.css">
</head>
<body class="theme-admin">

<!-- Atmospheric Cyber-Winter Background -->
<div class="lx-ambient" aria-hidden="true"></div>
<div class="lx-dot-grid" aria-hidden="true"></div>
<div class="lx-noise" aria-hidden="true"></div>
<canvas id="snow-canvas" aria-hidden="true"></canvas>

<main class="lx-admin-login-wrap">
    <section class="lx-glass lx-hud-frame lx-admin-login-card">
        <span class="lx-corner tl" aria-hidden="true"></span>
        <span class="lx-corner tr" aria-hidden="true"></span>
        <span class="lx-corner bl" aria-hidden="true"></span>
        <span class="lx-corner br" aria-hidden="true"></span>
        <div class="text-center mb-4">
            <div class="lx-admin-emblem">
                <i class="bi bi-shield-lock-fill"></i>
            </div>
            <div class="mb-2">
                <span class="lx-kicker">Noël ’26 Atelier</span>
            </div>
            <h1 class="lx-heading-lg mb-2">Cổng <em>Quản Trị</em></h1>
            <p class="small mb-0" style="color: var(--text-muted);">
                Đăng nhập để quản lý cây thông điều ước và mở hộp thư riêng gửi Hưng.
            </p>
        </div>

        <c:if test="${not empty loginError}">
            <div class="lx-alert lx-alert-error py-2 mb-4" role="alert">
                <i class="bi bi-exclamation-circle-fill mt-1"></i>
                <span><c:out value="${loginError}" /></span>
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/admin/login" method="post">
            <div class="mb-3">
                <label for="username" class="lx-label">Tài khoản quản trị</label>
                <input type="text"
                       class="lx-input"
                       id="username"
                       name="username"
                       required
                       autocomplete="username"
                       placeholder="Nhập tên tài khoản"
                       value="<c:out value='${oldUsername}' />">
            </div>

            <div class="mb-4">
                <label for="password" class="lx-label">Mật khẩu</label>
                <input type="password"
                       class="lx-input"
                       id="password"
                       name="password"
                       required
                       autocomplete="current-password"
                       placeholder="••••••••••">
            </div>

            <button type="submit" class="lx-btn lx-btn-gold w-100 mb-3">
                <i class="bi bi-key-fill"></i>
                <span>Đăng nhập quản trị</span>
            </button>
        </form>

        <div class="text-center mt-2">
            <a href="${pageContext.request.contextPath}/home" class="lx-text-link small">
                <i class="bi bi-arrow-left"></i>
                <span>Quay về cây thông Giáng Sinh</span>
            </a>
        </div>
    </section>
</main>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="${pageContext.request.contextPath}/assets/js/christmas.js"></script>
</body>
</html>
