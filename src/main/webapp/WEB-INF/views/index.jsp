<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <!DOCTYPE html>
        <html lang="vi">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Noël ’26 — Sân Khấu Cây Thông Điều Ước 3D</title>

            <!-- Open Graph -->
            <meta property="og:title" content="Noël ’26 — Cây Thông Điều Ước Giáng Sinh 3D">
            <meta property="og:description"
                content="Khám phá sân khấu Giáng Sinh 3D toàn màn hình: treo vật phẩm điều ước lên cây thông, mở hộp quà 3D hoặc gửi lời chúc bí mật tới Hưng.">
            <meta property="og:type" content="website">

            <!-- Google Fonts (Playfair Display + Be Vietnam Pro + Orbitron + JetBrains Mono) -->
            <link rel="preconnect" href="https://fonts.googleapis.com">
            <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
            <link
                href="https://fonts.googleapis.com/css2?family=Be+Vietnam+Pro:wght@300;400;500;600&family=JetBrains+Mono:wght@400;500&family=Orbitron:wght@600;700&family=Playfair+Display:ital,wght@0,600;0,700;1,500;1,600&display=swap"
                rel="stylesheet">

            <!-- Bootstrap 5.3 & Bootstrap Icons -->
            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
            <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"
                rel="stylesheet">

            <!-- Digital Winter 3D Design System -->
            <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/christmas.css?v=5">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/midnight-show.css?v=3">
        </head>

        <body class="theme-nordic theme-stage-3d">

            <!-- ======================================================================
     FULL-SCREEN PANORAMIC ATMOSPHERIC DEPTH LAYERS (Z-Parallax)
     ====================================================================== -->
            <div id="parallax-aurora" class="lx-aurora-layer" aria-hidden="true">
                <div class="lx-aurora-ribbon lx-aurora-ribbon-1"></div>
                <div class="lx-aurora-ribbon lx-aurora-ribbon-2"></div>
            </div>
            <div class="lx-dot-grid" aria-hidden="true"></div>
            <div class="lx-noise" aria-hidden="true"></div>

            <!-- Depth Layer 1: Panoramic Distant Snowy Mountains & Misty Pine Silhouettes -->
            <div id="parallax-horizon" class="lx-horizon-layer" aria-hidden="true">
                <svg class="lx-horizon-svg" viewBox="0 0 1440 400" preserveAspectRatio="none"
                    xmlns="http://www.w3.org/2000/svg">
                    <defs>
                        <linearGradient id="lxMtnFar" x1="0" y1="0" x2="0" y2="1">
                            <stop offset="0%" stop-color="rgba(245, 197, 99, 0.14)" />
                            <stop offset="45%" stop-color="rgba(42, 16, 28, 0.72)" />
                            <stop offset="100%" stop-color="rgba(10, 6, 16, 0.96)" />
                        </linearGradient>
                        <linearGradient id="lxMtnNear" x1="0" y1="0" x2="0" y2="1">
                            <stop offset="0%" stop-color="rgba(54, 18, 28, 0.58)" />
                            <stop offset="100%" stop-color="rgba(8, 5, 14, 0.98)" />
                        </linearGradient>
                    </defs>
                    <path
                        d="M0 320 L130 210 L260 278 L410 158 L565 256 L725 186 L890 250 L1065 144 L1235 244 L1365 188 L1440 232 L1440 400 L0 400 Z"
                        fill="url(#lxMtnFar)" />
                    <path d="M0 340 Q180 282 360 318 T740 312 T1120 302 T1440 328 L1440 400 L0 400 Z"
                        fill="url(#lxMtnNear)" />
                    <g fill="#0A0712" opacity="0.9">
                        <polygon points="48,332 62,280 76,332" />
                        <polygon points="84,334 102,264 120,334" />
                        <polygon points="130,336 144,292 158,336" />
                        <polygon points="195,332 211,274 227,332" />
                        <polygon points="1215,332 1232,272 1249,332" />
                        <polygon points="1264,334 1280,286 1296,334" />
                        <polygon points="1312,332 1332,258 1352,332" />
                        <polygon points="1368,336 1384,282 1400,336" />
                    </g>
                </svg>
            </div>

            <!-- Upper-Right Sky: Luminous Full Moon + Flying Santa Claus & Reindeer Sleigh (pointer-events: none) -->
            <div class="lx-santa-sky" aria-hidden="true">
                <svg class="lx-santa-svg" viewBox="0 0 420 180" xmlns="http://www.w3.org/2000/svg">
                    <defs>
                        <radialGradient id="lxMoonGlow" cx="50%" cy="50%" r="50%">
                            <stop offset="0%" stop-color="rgba(254, 243, 199, 0.98)" />
                            <stop offset="46%" stop-color="rgba(253, 224, 150, 0.85)" />
                            <stop offset="72%" stop-color="rgba(245, 197, 99, 0.22)" />
                            <stop offset="100%" stop-color="rgba(245, 197, 99, 0)" />
                        </radialGradient>
                        <filter id="lxMoonBlur" x="-40%" y="-40%" width="180%" height="180%">
                            <feGaussianBlur stdDeviation="4" result="b" />
                            <feMerge>
                                <feMergeNode in="b" />
                                <feMergeNode in="SourceGraphic" />
                            </feMerge>
                        </filter>
                    </defs>

                    <!-- Glowing Full Moon -->
                    <circle cx="290" cy="68" r="64" fill="url(#lxMoonGlow)" />
                    <circle cx="290" cy="68" r="34" fill="#FFFBEB" opacity="0.96" />
                    <circle cx="279" cy="60" r="6" fill="rgba(217, 179, 108, 0.24)" />
                    <circle cx="303" cy="76" r="8" fill="rgba(217, 179, 108, 0.2)" />
                    <circle cx="296" cy="54" r="3.5" fill="rgba(217, 179, 108, 0.22)" />

                    <!-- Gliding Santa Sleigh + Reindeer Team + Golden Stardust Trail -->
                    <g class="lx-santa-flight">
                        <!-- Trailing Golden Stardust Curve Behind Sleigh -->
                        <path d="M296 86 Q340 94 390 112" fill="none" stroke="rgba(253, 224, 71, 0.42)" stroke-width="2"
                            stroke-dasharray="3 6" stroke-linecap="round" />
                        <g fill="#FEF08A">
                            <circle class="lx-sleigh-sparkle" cx="308" cy="88" r="2.6" />
                            <circle class="lx-sleigh-sparkle" cx="326" cy="95" r="1.9" />
                            <circle class="lx-sleigh-sparkle" cx="342" cy="91" r="2.3" />
                            <circle class="lx-sleigh-sparkle" cx="358" cy="102" r="1.8" />
                            <circle class="lx-sleigh-sparkle" cx="374" cy="106" r="1.5" />
                        </g>

                        <!-- Golden Reins Connecting Sleigh to Reindeer -->
                        <path d="M238 72 Q200 66 154 64" fill="none" stroke="#F5C563" stroke-width="1.2"
                            opacity="0.85" />
                        <path d="M238 74 Q202 74 176 70" fill="none" stroke="#F5C563" stroke-width="1" opacity="0.68" />

                        <!-- Lead Reindeer (Rudolph with Glowing Red Nose!) -->
                        <g transform="translate(132, 50)">
                            <!-- Body & Neck -->
                            <path d="M12 16 Q22 12 34 15 Q38 18 35 23 L14 23 Q9 20 12 16 Z" fill="#8B5A2B" />
                            <path d="M12 18 L6 8 L12 6 L16 15 Z" fill="#8B5A2B" />
                            <!-- Antlers -->
                            <path d="M8 6 L4 -2 M6 2 L10 -1 M10 5 L13 -2" stroke="#D8AD5C" stroke-width="1.3"
                                stroke-linecap="round" />
                            <!-- Running Legs -->
                            <path d="M15 22 L8 31 M19 22 L17 31 M30 22 L28 31 M33 22 L40 29" stroke="#6E441F"
                                stroke-width="2" stroke-linecap="round" />
                            <!-- Glowing Red Nose -->
                            <circle cx="4.5" cy="9.5" r="2.4" fill="#EF4444" filter="url(#lxMoonBlur)" />
                        </g>

                        <!-- Second Reindeer -->
                        <g transform="translate(174, 56) scale(0.95)">
                            <path d="M12 16 Q22 12 34 15 Q38 18 35 23 L14 23 Q9 20 12 16 Z" fill="#7A4C23" />
                            <path d="M12 18 L6 8 L12 6 L16 15 Z" fill="#7A4C23" />
                            <path d="M8 6 L4 -2 M6 2 L10 -1 M10 5 L13 -2" stroke="#D8AD5C" stroke-width="1.3"
                                stroke-linecap="round" />
                            <path d="M15 22 L9 31 M19 22 L17 31 M30 22 L29 31 M33 22 L39 29" stroke="#5C3818"
                                stroke-width="2" stroke-linecap="round" />
                        </g>

                        <!-- Santa Claus & Crimson-Gold Sleigh -->
                        <g transform="translate(230, 48)">
                            <!-- Gift Sack behind Santa -->
                            <ellipse cx="44" cy="20" rx="11" ry="12" fill="#991B1B" stroke="#F5C563" stroke-width="1" />
                            <circle cx="41" cy="11" r="4" fill="#15803D" />
                            <rect x="45" y="9" width="7" height="7" rx="1" fill="#F5C563" />

                            <!-- Santa Sitting in Red Suit -->
                            <circle cx="28" cy="18" r="8" fill="#DC2626" />
                            <circle cx="27" cy="9" r="5" fill="#FDE2C4" />
                            <!-- Santa Beard & Red Hat -->
                            <path d="M23 11 Q26 17 31 12 Z" fill="#FFFFFF" />
                            <path d="M23 7 Q28 -1 35 5 L31 9 Z" fill="#DC2626" />
                            <circle cx="35.5" cy="5.5" r="2" fill="#FFFFFF" />
                            <rect x="22.5" y="6.5" width="9" height="2.2" rx="1.1" fill="#FFFFFF" />

                            <!-- Sleigh Body -->
                            <path
                                d="M6 26 C12 20, 18 22, 22 26 L56 26 C62 26, 65 18, 60 14 L56 32 L14 32 C8 32, 4 29, 6 26 Z"
                                fill="#B91C1C" stroke="#F5C563" stroke-width="1.4" />
                            <!-- Golden Sleigh Runners -->
                            <path d="M2 34 C8 39, 52 39, 62 35" fill="none" stroke="#FBBF24" stroke-width="2.4"
                                stroke-linecap="round" />
                            <path d="M18 32 L16 37 M46 32 L48 37" stroke="#FBBF24" stroke-width="1.8" />
                        </g>
                    </g>
                </svg>
            </div>

            <!-- Upper-Right Balanced Decor: Swinging Twin 3D Golden Christmas Bells with Crimson Bow -->
            <div class="lx-festive-bells" aria-hidden="true">
                <svg class="lx-bells-pendulum" viewBox="0 0 140 150" xmlns="http://www.w3.org/2000/svg">
                    <defs>
                        <linearGradient id="lxBigBellGold" x1="0" y1="0" x2="1" y2="1">
                            <stop offset="0%" stop-color="#FFFBEB" />
                            <stop offset="35%" stop-color="#FBBF24" />
                            <stop offset="75%" stop-color="#C98A2B" />
                            <stop offset="100%" stop-color="#784A0E" />
                        </linearGradient>
                        <linearGradient id="lxBowCrimson" x1="0" y1="0" x2="1" y2="1">
                            <stop offset="0%" stop-color="#EF4444" />
                            <stop offset="55%" stop-color="#B91C1C" />
                            <stop offset="100%" stop-color="#6B0F1A" />
                        </linearGradient>
                    </defs>

                    <!-- Hanging Golden Cord -->
                    <line x1="70" y1="0" x2="70" y2="28" stroke="#F5C563" stroke-width="2" />

                    <!-- Pine Sprig Backing Behind Bow -->
                    <g fill="#15803D" stroke="#4ADE80" stroke-width="0.6">
                        <path d="M70 34 C52 20, 32 22, 22 36 C38 38, 54 38, 70 34 Z" />
                        <path d="M70 34 C88 20, 108 22, 118 36 C102 38, 86 38, 70 34 Z" />
                        <path d="M70 36 C56 48, 38 56, 28 50 C44 46, 56 42, 70 36 Z" fill="#166534" />
                        <path d="M70 36 C84 48, 102 56, 112 50 C96 46, 84 42, 70 36 Z" fill="#166534" />
                    </g>

                    <!-- Left 3D Golden Bell -->
                    <g transform="translate(46, 74) rotate(14)">
                        <circle cx="0" cy="36" r="7" fill="#B45309" stroke="#FEF08A" stroke-width="1" />
                        <path d="M0 -24 C-18 -22, -21 8, -30 28 Q0 38, 30 28 C21 8, 18 -22, 0 -24 Z"
                            fill="url(#lxBigBellGold)" stroke="#FEF3C7" stroke-width="1.2" />
                        <path d="M-9 -12 Q-14 4, -19 19" fill="none" stroke="rgba(255,255,255,0.72)" stroke-width="3.2"
                            stroke-linecap="round" />
                        <ellipse cx="0" cy="28" rx="28" ry="5.5" fill="rgba(120, 53, 15, 0.35)" />
                    </g>

                    <!-- Right 3D Golden Bell -->
                    <g transform="translate(94, 78) rotate(-14)">
                        <circle cx="0" cy="36" r="7" fill="#B45309" stroke="#FEF08A" stroke-width="1" />
                        <path d="M0 -24 C-18 -22, -21 8, -30 28 Q0 38, 30 28 C21 8, 18 -22, 0 -24 Z"
                            fill="url(#lxBigBellGold)" stroke="#FEF3C7" stroke-width="1.2" />
                        <path d="M-9 -12 Q-14 4, -19 19" fill="none" stroke="rgba(255,255,255,0.72)" stroke-width="3.2"
                            stroke-linecap="round" />
                        <ellipse cx="0" cy="28" rx="28" ry="5.5" fill="rgba(120, 53, 15, 0.35)" />
                    </g>

                    <!-- Lush Crimson Velvet Ribbon Bow + Holly Berries -->
                    <path d="M64 42 L48 76 L58 72 L68 46 Z" fill="url(#lxBowCrimson)" />
                    <path d="M76 42 L92 76 L82 72 L72 46 Z" fill="url(#lxBowCrimson)" />
                    <path d="M70 36 C48 18, 30 26, 36 42 C42 54, 62 46, 70 38 Z" fill="url(#lxBowCrimson)"
                        stroke="#FCA5A5" stroke-width="0.8" />
                    <path d="M70 36 C92 18, 110 26, 104 42 C98 54, 78 46, 70 38 Z" fill="url(#lxBowCrimson)"
                        stroke="#FCA5A5" stroke-width="0.8" />
                    <circle cx="70" cy="38" r="8" fill="#DC2626" stroke="#FBBF24" stroke-width="1.4" />
                    <!-- Tiny Glossy Red Berries -->
                    <circle cx="66" cy="43" r="3" fill="#EF4444" stroke="#FEF08A" stroke-width="0.5" />
                    <circle cx="74" cy="43" r="3" fill="#EF4444" stroke="#FEF08A" stroke-width="0.5" />
                </svg>
            </div>

            <!-- Depth Layer 2: Full-Width Curved 3D Snow Landscape -->
            <div id="parallax-ground" class="lx-snow-ground" aria-hidden="true"></div>

            <!-- Fullscreen 3-Depth Z-Axis Snowfall + Interactive Light Rings Canvas -->
            <canvas id="snow-canvas" aria-hidden="true"></canvas>

            <!-- Background Audio (Single <audio> element supporting default jingle.mp3 & midnight jingle1.mp3) -->
            <audio id="bg-music"
                   loop
                   preload="auto"
                   playsinline
                   data-default-src="${pageContext.request.contextPath}/assets/audio/jingle.mp3"
                   data-midnight-src="${pageContext.request.contextPath}/assets/audio/jingle1.mp3">
                <source src="${pageContext.request.contextPath}/assets/audio/jingle.mp3" type="audio/mpeg">
            </audio>

            <!-- Festive Welcome Overlay (Skipped automatically when ?preview=noel is active) -->
            <c:if test="${param.preview != 'noel'}">
                <div id="welcome-overlay" class="lx-welcome-overlay" role="dialog" aria-modal="true"
                    aria-labelledby="welcome-title">
                    <div class="lx-welcome-card">
                        <div class="lx-welcome-emblem" aria-hidden="true">
                            <svg width="42" height="42" viewBox="0 0 48 48" fill="none"
                                xmlns="http://www.w3.org/2000/svg">
                                <rect x="9" y="21" width="30" height="20" rx="3.5" fill="#DC2626" stroke="#FEF08A"
                                    stroke-width="1.3" />
                                <rect x="6" y="15" width="36" height="8" rx="2.5" fill="#EF4444" stroke="#FEF08A"
                                    stroke-width="1.3" />
                                <rect x="21" y="15" width="6" height="26" fill="#FDE047" />
                                <ellipse cx="18.5" cy="12" rx="5.5" ry="3.2" transform="rotate(-22 18.5 12)"
                                    stroke="#FEF08A" stroke-width="2.2" />
                                <ellipse cx="29.5" cy="12" rx="5.5" ry="3.2" transform="rotate(22 29.5 12)"
                                    stroke="#FEF08A" stroke-width="2.2" />
                                <circle cx="24" cy="14" r="2.6" fill="#FFFBEB" />
                            </svg>
                        </div>
                        <span class="lx-kicker">Noël ’26 &bull; Winter Stage</span>
                        <h2 id="welcome-title" class="lx-welcome-title">
                            Chào đón <em>Giáng Sinh</em>
                        </h2>
                        <p class="lx-welcome-sub">
                            Bước vào khu vườn cây thông điều ước 3D cùng giai điệu Giáng sinh ấm áp.
                        </p>
                        <button type="button" id="welcome-open-btn" class="lx-btn lx-btn-3d-gold lx-welcome-btn">
                            <i class="bi bi-stars"></i>
                            <span>Chạm để mở Giáng sinh &#10024;</span>
                        </button>
                        <div class="lx-welcome-note">
                            <i class="bi bi-music-note-beamed"></i>
                            <span>Nhạc nền sẽ phát nhẹ nhàng — có thể tắt bất cứ lúc nào</span>
                        </div>
                    </div>
                </div>
            </c:if>

            <!-- Panoramic Floating Glass Navbar (Logo + 4-Bar LED Equalizer + Admin) -->
            <header class="lx-nav-panoramic">
                <nav class="lx-navbar" aria-label="Điều hướng chính">
                    <a href="${pageContext.request.contextPath}/home" class="lx-brand lx-brand-festive">
                        <svg class="lx-santa-hat-logo" viewBox="0 0 36 28" xmlns="http://www.w3.org/2000/svg"
                            aria-hidden="true">
                            <path d="M5 20 C9 6, 22 2, 31 11 C25 11, 21 15, 22 20 Z" fill="#DC2626" stroke="#991B1B"
                                stroke-width="0.8" />
                            <rect x="3" y="18" width="21" height="5.2" rx="2.6" fill="#FFFBEB" />
                            <circle cx="31.5" cy="12" r="3.4" fill="#FFFBEB" />
                        </svg>
                        Noël <em>’26</em>
                    </a>
                    <div class="lx-nav-actions">
                        <button type="button" id="music-toggle-btn" class="lx-music-btn" aria-pressed="false"
                            aria-label="Bật hoặc tắt nhạc nền">
                            <span class="lx-vinyl-disc" aria-hidden="true"></span>
                            <span class="lx-soundwave" aria-hidden="true">
                                <span></span><span></span><span></span><span></span>
                            </span>
                            <span class="lx-music-label d-none d-sm-inline">Nhạc</span>
                        </button>
                        <a href="${pageContext.request.contextPath}/admin" class="lx-admin-link"
                            title="Quản trị cây thông" aria-label="Trang quản trị">
                            <i class="bi bi-shield-lock"></i>
                        </a>
                    </div>
                </nav>
            </header>

            <!-- Optional Non-JS Status Notices -->
            <c:if test="${param.wished == 'private'}">
                <div class="lx-stage-notice">
                    <div class="lx-alert" role="alert">
                        <i class="bi bi-envelope-heart-fill mt-1"></i>
                        <div>Đã gửi lời chúc riêng tới Hưng thành công! Lời nhắn của bạn đã được cất giữ an toàn trong
                            hộp thư bí mật.</div>
                    </div>
                </div>
            </c:if>
            <c:if test="${param.wished == 'public'}">
                <div class="lx-stage-notice">
                    <div class="lx-alert" role="alert">
                        <i class="bi bi-stars mt-1"></i>
                        <div>Đã treo lời chúc của bạn lên cây thông Giáng Sinh!</div>
                    </div>
                </div>
            </c:if>

            <!-- Hidden XSS-Safe Data Store for Public Tree Wishes -->
            <div id="tree-wishes-data" hidden>
                <c:forEach var="wish" items="${wishes}">
                    <span class="js-wish-item" data-author="<c:out value='${wish.authorName}' />"
                        data-content="<c:out value='${wish.wishContent}' />"
                        data-color="<c:out value='${wish.ornamentColor}' />"
                        data-item-type="<c:out value='${wish.itemType}' />"></span>
                </c:forEach>
            </div>

            <!-- ======================================================================
     FULL-VIEWPORT 3D DIGITAL WINTER STAGE (NO NARROW CARD BOX)
     ====================================================================== -->
            <main class="lx-world-viewport">
                <div id="scene-tilt-stage" class="lx-scene-tilt">

                    <!-- 3D Perspective Glowing Hologram Floor Pedestal Under Tree Base -->
                    <div class="lx-holo-floor" aria-hidden="true">
                        <div class="lx-holo-ring lx-holo-ring-outer"></div>
                        <div class="lx-holo-ring lx-holo-ring-mid"></div>
                        <div class="lx-holo-ring lx-holo-ring-inner"></div>
                    </div>

                    <div class="lx-stage-layout">
                        <!-- Floating HUD Info Cluster (Festive Crimson-Gold Frame + Holly Sprig + Peeking Mini Santa) -->
                        <section class="lx-hud-overlay-info">
                            <!-- Cute Peeking Mini Santa Waving (Desktop Only) -->
                            <svg class="lx-peeking-santa" viewBox="0 0 76 62" xmlns="http://www.w3.org/2000/svg"
                                aria-hidden="true">
                                <!-- Waving Gloved Hand -->
                                <g class="lx-santa-hand">
                                    <path d="M56 48 Q64 34 62 24" fill="none" stroke="#DC2626" stroke-width="8"
                                        stroke-linecap="round" />
                                    <circle cx="62" cy="22" r="5.5" fill="#B91C1C" stroke="#FEF3C7" stroke-width="1" />
                                    <rect x="55" y="25" width="11" height="4" rx="2" fill="#FFFBEB" />
                                </g>
                                <!-- Santa Hat & Head Peeking -->
                                <path d="M16 34 C22 10, 44 6, 52 22 C44 20, 42 26, 44 34 Z" fill="#DC2626" />
                                <circle cx="53" cy="22" r="4.2" fill="#FFFBEB" />
                                <circle cx="30" cy="40" r="14" fill="#FDE2C4" />
                                <rect x="13" y="28" width="34" height="7" rx="3.5" fill="#FFFBEB" />
                                <!-- Cute Eyes, Rosy Cheeks, Red Nose & Fluffy Beard -->
                                <circle cx="25" cy="39" r="1.8" fill="#1F2937" />
                                <circle cx="35" cy="39" r="1.8" fill="#1F2937" />
                                <circle cx="21.5" cy="42.5" r="2.6" fill="rgba(239, 68, 68, 0.35)" />
                                <circle cx="38.5" cy="42.5" r="2.6" fill="rgba(239, 68, 68, 0.35)" />
                                <circle cx="30" cy="42" r="2.4" fill="#EF4444" />
                                <path d="M16 44 Q22 58 30 57 Q38 58 44 44 Q37 49 30 47 Q23 49 16 44 Z" fill="#FFFBEB" />
                                <!-- Peeking Mitten Hands on Rim -->
                                <ellipse cx="14" cy="56" rx="6" ry="4" fill="#DC2626" stroke="#FFFBEB"
                                    stroke-width="1" />
                                <ellipse cx="46" cy="56" rx="6" ry="4" fill="#DC2626" stroke="#FFFBEB"
                                    stroke-width="1" />
                            </svg>

                            <!-- Holly Leaves & Red Berries Corner Sprig -->
                            <svg class="lx-hud-holly" viewBox="0 0 80 56" xmlns="http://www.w3.org/2000/svg"
                                aria-hidden="true">
                                <path d="M38 26 C26 10, 12 10, 6 22 C14 24, 14 32, 8 36 C20 40, 32 36, 38 26 Z"
                                    fill="#15803D" stroke="#4ADE80" stroke-width="0.9" />
                                <path d="M40 26 C50 8, 66 8, 74 20 C66 24, 66 32, 72 36 C60 40, 46 36, 40 26 Z"
                                    fill="#166534" stroke="#4ADE80" stroke-width="0.9" />
                                <path d="M39 28 C34 40, 44 50, 56 50 C52 42, 54 34, 39 28 Z" fill="#15803D"
                                    stroke="#4ADE80" stroke-width="0.8" />
                                <circle cx="36" cy="26" r="5" fill="#DC2626" stroke="#FEF08A" stroke-width="0.7" />
                                <circle cx="44" cy="25" r="4.8" fill="#EF4444" stroke="#FEF08A" stroke-width="0.7" />
                                <circle cx="40" cy="32" r="4.8" fill="#B91C1C" stroke="#FEF08A" stroke-width="0.7" />
                                <circle cx="34.5" cy="24.5" r="1.3" fill="rgba(255,255,255,0.75)" />
                                <circle cx="42.5" cy="23.5" r="1.3" fill="rgba(255,255,255,0.75)" />
                            </svg>

                            <span class="lx-kicker">Festive Christmas 3D &bull; Noël ’26</span>
                            <h1 class="lx-hud-title">
                                Cây Thông <em>Điều Ước</em>
                            </h1>
                            <p class="lx-hud-hint">
                                Chạm vào ngôi sao trên đỉnh, các vật phẩm lấp lánh trên tán cây hoặc hộp quà 3D dưới nền
                                tuyết để đọc từng lời chúc.
                            </p>

                            <!-- Tactile 3D Digital HUD LED Countdown -->
                            <div id="countdown-grid" class="lx-countdown-hud"
                                aria-label="Đếm ngược tới Giáng Sinh 2026">
                                <div class="lx-cd-pod">
                                    <span id="cd-days" class="lx-cd-num">0</span>
                                    <span class="lx-cd-unit">Ngày</span>
                                </div>
                                <span class="lx-cd-colon" aria-hidden="true">:</span>
                                <div class="lx-cd-pod">
                                    <span id="cd-hours" class="lx-cd-num">00</span>
                                    <span class="lx-cd-unit">Giờ</span>
                                </div>
                                <span class="lx-cd-colon" aria-hidden="true">:</span>
                                <div class="lx-cd-pod">
                                    <span id="cd-minutes" class="lx-cd-num">00</span>
                                    <span class="lx-cd-unit">Phút</span>
                                </div>
                                <span class="lx-cd-colon" aria-hidden="true">:</span>
                                <div class="lx-cd-pod">
                                    <span id="cd-seconds" class="lx-cd-num">00</span>
                                    <span class="lx-cd-unit">Giây</span>
                                </div>
                            </div>

                            <div id="countdown-celebrate" class="lx-countdown-celebrate d-none mt-2">
                                <i class="bi bi-sparkles"></i>
                                <span>Merry Christmas 2026</span>
                            </div>
                        </section>

                        <!-- Centerpiece Volumetric 3D Tree & Wide Semicircular Arc of 8 Isometric 3D Gift Boxes -->
                        <section class="lx-tree-panoramic-wrap" aria-label="Sân khấu cây thông 3D tương tác">
                            <button type="button" id="star-wish-pill-btn" class="lx-star-pill-btn">
                                <span class="lx-led-dot" aria-hidden="true"></span>
                                <span>&#9733; Ngôi sao Giáng sinh &bull; Chạm để đọc</span>
                            </button>

                            <svg class="lx-tree-svg lx-tree-panoramic-svg" data-tree-mode="panoramic"
                                viewBox="0 0 640 580" xmlns="http://www.w3.org/2000/svg" role="img"
                                aria-label="Cây thông Noel 3D cùng 8 hộp quà điều ước">
                                <defs>
                                    <!-- Volumetric Ambient Tree Halo (Warm Festive Gold + Velvet Crimson) -->
                                    <radialGradient id="lx3dAura" cx="50%" cy="46%" r="50%">
                                        <stop offset="0%" stop-color="rgba(251, 191, 36, 0.24)" />
                                        <stop offset="48%" stop-color="rgba(220, 38, 38, 0.16)" />
                                        <stop offset="100%" stop-color="rgba(8, 5, 16, 0)" />
                                    </radialGradient>

                                    <!-- Volumetric Starlight Cone Beam -->
                                    <linearGradient id="lxStarBeamGrad" x1="0.5" y1="0" x2="0.5" y2="1">
                                        <stop offset="0%" stop-color="rgba(254, 243, 199, 0.38)" />
                                        <stop offset="48%" stop-color="rgba(245, 197, 99, 0.14)" />
                                        <stop offset="100%" stop-color="rgba(220, 38, 38, 0)" />
                                    </linearGradient>

                                    <!-- Deep Ground Contact Shadow Under Tree Trunk -->
                                    <radialGradient id="lxTreeGroundShadow" cx="50%" cy="50%" r="50%">
                                        <stop offset="0%" stop-color="rgba(6, 2, 10, 0.88)" />
                                        <stop offset="55%" stop-color="rgba(16, 5, 14, 0.5)" />
                                        <stop offset="100%" stop-color="rgba(10, 4, 14, 0)" />
                                    </radialGradient>

                                    <!-- Directional 3D Volumetric Pine Gradients (Warm Lit Left -> Rich Deep Pine Right) -->
                                    <linearGradient id="lx3dPine4" x1="0.06" y1="0.18" x2="0.96" y2="0.82">
                                        <stop offset="0%" stop-color="#227A54" />
                                        <stop offset="34%" stop-color="#145238" />
                                        <stop offset="72%" stop-color="#0B2E22" />
                                        <stop offset="100%" stop-color="#061814" />
                                    </linearGradient>
                                    <linearGradient id="lx3dPine3" x1="0.06" y1="0.18" x2="0.96" y2="0.82">
                                        <stop offset="0%" stop-color="#288C60" />
                                        <stop offset="34%" stop-color="#175E41" />
                                        <stop offset="72%" stop-color="#0D3628" />
                                        <stop offset="100%" stop-color="#071C17" />
                                    </linearGradient>
                                    <linearGradient id="lx3dPine2" x1="0.06" y1="0.18" x2="0.96" y2="0.82">
                                        <stop offset="0%" stop-color="#309D6C" />
                                        <stop offset="36%" stop-color="#1B6B4A" />
                                        <stop offset="72%" stop-color="#0F3E2E" />
                                        <stop offset="100%" stop-color="#08201A" />
                                    </linearGradient>
                                    <linearGradient id="lx3dPine1" x1="0.08" y1="0.16" x2="0.96" y2="0.84">
                                        <stop offset="0%" stop-color="#39AF7A" />
                                        <stop offset="38%" stop-color="#207A54" />
                                        <stop offset="74%" stop-color="#124734" />
                                        <stop offset="100%" stop-color="#09241D" />
                                    </linearGradient>

                                    <linearGradient id="lxCrimsonRibbon" x1="0" y1="0" x2="1" y2="0.3">
                                        <stop offset="0%" stop-color="#EF4444" />
                                        <stop offset="50%" stop-color="#DC2626" />
                                        <stop offset="100%" stop-color="#7F1D1D" />
                                    </linearGradient>

                                    <!-- Sculpted 3D Metallic Pedestal & Trunk -->
                                    <linearGradient id="lx3dTrunk" x1="0" y1="0" x2="1" y2="0">
                                        <stop offset="0%" stop-color="#5B3922" />
                                        <stop offset="45%" stop-color="#3A2214" />
                                        <stop offset="100%" stop-color="#180D07" />
                                    </linearGradient>
                                    <linearGradient id="lx3dPedestal" x1="0" y1="0" x2="1" y2="0">
                                        <stop offset="0%" stop-color="#7D5A27" />
                                        <stop offset="30%" stop-color="#F5DFAA" />
                                        <stop offset="62%" stop-color="#C89B49" />
                                        <stop offset="100%" stop-color="#4E3514" />
                                    </linearGradient>

                                    <linearGradient id="lx3dRibbonFront" x1="0" y1="0" x2="1" y2="0.4">
                                        <stop offset="0%" stop-color="#FFF5D4" />
                                        <stop offset="48%" stop-color="#E8C87E" />
                                        <stop offset="100%" stop-color="#9A6E29" />
                                    </linearGradient>

                                    <filter id="lx3dGlow" x="-30%" y="-30%" width="160%" height="160%">
                                        <feGaussianBlur stdDeviation="3.6" result="blur" />
                                        <feMerge>
                                            <feMergeNode in="blur" />
                                            <feMergeNode in="SourceGraphic" />
                                        </feMerge>
                                    </filter>

                                    <filter id="lx3dStarAura" x="-70%" y="-70%" width="240%" height="240%">
                                        <feGaussianBlur stdDeviation="8" result="blur" />
                                        <feMerge>
                                            <feMergeNode in="blur" />
                                            <feMergeNode in="SourceGraphic" />
                                        </feMerge>
                                    </filter>
                                </defs>

                                <!-- Dynamic SVG Gradients for 3D Glass Baubles & Bells -->
                                <defs id="ornament-defs"></defs>

                                <!-- All Non-Interactive Volumetric Tree & Lighting Layers (pointer-events: none) -->
                                <g class="lx-tree-decor" pointer-events="none">
                                    <!-- Ambient Atmosphere & Ground Contact Shadow -->
                                    <ellipse cx="320" cy="272" rx="235" ry="230" fill="url(#lx3dAura)" />
                                    <ellipse cx="320" cy="496" rx="224" ry="34" fill="url(#lxTreeGroundShadow)" />

                                    <!-- Depth Layer A: Back-Side Crimson-Gold Ribbon Curves Wrapping Behind Cone -->
                                    <g fill="none" stroke-linecap="round" opacity="0.32">
                                        <path d="M270 154 C308 140, 344 138, 376 154" stroke="#DC2626"
                                            stroke-width="2.4" stroke-dasharray="4 6" />
                                        <path d="M218 242 C276 220, 366 220, 424 242" stroke="#F5C563"
                                            stroke-width="2.4" stroke-dasharray="5 6" />
                                        <path d="M174 334 C252 304, 388 304, 466 334" stroke="#DC2626"
                                            stroke-width="2.4" stroke-dasharray="5 7" />
                                        <path d="M138 422 C238 392, 404 392, 502 422" stroke="#F5C563"
                                            stroke-width="2.6" stroke-dasharray="6 7" />
                                    </g>

                                    <!-- Trunk & Brushed Brass Stand -->
                                    <path d="M302 430 L338 430 L343 490 L297 490 Z" fill="url(#lx3dTrunk)" />
                                    <path d="M266 494 C292 483, 348 483, 374 494 C356 504, 284 504, 266 494 Z"
                                        fill="url(#lx3dPedestal)" />

                                    <!-- Tier 4 (Base Volumetric Pine Bough) -->
                                    <path d="M320 270
                                 C258 330, 184 392, 124 440
                                 C176 462, 246 474, 320 474
                                 C394 474, 464 462, 516 440
                                 C456 392, 382 330, 320 270 Z" fill="url(#lx3dPine4)" stroke="rgba(245,197,99,0.28)"
                                        stroke-width="1" />
                                    <!-- Ambient Occlusion Cast Shadow from Tier 3 onto Tier 4 -->
                                    <path d="M168 358 C218 378, 268 388, 320 388 C372 388, 422 378, 472 358
                                 C432 392, 378 408, 320 408 C262 408, 208 392, 168 358 Z"
                                        fill="rgba(4, 6, 12, 0.56)" />

                                    <!-- Tier 3 -->
                                    <path d="M320 198
                                 C266 254, 210 310, 160 356
                                 C208 374, 264 385, 320 385
                                 C376 385, 432 374, 480 356
                                 C430 310, 374 254, 320 198 Z" fill="url(#lx3dPine3)" stroke="rgba(245,197,99,0.3)"
                                        stroke-width="1" />
                                    <!-- Ambient Occlusion Cast Shadow from Tier 2 onto Tier 3 -->
                                    <path d="M202 270 C240 286, 280 295, 320 295 C360 295, 400 286, 438 270
                                 C408 298, 366 312, 320 312 C274 312, 232 298, 202 270 Z"
                                        fill="rgba(4, 6, 12, 0.54)" />

                                    <!-- Tier 2 -->
                                    <path d="M320 132
                                 C278 180, 236 226, 196 268
                                 C236 284, 278 292, 320 292
                                 C362 292, 404 284, 444 268
                                 C404 226, 362 180, 320 132 Z" fill="url(#lx3dPine2)" stroke="rgba(245,197,99,0.34)"
                                        stroke-width="1" />
                                    <!-- Ambient Occlusion Cast Shadow from Tier 1 onto Tier 2 -->
                                    <path d="M236 190 C264 202, 292 210, 320 210 C348 210, 376 202, 404 190
                                 C382 214, 352 224, 320 224 C288 224, 258 214, 236 190 Z"
                                        fill="rgba(4, 6, 12, 0.50)" />

                                    <!-- Tier 1 (Crown Volumetric Bough) -->
                                    <path d="M320 66
                                 C290 108, 262 150, 232 190
                                 C260 202, 290 209, 320 209
                                 C350 209, 380 202, 408 190
                                 C378 150, 350 108, 320 66 Z" fill="url(#lx3dPine1)" stroke="rgba(253,224,164,0.4)"
                                        stroke-width="1" />

                                    <!-- Volumetric Starlight Cone Beam Casting Down From Summit Star -->
                                    <polygon points="320,46 184,264 456,264" fill="url(#lxStarBeamGrad)" />

                                    <!-- Depth Layer B: Front-Side Velvet Crimson & Glowing Gold Spiral Ribbons -->
                                    <g fill="none" stroke-linecap="round">
                                        <!-- Velvet Crimson Satin Ribbon Base -->
                                        <path d="M276 146 C312 166, 352 160, 382 178" stroke="url(#lxCrimsonRibbon)"
                                            stroke-width="4.4" opacity="0.72" />
                                        <path d="M222 236 C284 272, 368 264, 428 242" stroke="url(#lxCrimsonRibbon)"
                                            stroke-width="5.2" opacity="0.74" />
                                        <path d="M180 328 C264 376, 384 368, 466 330" stroke="url(#lxCrimsonRibbon)"
                                            stroke-width="5.4" opacity="0.74" />
                                        <path d="M144 422 C250 472, 396 464, 498 418" stroke="url(#lxCrimsonRibbon)"
                                            stroke-width="5.0" opacity="0.7" />
                                    </g>

                                    <g filter="url(#lx3dGlow)" fill="none" stroke-linecap="round">
                                        <!-- Golden Garland Trim + Animated Flowing Warm LED Light Pulses -->
                                        <path d="M276 142 C312 162, 352 156, 382 174" stroke="url(#lx3dRibbonFront)"
                                            stroke-width="2.4" opacity="0.78" />
                                        <path d="M222 232 C284 268, 368 260, 428 238" stroke="url(#lx3dRibbonFront)"
                                            stroke-width="2.8" opacity="0.8" />
                                        <path d="M180 324 C264 372, 384 364, 466 326" stroke="url(#lx3dRibbonFront)"
                                            stroke-width="3.0" opacity="0.8" />
                                        <path d="M144 418 C250 468, 396 460, 498 414" stroke="url(#lx3dRibbonFront)"
                                            stroke-width="2.8" opacity="0.78" />

                                        <path class="lx-led-stream" d="M276 142 C312 162, 352 156, 382 174"
                                            stroke="#FEF08A" stroke-width="2.8" opacity="0.96" />
                                        <path class="lx-led-stream-alt" d="M222 232 C284 268, 368 260, 428 238"
                                            stroke="#FCA5A5" stroke-width="2.6" opacity="0.9" />
                                        <path class="lx-led-stream" d="M180 324 C264 372, 384 364, 466 326"
                                            stroke="#FEF08A" stroke-width="3.0" opacity="0.96" />
                                        <path class="lx-led-stream-alt" d="M144 418 C250 468, 396 460, 498 414"
                                            stroke="#FCA5A5" stroke-width="2.8" opacity="0.88" />
                                    </g>

                                    <!-- Subtle Non-Interactive Background Decorative Mini Bows & Beads (Keeps Tree Festive Always) -->
                                    <g opacity="0.62">
                                        <!-- Mini Velvet Crimson Bows -->
                                        <g transform="translate(320, 108) scale(0.72)">
                                            <ellipse cx="-6" cy="0" rx="6" ry="3.4" transform="rotate(-18 -6 0)"
                                                fill="#DC2626" />
                                            <ellipse cx="6" cy="0" rx="6" ry="3.4" transform="rotate(18 6 0)"
                                                fill="#DC2626" />
                                            <circle cx="0" cy="0" r="2.6" fill="#FBBF24" />
                                        </g>
                                        <g transform="translate(244, 214) scale(0.75)">
                                            <ellipse cx="-6" cy="0" rx="6" ry="3.4" transform="rotate(-18 -6 0)"
                                                fill="#DC2626" />
                                            <ellipse cx="6" cy="0" rx="6" ry="3.4" transform="rotate(18 6 0)"
                                                fill="#DC2626" />
                                            <circle cx="0" cy="0" r="2.6" fill="#FBBF24" />
                                        </g>
                                        <g transform="translate(396, 214) scale(0.75)">
                                            <ellipse cx="-6" cy="0" rx="6" ry="3.4" transform="rotate(-18 -6 0)"
                                                fill="#DC2626" />
                                            <ellipse cx="6" cy="0" rx="6" ry="3.4" transform="rotate(18 6 0)"
                                                fill="#DC2626" />
                                            <circle cx="0" cy="0" r="2.6" fill="#FBBF24" />
                                        </g>
                                        <g transform="translate(178, 366) scale(0.78)">
                                            <ellipse cx="-6" cy="0" rx="6" ry="3.4" transform="rotate(-18 -6 0)"
                                                fill="#DC2626" />
                                            <ellipse cx="6" cy="0" rx="6" ry="3.4" transform="rotate(18 6 0)"
                                                fill="#DC2626" />
                                            <circle cx="0" cy="0" r="2.6" fill="#FBBF24" />
                                        </g>
                                        <g transform="translate(462, 366) scale(0.78)">
                                            <ellipse cx="-6" cy="0" rx="6" ry="3.4" transform="rotate(-18 -6 0)"
                                                fill="#DC2626" />
                                            <ellipse cx="6" cy="0" rx="6" ry="3.4" transform="rotate(18 6 0)"
                                                fill="#DC2626" />
                                            <circle cx="0" cy="0" r="2.6" fill="#FBBF24" />
                                        </g>

                                        <!-- Soft Muted Small Filler Beads (Smaller & Dimmer than Real Clickable Wishes) -->
                                        <circle cx="298" cy="148" r="4" fill="#991B1B" />
                                        <circle cx="344" cy="152" r="3.8" fill="#B45309" />
                                        <circle cx="268" cy="240" r="4.2" fill="#991B1B" />
                                        <circle cx="372" cy="242" r="4" fill="#B45309" />
                                        <circle cx="238" cy="316" r="4.4" fill="#991B1B" />
                                        <circle cx="402" cy="318" r="4.2" fill="#991B1B" />
                                        <circle cx="206" cy="436" r="4.4" fill="#B45309" />
                                        <circle cx="434" cy="436" r="4.4" fill="#991B1B" />
                                    </g>

                                    <!-- 26 Warm Festive Tri-Color Micro LEDs (Ruby Red, Warm Gold, Snow White) -->
                                    <g filter="url(#lx3dGlow)">
                                        <circle class="lx-twinkle" style="--dur:1.8s;--del:-0.2s" cx="302" cy="112"
                                            r="2.4" fill="#FBBF24" />
                                        <circle class="lx-twinkle" style="--dur:2.5s;--del:-1.1s" cx="342" cy="124"
                                            r="2.3" fill="#EF4444" />
                                        <circle class="lx-twinkle" style="--dur:2.1s;--del:-0.6s" cx="264" cy="174"
                                            r="2.4" fill="#FFFBEB" />
                                        <circle class="lx-twinkle" style="--dur:2.9s;--del:-1.8s" cx="378" cy="180"
                                            r="2.4" fill="#FBBF24" />
                                        <circle class="lx-twinkle" style="--dur:1.9s;--del:-0.4s" cx="324" cy="196"
                                            r="2.3" fill="#EF4444" />
                                        <circle class="lx-twinkle" style="--dur:2.4s;--del:-1.5s" cx="288" cy="226"
                                            r="2.5" fill="#FFFBEB" />
                                        <circle class="lx-twinkle" style="--dur:2.8s;--del:-2.1s" cx="230" cy="258"
                                            r="2.5" fill="#FBBF24" />
                                        <circle class="lx-twinkle" style="--dur:2.0s;--del:-0.9s" cx="362" cy="250"
                                            r="2.4" fill="#EF4444" />
                                        <circle class="lx-twinkle" style="--dur:2.5s;--del:-1.3s" cx="414" cy="264"
                                            r="2.5" fill="#FFFBEB" />
                                        <circle class="lx-twinkle" style="--dur:2.1s;--del:-0.3s" cx="270" cy="300"
                                            r="2.5" fill="#EF4444" />
                                        <circle class="lx-twinkle" style="--dur:3.1s;--del:-2.4s" cx="322" cy="312"
                                            r="2.6" fill="#FBBF24" />
                                        <circle class="lx-twinkle" style="--dur:2.3s;--del:-1.7s" cx="376" cy="308"
                                            r="2.4" fill="#FFFBEB" />
                                        <circle class="lx-twinkle" style="--dur:1.9s;--del:-1.2s" cx="194" cy="348"
                                            r="2.6" fill="#FBBF24" />
                                        <circle class="lx-twinkle" style="--dur:2.7s;--del:-0.5s" cx="250" cy="364"
                                            r="2.4" fill="#EF4444" />
                                        <circle class="lx-twinkle" style="--dur:2.5s;--del:-2.0s" cx="318" cy="370"
                                            r="2.7" fill="#FFFBEB" />
                                        <circle class="lx-twinkle" style="--dur:3.0s;--del:-0.8s" cx="394" cy="362"
                                            r="2.5" fill="#FBBF24" />
                                        <circle class="lx-twinkle" style="--dur:2.8s;--del:-1.9s" cx="448" cy="354"
                                            r="2.5" fill="#EF4444" />
                                        <circle class="lx-twinkle" style="--dur:2.4s;--del:-0.7s" cx="164" cy="422"
                                            r="2.5" fill="#EF4444" />
                                        <circle class="lx-twinkle" style="--dur:2.2s;--del:-1.4s" cx="228" cy="432"
                                            r="2.6" fill="#FBBF24" />
                                        <circle class="lx-twinkle" style="--dur:2.9s;--del:-0.1s" cx="290" cy="442"
                                            r="2.4" fill="#FFFBEB" />
                                        <circle class="lx-twinkle" style="--dur:2.6s;--del:-1.6s" cx="356" cy="442"
                                            r="2.5" fill="#EF4444" />
                                        <circle class="lx-twinkle" style="--dur:2.3s;--del:-0.9s" cx="412" cy="432"
                                            r="2.6" fill="#FBBF24" />
                                        <circle class="lx-twinkle" style="--dur:3.0s;--del:-2.2s" cx="476" cy="422"
                                            r="2.5" fill="#FFFBEB" />
                                        <circle class="lx-twinkle" style="--dur:2.1s;--del:-1.0s" cx="320" cy="264"
                                            r="2.4" fill="#EF4444" />
                                        <circle class="lx-twinkle" style="--dur:2.6s;--del:-0.4s" cx="268" cy="454"
                                            r="2.3" fill="#FBBF24" />
                                        <circle class="lx-twinkle" style="--dur:2.2s;--del:-1.8s" cx="374" cy="454"
                                            r="2.3" fill="#FFFBEB" />
                                    </g>
                                </g>

                                <!-- ==============================================================
                         TOPMOST INTERACTIVE WISH LAYERS (Always Rendered Last in SVG)
                         ============================================================== -->

                                <!-- Interactive Layer 1: Real Public Canopy Wishes (${wishes}, itemType != 'gift') -->
                                <g id="tree-ornaments-layer"></g>

                                <!-- Interactive Layer 2: Real Public 3D Isometric Gift Boxes (${wishes}, itemType == 'gift') -->
                                <g id="tree-gifts-layer"></g>

                                <!-- Interactive Layer 3 (Summit): 8-Pointed Radiant Star Wish (${starWish}) -->
                                <g id="tree-star-anchor" class="wish-anchor" transform="translate(320, 44)"
                                    role="button" tabindex="0" aria-label="Đọc lời chúc Ngôi sao trên đỉnh cây thông"
                                    data-wish-star="true" data-wish-type="bauble" data-wish-color="#F5C563"
                                    data-wish-author="<c:out value='${starWish.authorName}' />"
                                    data-wish-content="<c:out value='${starWish.wishContent}' />">
                                    <rect class="wish-anchor-hitbox" x="-42" y="-42" width="84" height="84"
                                        fill="transparent" />
                                    <g class="wish-visual wish-visual-star" filter="url(#lx3dStarAura)">
                                        <circle class="lx-star-halo" cx="0" cy="0" r="28"
                                            fill="rgba(251, 191, 36, 0.28)" />
                                        <g class="lx-star-orbit-outer">
                                            <circle cx="0" cy="0" r="34" fill="none" stroke="rgba(251, 191, 36, 0.52)"
                                                stroke-width="0.95" stroke-dasharray="6 8" />
                                            <circle cx="0" cy="-34" r="2" fill="#FEF08A" />
                                            <circle cx="34" cy="0" r="1.7" fill="#FCA5A5" />
                                            <circle cx="0" cy="34" r="2" fill="#FEF08A" />
                                            <circle cx="-34" cy="0" r="1.7" fill="#FCA5A5" />
                                        </g>
                                        <g class="lx-star-orbit-inner">
                                            <circle cx="0" cy="0" r="24" fill="none" stroke="rgba(239, 68, 68, 0.52)"
                                                stroke-width="0.9" stroke-dasharray="10 12" />
                                        </g>
                                        <polygon
                                            points="0,-23 5.2,-6.2 21,-21 8.4,-4.2 25,0 8.4,4.2 21,21 5.2,6.2 0,23 -5.2,6.2 -21,21 -8.4,4.2 -25,0 -8.4,-4.2 -21,-21 -5.2,-6.2"
                                            fill="#D97706" opacity="0.92" />
                                        <polygon points="0,-38 6.4,-6.4 38,0 6.4,6.4 0,38 -6.4,6.4 -38,0 -6.4,-6.4"
                                            fill="#FEF9C3" stroke="#FBBF24" stroke-width="0.85" />
                                        <circle cx="0" cy="0" r="5.8" fill="#FFFFFF" />
                                    </g>
                                </g>
                            </svg>
                        </section>

                        <!-- Floating Tactile 3D Primary Action Buttons on Open Winter Floor -->
                        <div class="lx-stage-bottom-bar">
                            <button type="button" class="lx-btn lx-btn-3d-gold lx-btn-resp" data-bs-toggle="modal"
                                data-bs-target="#publicWishModal">
                                <i class="bi bi-stars"></i>
                                <span>Treo lời chúc lên cây thông</span>
                            </button>

                            <button type="button" class="lx-btn lx-btn-3d-private lx-btn-resp" data-bs-toggle="modal"
                                data-bs-target="#privateWishModal">
                                <i class="bi bi-envelope-heart-fill"></i>
                                <span>Gửi lời chúc riêng tới Hưng</span>
                            </button>
                        </div>
                    </div>
                </div>
            </main>

            <!-- ======================================================================
     MODAL 1: HANG PUBLIC WISH ON TREE (#publicWishModal)
     ====================================================================== -->
            <div class="modal fade lx-modal" id="publicWishModal" tabindex="-1" aria-labelledby="publicWishModalLabel"
                aria-hidden="true">
                <div class="modal-dialog modal-dialog-centered modal-dialog-scrollable">
                    <div class="modal-content">
                        <form id="public-wish-form" class="js-wish-ajax-form"
                            action="${pageContext.request.contextPath}/wishes" method="post" novalidate>
                            <input type="hidden" name="isPrivate" value="false">
                            <input type="hidden" name="returnTo" value="/home">
                            <div class="modal-header">
                                <div>
                                    <span class="lx-kicker mb-1">Public Wish</span>
                                    <h2 class="lx-heading-md" id="publicWishModalLabel">Treo <em>Lời Chúc</em> Lên Cây
                                        Thông</h2>
                                </div>
                                <button type="button" class="lx-close-btn" data-bs-dismiss="modal" aria-label="Đóng">
                                    <i class="bi bi-x-lg"></i>
                                </button>
                            </div>
                            <div class="modal-body">
                                <div class="lx-alert lx-alert-error py-2 mb-3 d-none" data-wish-error="general"></div>

                                <div class="mb-3">
                                    <label for="pubAuthorName" class="lx-label">Tên của bạn <span
                                            class="lx-required">*</span></label>
                                    <input type="text" class="lx-input" id="pubAuthorName" name="authorName"
                                        maxlength="60" required placeholder="VD: Thảo Vy">
                                    <div class="lx-field-error d-none" data-wish-error="authorName"></div>
                                </div>

                                <div class="mb-3">
                                    <div class="d-flex justify-content-between align-items-center mb-1">
                                        <label for="pubWishContent" class="lx-label mb-0">Lời chúc công khai <span
                                                class="lx-required">*</span></label>
                                        <span class="lx-char-counter"><span id="pub-char-count">0</span>/250</span>
                                    </div>
                                    <textarea class="lx-textarea" id="pubWishContent" name="wishContent" rows="3"
                                        maxlength="250" data-char-target="#pub-char-count" required
                                        placeholder="Gửi điều ước ấm áp của bạn lên cây thông... (3–250 ký tự)"></textarea>
                                    <div class="lx-field-error d-none" data-wish-error="wishContent"></div>
                                </div>

                                <div class="mb-3">
                                    <label class="lx-label">Chọn vật phẩm muốn treo</label>
                                    <div class="lx-item-grid">
                                        <div>
                                            <input type="radio" class="lx-radio-hidden" name="itemType" id="itemBauble"
                                                value="bauble" checked>
                                            <label class="lx-item-option" for="itemBauble">
                                                <span class="lx-item-icon"><i class="bi bi-circle-fill"
                                                        style="color: #F5C563;"></i></span>
                                                <span>Quả châu</span>
                                            </label>
                                        </div>
                                        <div>
                                            <input type="radio" class="lx-radio-hidden" name="itemType" id="itemGift"
                                                value="gift">
                                            <label class="lx-item-option" for="itemGift">
                                                <span class="lx-item-icon"><i class="bi bi-gift-fill"
                                                        style="color: #E74C3C;"></i></span>
                                                <span>Hộp quà 3D</span>
                                            </label>
                                        </div>
                                        <div>
                                            <input type="radio" class="lx-radio-hidden" name="itemType" id="itemBell"
                                                value="bell">
                                            <label class="lx-item-option" for="itemBell">
                                                <span class="lx-item-icon"><i class="bi bi-bell-fill"
                                                        style="color: #E8C87E;"></i></span>
                                                <span>Chuông vàng</span>
                                            </label>
                                        </div>
                                        <div>
                                            <input type="radio" class="lx-radio-hidden" name="itemType" id="itemCandy"
                                                value="candy">
                                            <label class="lx-item-option" for="itemCandy">
                                                <span class="lx-item-icon"><i class="bi bi-magic"
                                                        style="color: #FF8A94;"></i></span>
                                                <span>Kẹo gậy</span>
                                            </label>
                                        </div>
                                        <div>
                                            <input type="radio" class="lx-radio-hidden" name="itemType"
                                                id="itemStocking" value="stocking">
                                            <label class="lx-item-option" for="itemStocking">
                                                <span class="lx-item-icon"><i class="bi bi-bag-heart-fill"
                                                        style="color: #D9534F;"></i></span>
                                                <span>Tất Noel</span>
                                            </label>
                                        </div>
                                    </div>
                                </div>

                                <div>
                                    <label class="lx-label">Màu sắc vật phẩm</label>
                                    <div class="lx-swatch-row">
                                        <input type="radio" class="lx-radio-hidden" name="ornamentColor"
                                            id="pubColorGold" value="#F5C563" checked>
                                        <label class="lx-swatch" for="pubColorGold" style="background-color: #F5C563;"
                                            title="Vàng Champagne"></label>

                                        <input type="radio" class="lx-radio-hidden" name="ornamentColor"
                                            id="pubColorRed" value="#E74C3C">
                                        <label class="lx-swatch" for="pubColorRed" style="background-color: #E74C3C;"
                                            title="Đỏ Ruby"></label>

                                        <input type="radio" class="lx-radio-hidden" name="ornamentColor"
                                            id="pubColorBlue" value="#5DADE2">
                                        <label class="lx-swatch" for="pubColorBlue" style="background-color: #5DADE2;"
                                            title="Xanh Sapphire"></label>

                                        <input type="radio" class="lx-radio-hidden" name="ornamentColor"
                                            id="pubColorGreen" value="#58D68D">
                                        <label class="lx-swatch" for="pubColorGreen" style="background-color: #58D68D;"
                                            title="Xanh Ngọc Lục Bảo"></label>

                                        <input type="radio" class="lx-radio-hidden" name="ornamentColor"
                                            id="pubColorPurple" value="#AF7AC5">
                                        <label class="lx-swatch" for="pubColorPurple" style="background-color: #AF7AC5;"
                                            title="Tím Amethyst"></label>
                                    </div>
                                    <div class="lx-field-error d-none" data-wish-error="ornamentColor"></div>
                                </div>
                            </div>
                            <div class="modal-footer">
                                <button type="button" class="lx-btn lx-btn-ghost lx-btn-sm"
                                    data-bs-dismiss="modal">Đóng</button>
                                <button type="submit" class="lx-btn lx-btn-gold lx-btn-sm">
                                    <i class="bi bi-stars"></i>
                                    <span>Treo lên cây thông</span>
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>

            <!-- ======================================================================
     MODAL 2: SEND PRIVATE WISH TO HƯNG (#privateWishModal)
     ====================================================================== -->
            <div class="modal fade lx-modal" id="privateWishModal" tabindex="-1" aria-labelledby="privateWishModalLabel"
                aria-hidden="true">
                <div class="modal-dialog modal-dialog-centered">
                    <div class="modal-content">
                        <form id="private-wish-form" class="js-wish-ajax-form"
                            action="${pageContext.request.contextPath}/wishes" method="post" novalidate>
                            <input type="hidden" name="isPrivate" value="true">
                            <input type="hidden" name="itemType" value="gift">
                            <input type="hidden" name="ornamentColor" value="#E74C3C">
                            <input type="hidden" name="returnTo" value="/home">
                            <div class="modal-header">
                                <div>
                                    <span class="lx-kicker mb-1">Private Letter</span>
                                    <h2 class="lx-heading-md" id="privateWishModalLabel">Gửi lời chúc <em>riêng tới
                                            Hưng</em></h2>
                                </div>
                                <button type="button" class="lx-close-btn" data-bs-dismiss="modal" aria-label="Đóng">
                                    <i class="bi bi-x-lg"></i>
                                </button>
                            </div>
                            <div class="modal-body">
                                <div class="lx-privacy-note">
                                    <i class="bi bi-lock-fill"></i>
                                    <span>Lời chúc này sẽ được gửi trực tiếp vào hộp thư riêng. Mọi người trên cây thông
                                        sẽ không thấy, chỉ riêng Hưng mới đọc được.</span>
                                </div>

                                <div class="lx-alert lx-alert-error py-2 mb-3 d-none" data-wish-error="general"></div>

                                <div class="mb-3">
                                    <label for="privAuthorName" class="lx-label">Tên hoặc biệt danh của bạn <span
                                            class="lx-required">*</span></label>
                                    <input type="text" class="lx-input" id="privAuthorName" name="authorName"
                                        maxlength="60" required placeholder="VD: Một người bạn bí mật">
                                    <div class="lx-field-error d-none" data-wish-error="authorName"></div>
                                </div>

                                <div>
                                    <div class="d-flex justify-content-between align-items-center mb-1">
                                        <label for="privWishContent" class="lx-label mb-0">Lời chúc gửi riêng Hưng <span
                                                class="lx-required">*</span></label>
                                        <span class="lx-char-counter"><span id="priv-char-count">0</span>/250</span>
                                    </div>
                                    <textarea class="lx-textarea" id="privWishContent" name="wishContent" rows="4"
                                        maxlength="250" data-char-target="#priv-char-count" required
                                        placeholder="Viết những điều bạn muốn nhắn gửi riêng tới Hưng trong mùa Giáng Sinh này..."></textarea>
                                    <div class="lx-field-error d-none" data-wish-error="wishContent"></div>
                                </div>
                            </div>
                            <div class="modal-footer">
                                <button type="button" class="lx-btn lx-btn-ghost lx-btn-sm"
                                    data-bs-dismiss="modal">Đóng</button>
                                <button type="submit" class="lx-btn lx-btn-velvet lx-btn-sm">
                                    <i class="bi bi-envelope-heart-fill"></i>
                                    <span>Gửi bí mật tới Hưng</span>
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>

            <!-- ======================================================================
     MODAL 3: VIEW SINGLE WISH / STAR WISH (#viewWishModal)
     ====================================================================== -->
            <div class="modal fade lx-modal" id="viewWishModal" tabindex="-1" aria-labelledby="viewWishModalLabel"
                aria-hidden="true">
                <div class="modal-dialog modal-dialog-centered">
                    <div class="modal-content text-center">
                        <div class="modal-body px-4 py-4">
                            <div id="view-wish-crown" class="lx-star-crown-badge d-none">
                                <i class="bi bi-star-fill"></i>
                                <span>Ngôi Sao Giáng Sinh — Lời Chúc Hay Nhất</span>
                            </div>
                            <div id="view-wish-dot" class="lx-wish-modal-orb"></div>
                            <div class="mb-2">
                                <span id="view-wish-kicker" class="lx-kicker">Điều ước từ</span>
                            </div>
                            <h3 class="lx-heading-md mb-2" id="viewWishModalLabel">
                                <span id="view-wish-author"></span>
                            </h3>
                            <div class="mb-3">
                                <span id="view-wish-item-tag" class="lx-item-badge"></span>
                            </div>
                            <p id="view-wish-content" class="mb-4"
                                style="white-space: pre-line; color: var(--text-primary); font-weight: 300; font-size: 1rem; line-height: 1.8;">
                            </p>
                            <button type="button" class="lx-btn lx-btn-ghost lx-btn-sm" data-bs-dismiss="modal">Đóng
                                lại</button>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Luxury Toast Notification -->
            <div class="lx-toast-wrap">
                <div id="wish-toast" class="toast lx-toast align-items-center" role="status" aria-live="polite"
                    aria-atomic="true">
                    <div class="d-flex align-items-center px-3 py-2">
                        <div class="toast-body d-flex align-items-center gap-2 p-1">
                            <i class="bi bi-stars" style="color: var(--gold-300);"></i>
                            <span id="wish-toast-message">Đã treo lời chúc lên cây thông!</span>
                        </div>
                        <button type="button" class="lx-close-btn ms-2"
                            style="width: 26px; height: 26px; font-size: 0.72rem;" data-bs-dismiss="toast"
                            aria-label="Đóng">
                            <i class="bi bi-x"></i>
                        </button>
                    </div>
                </div>
            </div>

            <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
            <script src="${pageContext.request.contextPath}/assets/js/christmas.js?v=5"></script>
            <script src="${pageContext.request.contextPath}/assets/js/midnight-show.js?v=4" defer></script>
        </body>

        </html>