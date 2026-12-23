<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bảng Quản Trị Cây Thông Noël — Noël ’26</title>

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

<main class="lx-admin-container">
    <!-- Top Management Bar -->
    <header class="lx-glass lx-hud-frame lx-admin-header">
        <span class="lx-corner tl" aria-hidden="true"></span>
        <span class="lx-corner tr" aria-hidden="true"></span>
        <span class="lx-corner bl" aria-hidden="true"></span>
        <span class="lx-corner br" aria-hidden="true"></span>
        <div>
            <span class="lx-kicker mb-1">Noël ’26 Control Room</span>
            <h1 class="lx-heading-lg">Bảng Quản Trị <em>Cây Thông Noël</em></h1>
        </div>
        <div class="lx-admin-actions">
            <button type="button"
                    class="lx-btn lx-btn-gold lx-btn-sm"
                    data-bs-toggle="modal"
                    data-bs-target="#addAdminWishModal">
                <i class="bi bi-plus-circle"></i>
                <span>Thêm lời chúc mới</span>
            </button>
            <a href="${pageContext.request.contextPath}/home" class="lx-btn lx-btn-ghost lx-btn-sm">
                <i class="bi bi-tree-fill"></i>
                <span>Xem cây thông</span>
            </a>
            <form action="${pageContext.request.contextPath}/admin/logout" method="post" class="d-inline">
                <button type="submit" class="lx-btn lx-btn-danger-ghost lx-btn-sm">
                    <i class="bi bi-box-arrow-right"></i>
                    <span>Đăng xuất</span>
                </button>
            </form>
        </div>
    </header>

    <!-- Operation Feedback Alert -->
    <c:if test="${not empty param.msg}">
        <c:choose>
            <c:when test="${param.msg == 'added'}">
                <div class="lx-alert" role="alert"><i class="bi bi-check-circle-fill mt-1"></i><div>Đã thêm lời chúc mới lên cây thông thành công.</div></div>
            </c:when>
            <c:when test="${param.msg == 'deleted'}">
                <div class="lx-alert" role="alert"><i class="bi bi-trash3-fill mt-1"></i><div>Đã xóa lời chúc khỏi hệ thống.</div></div>
            </c:when>
            <c:when test="${param.msg == 'star_set'}">
                <div class="lx-alert" role="alert"><i class="bi bi-star-fill mt-1"></i><div>Đã vinh danh lời chúc được chọn làm Ngôi sao trên đỉnh cây thông!</div></div>
            </c:when>
            <c:when test="${param.msg == 'star_cleared'}">
                <div class="lx-alert" role="alert"><i class="bi bi-star mt-1"></i><div>Đã gỡ vị trí Ngôi sao đỉnh cây.</div></div>
            </c:when>
            <c:otherwise>
                <div class="lx-alert lx-alert-error" role="alert"><i class="bi bi-exclamation-triangle-fill mt-1"></i><div>Thao tác chưa thành công. Vui lòng kiểm tra dữ liệu đầu vào và thử lại.</div></div>
            </c:otherwise>
        </c:choose>
    </c:if>

    <!-- 3 Luxury KPI Cards -->
    <section class="lx-kpi-grid" aria-label="Thống kê nhanh">
        <!-- KPI 1: Public Tree Wishes -->
        <div class="lx-kpi-card">
            <div class="lx-kpi-top">
                <span>Lời chúc công khai</span>
                <i class="bi bi-stars" style="color: var(--gold-300); font-size: 1.15rem;"></i>
            </div>
            <div class="lx-kpi-num"><c:out value="${publicWishes.size()}" /></div>
            <div class="small" style="color: var(--text-muted);">Đang hiển thị trên tán thông &amp; gốc cây</div>
        </div>

        <!-- KPI 2: Private Wishes for Hưng (Highlighted) -->
        <div class="lx-kpi-card lx-kpi-private">
            <div class="lx-kpi-top">
                <span style="color: var(--gold-100);">Hộp thư riêng gửi Hưng</span>
                <i class="bi bi-envelope-heart-fill" style="color: #E25562; font-size: 1.15rem;"></i>
            </div>
            <div class="lx-kpi-num"><c:out value="${privateWishes.size()}" /></div>
            <div class="small" style="color: rgba(250,243,232,0.75);">Bảo mật tuyệt đối — chỉ Admin nhìn thấy</div>
        </div>

        <!-- KPI 3: Current Star Wish -->
        <div class="lx-kpi-card lx-kpi-star">
            <div class="lx-kpi-top">
                <span style="color: var(--gold-200);">Ngôi sao đỉnh cây</span>
                <i class="bi bi-star-fill" style="color: var(--gold-300); font-size: 1.15rem;"></i>
            </div>
            <c:choose>
                <c:when test="${not empty starWish}">
                    <div class="fw-semibold" style="color: var(--gold-100); font-family: var(--font-serif); font-size: 1.15rem;">
                        <c:out value="${starWish.authorName}" />
                    </div>
                    <div class="lx-kpi-star-preview">
                        <c:out value="${starWish.wishContent}" />
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="fw-semibold" style="color: var(--text-muted); font-size: 1.05rem;">Chưa chọn</div>
                    <div class="small" style="color: var(--text-muted);">Chọn 1 lời chúc công khai để tỏa sáng trên đỉnh cây</div>
                </c:otherwise>
            </c:choose>
        </div>
    </section>

    <!-- 2 Clear Management Tabs -->
    <div class="lx-tabs-bar" role="tablist">
        <button type="button"
                id="public-tab-btn"
                class="lx-tab-btn active"
                data-bs-toggle="tab"
                data-bs-target="#public-tab-pane"
                data-tab-hash="#public-tab"
                role="tab"
                aria-controls="public-tab-pane"
                aria-selected="true">
            <i class="bi bi-tree-fill"></i>
            <span>Lời chúc trên cây thông (Công khai)</span>
            <span class="lx-tab-count"><c:out value="${publicWishes.size()}" /></span>
        </button>

        <button type="button"
                id="private-tab-btn"
                class="lx-tab-btn lx-tab-private"
                data-bs-toggle="tab"
                data-bs-target="#private-tab-pane"
                data-tab-hash="#private-tab"
                role="tab"
                aria-controls="private-tab-pane"
                aria-selected="false">
            <i class="bi bi-lock-fill"></i>
            <span>Hộp thư riêng gửi Hưng (Bảo mật)</span>
            <span class="lx-tab-count"><c:out value="${privateWishes.size()}" /></span>
        </button>
    </div>

    <div class="tab-content">
        <!-- ==============================================================
             TAB 1: PUBLIC TREE WISHES MANAGEMENT
             ============================================================== -->
        <section class="tab-pane fade show active lx-glass lx-hud-frame lx-admin-panel"
                 id="public-tab-pane"
                 role="tabpanel"
                 aria-labelledby="public-tab-btn">
            <c:choose>
                <c:when test="${empty publicWishes}">
                    <div class="lx-wish-empty">
                        Chưa có lời chúc công khai nào trên cây thông. Nhấn <strong>Thêm lời chúc mới</strong> ở góc trên để tạo ngay!
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="lx-admin-list">
                        <c:forEach var="w" items="${publicWishes}">
                            <c:choose>
                                <c:when test="${w.itemType == 'gift'}">
                                    <c:set var="itemName" value="Hộp quà" />
                                    <c:set var="itemIcon" value="bi-gift-fill" />
                                </c:when>
                                <c:when test="${w.itemType == 'bell'}">
                                    <c:set var="itemName" value="Chuông vàng" />
                                    <c:set var="itemIcon" value="bi-bell-fill" />
                                </c:when>
                                <c:when test="${w.itemType == 'candy'}">
                                    <c:set var="itemName" value="Kẹo gậy" />
                                    <c:set var="itemIcon" value="bi-magic" />
                                </c:when>
                                <c:when test="${w.itemType == 'stocking'}">
                                    <c:set var="itemName" value="Tất Noel" />
                                    <c:set var="itemIcon" value="bi-bag-heart-fill" />
                                </c:when>
                                <c:otherwise>
                                    <c:set var="itemName" value="Quả châu" />
                                    <c:set var="itemIcon" value="bi-circle-fill" />
                                </c:otherwise>
                            </c:choose>

                            <article class="lx-admin-row ${w.star ? 'is-star-row' : ''}">
                                <!-- Item Type & Color -->
                                <div class="d-flex align-items-center gap-2">
                                    <span class="lx-wish-orb mt-0" style="background-color: <c:out value='${w.ornamentColor}' />;"></span>
                                    <span class="lx-item-badge">
                                        <i class="bi ${itemIcon}"></i>
                                        <span><c:out value="${itemName}" /></span>
                                    </span>
                                </div>

                                <!-- Author & Star Status -->
                                <div class="min-w-0">
                                    <div class="fw-semibold text-truncate" style="color: var(--gold-100);">
                                        <c:out value="${w.authorName}" />
                                    </div>
                                    <c:if test="${w.star}">
                                        <span class="lx-star-badge mt-1">
                                            <i class="bi bi-star-fill"></i>
                                            <span>Đang là Ngôi sao</span>
                                        </span>
                                    </c:if>
                                </div>

                                <!-- Wish Content -->
                                <div class="small" style="color: var(--text-secondary); line-height: 1.65; word-break: break-word;">
                                    <c:out value="${w.wishContent}" />
                                </div>

                                <!-- Actions (Star Toggle + Delete Modal Trigger) -->
                                <div class="lx-row-actions">
                                    <c:choose>
                                        <c:when test="${w.star}">
                                            <form action="${pageContext.request.contextPath}/admin" method="post" class="d-inline">
                                                <input type="hidden" name="action" value="clearStar">
                                                <input type="hidden" name="id" value="${w.id}">
                                                <button type="submit" class="lx-btn lx-btn-ghost lx-btn-sm">
                                                    <i class="bi bi-star"></i>
                                                    <span>Gỡ Ngôi sao</span>
                                                </button>
                                            </form>
                                        </c:when>
                                        <c:otherwise>
                                            <form action="${pageContext.request.contextPath}/admin" method="post" class="d-inline">
                                                <input type="hidden" name="action" value="setStar">
                                                <input type="hidden" name="id" value="${w.id}">
                                                <button type="submit" class="lx-btn lx-btn-gold lx-btn-sm">
                                                    <i class="bi bi-star-fill"></i>
                                                    <span>Đặt làm Ngôi sao</span>
                                                </button>
                                            </form>
                                        </c:otherwise>
                                    </c:choose>

                                    <button type="button"
                                            class="lx-btn lx-btn-danger-ghost lx-btn-sm js-delete-trigger"
                                            data-wish-id="${w.id}"
                                            data-wish-tab="public"
                                            data-wish-author="<c:out value='${w.authorName}' />">
                                        <i class="bi bi-trash3"></i>
                                        <span>Xóa</span>
                                    </button>
                                </div>
                            </article>
                        </c:forEach>
                    </div>
                </c:otherwise>
            </c:choose>
        </section>

        <!-- ==============================================================
             TAB 2: PRIVATE SECRET LETTERS FOR HƯNG (NO STAR BUTTON!)
             ============================================================== -->
        <section class="tab-pane fade lx-glass lx-hud-frame lx-admin-panel"
                 id="private-tab-pane"
                 role="tabpanel"
                 aria-labelledby="private-tab-btn">
            <c:choose>
                <c:when test="${empty privateWishes}">
                    <div class="lx-wish-empty">
                        Hộp thư bí mật hiện đang trống. Khi ai đó gửi lời chúc riêng tới Hưng, phong thư sẽ xuất hiện tại đây.
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="lx-secret-grid">
                        <c:forEach var="pw" items="${privateWishes}">
                            <article class="lx-secret-letter">
                                <div>
                                    <div class="d-flex align-items-center justify-content-between gap-2 flex-wrap mb-3">
                                        <span class="lx-secret-badge">
                                            <i class="bi bi-lock-fill"></i>
                                            <span>Chỉ Admin thấy</span>
                                        </span>
                                        <span class="small lx-tabular lx-mono" style="color: var(--text-muted); font-size: 0.75rem;">
                                            <c:out value="${pw.createdAt}" />
                                        </span>
                                    </div>

                                    <h3 class="lx-heading-md mb-2" style="color: var(--gold-100); font-size: 1.15rem;">
                                        <c:out value="${pw.authorName}" />
                                    </h3>

                                    <p class="lx-secret-body mb-0">
                                        <c:out value="${pw.wishContent}" />
                                    </p>
                                </div>

                                <div class="d-flex justify-content-end pt-2" style="border-top: 1px solid rgba(232, 200, 126, 0.14);">
                                    <button type="button"
                                            class="lx-btn lx-btn-danger-ghost lx-btn-sm js-delete-trigger"
                                            data-wish-id="${pw.id}"
                                            data-wish-tab="private"
                                            data-wish-author="<c:out value='${pw.authorName}' />">
                                        <i class="bi bi-trash3"></i>
                                        <span>Xóa thư</span>
                                    </button>
                                </div>
                            </article>
                        </c:forEach>
                    </div>
                </c:otherwise>
            </c:choose>
        </section>
    </div>

    <p class="lx-footer-note">NOËL ’26 ADMIN CONSOLE &bull; SESSION PROTECTED</p>
</main>

<!-- ======================================================================
     MODAL: ADD WISH DIRECTLY FROM ADMIN (#addAdminWishModal)
     ====================================================================== -->
<div class="modal fade lx-modal" id="addAdminWishModal" tabindex="-1" aria-labelledby="addAdminWishModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered modal-dialog-scrollable">
        <div class="modal-content">
            <form action="${pageContext.request.contextPath}/admin" method="post">
                <input type="hidden" name="action" value="add">
                <div class="modal-header">
                    <div>
                        <span class="lx-kicker mb-1">Admin Curator</span>
                        <h2 class="lx-heading-md" id="addAdminWishModalLabel">Thêm <em>Lời Chúc Mới</em></h2>
                    </div>
                    <button type="button" class="lx-close-btn" data-bs-dismiss="modal" aria-label="Đóng">
                        <i class="bi bi-x-lg"></i>
                    </button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label for="adminAuthorName" class="lx-label">Tên tác giả <span class="lx-required">*</span></label>
                        <input type="text" class="lx-input" id="adminAuthorName" name="authorName"
                               maxlength="60" required placeholder="VD: Hưng">
                    </div>

                    <div class="mb-3">
                        <div class="d-flex justify-content-between align-items-center mb-1">
                            <label for="adminWishContent" class="lx-label mb-0">Nội dung lời chúc <span class="lx-required">*</span></label>
                            <span class="lx-char-counter"><span id="admin-char-count">0</span>/250</span>
                        </div>
                        <textarea class="lx-textarea" id="adminWishContent" name="wishContent" rows="3"
                                  maxlength="250" data-char-target="#admin-char-count" required
                                  placeholder="Nhập lời chúc Giáng Sinh... (3–250 ký tự)"></textarea>
                    </div>

                    <div class="mb-3">
                        <label class="lx-label">Loại vật phẩm</label>
                        <div class="lx-item-grid">
                            <div>
                                <input type="radio" class="lx-radio-hidden" name="itemType" id="admItemBauble" value="bauble" checked>
                                <label class="lx-item-option" for="admItemBauble">
                                    <span class="lx-item-icon"><i class="bi bi-circle-fill" style="color: #F5C563;"></i></span>
                                    <span>Quả châu</span>
                                </label>
                            </div>
                            <div>
                                <input type="radio" class="lx-radio-hidden" name="itemType" id="admItemGift" value="gift">
                                <label class="lx-item-option" for="admItemGift">
                                    <span class="lx-item-icon"><i class="bi bi-gift-fill" style="color: #E74C3C;"></i></span>
                                    <span>Hộp quà gốc cây</span>
                                </label>
                            </div>
                            <div>
                                <input type="radio" class="lx-radio-hidden" name="itemType" id="admItemBell" value="bell">
                                <label class="lx-item-option" for="admItemBell">
                                    <span class="lx-item-icon"><i class="bi bi-bell-fill" style="color: #E8C87E;"></i></span>
                                    <span>Chuông vàng</span>
                                </label>
                            </div>
                            <div>
                                <input type="radio" class="lx-radio-hidden" name="itemType" id="admItemCandy" value="candy">
                                <label class="lx-item-option" for="admItemCandy">
                                    <span class="lx-item-icon"><i class="bi bi-magic" style="color: #FF8A94;"></i></span>
                                    <span>Kẹo gậy</span>
                                </label>
                            </div>
                            <div>
                                <input type="radio" class="lx-radio-hidden" name="itemType" id="admItemStocking" value="stocking">
                                <label class="lx-item-option" for="admItemStocking">
                                    <span class="lx-item-icon"><i class="bi bi-bag-heart-fill" style="color: #D9534F;"></i></span>
                                    <span>Tất Noel</span>
                                </label>
                            </div>
                        </div>
                    </div>

                    <div class="mb-3">
                        <label class="lx-label">Màu sắc vật phẩm</label>
                        <div class="lx-swatch-row">
                            <input type="radio" class="lx-radio-hidden" name="ornamentColor" id="admColorGold" value="#F5C563" checked>
                            <label class="lx-swatch" for="admColorGold" style="background-color: #F5C563;" title="Vàng Champagne"></label>

                            <input type="radio" class="lx-radio-hidden" name="ornamentColor" id="admColorRed" value="#E74C3C">
                            <label class="lx-swatch" for="admColorRed" style="background-color: #E74C3C;" title="Đỏ Ruby"></label>

                            <input type="radio" class="lx-radio-hidden" name="ornamentColor" id="admColorBlue" value="#5DADE2">
                            <label class="lx-swatch" for="admColorBlue" style="background-color: #5DADE2;" title="Xanh Sapphire"></label>

                            <input type="radio" class="lx-radio-hidden" name="ornamentColor" id="admColorGreen" value="#58D68D">
                            <label class="lx-swatch" for="admColorGreen" style="background-color: #58D68D;" title="Xanh Ngọc Lục Bảo"></label>

                            <input type="radio" class="lx-radio-hidden" name="ornamentColor" id="admColorPurple" value="#AF7AC5">
                            <label class="lx-swatch" for="admColorPurple" style="background-color: #AF7AC5;" title="Tím Amethyst"></label>
                        </div>
                    </div>

                    <label class="lx-checkbox-row" for="admSetAsStar">
                        <input type="checkbox" id="admSetAsStar" name="setAsStar" value="true">
                        <span><i class="bi bi-star-fill me-1"></i>Đặt làm Ngôi sao đỉnh cây ngay</span>
                    </label>
                </div>
                <div class="modal-footer">
                    <button type="button" class="lx-btn lx-btn-ghost lx-btn-sm" data-bs-dismiss="modal">Hủy</button>
                    <button type="submit" class="lx-btn lx-btn-gold lx-btn-sm">
                        <i class="bi bi-check2-circle"></i>
                        <span>Lưu lời chúc</span>
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- ======================================================================
     MODAL: DELETE CONFIRMATION (#deleteConfirmModal — Replaces window.confirm)
     ====================================================================== -->
<div class="modal fade lx-modal" id="deleteConfirmModal" tabindex="-1" aria-labelledby="deleteConfirmModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered modal-sm">
        <div class="modal-content text-center">
            <form action="${pageContext.request.contextPath}/admin" method="post">
                <input type="hidden" name="action" value="delete">
                <input type="hidden" id="delete-wish-id" name="id" value="">
                <input type="hidden" id="delete-wish-tab" name="tab" value="public">
                <div class="modal-body px-4 py-4">
                    <div class="lx-admin-emblem mb-3" style="border-color: rgba(255, 148, 148, 0.45); color: #FF9494;">
                        <i class="bi bi-trash3-fill"></i>
                    </div>
                    <h2 class="lx-heading-md mb-2" id="deleteConfirmModalLabel">Xác nhận xóa</h2>
                    <p class="small mb-4" style="color: var(--text-secondary); line-height: 1.65;">
                        Bạn có chắc chắn muốn xóa lời chúc của <strong id="delete-wish-author" style="color: var(--gold-100);"></strong>? Hành động này không thể hoàn tác.
                    </p>
                    <div class="d-flex justify-content-center gap-2">
                        <button type="button" class="lx-btn lx-btn-ghost lx-btn-sm" data-bs-dismiss="modal">Hủy</button>
                        <button type="submit" class="lx-btn lx-btn-velvet lx-btn-sm">
                            <i class="bi bi-trash3"></i>
                            <span>Xóa vĩnh viễn</span>
                        </button>
                    </div>
                </div>
            </form>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="${pageContext.request.contextPath}/assets/js/christmas.js"></script>
</body>
</html>
