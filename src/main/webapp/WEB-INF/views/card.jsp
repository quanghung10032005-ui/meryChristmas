<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thiệp Giáng Sinh dành riêng cho <c:out value="${card.recipientName}" /> — Noël ’26</title>

    <!-- Open Graph -->
    <meta property="og:title" content="Thiệp Giáng Sinh dành riêng cho <c:out value='${card.recipientName}' />">
    <meta property="og:description" content="Bạn có một phong thư Giáng Sinh từ <c:out value='${card.senderName}' />. Chạm vào dấu sáp đỏ để mở thiệp nhé!">
    <meta property="og:type" content="website">

    <!-- Google Fonts (Playfair Display + Be Vietnam Pro) -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Be+Vietnam+Pro:wght@300;400;500;600&family=Playfair+Display:ital,wght@0,600;0,700;1,500;1,600&display=swap" rel="stylesheet">

    <!-- Bootstrap 5.3 Structural Helpers & Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">

    <!-- Luxury Editorial Design System -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/christmas.css">
</head>
<body class="theme-${card.theme == 'vintage' ? 'vintage' : 'nordic'}">

<!-- Atmospheric Depth Layers -->
<div class="lx-ambient" aria-hidden="true"></div>
<div class="lx-noise" aria-hidden="true"></div>
<canvas id="snow-canvas" aria-hidden="true"></canvas>

<!-- Background Audio -->
<audio id="bg-music" loop preload="none">
    <source src="${pageContext.request.contextPath}/assets/audio/jingle.mp3" type="audio/mpeg">
</audio>

<!-- Luxury Envelope Reveal Overlay -->
<div id="gift-overlay" class="lx-envelope-overlay">
    <div class="lx-envelope-stage">
        <div class="lx-envelope-caption">
            <span class="lx-kicker">Private Holiday Invitation</span>
            <h1 class="lx-envelope-recipient">
                Thiệp Giáng Sinh dành riêng cho <em><c:out value="${card.recipientName}" /></em>
            </h1>
            <div class="lx-envelope-sender">
                Từ <c:out value="${card.senderName}" />
            </div>
        </div>

        <div class="lx-envelope-wrap">
            <div id="envelope-trigger" class="lx-envelope" role="button" tabindex="0" aria-label="Chạm để mở phong bì thiệp">
                <div class="lx-env-back"></div>
                <div class="lx-env-letter" aria-hidden="true">
                    <span class="lx-env-letter-line short"></span>
                    <span class="lx-env-letter-line"></span>
                    <span class="lx-env-letter-line short"></span>
                </div>
                <div class="lx-env-pocket" aria-hidden="true"></div>
                <div class="lx-env-flap" aria-hidden="true">
                    <div class="lx-env-flap-face"></div>
                </div>
                <div class="lx-wax-seal" aria-hidden="true">N</div>
            </div>
        </div>

        <button type="button" id="open-card-btn" class="lx-btn lx-btn-gold">
            <i class="bi bi-envelope-open-heart"></i>
            <span>Chạm dấu sáp để mở thiệp</span>
        </button>
    </div>
</div>

<!-- Floating Glass Pill Navbar -->
<header class="lx-nav-wrap">
    <nav class="lx-navbar" aria-label="Điều hướng chính">
        <a href="${pageContext.request.contextPath}/home" class="lx-brand">
            Noël <em>’26</em>
        </a>
        <div class="lx-nav-actions">
            <button type="button" id="music-toggle-btn" class="lx-music-btn" aria-pressed="false" aria-label="Bật hoặc tắt nhạc nền">
                <span class="lx-vinyl-disc" aria-hidden="true"></span>
                <span class="lx-soundwave" aria-hidden="true">
                    <span></span><span></span><span></span>
                </span>
                <span class="lx-music-label d-none d-sm-inline">Nhạc</span>
            </button>
            <button type="button" class="lx-btn lx-btn-gold lx-btn-sm" data-bs-toggle="modal" data-bs-target="#createCardModal">
                <i class="bi bi-feather"></i>
                <span>Tạo thiệp</span>
            </button>
        </div>
    </nav>
</header>

<main class="lx-container">
    <!-- Compact Horological Countdown -->
    <div class="text-center mb-4">
        <div id="countdown-grid" class="lx-countdown" aria-label="Đếm ngược tới Giáng Sinh 2026">
            <div class="lx-cd-pod">
                <span id="cd-days" class="lx-cd-num">0</span>
                <span class="lx-cd-unit">Ngày</span>
            </div>
            <span class="lx-cd-dot" aria-hidden="true"></span>
            <div class="lx-cd-pod">
                <span id="cd-hours" class="lx-cd-num">00</span>
                <span class="lx-cd-unit">Giờ</span>
            </div>
            <span class="lx-cd-dot" aria-hidden="true"></span>
            <div class="lx-cd-pod">
                <span id="cd-minutes" class="lx-cd-num">00</span>
                <span class="lx-cd-unit">Phút</span>
            </div>
            <span class="lx-cd-dot" aria-hidden="true"></span>
            <div class="lx-cd-pod">
                <span id="cd-seconds" class="lx-cd-num">00</span>
                <span class="lx-cd-unit">Giây</span>
            </div>
        </div>

        <div id="countdown-celebrate" class="lx-countdown-celebrate d-none">
            <i class="bi bi-sparkles"></i>
            <span>Merry Christmas 2026</span>
        </div>
    </div>

    <!-- Newly Created Share Link Bar -->
    <c:if test="${param.created == '1'}">
        <section class="lx-share-bar">
            <div class="d-flex align-items-center gap-2 small" style="color: var(--text-success); font-weight: 500;">
                <i class="bi bi-stars"></i>
                <span>Tấm thiệp đã sẵn sàng — sao chép đường dẫn riêng bên dưới để gửi tặng</span>
            </div>
            <div class="lx-share-row">
                <input type="text" id="share-link-input" class="lx-share-input" readonly aria-label="Đường dẫn chia sẻ thiệp">
                <button type="button" id="copy-share-btn" class="lx-btn lx-btn-gold lx-btn-sm lx-copy-btn">
                    <i class="bi bi-link-45deg lx-copy-icon"></i>
                    <span class="lx-copy-label">Sao chép link</span>
                </button>
            </div>
        </section>
    </c:if>

    <!-- Main Boutique Greeting Card -->
    <article class="lx-card-sheet">
        <div class="text-center">
            <div class="lx-card-seal" aria-hidden="true">
                <i class="bi bi-snow2"></i>
            </div>
            <div>
                <span class="lx-kicker">Season’s Greetings &bull; 2026</span>
            </div>
            <h2 class="lx-card-salutation">
                Thân gửi <c:out value="${card.recipientName}" />,
            </h2>
            <div class="lx-card-divider" aria-hidden="true"></div>
        </div>

        <!-- Hidden XSS-safe Source for Typewriter -->
        <div id="card-message-source" hidden><c:out value="${card.message}" /></div>

        <!-- Typewriter Target -->
        <div id="card-message-display" class="lx-card-message"></div>

        <div class="text-end mt-2">
            <button type="button" id="skip-typewriter-btn" class="lx-skip-btn d-none">
                Đọc nhanh
            </button>
        </div>

        <div class="lx-card-signature">
            — <c:out value="${card.senderName}" />
        </div>

        <!-- Boutique VIP Gift Voucher Ticket (conditional) -->
        <c:if test="${not empty card.giftVoucher}">
            <div class="lx-voucher">
                <div class="lx-voucher-sheen" aria-hidden="true"></div>
                <div class="lx-voucher-kicker">Gift Voucher &bull; Special For You</div>
                <div class="lx-voucher-text">
                    <c:out value="${card.giftVoucher}" />
                </div>
            </div>
        </c:if>

        <!-- Refined Interaction & Metrics Bar -->
        <div class="lx-card-footer-bar">
            <button type="button"
                    id="heart-btn"
                    class="lx-heart-btn"
                    data-heart-url="${pageContext.request.contextPath}/card/heart"
                    data-card-code="<c:out value='${card.cardCode}' />">
                <i class="bi bi-heart lx-heart-icon"></i>
                <span>Thả tim</span>
                <span id="heart-count" class="lx-tabular"><c:out value="${card.heartCount}" /></span>
            </button>

            <div class="lx-view-stat">
                <i class="bi bi-eye"></i>
                <span><c:out value="${card.viewCount}" /> lượt mở</span>
            </div>
        </div>
    </article>

    <!-- Secondary Editorial Navigation -->
    <div class="d-flex flex-column flex-sm-row justify-content-center align-items-center gap-3 mb-5">
        <button type="button"
                class="lx-btn lx-btn-velvet lx-btn-resp"
                data-bs-toggle="modal"
                data-bs-target="#createCardModal">
            <i class="bi bi-magic"></i>
            <span>Tạo thiệp gửi người khác</span>
        </button>
        <a href="${pageContext.request.contextPath}/home"
           class="lx-btn lx-btn-ghost lx-btn-resp">
            <i class="bi bi-house-heart"></i>
            <span>Về trang chủ</span>
        </a>
    </div>

    <!-- Artistic SVG Christmas Wish Tree Section -->
    <section class="lx-glass lx-section">
        <div class="text-center">
            <div class="mb-2">
                <span class="lx-kicker">The Wishing Tree</span>
            </div>
            <h2 class="lx-heading-lg mb-3">
                Cây Thông <em>Điều Ước</em>
            </h2>
            <p class="lx-lead">
                Gửi thêm một điều ước gắn cùng tấm thiệp này hoặc chạm vào những quả châu thủy tinh để đọc lời chúc.
            </p>
        </div>

        <!-- Luxury Curved Evergreen SVG -->
        <div class="lx-tree-stage">
            <svg class="lx-tree-svg" viewBox="0 0 360 440" xmlns="http://www.w3.org/2000/svg" role="img" aria-label="Cây thông điều ước Giáng Sinh nghệ thuật">
                <defs>
                    <radialGradient id="lxTreeAuraCard" cx="50%" cy="48%" r="50%">
                        <stop offset="0%" stop-color="rgba(232, 200, 126, 0.22)"/>
                        <stop offset="65%" stop-color="rgba(24, 92, 74, 0.08)"/>
                        <stop offset="100%" stop-color="rgba(5, 10, 20, 0)"/>
                    </radialGradient>

                    <linearGradient id="lxPineTierCard4" x1="0.5" y1="0" x2="0.5" y2="1">
                        <stop offset="0%" stop-color="#194B3E"/>
                        <stop offset="60%" stop-color="#0E2E28"/>
                        <stop offset="100%" stop-color="#081C1A"/>
                    </linearGradient>
                    <linearGradient id="lxPineTierCard3" x1="0.5" y1="0" x2="0.5" y2="1">
                        <stop offset="0%" stop-color="#1F5B4A"/>
                        <stop offset="65%" stop-color="#11362E"/>
                        <stop offset="100%" stop-color="#09211E"/>
                    </linearGradient>
                    <linearGradient id="lxPineTierCard2" x1="0.5" y1="0" x2="0.5" y2="1">
                        <stop offset="0%" stop-color="#256A56"/>
                        <stop offset="65%" stop-color="#144036"/>
                        <stop offset="100%" stop-color="#0C2924"/>
                    </linearGradient>
                    <linearGradient id="lxPineTierCard1" x1="0.5" y1="0" x2="0.5" y2="1">
                        <stop offset="0%" stop-color="#2D7B63"/>
                        <stop offset="70%" stop-color="#17493D"/>
                        <stop offset="100%" stop-color="#0E3029"/>
                    </linearGradient>

                    <linearGradient id="lxRibbonGoldCard" x1="0" y1="0" x2="1" y2="1">
                        <stop offset="0%" stop-color="#FFF2CC"/>
                        <stop offset="45%" stop-color="#E8C87E"/>
                        <stop offset="100%" stop-color="#B9893B"/>
                    </linearGradient>

                    <linearGradient id="lxPedestalGoldCard" x1="0" y1="0" x2="1" y2="0">
                        <stop offset="0%" stop-color="#7D5A27"/>
                        <stop offset="35%" stop-color="#F5DFAA"/>
                        <stop offset="65%" stop-color="#C89B49"/>
                        <stop offset="100%" stop-color="#6B4A1E"/>
                    </linearGradient>

                    <filter id="lxGoldGlowCard" x="-30%" y="-30%" width="160%" height="160%">
                        <feGaussianBlur stdDeviation="3.2" result="blur"/>
                        <feMerge>
                            <feMergeNode in="blur"/>
                            <feMergeNode in="SourceGraphic"/>
                        </feMerge>
                    </filter>

                    <filter id="lxStarAuraCard" x="-60%" y="-60%" width="220%" height="220%">
                        <feGaussianBlur stdDeviation="6.5" result="blur"/>
                        <feMerge>
                            <feMergeNode in="blur"/>
                            <feMergeNode in="SourceGraphic"/>
                        </feMerge>
                    </filter>
                </defs>

                <!-- Dynamic 3D Glass Ornament Gradients -->
                <defs id="ornament-defs"></defs>

                <ellipse cx="180" cy="230" rx="158" ry="188" fill="url(#lxTreeAuraCard)"/>
                <ellipse cx="180" cy="410" rx="88" ry="12" fill="rgba(0, 0, 0, 0.38)"/>
                <path d="M167 368 L193 368 L196 402 L164 402 Z" fill="#3B2416"/>
                <path d="M142 406 C158 398, 202 398, 218 406 C206 413, 154 413, 142 406 Z" fill="url(#lxPedestalGoldCard)"/>

                <path d="M180 226 C135 272, 82 322, 42 356 C78 368, 128 378, 180 378 C232 378, 282 368, 318 356 C278 322, 225 272, 180 226 Z"
                      fill="url(#lxPineTierCard4)" stroke="rgba(232,200,126,0.22)" stroke-width="0.9"/>
                <path d="M180 166 C142 210, 102 254, 66 288 C100 301, 140 309, 180 309 C220 309, 260 301, 294 288 C258 254, 218 210, 180 166 Z"
                      fill="url(#lxPineTierCard3)" stroke="rgba(232,200,126,0.24)" stroke-width="0.9"/>
                <path d="M180 112 C150 150, 120 186, 92 218 C120 229, 150 235, 180 235 C210 235, 240 229, 268 218 C240 186, 210 150, 180 112 Z"
                      fill="url(#lxPineTierCard2)" stroke="rgba(232,200,126,0.26)" stroke-width="0.9"/>
                <path d="M180 54 C158 88, 138 122, 118 152 C138 161, 160 166, 180 166 C200 166, 222 161, 242 152 C222 122, 202 88, 180 54 Z"
                      fill="url(#lxPineTierCard1)" stroke="rgba(232,200,126,0.3)" stroke-width="0.9"/>

                <g filter="url(#lxGoldGlowCard)" fill="none" stroke-linecap="round">
                    <path d="M150 118 C176 132, 204 128, 224 142" stroke="url(#lxRibbonGoldCard)" stroke-width="2.2" opacity="0.88"/>
                    <path d="M112 192 C156 218, 214 212, 256 196" stroke="url(#lxRibbonGoldCard)" stroke-width="2.6" opacity="0.9"/>
                    <path d="M84 268 C144 302, 226 296, 282 268" stroke="url(#lxRibbonGoldCard)" stroke-width="2.9" opacity="0.88"/>
                    <path d="M60 342 C136 378, 232 372, 304 338" stroke="url(#lxRibbonGoldCard)" stroke-width="2.6" opacity="0.82"/>
                </g>

                <g fill="none" stroke="rgba(245, 223, 170, 0.34)" stroke-width="1" stroke-dasharray="2 5">
                    <path d="M134 144 Q180 164 228 144"/>
                    <path d="M98 220 Q180 248 264 220"/>
                    <path d="M72 294 Q180 328 290 294"/>
                </g>

                <g>
                    <circle class="lx-twinkle" style="--dur:2.1s;--del:-0.2s" cx="164" cy="96" r="1.9" fill="#FFF3CF"/>
                    <circle class="lx-twinkle" style="--dur:2.9s;--del:-1.1s" cx="198" cy="108" r="1.8" fill="#F5DFAA"/>
                    <circle class="lx-twinkle" style="--dur:2.4s;--del:-0.7s" cx="136" cy="144" r="2.1" fill="#FFF3CF"/>
                    <circle class="lx-twinkle" style="--dur:3.2s;--del:-1.8s" cx="222" cy="146" r="2.0" fill="#E8C87E"/>
                    <circle class="lx-twinkle" style="--dur:2.0s;--del:-0.4s" cx="186" cy="176" r="2.2" fill="#FFF7DF"/>
                    <circle class="lx-twinkle" style="--dur:3.1s;--del:-2.1s" cx="108" cy="210" r="2.1" fill="#F5DFAA"/>
                    <circle class="lx-twinkle" style="--dur:2.6s;--del:-1.3s" cx="246" cy="212" r="2.0" fill="#FFF3CF"/>
                    <circle class="lx-twinkle" style="--dur:2.3s;--del:-0.9s" cx="144" cy="242" r="2.1" fill="#FFF7DF"/>
                    <circle class="lx-twinkle" style="--dur:3.4s;--del:-2.5s" cx="216" cy="248" r="2.0" fill="#E8C87E"/>
                    <circle class="lx-twinkle" style="--dur:2.2s;--del:-1.6s" cx="88" cy="284" r="2.2" fill="#FFF3CF"/>
                    <circle class="lx-twinkle" style="--dur:2.8s;--del:-0.5s" cx="178" cy="306" r="2.3" fill="#FFF7DF"/>
                    <circle class="lx-twinkle" style="--dur:3.0s;--del:-1.9s" cx="272" cy="288" r="2.1" fill="#F5DFAA"/>
                    <circle class="lx-twinkle" style="--dur:2.5s;--del:-0.8s" cx="116" cy="348" r="2.1" fill="#FFF3CF"/>
                    <circle class="lx-twinkle" style="--dur:2.7s;--del:-1.4s" cx="244" cy="350" r="2.1" fill="#E8C87E"/>
                </g>

                <g class="lx-tree-star" filter="url(#lxStarAuraCard)">
                    <polygon points="180,22 184,34 196,24 186,36 198,38 186,40 196,52 184,42 180,54 176,42 164,52 174,40 162,38 174,36 164,24 176,34"
                             fill="#D8AD5C" opacity="0.82"/>
                    <polygon points="180,10 184.5,33.5 208,38 184.5,42.5 180,66 175.5,42.5 152,38 175.5,33.5"
                             fill="#FFF4D1" stroke="#F5DFAA" stroke-width="0.6"/>
                    <circle cx="180" cy="38" r="4.2" fill="#FFFFFF"/>
                </g>

                <g id="tree-ornaments-layer"></g>
            </svg>
        </div>

        <div class="text-center mb-5">
            <button type="button"
                    class="lx-btn lx-btn-gold"
                    data-bs-toggle="modal"
                    data-bs-target="#wishModal">
                <i class="bi bi-stars"></i>
                <span>Treo điều ước lên cây</span>
            </button>
        </div>

        <div>
            <div class="lx-wishes-header">
                <span class="lx-kicker">Những điều ước gần đây</span>
                <span class="small" style="color: var(--text-muted);">Chạm để đọc trọn vẹn</span>
            </div>

            <div id="wish-cards-list" class="lx-wishes-grid">
                <c:if test="${empty wishes}">
                    <div id="wish-empty-hint" class="lx-wish-empty">
                        Cây thông đang chờ quả châu đầu tiên. Hãy treo điều ước của bạn ngay nhé!
                    </div>
                </c:if>
                <c:forEach var="wish" items="${wishes}">
                    <button type="button"
                            class="lx-wish-card"
                            data-author="<c:out value='${wish.authorName}' />"
                            data-content="<c:out value='${wish.wishContent}' />"
                            data-color="<c:out value='${wish.ornamentColor}' />">
                        <span class="lx-wish-orb" style="background-color: <c:out value='${wish.ornamentColor}' />;"></span>
                        <div class="min-w-0 flex-grow-1">
                            <div class="lx-wish-author"><c:out value="${wish.authorName}" /></div>
                            <div class="lx-wish-snippet"><c:out value="${wish.wishContent}" /></div>
                        </div>
                    </button>
                </c:forEach>
            </div>
        </div>
    </section>

    <p class="lx-footer-note">NOËL ’26 &bull; CRAFTED WITH WARMTH FOR CHRISTMAS 2026</p>
</main>

<!-- Modal: Create Card -->
<div class="modal fade lx-modal" id="createCardModal" tabindex="-1" aria-labelledby="createCardModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered modal-dialog-scrollable">
        <div class="modal-content">
            <form action="${pageContext.request.contextPath}/card" method="post" novalidate>
                <div class="modal-header">
                    <div>
                        <span class="lx-kicker mb-1">Bespoke Card</span>
                        <h2 class="lx-heading-md" id="createCardModalLabel">Tạo <em>Thiệp Giáng Sinh</em></h2>
                    </div>
                    <button type="button" class="lx-close-btn" data-bs-dismiss="modal" aria-label="Đóng">
                        <i class="bi bi-x-lg"></i>
                    </button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label for="recipientName" class="lx-label">Tên người nhận <span class="lx-required">*</span></label>
                        <input type="text" class="lx-input" id="recipientName" name="recipientName"
                               maxlength="60" required placeholder="VD: Minh Anh">
                    </div>

                    <div class="mb-3">
                        <label for="senderName" class="lx-label">Tên người gửi <span class="lx-required">*</span></label>
                        <input type="text" class="lx-input" id="senderName" name="senderName"
                               maxlength="60" required placeholder="VD: Quang Huy">
                    </div>

                    <div class="mb-3">
                        <label for="message" class="lx-label">Lời chúc Giáng Sinh <span class="lx-required">*</span></label>
                        <textarea class="lx-textarea" id="message" name="message" rows="4"
                                  maxlength="1000" required placeholder="Gửi những lời chúc chân thành nhất... (5–1000 ký tự)"></textarea>
                    </div>

                    <div class="mb-3">
                        <label class="lx-label">Phong cách thiệp</label>
                        <div class="lx-theme-grid">
                            <div>
                                <input type="radio" class="lx-radio-hidden" name="theme" id="themeNordic" value="nordic" checked>
                                <label class="lx-theme-option" for="themeNordic">
                                    <span class="lx-theme-chip lx-theme-chip-nordic"></span>
                                    <span>
                                        <strong class="d-block small">Nordic</strong>
                                        <span class="d-block" style="font-size: 0.72rem; color: var(--text-muted);">Đêm đông Champagne</span>
                                    </span>
                                </label>
                            </div>
                            <div>
                                <input type="radio" class="lx-radio-hidden" name="theme" id="themeVintage" value="vintage">
                                <label class="lx-theme-option" for="themeVintage">
                                    <span class="lx-theme-chip lx-theme-chip-vintage"></span>
                                    <span>
                                        <strong class="d-block small">Vintage</strong>
                                        <span class="d-block" style="font-size: 0.72rem; color: var(--text-muted);">Giấy mỹ thuật &amp; sáp đỏ</span>
                                    </span>
                                </label>
                            </div>
                        </div>
                    </div>

                    <div class="mb-3">
                        <label for="giftVoucher" class="lx-label">Gift Voucher đính kèm (tùy chọn)</label>
                        <input type="text" class="lx-input" id="giftVoucher" name="giftVoucher"
                               maxlength="150" placeholder="VD: Một buổi cà phê ấm áp cuối tuần">
                    </div>

                    <div>
                        <label for="cardCode" class="lx-label">Mã link ngắn tùy chọn (để trống để tự sinh)</label>
                        <input type="text" class="lx-input" id="cardCode" name="cardCode"
                               maxlength="32" placeholder="VD: minh-anh-2026">
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="lx-btn lx-btn-ghost lx-btn-sm" data-bs-dismiss="modal">Đóng</button>
                    <button type="submit" class="lx-btn lx-btn-gold lx-btn-sm">
                        <i class="bi bi-send"></i>
                        <span>Hoàn tất &amp; Lấy link</span>
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- Modal: Add Wish (linked to current cardCode) -->
<div class="modal fade lx-modal" id="wishModal" tabindex="-1" aria-labelledby="wishModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form id="wish-form" action="${pageContext.request.contextPath}/wishes" method="post" novalidate>
                <input type="hidden" name="cardCode" value="<c:out value='${card.cardCode}' />">
                <input type="hidden" name="returnTo" value="/card?code=<c:out value='${card.cardCode}' />">
                <div class="modal-header">
                    <div>
                        <span class="lx-kicker mb-1">Make a Wish</span>
                        <h2 class="lx-heading-md" id="wishModalLabel">Treo <em>Điều Ước</em> Lên Cây</h2>
                    </div>
                    <button type="button" class="lx-close-btn" data-bs-dismiss="modal" aria-label="Đóng">
                        <i class="bi bi-x-lg"></i>
                    </button>
                </div>
                <div class="modal-body">
                    <div class="lx-alert lx-alert-error py-2 mb-3 d-none" data-wish-error="general"></div>

                    <div class="mb-3">
                        <label for="authorName" class="lx-label">Tên của bạn <span class="lx-required">*</span></label>
                        <input type="text" class="lx-input" id="authorName" name="authorName"
                               maxlength="60" required placeholder="VD: Thảo Vy">
                        <div class="lx-field-error d-none" data-wish-error="authorName"></div>
                    </div>

                    <div class="mb-3">
                        <div class="d-flex justify-content-between align-items-center mb-1">
                            <label for="wishContent" class="lx-label mb-0">Lời chúc / Điều ước <span class="lx-required">*</span></label>
                            <span class="lx-char-counter"><span id="wish-char-count">0</span>/250</span>
                        </div>
                        <textarea class="lx-textarea" id="wishContent" name="wishContent" rows="3"
                                  maxlength="250" required placeholder="Gửi một điều ước dịu dàng cho mùa đông này..."></textarea>
                        <div class="lx-field-error d-none" data-wish-error="wishContent"></div>
                    </div>

                    <div>
                        <label class="lx-label">Màu quả châu thủy tinh</label>
                        <div class="lx-swatch-row">
                            <input type="radio" class="lx-radio-hidden" name="ornamentColor" id="colorGold" value="#F5C563" checked>
                            <label class="lx-swatch" for="colorGold" style="background-color: #F5C563;" title="Vàng Champagne"></label>

                            <input type="radio" class="lx-radio-hidden" name="ornamentColor" id="colorRed" value="#E74C3C">
                            <label class="lx-swatch" for="colorRed" style="background-color: #E74C3C;" title="Đỏ Ruby"></label>

                            <input type="radio" class="lx-radio-hidden" name="ornamentColor" id="colorBlue" value="#5DADE2">
                            <label class="lx-swatch" for="colorBlue" style="background-color: #5DADE2;" title="Xanh Sapphire"></label>

                            <input type="radio" class="lx-radio-hidden" name="ornamentColor" id="colorGreen" value="#58D68D">
                            <label class="lx-swatch" for="colorGreen" style="background-color: #58D68D;" title="Xanh Ngọc Lục Bảo"></label>

                            <input type="radio" class="lx-radio-hidden" name="ornamentColor" id="colorPurple" value="#AF7AC5">
                            <label class="lx-swatch" for="colorPurple" style="background-color: #AF7AC5;" title="Tím Amethyst"></label>
                        </div>
                        <div class="lx-field-error d-none" data-wish-error="ornamentColor"></div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="lx-btn lx-btn-ghost lx-btn-sm" data-bs-dismiss="modal">Đóng</button>
                    <button type="submit" class="lx-btn lx-btn-gold lx-btn-sm">
                        <i class="bi bi-stars"></i>
                        <span>Treo quả châu</span>
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- Modal: View Wish Detail -->
<div class="modal fade lx-modal" id="viewWishModal" tabindex="-1" aria-labelledby="viewWishModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered modal-sm">
        <div class="modal-content text-center">
            <div class="modal-body px-4 py-4">
                <div id="view-wish-dot" class="lx-wish-modal-orb"></div>
                <span class="lx-kicker mb-2">Điều ước từ</span>
                <h3 class="lx-heading-md mb-3" id="viewWishModalLabel">
                    <span id="view-wish-author"></span>
                </h3>
                <p id="view-wish-content" class="mb-4" style="white-space: pre-line; color: var(--text-secondary); font-weight: 300; line-height: 1.75;"></p>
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
                <span>Đã treo lời chúc lên cây thông!</span>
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
