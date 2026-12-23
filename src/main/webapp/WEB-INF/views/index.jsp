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
    <meta property="og:description" content="Khám phá sân khấu Giáng Sinh 3D toàn màn hình: treo vật phẩm điều ước lên cây thông, mở hộp quà 3D hoặc gửi lời chúc bí mật tới Hưng.">
    <meta property="og:type" content="website">

    <!-- Google Fonts (Playfair Display + Be Vietnam Pro + Orbitron + JetBrains Mono) -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Be+Vietnam+Pro:wght@300;400;500;600&family=JetBrains+Mono:wght@400;500&family=Orbitron:wght@600;700&family=Playfair+Display:ital,wght@0,600;0,700;1,500;1,600&display=swap" rel="stylesheet">

    <!-- Bootstrap 5.3 & Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">

    <!-- Digital Winter 3D Design System -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/christmas.css">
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
    <svg class="lx-horizon-svg" viewBox="0 0 1440 400" preserveAspectRatio="none" xmlns="http://www.w3.org/2000/svg">
        <defs>
            <linearGradient id="lxMtnFar" x1="0" y1="0" x2="0" y2="1">
                <stop offset="0%" stop-color="rgba(56, 189, 248, 0.16)"/>
                <stop offset="45%" stop-color="rgba(12, 28, 54, 0.72)"/>
                <stop offset="100%" stop-color="rgba(4, 10, 22, 0.96)"/>
            </linearGradient>
            <linearGradient id="lxMtnNear" x1="0" y1="0" x2="0" y2="1">
                <stop offset="0%" stop-color="rgba(22, 54, 82, 0.62)"/>
                <stop offset="100%" stop-color="rgba(3, 9, 20, 0.98)"/>
            </linearGradient>
        </defs>
        <!-- Distant Alpine Ridges -->
        <path d="M0 320 L130 210 L260 278 L410 158 L565 256 L725 186 L890 250 L1065 144 L1235 244 L1365 188 L1440 232 L1440 400 L0 400 Z"
              fill="url(#lxMtnFar)"/>
        <!-- Mid-Distance Forested Hills & Pine Spire Silhouettes -->
        <path d="M0 340 Q180 282 360 318 T740 312 T1120 302 T1440 328 L1440 400 L0 400 Z"
              fill="url(#lxMtnNear)"/>
        <!-- Subtle Distant Pine Tips (Left & Right Framing) -->
        <g fill="#051120" opacity="0.88">
            <polygon points="48,332 62,280 76,332"/>
            <polygon points="84,334 102,264 120,334"/>
            <polygon points="130,336 144,292 158,336"/>
            <polygon points="195,332 211,274 227,332"/>
            <polygon points="1215,332 1232,272 1249,332"/>
            <polygon points="1264,334 1280,286 1296,334"/>
            <polygon points="1312,332 1332,258 1352,332"/>
            <polygon points="1368,336 1384,282 1400,336"/>
        </g>
    </svg>
</div>

<!-- Depth Layer 2: Full-Width Curved 3D Snow Landscape -->
<div id="parallax-ground" class="lx-snow-ground" aria-hidden="true"></div>

<!-- Fullscreen 3-Depth Z-Axis Snowfall + Interactive Light Rings Canvas -->
<canvas id="snow-canvas" aria-hidden="true"></canvas>

<!-- Background Audio (Primary jingle.mp3 + Web Audio API Music Box Fallback in christmas.js) -->
<audio id="bg-music" loop preload="none">
    <source src="${pageContext.request.contextPath}/assets/audio/jingle.mp3" type="audio/mpeg">
</audio>

<!-- Panoramic Floating Glass Navbar (Logo + 4-Bar LED Equalizer + Admin) -->
<header class="lx-nav-panoramic">
    <nav class="lx-navbar" aria-label="Điều hướng chính">
        <a href="${pageContext.request.contextPath}/home" class="lx-brand">
            Noël <em>’26</em>
        </a>
        <div class="lx-nav-actions">
            <button type="button" id="music-toggle-btn" class="lx-music-btn" aria-pressed="false" aria-label="Bật hoặc tắt nhạc nền">
                <span class="lx-vinyl-disc" aria-hidden="true"></span>
                <span class="lx-soundwave" aria-hidden="true">
                    <span></span><span></span><span></span><span></span>
                </span>
                <span class="lx-music-label d-none d-sm-inline">Nhạc</span>
            </button>
            <a href="${pageContext.request.contextPath}/admin"
               class="lx-admin-link"
               title="Quản trị cây thông"
               aria-label="Trang quản trị">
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
            <div>Đã gửi lời chúc riêng tới Hưng thành công! Lời nhắn của bạn đã được cất giữ an toàn trong hộp thư bí mật.</div>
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
        <span class="js-wish-item"
              data-author="<c:out value='${wish.authorName}' />"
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
            <!-- Floating HUD Info Cluster (Top-Left on Desktop >= 1024px, Top-Center on Mobile) -->
            <section class="lx-hud-overlay-info">
                <span class="lx-kicker">Digital Winter 3D &bull; Noël ’26</span>
                <h1 class="lx-hud-title">
                    Cây Thông <em>Điều Ước</em>
                </h1>
                <p class="lx-hud-hint">
                    Chạm vào ngôi sao trên đỉnh, các vật phẩm lấp lánh trên tán cây hoặc hộp quà 3D dưới nền tuyết để đọc từng lời chúc.
                </p>

                <!-- Tactile 3D Digital HUD LED Countdown -->
                <div id="countdown-grid" class="lx-countdown-hud" aria-label="Đếm ngược tới Giáng Sinh 2026">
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

                <svg class="lx-tree-svg lx-tree-panoramic-svg"
                     data-tree-mode="panoramic"
                     viewBox="0 0 640 580"
                     xmlns="http://www.w3.org/2000/svg"
                     role="img"
                     aria-label="Cây thông Noel 3D cùng 8 hộp quà điều ước">
                    <defs>
                        <!-- Volumetric Ambient Tree Halo -->
                        <radialGradient id="lx3dAura" cx="50%" cy="46%" r="50%">
                            <stop offset="0%" stop-color="rgba(56, 189, 248, 0.2)"/>
                            <stop offset="48%" stop-color="rgba(245, 197, 99, 0.14)"/>
                            <stop offset="100%" stop-color="rgba(3, 8, 18, 0)"/>
                        </radialGradient>

                        <!-- Volumetric Starlight Cone Beam -->
                        <linearGradient id="lxStarBeamGrad" x1="0.5" y1="0" x2="0.5" y2="1">
                            <stop offset="0%" stop-color="rgba(255, 244, 200, 0.34)"/>
                            <stop offset="45%" stop-color="rgba(186, 230, 253, 0.12)"/>
                            <stop offset="100%" stop-color="rgba(56, 189, 248, 0)"/>
                        </linearGradient>

                        <!-- Deep Ground Contact Shadow Under Tree Trunk -->
                        <radialGradient id="lxTreeGroundShadow" cx="50%" cy="50%" r="50%">
                            <stop offset="0%" stop-color="rgba(1, 5, 14, 0.85)"/>
                            <stop offset="55%" stop-color="rgba(2, 8, 20, 0.48)"/>
                            <stop offset="100%" stop-color="rgba(2, 8, 20, 0)"/>
                        </radialGradient>

                        <!-- Directional 3D Volumetric Pine Gradients (Moonlit Left -> Deep Shadow Right) -->
                        <linearGradient id="lx3dPine4" x1="0.06" y1="0.18" x2="0.96" y2="0.82">
                            <stop offset="0%" stop-color="#2D7E69"/>
                            <stop offset="32%" stop-color="#174D40"/>
                            <stop offset="72%" stop-color="#0A2825"/>
                            <stop offset="100%" stop-color="#041114"/>
                        </linearGradient>
                        <linearGradient id="lx3dPine3" x1="0.06" y1="0.18" x2="0.96" y2="0.82">
                            <stop offset="0%" stop-color="#359077"/>
                            <stop offset="34%" stop-color="#1B5949"/>
                            <stop offset="72%" stop-color="#0C2E29"/>
                            <stop offset="100%" stop-color="#051417"/>
                        </linearGradient>
                        <linearGradient id="lx3dPine2" x1="0.06" y1="0.18" x2="0.96" y2="0.82">
                            <stop offset="0%" stop-color="#3DA084"/>
                            <stop offset="34%" stop-color="#206653"/>
                            <stop offset="72%" stop-color="#0E342D"/>
                            <stop offset="100%" stop-color="#06181A"/>
                        </linearGradient>
                        <linearGradient id="lx3dPine1" x1="0.08" y1="0.16" x2="0.96" y2="0.84">
                            <stop offset="0%" stop-color="#48B293"/>
                            <stop offset="36%" stop-color="#25735D"/>
                            <stop offset="74%" stop-color="#103B32"/>
                            <stop offset="100%" stop-color="#071B1D"/>
                        </linearGradient>

                        <!-- Sculpted 3D Metallic Pedestal & Trunk -->
                        <linearGradient id="lx3dTrunk" x1="0" y1="0" x2="1" y2="0">
                            <stop offset="0%" stop-color="#5B3922"/>
                            <stop offset="45%" stop-color="#3A2214"/>
                            <stop offset="100%" stop-color="#180D07"/>
                        </linearGradient>
                        <linearGradient id="lx3dPedestal" x1="0" y1="0" x2="1" y2="0">
                            <stop offset="0%" stop-color="#7D5A27"/>
                            <stop offset="30%" stop-color="#F5DFAA"/>
                            <stop offset="62%" stop-color="#C89B49"/>
                            <stop offset="100%" stop-color="#4E3514"/>
                        </linearGradient>

                        <linearGradient id="lx3dRibbonFront" x1="0" y1="0" x2="1" y2="0.4">
                            <stop offset="0%" stop-color="#FFF5D4"/>
                            <stop offset="48%" stop-color="#E8C87E"/>
                            <stop offset="100%" stop-color="#9A6E29"/>
                        </linearGradient>

                        <filter id="lx3dGlow" x="-30%" y="-30%" width="160%" height="160%">
                            <feGaussianBlur stdDeviation="3.6" result="blur"/>
                            <feMerge>
                                <feMergeNode in="blur"/>
                                <feMergeNode in="SourceGraphic"/>
                            </feMerge>
                        </filter>

                        <filter id="lx3dStarAura" x="-70%" y="-70%" width="240%" height="240%">
                            <feGaussianBlur stdDeviation="8" result="blur"/>
                            <feMerge>
                                <feMergeNode in="blur"/>
                                <feMergeNode in="SourceGraphic"/>
                            </feMerge>
                        </filter>
                    </defs>

                    <!-- Dynamic SVG Gradients for 3D Glass Baubles & Bells -->
                    <defs id="ornament-defs"></defs>

                    <!-- All Non-Interactive Volumetric Tree & Lighting Layers (pointer-events: none) -->
                    <g class="lx-tree-decor" pointer-events="none">
                        <!-- Ambient Atmosphere & Ground Contact Shadow -->
                        <ellipse cx="320" cy="272" rx="235" ry="230" fill="url(#lx3dAura)"/>
                        <ellipse cx="320" cy="496" rx="224" ry="34" fill="url(#lxTreeGroundShadow)"/>

                        <!-- Depth Layer A: Back-Side Spiral LED Ribbon Curves (Dimmer, Wrapping Behind 3D Cone) -->
                        <g fill="none" stroke-linecap="round" opacity="0.3">
                            <path d="M270 154 C308 140, 344 138, 376 154" stroke="#38BDF8" stroke-width="2" stroke-dasharray="4 6"/>
                            <path d="M218 242 C276 220, 366 220, 424 242" stroke="#D8AD5C" stroke-width="2.2" stroke-dasharray="5 6"/>
                            <path d="M174 334 C252 304, 388 304, 466 334" stroke="#38BDF8" stroke-width="2.2" stroke-dasharray="5 7"/>
                            <path d="M138 422 C238 392, 404 392, 502 422" stroke="#D8AD5C" stroke-width="2.4" stroke-dasharray="6 7"/>
                        </g>

                        <!-- Trunk & Brushed Brass Stand -->
                        <path d="M302 430 L338 430 L343 490 L297 490 Z" fill="url(#lx3dTrunk)"/>
                        <path d="M266 494 C292 483, 348 483, 374 494 C356 504, 284 504, 266 494 Z" fill="url(#lx3dPedestal)"/>

                        <!-- Tier 4 (Base Volumetric Pine Bough) -->
                        <path d="M320 270
                                 C258 330, 184 392, 124 440
                                 C176 462, 246 474, 320 474
                                 C394 474, 464 462, 516 440
                                 C456 392, 382 330, 320 270 Z"
                              fill="url(#lx3dPine4)" stroke="rgba(125,211,252,0.22)" stroke-width="1"/>
                        <!-- Ambient Occlusion Cast Shadow from Tier 3 onto Tier 4 -->
                        <path d="M168 358 C218 378, 268 388, 320 388 C372 388, 422 378, 472 358
                                 C432 392, 378 408, 320 408 C262 408, 208 392, 168 358 Z"
                              fill="rgba(2, 7, 16, 0.56)"/>

                        <!-- Tier 3 -->
                        <path d="M320 198
                                 C266 254, 210 310, 160 356
                                 C208 374, 264 385, 320 385
                                 C376 385, 432 374, 480 356
                                 C430 310, 374 254, 320 198 Z"
                              fill="url(#lx3dPine3)" stroke="rgba(125,211,252,0.25)" stroke-width="1"/>
                        <!-- Ambient Occlusion Cast Shadow from Tier 2 onto Tier 3 -->
                        <path d="M202 270 C240 286, 280 295, 320 295 C360 295, 400 286, 438 270
                                 C408 298, 366 312, 320 312 C274 312, 232 298, 202 270 Z"
                              fill="rgba(2, 7, 16, 0.54)"/>

                        <!-- Tier 2 -->
                        <path d="M320 132
                                 C278 180, 236 226, 196 268
                                 C236 284, 278 292, 320 292
                                 C362 292, 404 284, 444 268
                                 C404 226, 362 180, 320 132 Z"
                              fill="url(#lx3dPine2)" stroke="rgba(125,211,252,0.28)" stroke-width="1"/>
                        <!-- Ambient Occlusion Cast Shadow from Tier 1 onto Tier 2 -->
                        <path d="M236 190 C264 202, 292 210, 320 210 C348 210, 376 202, 404 190
                                 C382 214, 352 224, 320 224 C288 224, 258 214, 236 190 Z"
                              fill="rgba(2, 7, 16, 0.50)"/>

                        <!-- Tier 1 (Crown Volumetric Bough) -->
                        <path d="M320 66
                                 C290 108, 262 150, 232 190
                                 C260 202, 290 209, 320 209
                                 C350 209, 380 202, 408 190
                                 C378 150, 350 108, 320 66 Z"
                              fill="url(#lx3dPine1)" stroke="rgba(186,230,253,0.34)" stroke-width="1"/>

                        <!-- Volumetric Starlight Cone Beam Casting Down From Summit Star -->
                        <polygon points="320,46 184,264 456,264" fill="url(#lxStarBeamGrad)"/>

                        <!-- Depth Layer B: Front-Side Glowing Fiber-Optic LED Ribbons (Bright + Flowing Pulses) -->
                        <g filter="url(#lx3dGlow)" fill="none" stroke-linecap="round">
                            <path d="M276 142 C312 162, 352 156, 382 174" stroke="url(#lx3dRibbonFront)" stroke-width="2.6" opacity="0.68"/>
                            <path d="M222 232 C284 268, 368 260, 428 238" stroke="url(#lx3dRibbonFront)" stroke-width="3.0" opacity="0.72"/>
                            <path d="M180 324 C264 372, 384 364, 466 326" stroke="url(#lx3dRibbonFront)" stroke-width="3.2" opacity="0.72"/>
                            <path d="M144 418 C250 468, 396 460, 498 414" stroke="url(#lx3dRibbonFront)" stroke-width="3.0" opacity="0.68"/>

                            <!-- Animated Flowing Fiber-Optic LED Light Pulses -->
                            <path class="lx-led-stream" d="M276 142 C312 162, 352 156, 382 174" stroke="#FFF6D6" stroke-width="3" opacity="0.96"/>
                            <path class="lx-led-stream-alt" d="M222 232 C284 268, 368 260, 428 238" stroke="#7DD3FC" stroke-width="2.8" opacity="0.9"/>
                            <path class="lx-led-stream" d="M180 324 C264 372, 384 364, 466 326" stroke="#FFF6D6" stroke-width="3.2" opacity="0.96"/>
                            <path class="lx-led-stream-alt" d="M144 418 C250 468, 396 460, 498 414" stroke="#7DD3FC" stroke-width="2.8" opacity="0.88"/>
                        </g>

                        <!-- 24 Micro Tri-Color LED Diodes (Warm Gold, Ice Cyan, Diamond White) -->
                        <g filter="url(#lx3dGlow)">
                            <circle class="lx-twinkle" style="--dur:1.9s;--del:-0.2s" cx="302" cy="112" r="2.3" fill="#F5C563"/>
                            <circle class="lx-twinkle" style="--dur:2.6s;--del:-1.1s" cx="342" cy="124" r="2.2" fill="#38BDF8"/>
                            <circle class="lx-twinkle" style="--dur:2.2s;--del:-0.6s" cx="264" cy="174" r="2.3" fill="#F8FAFC"/>
                            <circle class="lx-twinkle" style="--dur:3.0s;--del:-1.8s" cx="378" cy="180" r="2.3" fill="#F5C563"/>
                            <circle class="lx-twinkle" style="--dur:1.8s;--del:-0.4s" cx="324" cy="196" r="2.2" fill="#38BDF8"/>
                            <circle class="lx-twinkle" style="--dur:2.4s;--del:-1.5s" cx="288" cy="226" r="2.4" fill="#F8FAFC"/>
                            <circle class="lx-twinkle" style="--dur:2.9s;--del:-2.1s" cx="230" cy="258" r="2.4" fill="#F5C563"/>
                            <circle class="lx-twinkle" style="--dur:2.1s;--del:-0.9s" cx="362" cy="250" r="2.3" fill="#38BDF8"/>
                            <circle class="lx-twinkle" style="--dur:2.5s;--del:-1.3s" cx="414" cy="264" r="2.4" fill="#F8FAFC"/>
                            <circle class="lx-twinkle" style="--dur:2.0s;--del:-0.3s" cx="270" cy="300" r="2.4" fill="#38BDF8"/>
                            <circle class="lx-twinkle" style="--dur:3.2s;--del:-2.4s" cx="322" cy="312" r="2.5" fill="#F5C563"/>
                            <circle class="lx-twinkle" style="--dur:2.3s;--del:-1.7s" cx="376" cy="308" r="2.3" fill="#F8FAFC"/>
                            <circle class="lx-twinkle" style="--dur:1.9s;--del:-1.2s" cx="194" cy="348" r="2.5" fill="#F5C563"/>
                            <circle class="lx-twinkle" style="--dur:2.7s;--del:-0.5s" cx="250" cy="364" r="2.3" fill="#38BDF8"/>
                            <circle class="lx-twinkle" style="--dur:2.5s;--del:-2.0s" cx="318" cy="370" r="2.6" fill="#F8FAFC"/>
                            <circle class="lx-twinkle" style="--dur:3.1s;--del:-0.8s" cx="394" cy="362" r="2.4" fill="#F5C563"/>
                            <circle class="lx-twinkle" style="--dur:2.8s;--del:-1.9s" cx="448" cy="354" r="2.4" fill="#38BDF8"/>
                            <circle class="lx-twinkle" style="--dur:2.4s;--del:-0.7s" cx="164" cy="422" r="2.4" fill="#38BDF8"/>
                            <circle class="lx-twinkle" style="--dur:2.2s;--del:-1.4s" cx="228" cy="432" r="2.5" fill="#F5C563"/>
                            <circle class="lx-twinkle" style="--dur:2.9s;--del:-0.1s" cx="290" cy="442" r="2.3" fill="#F8FAFC"/>
                            <circle class="lx-twinkle" style="--dur:2.6s;--del:-1.6s" cx="356" cy="442" r="2.4" fill="#38BDF8"/>
                            <circle class="lx-twinkle" style="--dur:2.3s;--del:-0.9s" cx="412" cy="432" r="2.5" fill="#F5C563"/>
                            <circle class="lx-twinkle" style="--dur:3.0s;--del:-2.2s" cx="476" cy="422" r="2.4" fill="#F8FAFC"/>
                            <circle class="lx-twinkle" style="--dur:2.1s;--del:-1.0s" cx="320" cy="264" r="2.2" fill="#7DD3FC"/>
                        </g>
                    </g>

                    <!-- 2-Layer Interactive 8-Pointed Summit Star (Fixed .wish-anchor + Hitbox + Dual-Ring .wish-visual) -->
                    <g id="tree-star-anchor"
                       class="wish-anchor"
                       transform="translate(320, 44)"
                       role="button"
                       tabindex="0"
                       aria-label="Đọc lời chúc Ngôi sao trên đỉnh cây thông"
                       data-wish-star="true"
                       data-wish-type="bauble"
                       data-wish-color="#F5C563"
                       data-wish-author="<c:out value='${starWish.authorName}' />"
                       data-wish-content="<c:out value='${starWish.wishContent}' />">
                        <rect class="wish-anchor-hitbox" x="-42" y="-42" width="84" height="84" fill="transparent"/>
                        <g class="wish-visual wish-visual-star" filter="url(#lx3dStarAura)">
                            <circle class="lx-star-halo" cx="0" cy="0" r="28" fill="rgba(245, 223, 170, 0.26)"/>
                            <g class="lx-star-orbit-outer">
                                <circle cx="0" cy="0" r="34" fill="none" stroke="rgba(245, 197, 99, 0.45)" stroke-width="0.95" stroke-dasharray="6 8"/>
                                <circle cx="0" cy="-34" r="1.9" fill="#F5DFAA"/>
                                <circle cx="34" cy="0" r="1.6" fill="#7DD3FC"/>
                                <circle cx="0" cy="34" r="1.9" fill="#F5DFAA"/>
                                <circle cx="-34" cy="0" r="1.6" fill="#7DD3FC"/>
                            </g>
                            <g class="lx-star-orbit-inner">
                                <circle cx="0" cy="0" r="24" fill="none" stroke="rgba(56, 189, 248, 0.5)" stroke-width="0.9" stroke-dasharray="10 12"/>
                            </g>
                            <polygon points="0,-23 5.2,-6.2 21,-21 8.4,-4.2 25,0 8.4,4.2 21,21 5.2,6.2 0,23 -5.2,6.2 -21,21 -8.4,4.2 -25,0 -8.4,-4.2 -21,-21 -5.2,-6.2"
                                     fill="#D8AD5C" opacity="0.92"/>
                            <polygon points="0,-38 6.4,-6.4 38,0 6.4,6.4 0,38 -6.4,6.4 -38,0 -6.4,-6.4"
                                     fill="#FFF6D6" stroke="#F5DFAA" stroke-width="0.85"/>
                            <circle cx="0" cy="0" r="5.8" fill="#FFFFFF"/>
                        </g>
                    </g>

                    <!-- Interactive Layer 1: 15 3D Canopy Ornaments with Cast Shadows -->
                    <g id="tree-ornaments-layer"></g>

                    <!-- Interactive Layer 2 (Topmost): 8 Isometric 3-Face 3D Gift Boxes in Wide Arc -->
                    <g id="tree-gifts-layer"></g>
                </svg>
            </section>

            <!-- Floating Tactile 3D Primary Action Buttons on Open Winter Floor -->
            <div class="lx-stage-bottom-bar">
                <button type="button"
                        class="lx-btn lx-btn-3d-gold lx-btn-resp"
                        data-bs-toggle="modal"
                        data-bs-target="#publicWishModal">
                    <i class="bi bi-stars"></i>
                    <span>Treo lời chúc lên cây thông</span>
                </button>

                <button type="button"
                        class="lx-btn lx-btn-3d-private lx-btn-resp"
                        data-bs-toggle="modal"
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
<div class="modal fade lx-modal" id="publicWishModal" tabindex="-1" aria-labelledby="publicWishModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered modal-dialog-scrollable">
        <div class="modal-content">
            <form id="public-wish-form" class="js-wish-ajax-form" action="${pageContext.request.contextPath}/wishes" method="post" novalidate>
                <input type="hidden" name="isPrivate" value="false">
                <input type="hidden" name="returnTo" value="/home">
                <div class="modal-header">
                    <div>
                        <span class="lx-kicker mb-1">Public Wish</span>
                        <h2 class="lx-heading-md" id="publicWishModalLabel">Treo <em>Lời Chúc</em> Lên Cây Thông</h2>
                    </div>
                    <button type="button" class="lx-close-btn" data-bs-dismiss="modal" aria-label="Đóng">
                        <i class="bi bi-x-lg"></i>
                    </button>
                </div>
                <div class="modal-body">
                    <div class="lx-alert lx-alert-error py-2 mb-3 d-none" data-wish-error="general"></div>

                    <div class="mb-3">
                        <label for="pubAuthorName" class="lx-label">Tên của bạn <span class="lx-required">*</span></label>
                        <input type="text" class="lx-input" id="pubAuthorName" name="authorName"
                               maxlength="60" required placeholder="VD: Thảo Vy">
                        <div class="lx-field-error d-none" data-wish-error="authorName"></div>
                    </div>

                    <div class="mb-3">
                        <div class="d-flex justify-content-between align-items-center mb-1">
                            <label for="pubWishContent" class="lx-label mb-0">Lời chúc công khai <span class="lx-required">*</span></label>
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
                                <input type="radio" class="lx-radio-hidden" name="itemType" id="itemBauble" value="bauble" checked>
                                <label class="lx-item-option" for="itemBauble">
                                    <span class="lx-item-icon"><i class="bi bi-circle-fill" style="color: #F5C563;"></i></span>
                                    <span>Quả châu</span>
                                </label>
                            </div>
                            <div>
                                <input type="radio" class="lx-radio-hidden" name="itemType" id="itemGift" value="gift">
                                <label class="lx-item-option" for="itemGift">
                                    <span class="lx-item-icon"><i class="bi bi-gift-fill" style="color: #E74C3C;"></i></span>
                                    <span>Hộp quà 3D</span>
                                </label>
                            </div>
                            <div>
                                <input type="radio" class="lx-radio-hidden" name="itemType" id="itemBell" value="bell">
                                <label class="lx-item-option" for="itemBell">
                                    <span class="lx-item-icon"><i class="bi bi-bell-fill" style="color: #E8C87E;"></i></span>
                                    <span>Chuông vàng</span>
                                </label>
                            </div>
                            <div>
                                <input type="radio" class="lx-radio-hidden" name="itemType" id="itemCandy" value="candy">
                                <label class="lx-item-option" for="itemCandy">
                                    <span class="lx-item-icon"><i class="bi bi-magic" style="color: #FF8A94;"></i></span>
                                    <span>Kẹo gậy</span>
                                </label>
                            </div>
                            <div>
                                <input type="radio" class="lx-radio-hidden" name="itemType" id="itemStocking" value="stocking">
                                <label class="lx-item-option" for="itemStocking">
                                    <span class="lx-item-icon"><i class="bi bi-bag-heart-fill" style="color: #D9534F;"></i></span>
                                    <span>Tất Noel</span>
                                </label>
                            </div>
                        </div>
                    </div>

                    <div>
                        <label class="lx-label">Màu sắc vật phẩm</label>
                        <div class="lx-swatch-row">
                            <input type="radio" class="lx-radio-hidden" name="ornamentColor" id="pubColorGold" value="#F5C563" checked>
                            <label class="lx-swatch" for="pubColorGold" style="background-color: #F5C563;" title="Vàng Champagne"></label>

                            <input type="radio" class="lx-radio-hidden" name="ornamentColor" id="pubColorRed" value="#E74C3C">
                            <label class="lx-swatch" for="pubColorRed" style="background-color: #E74C3C;" title="Đỏ Ruby"></label>

                            <input type="radio" class="lx-radio-hidden" name="ornamentColor" id="pubColorBlue" value="#5DADE2">
                            <label class="lx-swatch" for="pubColorBlue" style="background-color: #5DADE2;" title="Xanh Sapphire"></label>

                            <input type="radio" class="lx-radio-hidden" name="ornamentColor" id="pubColorGreen" value="#58D68D">
                            <label class="lx-swatch" for="pubColorGreen" style="background-color: #58D68D;" title="Xanh Ngọc Lục Bảo"></label>

                            <input type="radio" class="lx-radio-hidden" name="ornamentColor" id="pubColorPurple" value="#AF7AC5">
                            <label class="lx-swatch" for="pubColorPurple" style="background-color: #AF7AC5;" title="Tím Amethyst"></label>
                        </div>
                        <div class="lx-field-error d-none" data-wish-error="ornamentColor"></div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="lx-btn lx-btn-ghost lx-btn-sm" data-bs-dismiss="modal">Đóng</button>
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
<div class="modal fade lx-modal" id="privateWishModal" tabindex="-1" aria-labelledby="privateWishModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form id="private-wish-form" class="js-wish-ajax-form" action="${pageContext.request.contextPath}/wishes" method="post" novalidate>
                <input type="hidden" name="isPrivate" value="true">
                <input type="hidden" name="itemType" value="gift">
                <input type="hidden" name="ornamentColor" value="#E74C3C">
                <input type="hidden" name="returnTo" value="/home">
                <div class="modal-header">
                    <div>
                        <span class="lx-kicker mb-1">Private Letter</span>
                        <h2 class="lx-heading-md" id="privateWishModalLabel">Gửi lời chúc <em>riêng tới Hưng</em></h2>
                    </div>
                    <button type="button" class="lx-close-btn" data-bs-dismiss="modal" aria-label="Đóng">
                        <i class="bi bi-x-lg"></i>
                    </button>
                </div>
                <div class="modal-body">
                    <div class="lx-privacy-note">
                        <i class="bi bi-lock-fill"></i>
                        <span>Lời chúc này sẽ được gửi trực tiếp vào hộp thư riêng. Mọi người trên cây thông sẽ không thấy, chỉ riêng Hưng mới đọc được.</span>
                    </div>

                    <div class="lx-alert lx-alert-error py-2 mb-3 d-none" data-wish-error="general"></div>

                    <div class="mb-3">
                        <label for="privAuthorName" class="lx-label">Tên hoặc biệt danh của bạn <span class="lx-required">*</span></label>
                        <input type="text" class="lx-input" id="privAuthorName" name="authorName"
                               maxlength="60" required placeholder="VD: Một người bạn bí mật">
                        <div class="lx-field-error d-none" data-wish-error="authorName"></div>
                    </div>

                    <div>
                        <div class="d-flex justify-content-between align-items-center mb-1">
                            <label for="privWishContent" class="lx-label mb-0">Lời chúc gửi riêng Hưng <span class="lx-required">*</span></label>
                            <span class="lx-char-counter"><span id="priv-char-count">0</span>/250</span>
                        </div>
                        <textarea class="lx-textarea" id="privWishContent" name="wishContent" rows="4"
                                  maxlength="250" data-char-target="#priv-char-count" required
                                  placeholder="Viết những điều bạn muốn nhắn gửi riêng tới Hưng trong mùa Giáng Sinh này..."></textarea>
                        <div class="lx-field-error d-none" data-wish-error="wishContent"></div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="lx-btn lx-btn-ghost lx-btn-sm" data-bs-dismiss="modal">Đóng</button>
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
<div class="modal fade lx-modal" id="viewWishModal" tabindex="-1" aria-labelledby="viewWishModalLabel" aria-hidden="true">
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
                <p id="view-wish-content" class="mb-4" style="white-space: pre-line; color: var(--text-primary); font-weight: 300; font-size: 1rem; line-height: 1.8;"></p>
                <button type="button" class="lx-btn lx-btn-ghost lx-btn-sm" data-bs-dismiss="modal">Đóng lại</button>
            </div>
        </div>
    </div>
</div>

<!-- Luxury Toast Notification -->
<div class="lx-toast-wrap">
    <div id="wish-toast" class="toast lx-toast align-items-center" role="status" aria-live="polite" aria-atomic="true">
        <div class="d-flex align-items-center px-3 py-2">
            <div class="toast-body d-flex align-items-center gap-2 p-1">
                <i class="bi bi-stars" style="color: var(--gold-300);"></i>
                <span id="wish-toast-message">Đã treo lời chúc lên cây thông!</span>
            </div>
            <button type="button" class="lx-close-btn ms-2" style="width: 26px; height: 26px; font-size: 0.72rem;" data-bs-dismiss="toast" aria-label="Đóng">
                <i class="bi bi-x"></i>
            </button>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="${pageContext.request.contextPath}/assets/js/christmas.js"></script>
</body>
</html>
