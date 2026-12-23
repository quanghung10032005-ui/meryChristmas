/* ==========================================================================
   Midnight Christmas Show 2026 (2-Minute Automatic Show - Style 1)
   Trigger: 00:00 25/12/2026 (GMT+7) | Preview: ?preview=noel
   ========================================================================== */

const SANTA_WISHES = [
    "Chúc bạn một mùa Giáng Sinh 2026 thật an lành, ấm áp bên gia đình và những người thương yêu! 🎄✨",
    "Mong mọi điều ước nhỏ bé trong tim bạn đêm Noel này đều sớm nở hoa thành hiện thực! 🌟",
    "Chúc bạn luôn giữ được nụ cười rạng rỡ, trái tim bình yên và thật nhiều sức khỏe trong năm mới! ❤️",
    "Ông già Noel gửi tặng bạn một túi đầy may mắn, niềm vui bất ngờ và những ngày đông không bao giờ lạnh! 🎅🎁",
    "Chúc công việc và học tập của bạn hanh thông rực rỡ, mọi dự định ấp ủ đều về đích thật đẹp! 🚀✨",
    "Giáng Sinh vui vẻ nhé! Mong mỗi sáng thức dậy bạn đều tìm thấy một lý do thật dễ thương để mỉm cười ☕❄️",
    "Chúc bạn có thật nhiều khoảnh khắc đáng nhớ, những cái ôm ấm áp và những cuộc hẹn đầy tiếng cười mùa lễ hội! 🔔",
    "Gửi tới bạn chút lấp lánh của đêm Giáng Sinh: hãy luôn tự tin, tỏa sáng và yêu thương bản thân thật nhiều nhé! 💫",
    "Chúc ví luôn rủng rỉnh, tâm luôn an nhiên, đi đâu cũng gặp người tử tế và chuyện lành ghé thăm! 🎁🍀",
    "Mong tiếng chuông Giáng Sinh mang đi hết mọi muộn phiền năm cũ và mở ra một chương mới ngập tràn hạnh phúc! 🎶",
    "Chúc bạn mùa đông này luôn có người cùng uống cacao nóng, ngắm đèn lung linh và sẻ chia mọi buồn vui! 🧣❤️",
    "Merry Christmas 2026! Cảm ơn bạn đã ghé thăm cây thông nhỏ này — chúc bạn luôn bình an và hạnh phúc! 🎄🌟"
];

(function () {
    'use strict';

    const MIDNIGHT_TIME = new Date('2026-12-25T00:00:00+07:00').getTime();
    const END_TIME = new Date('2026-12-26T00:00:00+07:00').getTime();
    const SHOW_DURATION_MS = 120000; // 2 minutes
    const COUNTDOWN_SECONDS = 5;
    const SESSION_KEY = 'noel2026_midnight_show_played';

    const GIFT_PALETTES = [
        { box: '#DC2626', dark: '#991B1B', ribbon: '#FDE047', chuteA: '#EF4444', chuteB: '#FFFBEB' },
        { box: '#16A34A', dark: '#14532D', ribbon: '#FBBF24', chuteA: '#F59E0B', chuteB: '#FFFBEB' },
        { box: '#2563EB', dark: '#1E3A8A', ribbon: '#FDE047', chuteA: '#38BDF8', chuteB: '#F8FAFC' },
        { box: '#9333EA', dark: '#581C87', ribbon: '#F5DFAA', chuteA: '#C084FC', chuteB: '#FFFBEB' },
        { box: '#D97706', dark: '#92400E', ribbon: '#FEF3C7', chuteA: '#DC2626', chuteB: '#FEF08A' }
    ];

    const FIREWORK_TYPES = ['circle', 'heart', 'star', 'willow'];
    const FIREWORK_COLORS = ['#FDE047', '#FB7185', '#38BDF8', '#4ADE80', '#C084FC', '#F97316', '#FFFBEB'];

    const TEASER_HINTS = [
        '🔒 Bí mật chưa tới giờ mở! Quay lại đúng 00:00 ngày 25/12 nhé...',
        '👀 Đừng lắc nữa, sắp lộ rồi! Bật mí nhỏ: Nhớ ngước nhìn lên bầu trời lúc giao thừa Giáng sinh.',
        '🤫 Gợi ý cuối thôi nhé: Sẽ có thứ gì đó bay ngang qua và thả quà từ trên trời xuống — chỉ diễn ra đúng 2 phút thôi!'
    ];

    const REMINDER_EVENT = {
        startUtc: '20261224T165500Z',
        endUtc: '20261224T170500Z',
        title: '🎁 Mở bí mật Giáng sinh 00:00',
        note: 'Nhớ mở đúng 00:00 ngày 25/12 để xem điều bất ngờ nhé!'
    };

    let preShowTimer = null;
    let activeTeaser = null;

    function isPreviewMode() {
        try {
            return new URLSearchParams(window.location.search).get('preview') === 'noel';
        } catch (e) {
            return false;
        }
    }

    function hasPlayedInSession() {
        try {
            return window.sessionStorage.getItem(SESSION_KEY) === '1';
        } catch (e) {
            return false;
        }
    }

    function markPlayedInSession() {
        try {
            window.sessionStorage.setItem(SESSION_KEY, '1');
        } catch (e) {
            // Ignore storage restrictions
        }
    }

    function isAppleMobileDevice() {
        const ua = navigator.userAgent || '';
        const isClassicIOS = /iPhone|iPad|iPod/i.test(ua);
        const isModernIPadOS = navigator.platform === 'MacIntel' && navigator.maxTouchPoints > 1;
        return isClassicIOS || isModernIPadOS;
    }

    function escapeIcsText(str) {
        return String(str || '')
            .replace(/\\/g, '\\\\')
            .replace(/;/g, '\\;')
            .replace(/,/g, '\\,')
            .replace(/\r?\n/g, '\\n');
    }

    function triggerCalendarReminder() {
        const pageUrl = window.location.origin + window.location.pathname;
        const detailsText = REMINDER_EVENT.note + '\n' + pageUrl;

        if (isAppleMobileDevice()) {
            const stamp = new Date().toISOString().replace(/[-:]/g, '').replace(/\.\d{3}Z$/, 'Z');
            const icsLines = [
                'BEGIN:VCALENDAR',
                'VERSION:2.0',
                'PRODID:-//Noel26//Mystery Christmas Reminder//VI',
                'CALSCALE:GREGORIAN',
                'METHOD:PUBLISH',
                'BEGIN:VEVENT',
                'UID:noel2026-mystery-0000@christmas-greeting-web',
                'DTSTAMP:' + stamp,
                'DTSTART:' + REMINDER_EVENT.startUtc,
                'DTEND:' + REMINDER_EVENT.endUtc,
                'SUMMARY:' + escapeIcsText(REMINDER_EVENT.title),
                'DESCRIPTION:' + escapeIcsText(detailsText),
                'LOCATION:' + escapeIcsText(pageUrl),
                'URL:' + pageUrl,
                'BEGIN:VALARM',
                'ACTION:DISPLAY',
                'TRIGGER:PT0M',
                'DESCRIPTION:' + escapeIcsText(REMINDER_EVENT.title),
                'END:VALARM',
                'END:VEVENT',
                'END:VCALENDAR'
            ];
            const blob = new Blob([icsLines.join('\r\n')], { type: 'text/calendar;charset=utf-8' });
            const blobUrl = URL.createObjectURL(blob);
            const link = document.createElement('a');
            link.href = blobUrl;
            link.download = 'mo-bi-mat-giang-sinh-2026.ics';
            document.body.appendChild(link);
            link.click();
            link.remove();
            window.setTimeout(function () {
                URL.revokeObjectURL(blobUrl);
            }, 5000);
            return;
        }

        const gcalParams = new URLSearchParams({
            action: 'TEMPLATE',
            text: REMINDER_EVENT.title,
            dates: REMINDER_EVENT.startUtc + '/' + REMINDER_EVENT.endUtc,
            details: detailsText,
            location: pageUrl
        });
        window.open(
            'https://calendar.google.com/calendar/render?' + gcalParams.toString(),
            '_blank',
            'noopener,noreferrer'
        );
    }

    function createLockedMysteryTeaser() {
        let destroyed = false;
        let tapCount = 0;
        let tickInterval = null;
        let teaserAudioCtx = null;

        document.body.classList.add('ms-teaser-active');

        const wrap = document.createElement('div');
        wrap.id = 'ms-teaser-wrap';
        wrap.className = 'ms-teaser-wrap';

        // Hint Popover
        const popover = document.createElement('div');
        popover.className = 'ms-teaser-popover';
        popover.setAttribute('role', 'dialog');
        popover.setAttribute('aria-label', 'Gợi ý hộp quà bí mật');

        const popHead = document.createElement('div');
        popHead.className = 'ms-teaser-popover-head';

        const stepBadge = document.createElement('span');
        stepBadge.className = 'ms-teaser-step-badge';
        stepBadge.textContent = '🔒 Bí mật 00:00';

        const closeBtn = document.createElement('button');
        closeBtn.type = 'button';
        closeBtn.className = 'ms-teaser-close';
        closeBtn.setAttribute('aria-label', 'Đóng gợi ý');
        closeBtn.textContent = '×';

        popHead.appendChild(stepBadge);
        popHead.appendChild(closeBtn);

        const hintText = document.createElement('p');
        hintText.className = 'ms-teaser-hint';

        const remindBtn = document.createElement('button');
        remindBtn.type = 'button';
        remindBtn.className = 'ms-teaser-remind-btn';
        remindBtn.textContent = '⏰ Nhắc mình lúc 23:55';

        popover.appendChild(popHead);
        popover.appendChild(hintText);
        popover.appendChild(remindBtn);

        // Locked Gift Pill Button
        const pill = document.createElement('button');
        pill.type = 'button';
        pill.className = 'ms-teaser-pill';
        pill.setAttribute('aria-label', 'Hộp quà bí mật đang bị khóa — chạm để xem gợi ý');
        pill.setAttribute('aria-expanded', 'false');

        const iconSpan = document.createElement('span');
        iconSpan.className = 'ms-teaser-icon';
        iconSpan.setAttribute('aria-hidden', 'true');
        iconSpan.textContent = '🎁🔒';

        const textCol = document.createElement('span');
        textCol.className = 'ms-teaser-text';

        const labelSpan = document.createElement('span');
        labelSpan.className = 'ms-teaser-label';
        labelSpan.textContent = 'Bí mật mở sau';

        const timeSpan = document.createElement('span');
        timeSpan.className = 'ms-teaser-time';
        timeSpan.textContent = '--:--:--';

        textCol.appendChild(labelSpan);
        textCol.appendChild(timeSpan);
        pill.appendChild(iconSpan);
        pill.appendChild(textCol);

        wrap.appendChild(popover);
        wrap.appendChild(pill);
        document.body.appendChild(wrap);

        function pad2(n) {
            return n < 10 ? '0' + n : String(n);
        }

        function updateCountdownText() {
            if (destroyed) return;
            const remainingMs = MIDNIGHT_TIME - Date.now();
            if (remainingMs <= COUNTDOWN_SECONDS * 1000) {
                destroyTeaser(true);
                return;
            }
            const totalSec = Math.max(0, Math.floor(remainingMs / 1000));
            const days = Math.floor(totalSec / 86400);
            const hours = Math.floor((totalSec % 86400) / 3600);
            const minutes = Math.floor((totalSec % 3600) / 60);
            const seconds = totalSec % 60;

            const hms = pad2(hours) + ':' + pad2(minutes) + ':' + pad2(seconds);
            timeSpan.textContent = days > 0 ? (days + ' ngày ' + hms) : hms;
        }

        function playLockClickSound() {
            try {
                const AudioCtx = window.AudioContext || window.webkitAudioContext;
                if (!AudioCtx) return;
                if (!teaserAudioCtx) teaserAudioCtx = new AudioCtx();
                if (teaserAudioCtx.state === 'suspended') {
                    teaserAudioCtx.resume().catch(function () {});
                }
                if (teaserAudioCtx.state !== 'running') return;

                const now = teaserAudioCtx.currentTime;
                // Crisp metallic lock rattle (two quick high taps)
                [0, 0.075].forEach(function (offset, idx) {
                    const osc = teaserAudioCtx.createOscillator();
                    const gain = teaserAudioCtx.createGain();
                    osc.type = 'triangle';
                    osc.frequency.setValueAtTime(idx === 0 ? 740 : 980, now + offset);
                    gain.gain.setValueAtTime(0.0001, now + offset);
                    gain.gain.exponentialRampToValueAtTime(0.045, now + offset + 0.01);
                    gain.gain.exponentialRampToValueAtTime(0.0001, now + offset + 0.11);
                    osc.connect(gain);
                    gain.connect(teaserAudioCtx.destination);
                    osc.start(now + offset);
                    osc.stop(now + offset + 0.13);
                });
            } catch (e) {
                // Gracefully ignore if browser restricts audio
            }
        }

        function closePopover() {
            popover.classList.remove('is-open');
            pill.setAttribute('aria-expanded', 'false');
        }

        function handlePillClick(e) {
            e.stopPropagation();
            if (destroyed) return;

            tapCount++;
            const tierIndex = Math.min(tapCount - 1, TEASER_HINTS.length - 1);
            stepBadge.textContent = '🔒 Gợi ý ' + (tierIndex + 1) + '/3';
            hintText.textContent = TEASER_HINTS[tierIndex];

            // Retrigger crisp rattle shake animation
            pill.classList.remove('is-shaking');
            void pill.offsetWidth;
            pill.classList.add('is-shaking');

            playLockClickSound();
            popover.classList.add('is-open');
            pill.setAttribute('aria-expanded', 'true');
        }

        function handleOutsideClick(e) {
            if (destroyed || !popover.classList.contains('is-open')) return;
            if (!wrap.contains(e.target)) {
                closePopover();
            }
        }

        function handleEscapeKey(e) {
            if (e.key === 'Escape' && popover.classList.contains('is-open')) {
                closePopover();
            }
        }

        pill.addEventListener('click', handlePillClick);
        closeBtn.addEventListener('click', function (e) {
            e.stopPropagation();
            closePopover();
        });
        remindBtn.addEventListener('click', function (e) {
            e.stopPropagation();
            triggerCalendarReminder();
        });
        document.addEventListener('click', handleOutsideClick);
        document.addEventListener('keydown', handleEscapeKey);

        updateCountdownText();
        tickInterval = window.setInterval(updateCountdownText, 1000);

        function destroyTeaser(smooth) {
            if (destroyed) return;
            destroyed = true;

            if (tickInterval) {
                window.clearInterval(tickInterval);
                tickInterval = null;
            }
            document.removeEventListener('click', handleOutsideClick);
            document.removeEventListener('keydown', handleEscapeKey);
            document.body.classList.remove('ms-teaser-active');

            if (teaserAudioCtx && typeof teaserAudioCtx.close === 'function') {
                try { teaserAudioCtx.close(); } catch (e) {}
                teaserAudioCtx = null;
            }

            if (smooth) {
                wrap.classList.add('ms-teaser-hiding');
                window.setTimeout(function () {
                    if (wrap.parentNode) wrap.parentNode.removeChild(wrap);
                }, 580);
            } else if (wrap.parentNode) {
                wrap.parentNode.removeChild(wrap);
            }
        }

        return { destroy: destroyTeaser };
    }

    function boot() {
        const preview = isPreviewMode();
        if (preview) {
            startMidnightShow({ withCountdown: true, preview: true });
            return;
        }

        const now = Date.now();
        if (now >= END_TIME) {
            return;
        }

        if (now >= MIDNIGHT_TIME) {
            if (!hasPlayedInSession()) {
                markPlayedInSession();
                startMidnightShow({ withCountdown: false, preview: false });
            }
            return;
        }

        // Before 23:59:55 on 24/12/2026: display Locked Mystery Gift Pill with countdown & 3-tier hints
        if (now < MIDNIGHT_TIME - COUNTDOWN_SECONDS * 1000) {
            activeTeaser = createLockedMysteryTeaser();
        }

        // Before 00:00 on 25/12/2026: monitor wall clock safely without 32-bit timeout overflow
        function checkBeforeMidnight() {
            const current = Date.now();
            if (current >= END_TIME) {
                if (activeTeaser) {
                    activeTeaser.destroy(true);
                    activeTeaser = null;
                }
                return;
            }
            if (current >= MIDNIGHT_TIME - COUNTDOWN_SECONDS * 1000) {
                if (activeTeaser) {
                    activeTeaser.destroy(true);
                    activeTeaser = null;
                }
                markPlayedInSession();
                startMidnightShow({
                    withCountdown: current < MIDNIGHT_TIME,
                    preview: false,
                    syncToMidnight: current < MIDNIGHT_TIME
                });
                return;
            }

            const remainingToCountdown = (MIDNIGHT_TIME - COUNTDOWN_SECONDS * 1000) - current;
            const nextDelay = remainingToCountdown > 60000 ? 30000 : Math.min(1000, Math.max(200, remainingToCountdown));
            preShowTimer = window.setTimeout(checkBeforeMidnight, nextDelay);
        }

        checkBeforeMidnight();
    }

    function buildSantaSleighSvg() {
        return (
            '<svg viewBox="0 0 220 84" xmlns="http://www.w3.org/2000/svg" aria-hidden="true">' +
            '<defs>' +
            '<filter id="msNoseGlow" x="-80%" y="-80%" width="260%" height="260%">' +
            '<feGaussianBlur stdDeviation="2.5" result="b"/>' +
            '<feMerge><feMergeNode in="b"/><feMergeNode in="SourceGraphic"/></feMerge>' +
            '</filter>' +
            '</defs>' +
            // Golden reins connecting sleigh to both reindeer (facing RIGHT by default)
            '<path d="M84 44 Q124 40 184 36" fill="none" stroke="#FDE047" stroke-width="1.4" opacity="0.88"/>' +
            '<path d="M84 47 Q118 48 148 42" fill="none" stroke="#FBBF24" stroke-width="1.1" opacity="0.72"/>' +
            // Sleigh & Santa (left rear)
            '<g transform="translate(8, 22)">' +
            // Gift sack
            '<ellipse cx="22" cy="24" rx="12" ry="13" fill="#991B1B" stroke="#FBBF24" stroke-width="1.2"/>' +
            '<rect x="14" y="10" width="8" height="8" rx="1.5" fill="#FDE047"/>' +
            '<circle cx="26" cy="12" r="4.5" fill="#16A34A"/>' +
            // Santa body & head
            '<circle cx="44" cy="24" r="9.5" fill="#DC2626"/>' +
            '<circle cx="46" cy="13" r="5.5" fill="#FDE2C4"/>' +
            '<path d="M42 15 Q47 22 52 16 Z" fill="#FFFFFF"/>' +
            '<path d="M51 11 Q44 1 35 8 L41 12 Z" fill="#DC2626"/>' +
            '<circle cx="34.5" cy="8.5" r="2.2" fill="#FFFFFF"/>' +
            '<rect x="41" y="10" width="10.5" height="2.6" rx="1.3" fill="#FFFFFF"/>' +
            // Crimson sleigh body & gold runner
            '<path d="M8 18 C6 28, 10 38, 20 38 L66 38 C76 38, 82 32, 76 26 C70 28, 64 31, 56 31 L20 31 Z" fill="#B91C1C" stroke="#FBBF24" stroke-width="1.6"/>' +
            '<path d="M4 42 C18 47, 64 47, 82 40 C86 38, 86 34, 83 34" fill="none" stroke="#FDE047" stroke-width="2.6" stroke-linecap="round"/>' +
            '<path d="M24 38 L22 44 M58 38 L60 44" stroke="#FDE047" stroke-width="2"/>' +
            '</g>' +
            // Back Reindeer (middle)
            '<g transform="translate(120, 26) scale(0.95)">' +
            '<path d="M8 22 Q20 17 34 20 Q39 24 35 29 L11 29 Q5 26 8 22 Z" fill="#7C4A22"/>' +
            '<path d="M31 22 L39 10 L44 12 L37 25 Z" fill="#7C4A22"/>' +
            '<ellipse cx="44" cy="12" rx="5.5" ry="3.5" fill="#8B5A2B"/>' +
            '<path d="M40 9 L37 0 M39 5 L44 2 M42 8 L46 0" stroke="#E8C87E" stroke-width="1.4" stroke-linecap="round"/>' +
            '<path d="M12 28 L4 38 M17 28 L15 39 M29 28 L28 39 M33 28 L41 37" stroke="#5C3517" stroke-width="2.2" stroke-linecap="round"/>' +
            '</g>' +
            // Lead Reindeer — Rudolph with glowing red nose!
            '<g transform="translate(164, 20)">' +
            '<path d="M8 22 Q20 17 34 20 Q39 24 35 29 L11 29 Q5 26 8 22 Z" fill="#9A5F2E"/>' +
            '<path d="M31 22 L39 10 L44 12 L37 25 Z" fill="#9A5F2E"/>' +
            '<ellipse cx="44" cy="12" rx="5.8" ry="3.6" fill="#A66834"/>' +
            '<path d="M40 9 L37 0 M39 5 L44 2 M42 8 L46 0" stroke="#F5DFAA" stroke-width="1.5" stroke-linecap="round"/>' +
            '<path d="M12 28 L4 38 M17 28 L15 39 M29 28 L28 39 M33 28 L42 36" stroke="#6E421E" stroke-width="2.2" stroke-linecap="round"/>' +
            '<circle cx="50.5" cy="12.5" r="3" fill="#EF4444" filter="url(#msNoseGlow)"/>' +
            '</g>' +
            '</svg>'
        );
    }

    function buildParachuteGiftSvg(palette) {
        return (
            '<svg viewBox="0 0 72 94" xmlns="http://www.w3.org/2000/svg" aria-hidden="true">' +
            // Parachute canopy
            '<path d="M8 32 C8 12, 64 12, 64 32 Q50 26, 36 32 Q22 26, 8 32 Z" fill="' + palette.chuteA + '" stroke="#FEF3C7" stroke-width="1.2"/>' +
            '<path d="M22 30 C22 15, 50 15, 50 30 Q36 25, 22 30 Z" fill="' + palette.chuteB + '" opacity="0.92"/>' +
            // Parachute cords
            '<path d="M11 32 L26 56 M24 29 L31 56 M48 29 L41 56 M61 32 L46 56" stroke="rgba(254,243,199,0.78)" stroke-width="1.1"/>' +
            // Gift box body
            '<rect x="18" y="56" width="36" height="30" rx="4" fill="' + palette.box + '" stroke="rgba(255,250,235,0.45)" stroke-width="1"/>' +
            '<rect x="40" y="56" width="14" height="30" rx="3" fill="' + palette.dark + '" opacity="0.5"/>' +
            // Gift lid
            '<rect x="15" y="51" width="42" height="8" rx="2.5" fill="' + palette.box + '" stroke="#FEF3C7" stroke-width="0.9"/>' +
            // Ribbons & bow
            '<rect x="33" y="51" width="6" height="35" fill="' + palette.ribbon + '"/>' +
            '<rect x="18" y="68" width="36" height="5" fill="' + palette.ribbon + '"/>' +
            '<ellipse cx="30" cy="48" rx="6" ry="3.2" transform="rotate(-18 30 48)" fill="none" stroke="' + palette.ribbon + '" stroke-width="2.2"/>' +
            '<ellipse cx="42" cy="48" rx="6" ry="3.2" transform="rotate(18 42 48)" fill="none" stroke="' + palette.ribbon + '" stroke-width="2.2"/>' +
            '<circle cx="36" cy="50" r="2.6" fill="#FFFBEB"/>' +
            '</svg>'
        );
    }

    function startMidnightShow(options) {
        if (document.getElementById('ms-root')) return;

        const isMobile = window.innerWidth < 640;

        // State flags & handles for complete cleanup
        let destroyed = false;
        let showRunning = false;
        let spawningActive = false;
        let rafId = null;
        let lastFrameTime = performance.now();
        let showEndTimer = null;
        let autoFireworkTimer = null;
        let giftSpawnTimer = null;
        let countdownTimer = null;
        let forceCleanupTimer = null;
        let audioCtx = null;
        let lastWishIndex = -1;

        // Canvas entities
        const rockets = [];
        const particles = [];
        const goldSnow = [];
        const fallingGifts = [];

        let width = window.innerWidth;
        let height = window.innerHeight;

        // Build Root DOM cleanly
        const root = document.createElement('div');
        root.id = 'ms-root';
        root.className = 'ms-root';

        const auroraEl = document.createElement('div');
        auroraEl.className = 'ms-aurora';
        auroraEl.setAttribute('aria-hidden', 'true');
        const wave1 = document.createElement('div');
        wave1.className = 'ms-aurora-wave ms-aurora-wave-1';
        const wave2 = document.createElement('div');
        wave2.className = 'ms-aurora-wave ms-aurora-wave-2';
        auroraEl.appendChild(wave1);
        auroraEl.appendChild(wave2);

        const canvas = document.createElement('canvas');
        canvas.className = 'ms-canvas';
        canvas.setAttribute('aria-hidden', 'true');
        const ctx = canvas.getContext('2d');

        const santaLayer = document.createElement('div');
        santaLayer.className = 'ms-santa-layer';
        santaLayer.setAttribute('aria-hidden', 'true');
        const santaActor = document.createElement('div');
        santaActor.className = 'ms-santa-actor';
        santaActor.innerHTML = buildSantaSleighSvg(); // Static internal SVG only, zero user input
        santaLayer.appendChild(santaActor);

        const giftsLayer = document.createElement('div');
        giftsLayer.className = 'ms-gifts-layer';

        // Countdown container
        const countdownWrap = document.createElement('div');
        countdownWrap.className = 'ms-countdown';
        const countdownNum = document.createElement('div');
        countdownNum.className = 'ms-countdown-num';
        const countdownSub = document.createElement('div');
        countdownSub.className = 'ms-countdown-sub';
        countdownSub.textContent = 'Sắp bước sang Giáng sinh 2026...';
        countdownWrap.appendChild(countdownNum);
        countdownWrap.appendChild(countdownSub);

        // Top celebration banner
        const banner = document.createElement('div');
        banner.className = 'ms-banner';
        banner.setAttribute('role', 'status');
        const bannerTitle = document.createElement('div');
        bannerTitle.className = 'ms-banner-title';
        bannerTitle.textContent = 'Merry Christmas 2026! ✨';
        const bannerSub = document.createElement('div');
        bannerSub.className = 'ms-banner-sub';
        bannerSub.textContent = 'Chúc bạn một mùa Giáng Sinh an lành, ấm áp — chạm bầu trời để bắn pháo hoa & bắt hộp quà rơi!';
        const closeBannerBtn = document.createElement('button');
        closeBannerBtn.type = 'button';
        closeBannerBtn.className = 'ms-banner-close';
        closeBannerBtn.setAttribute('aria-label', 'Đóng màn trình diễn Giáng sinh');
        closeBannerBtn.textContent = '×';
        banner.appendChild(bannerTitle);
        banner.appendChild(bannerSub);
        banner.appendChild(closeBannerBtn);

        // Compact wish popup for falling parachute gifts
        const wishPopup = document.createElement('div');
        wishPopup.className = 'ms-wish-popup';
        wishPopup.setAttribute('role', 'dialog');
        wishPopup.setAttribute('aria-label', 'Lời chúc từ hộp quà Giáng sinh');
        const popupBadge = document.createElement('div');
        popupBadge.className = 'ms-wish-popup-badge';
        popupBadge.textContent = '🎁 Quà Từ Ông Già Noel';
        const popupText = document.createElement('p');
        popupText.className = 'ms-wish-popup-text';
        const popupCloseBtn = document.createElement('button');
        popupCloseBtn.type = 'button';
        popupCloseBtn.className = 'ms-wish-popup-btn';
        popupCloseBtn.textContent = 'Đóng lời chúc';
        wishPopup.appendChild(popupBadge);
        wishPopup.appendChild(popupText);
        wishPopup.appendChild(popupCloseBtn);

        root.appendChild(auroraEl);
        root.appendChild(canvas);
        root.appendChild(santaLayer);
        root.appendChild(giftsLayer);
        root.appendChild(countdownWrap);
        root.appendChild(banner);
        root.appendChild(wishPopup);
        document.body.appendChild(root);

        // Subtle golden glitter snow particles
        const snowCount = isMobile ? 16 : 28;
        function createGoldFlake(randomY) {
            return {
                x: Math.random() * width,
                y: randomY ? Math.random() * height : -8,
                r: 1.1 + Math.random() * 1.7,
                vy: 0.45 + Math.random() * 0.65,
                phase: Math.random() * Math.PI * 2,
                alpha: 0.35 + Math.random() * 0.45
            };
        }

        function resizeCanvas() {
            width = window.innerWidth;
            height = window.innerHeight;
            const dpr = Math.min(window.devicePixelRatio || 1, 2);
            canvas.width = Math.floor(width * dpr);
            canvas.height = Math.floor(height * dpr);
            canvas.style.width = width + 'px';
            canvas.style.height = height + 'px';
            if (ctx) ctx.setTransform(dpr, 0, 0, dpr, 0, 0);
        }

        resizeCanvas();
        for (let i = 0; i < snowCount; i++) {
            goldSnow.push(createGoldFlake(true));
        }

        // Gentle Web Audio Bell Chime (Gracefully ignored if browser blocks audio)
        function playBellChime(isCountdownTick) {
            try {
                const AudioCtx = window.AudioContext || window.webkitAudioContext;
                if (!AudioCtx) return;
                if (!audioCtx) audioCtx = new AudioCtx();
                if (audioCtx.state === 'suspended') {
                    audioCtx.resume().catch(function () {});
                }
                if (audioCtx.state !== 'running') return;

                const now = audioCtx.currentTime;
                const notes = isCountdownTick ? [880] : [1046.5, 1318.5, 1567.98];
                notes.forEach(function (freq, idx) {
                    const osc = audioCtx.createOscillator();
                    const gain = audioCtx.createGain();
                    osc.type = 'sine';
                    const start = now + idx * 0.065;
                    osc.frequency.setValueAtTime(freq, start);
                    gain.gain.setValueAtTime(0.0001, start);
                    gain.gain.exponentialRampToValueAtTime(isCountdownTick ? 0.045 : 0.06, start + 0.015);
                    gain.gain.exponentialRampToValueAtTime(0.0001, start + (isCountdownTick ? 0.22 : 0.55));
                    osc.connect(gain);
                    gain.connect(audioCtx.destination);
                    osc.start(start);
                    osc.stop(start + (isCountdownTick ? 0.25 : 0.6));
                });
            } catch (e) {
                // Silently ignore blocked audio
            }
        }

        // Santa Sleigh Motion State (Wave sweeps left <-> right across entire 2 minutes)
        const santaState = {
            x: -240,
            y: Math.max(96, height * 0.2),
            dir: 1, // 1: moving right, -1: moving left
            speed: isMobile ? 105 : 155,
            wavePhase: 0,
            baseY: Math.max(104, height * 0.22),
            sparkTimer: 0
        };

        // Firework Launcher & 4 Burst Geometries
        function launchRocket(targetX, targetY, forcedType) {
            const tx = typeof targetX === 'number'
                ? Math.max(40, Math.min(width - 40, targetX))
                : width * (0.14 + Math.random() * 0.72);
            const ty = typeof targetY === 'number'
                ? Math.max(60, Math.min(height * 0.72, targetY))
                : height * (0.14 + Math.random() * 0.38);

            const sx = tx + (Math.random() - 0.5) * 140;
            const sy = height + 12;
            const duration = 0.58 + Math.random() * 0.28;
            const type = forcedType || FIREWORK_TYPES[Math.floor(Math.random() * FIREWORK_TYPES.length)];
            const color = FIREWORK_COLORS[Math.floor(Math.random() * FIREWORK_COLORS.length)];

            rockets.push({
                sx: sx, sy: sy,
                x: sx, y: sy,
                tx: tx, ty: ty,
                elapsed: 0,
                duration: duration,
                type: type,
                color: color
            });
        }

        function pushParticle(p) {
            if (particles.length > (isMobile ? 420 : 720)) {
                particles.shift();
            }
            particles.push(p);
        }

        function burstFirework(x, y, type, baseColor) {
            const scale = isMobile ? 0.78 : 1.0;

            if (type === 'heart') {
                const count = isMobile ? 38 : 54;
                const heartColor = Math.random() > 0.4 ? '#FB7185' : '#F43F5E';
                for (let i = 0; i < count; i++) {
                    const t = (Math.PI * 2 * i) / count;
                    const hx = 16 * Math.pow(Math.sin(t), 3);
                    const hy = -(13 * Math.cos(t) - 5 * Math.cos(2 * t) - 2 * Math.cos(3 * t) - Math.cos(4 * t));
                    const speedFactor = 0.165 * scale * (0.94 + Math.random() * 0.12);
                    pushParticle({
                        x: x, y: y, px: x, py: y,
                        vx: hx * speedFactor,
                        vy: hy * speedFactor,
                        gravity: 0.032,
                        drag: 0.965,
                        r: 2.1 + Math.random() * 1.1,
                        alpha: 1,
                        decay: 0.013 + Math.random() * 0.006,
                        color: i % 5 === 0 ? '#FEF08A' : heartColor,
                        twinkle: true
                    });
                }
                return;
            }

            if (type === 'star') {
                const points = 5;
                const vertices = [];
                const outerR = 3.6 * scale;
                const innerR = 1.55 * scale;
                for (let k = 0; k < points * 2; k++) {
                    const angle = -Math.PI / 2 + (k * Math.PI) / points;
                    const rad = k % 2 === 0 ? outerR : innerR;
                    vertices.push({ vx: Math.cos(angle) * rad, vy: Math.sin(angle) * rad });
                }
                const perEdge = isMobile ? 4 : 6;
                for (let k = 0; k < vertices.length; k++) {
                    const a = vertices[k];
                    const b = vertices[(k + 1) % vertices.length];
                    for (let s = 0; s < perEdge; s++) {
                        const frac = s / perEdge;
                        const vx = (a.vx + (b.vx - a.vx) * frac) * (0.95 + Math.random() * 0.1);
                        const vy = (a.vy + (b.vy - a.vy) * frac) * (0.95 + Math.random() * 0.1);
                        pushParticle({
                            x: x, y: y, px: x, py: y,
                            vx: vx, vy: vy,
                            gravity: 0.03,
                            drag: 0.968,
                            r: 2.0 + Math.random() * 1.0,
                            alpha: 1,
                            decay: 0.013 + Math.random() * 0.006,
                            color: s === 0 ? '#FFFFFF' : '#FDE047',
                            twinkle: true
                        });
                    }
                }
                return;
            }

            if (type === 'willow') {
                const count = isMobile ? 34 : 52;
                for (let i = 0; i < count; i++) {
                    const angle = (Math.PI * 2 * i) / count + (Math.random() - 0.5) * 0.16;
                    const speed = (1.6 + Math.random() * 2.5) * scale;
                    pushParticle({
                        x: x, y: y, px: x, py: y,
                        vx: Math.cos(angle) * speed,
                        vy: Math.sin(angle) * speed - 0.5,
                        gravity: 0.068,
                        drag: 0.982,
                        r: 1.9 + Math.random() * 1.0,
                        alpha: 1,
                        decay: 0.009 + Math.random() * 0.005,
                        color: i % 3 === 0 ? '#FFFBEB' : '#F5C563',
                        willow: true,
                        twinkle: true
                    });
                }
                return;
            }

            // Default: 'circle' lush radial holiday burst
            const count = isMobile ? 36 : 54;
            const secondColor = FIREWORK_COLORS[Math.floor(Math.random() * FIREWORK_COLORS.length)];
            for (let i = 0; i < count; i++) {
                const angle = (Math.PI * 2 * i) / count + (Math.random() - 0.5) * 0.12;
                const speed = (1.5 + Math.random() * 2.7) * scale;
                pushParticle({
                    x: x, y: y, px: x, py: y,
                    vx: Math.cos(angle) * speed,
                    vy: Math.sin(angle) * speed,
                    gravity: 0.045,
                    drag: 0.962,
                    r: 1.8 + Math.random() * 1.3,
                    alpha: 1,
                    decay: 0.014 + Math.random() * 0.007,
                    color: i % 2 === 0 ? baseColor : secondColor,
                    twinkle: i % 3 === 0
                });
            }
        }

        function emitBurstSparks(x, y, count) {
            for (let i = 0; i < count; i++) {
                const angle = Math.random() * Math.PI * 2;
                const speed = 0.8 + Math.random() * 2.6;
                pushParticle({
                    x: x, y: y, px: x, py: y,
                    vx: Math.cos(angle) * speed,
                    vy: Math.sin(angle) * speed - 0.6,
                    gravity: 0.045,
                    drag: 0.96,
                    r: 1.6 + Math.random() * 1.4,
                    alpha: 1,
                    decay: 0.02 + Math.random() * 0.012,
                    color: i % 2 === 0 ? '#FEF08A' : '#FB7185',
                    twinkle: true
                });
            }
        }

        // Falling Parachute Gifts
        function pickRandomWish() {
            if (!SANTA_WISHES.length) return 'Chúc mừng Giáng Sinh 2026 an lành và hạnh phúc! 🎄';
            let idx = Math.floor(Math.random() * SANTA_WISHES.length);
            if (SANTA_WISHES.length > 1 && idx === lastWishIndex) {
                idx = (idx + 1) % SANTA_WISHES.length;
            }
            lastWishIndex = idx;
            return SANTA_WISHES[idx];
        }

        function openWishPopup(text) {
            popupText.textContent = text;
            wishPopup.classList.add('is-open');
        }

        function closeWishPopup() {
            wishPopup.classList.remove('is-open');
        }

        function spawnParachuteGift() {
            if (!spawningActive || destroyed) return;
            const maxConcurrent = isMobile ? 3 : 4;
            if (fallingGifts.length >= maxConcurrent) return;

            const palette = GIFT_PALETTES[Math.floor(Math.random() * GIFT_PALETTES.length)];
            const btn = document.createElement('button');
            btn.type = 'button';
            btn.className = 'ms-gift-drop';
            btn.setAttribute('aria-label', 'Mở hộp quà Giáng sinh đang rơi');
            btn.innerHTML = buildParachuteGiftSvg(palette); // Static SVG only

            const margin = Math.max(40, width * 0.1);
            const gift = {
                el: btn,
                baseX: margin + Math.random() * Math.max(60, width - margin * 2 - 64),
                x: 0,
                y: -104,
                vy: (isMobile ? 46 : 54) + Math.random() * 20,
                swayAmp: 18 + Math.random() * 22,
                swaySpeed: 1.2 + Math.random() * 0.8,
                phase: Math.random() * Math.PI * 2,
                popped: false
            };
            gift.x = gift.baseX;
            btn.style.transform = 'translate3d(' + gift.x.toFixed(1) + 'px, ' + gift.y.toFixed(1) + 'px, 0)';

            btn.addEventListener('click', function (ev) {
                ev.stopPropagation();
                if (gift.popped || destroyed) return;
                gift.popped = true;
                btn.classList.add('ms-gift-popped');
                const rect = btn.getBoundingClientRect();
                emitBurstSparks(rect.left + rect.width / 2, rect.top + rect.height / 2, 18);
                playBellChime(false);
                openWishPopup(pickRandomWish());
                window.setTimeout(function () {
                    btn.remove();
                }, 380);
            });

            giftsLayer.appendChild(btn);
            fallingGifts.push(gift);
        }

        // Interactive Sky Click/Tap -> Launch Extra Firework at Pointer
        const IGNORE_CLICK_SELECTOR =
            'button, a, input, textarea, select, label, .modal, .modal-backdrop, ' +
            '.wish-anchor, .ms-gift-drop, .ms-wish-popup, .ms-banner-close, ' +
            'nav, .lx-navbar, .lx-hud-overlay-info, .lx-stage-bottom-bar';

        function handleSkyClick(e) {
            if (!spawningActive || destroyed) return;
            if (e.target && typeof e.target.closest === 'function' && e.target.closest(IGNORE_CLICK_SELECTOR)) {
                return;
            }
            launchRocket(e.clientX, e.clientY);
        }

        function handleKeydown(e) {
            if (e.key === 'Escape' && wishPopup.classList.contains('is-open')) {
                closeWishPopup();
            }
        }

        // Main Animation Loop (Transparent clearRect every frame!)
        function renderFrame(now) {
            if (destroyed) return;
            const dt = Math.min(0.05, Math.max(0.008, (now - lastFrameTime) / 1000));
            lastFrameTime = now;

            if (ctx) {
                ctx.clearRect(0, 0, width, height);

                // 1. Subtle golden shimmer snowflakes
                if (showRunning) {
                    for (let i = 0; i < goldSnow.length; i++) {
                        const f = goldSnow[i];
                        f.y += f.vy;
                        f.phase += 0.025;
                        f.x += Math.sin(f.phase) * 0.45;
                        if (f.y > height + 10) {
                            if (spawningActive) {
                                goldSnow[i] = createGoldFlake(false);
                            } else {
                                f.alpha = Math.max(0, f.alpha - 0.02);
                            }
                            continue;
                        }
                        if (!spawningActive) {
                            f.alpha = Math.max(0, f.alpha - 0.008);
                        }
                        if (f.alpha > 0.01) {
                            const shimmer = f.alpha * (0.65 + 0.35 * Math.sin(f.phase * 2));
                            ctx.beginPath();
                            ctx.fillStyle = 'rgba(253, 224, 130, ' + shimmer.toFixed(3) + ')';
                            ctx.arc(f.x, f.y, f.r, 0, Math.PI * 2);
                            ctx.fill();
                        }
                    }
                }

                // 2. Flying Santa Sleigh + Wave Path + Canvas Stardust Trail
                if (showRunning && spawningActive) {
                    santaState.wavePhase += dt * 1.9;
                    santaState.x += santaState.dir * santaState.speed * dt;
                    santaState.y = santaState.baseY + Math.sin(santaState.wavePhase) * (isMobile ? 26 : 42);

                    const actorWidth = santaActor.offsetWidth || 180;
                    if (santaState.dir === 1 && santaState.x > width + 80) {
                        santaState.dir = -1;
                        santaState.baseY = Math.max(96, Math.min(height * 0.42, height * (0.16 + Math.random() * 0.22)));
                    } else if (santaState.dir === -1 && santaState.x < -actorWidth - 80) {
                        santaState.dir = 1;
                        santaState.baseY = Math.max(96, Math.min(height * 0.42, height * (0.16 + Math.random() * 0.22)));
                    }

                    const tilt = Math.cos(santaState.wavePhase) * 6 * santaState.dir;
                    santaActor.style.transform =
                        'translate3d(' + santaState.x.toFixed(1) + 'px, ' + santaState.y.toFixed(1) + 'px, 0) ' +
                        'scaleX(' + santaState.dir + ') rotate(' + (tilt * santaState.dir).toFixed(1) + 'deg)';

                    // Emit twinkling golden stardust trail behind the sleigh
                    santaState.sparkTimer += dt;
                    if (santaState.sparkTimer >= 0.045) {
                        santaState.sparkTimer = 0;
                        const tailX = santaState.dir === 1 ? santaState.x + 16 : santaState.x + actorWidth - 16;
                        const tailY = santaState.y + (santaActor.offsetHeight || 68) * 0.62;
                        pushParticle({
                            x: tailX + (Math.random() - 0.5) * 10,
                            y: tailY + (Math.random() - 0.5) * 10,
                            px: tailX, py: tailY,
                            vx: -santaState.dir * (0.4 + Math.random() * 0.8),
                            vy: (Math.random() - 0.35) * 0.65,
                            gravity: 0.015,
                            drag: 0.97,
                            r: 1.3 + Math.random() * 1.6,
                            alpha: 0.92,
                            decay: 0.024 + Math.random() * 0.012,
                            color: Math.random() > 0.3 ? '#FDE047' : '#FFFBEB',
                            twinkle: true
                        });
                    }
                }

                // 3. Rising Firework Rockets
                for (let i = rockets.length - 1; i >= 0; i--) {
                    const rk = rockets[i];
                    rk.elapsed += dt;
                    const t = Math.min(1, rk.elapsed / rk.duration);
                    const easeOut = 1 - Math.pow(1 - t, 2.2);
                    const prevX = rk.x;
                    const prevY = rk.y;
                    rk.x = rk.sx + (rk.tx - rk.sx) * easeOut;
                    rk.y = rk.sy + (rk.ty - rk.sy) * easeOut;

                    // Rocket luminous trail
                    ctx.beginPath();
                    ctx.strokeStyle = 'rgba(254, 240, 138, 0.85)';
                    ctx.lineWidth = 2.2;
                    ctx.moveTo(prevX, prevY);
                    ctx.lineTo(rk.x, rk.y);
                    ctx.stroke();

                    ctx.beginPath();
                    ctx.fillStyle = '#FFFFFF';
                    ctx.arc(rk.x, rk.y, 2.4, 0, Math.PI * 2);
                    ctx.fill();

                    if (t >= 1) {
                        burstFirework(rk.tx, rk.ty, rk.type, rk.color);
                        rockets.splice(i, 1);
                    }
                }

                // 4. Firework & Stardust Particles
                for (let i = particles.length - 1; i >= 0; i--) {
                    const p = particles[i];
                    p.px = p.x;
                    p.py = p.y;
                    p.vx *= p.drag;
                    p.vy = p.vy * p.drag + p.gravity;
                    p.x += p.vx;
                    p.y += p.vy;
                    p.alpha -= p.decay;

                    if (p.alpha <= 0.01) {
                        particles.splice(i, 1);
                        continue;
                    }

                    const drawAlpha = p.twinkle
                        ? p.alpha * (0.65 + 0.35 * Math.sin(now * 0.025 + i))
                        : p.alpha;

                    ctx.save();
                    ctx.globalAlpha = Math.max(0, Math.min(1, drawAlpha));
                    if (p.willow) {
                        ctx.beginPath();
                        ctx.strokeStyle = p.color;
                        ctx.lineWidth = p.r;
                        ctx.lineCap = 'round';
                        ctx.moveTo(p.px - p.vx * 2.2, p.py - p.vy * 2.2);
                        ctx.lineTo(p.x, p.y);
                        ctx.stroke();
                    } else {
                        ctx.beginPath();
                        ctx.strokeStyle = p.color;
                        ctx.lineWidth = Math.max(1, p.r * 0.72);
                        ctx.moveTo(p.px, p.py);
                        ctx.lineTo(p.x, p.y);
                        ctx.stroke();

                        ctx.beginPath();
                        ctx.fillStyle = p.color;
                        ctx.arc(p.x, p.y, p.r, 0, Math.PI * 2);
                        ctx.fill();
                    }
                    ctx.restore();
                }
            }

            // 5. Update Falling Parachute Gift Boxes
            for (let i = fallingGifts.length - 1; i >= 0; i--) {
                const g = fallingGifts[i];
                if (g.popped) {
                    fallingGifts.splice(i, 1);
                    continue;
                }
                g.y += g.vy * dt;
                g.phase += g.swaySpeed * dt;
                g.x = g.baseX + Math.sin(g.phase) * g.swayAmp;
                const swingDeg = Math.cos(g.phase) * 9;
                g.el.style.transform =
                    'translate3d(' + g.x.toFixed(1) + 'px, ' + g.y.toFixed(1) + 'px, 0) ' +
                    'rotate(' + swingDeg.toFixed(1) + 'deg)';

                if (g.y > height + 40) {
                    g.el.remove();
                    fallingGifts.splice(i, 1);
                }
            }

            // Graceful wind-down check after 2 minutes expire
            if (showRunning && !spawningActive && rockets.length === 0 && particles.length === 0 && fallingGifts.length === 0) {
                destroyCompletely();
                return;
            }

            rafId = window.requestAnimationFrame(renderFrame);
        }

        function scheduleNextAutoFirework() {
            if (!spawningActive || destroyed) return;
            launchRocket();
            if (!isMobile && Math.random() > 0.62) {
                window.setTimeout(function () {
                    if (spawningActive && !destroyed) launchRocket();
                }, 260);
            }
            const delay = (isMobile ? 1200 : 880) + Math.random() * 820;
            autoFireworkTimer = window.setTimeout(scheduleNextAutoFirework, delay);
        }

        function scheduleNextGift() {
            if (!spawningActive || destroyed) return;
            spawnParachuteGift();
            const delay = (isMobile ? 4800 : 3800) + Math.random() * 2200;
            giftSpawnTimer = window.setTimeout(scheduleNextGift, delay);
        }

        function beginMainTwoMinuteShow() {
            if (destroyed || showRunning) return;
            showRunning = true;
            spawningActive = true;

            // Automatically switch single <audio id="bg-music"> to midnight track jingle1.mp3
            if (window.NoelMusic && typeof window.NoelMusic.switchToMidnightTrack === 'function') {
                window.NoelMusic.switchToMidnightTrack({
                    reason: (options && options.preview) ? 'preview' : 'midnight'
                });
            }

            countdownWrap.classList.remove('is-visible');
            auroraEl.classList.add('is-visible');
            banner.classList.add('is-visible');
            santaActor.classList.add('is-visible');

            // Opening celebration volley showcasing all 4 styles!
            launchRocket(width * 0.25, height * 0.26, 'circle');
            window.setTimeout(function () {
                if (spawningActive && !destroyed) launchRocket(width * 0.75, height * 0.26, 'heart');
            }, 300);
            window.setTimeout(function () {
                if (spawningActive && !destroyed) launchRocket(width * 0.5, height * 0.2, 'star');
            }, 620);
            window.setTimeout(function () {
                if (spawningActive && !destroyed) launchRocket(width * 0.38, height * 0.3, 'willow');
            }, 960);

            autoFireworkTimer = window.setTimeout(scheduleNextAutoFirework, 1400);
            giftSpawnTimer = window.setTimeout(scheduleNextGift, 1800);

            // End spawning cleanly after 120 seconds (2 minutes)
            showEndTimer = window.setTimeout(beginGracefulEnd, SHOW_DURATION_MS);
        }

        function beginGracefulEnd() {
            if (destroyed || !spawningActive) return;
            spawningActive = false;

            if (autoFireworkTimer) { window.clearTimeout(autoFireworkTimer); autoFireworkTimer = null; }
            if (giftSpawnTimer) { window.clearTimeout(giftSpawnTimer); giftSpawnTimer = null; }

            auroraEl.classList.remove('is-visible');
            banner.classList.remove('is-visible');
            santaActor.classList.remove('is-visible');
            closeWishPopup();

            // Safety cap so cleanup always finishes even if a gift is still drifting slowly
            forceCleanupTimer = window.setTimeout(function () {
                if (!destroyed) {
                    root.classList.add('ms-fading-out');
                    window.setTimeout(destroyCompletely, 820);
                }
            }, 6500);
        }

        function closeImmediately() {
            if (destroyed) return;
            spawningActive = false;
            if (countdownTimer) { window.clearTimeout(countdownTimer); countdownTimer = null; }
            if (showEndTimer) { window.clearTimeout(showEndTimer); showEndTimer = null; }
            if (autoFireworkTimer) { window.clearTimeout(autoFireworkTimer); autoFireworkTimer = null; }
            if (giftSpawnTimer) { window.clearTimeout(giftSpawnTimer); giftSpawnTimer = null; }
            if (forceCleanupTimer) { window.clearTimeout(forceCleanupTimer); forceCleanupTimer = null; }

            root.classList.add('ms-fading-out');
            window.setTimeout(destroyCompletely, 650);
        }

        function destroyCompletely() {
            if (destroyed) return;
            destroyed = true;
            spawningActive = false;
            showRunning = false;

            if (rafId) { window.cancelAnimationFrame(rafId); rafId = null; }
            if (preShowTimer) { window.clearTimeout(preShowTimer); preShowTimer = null; }
            if (countdownTimer) { window.clearTimeout(countdownTimer); countdownTimer = null; }
            if (showEndTimer) { window.clearTimeout(showEndTimer); showEndTimer = null; }
            if (autoFireworkTimer) { window.clearTimeout(autoFireworkTimer); autoFireworkTimer = null; }
            if (giftSpawnTimer) { window.clearTimeout(giftSpawnTimer); giftSpawnTimer = null; }
            if (forceCleanupTimer) { window.clearTimeout(forceCleanupTimer); forceCleanupTimer = null; }

            window.removeEventListener('resize', resizeCanvas);
            document.removeEventListener('click', handleSkyClick);
            document.removeEventListener('keydown', handleKeydown);

            if (audioCtx && typeof audioCtx.close === 'function') {
                try { audioCtx.close(); } catch (e) {}
                audioCtx = null;
            }

            rockets.length = 0;
            particles.length = 0;
            goldSnow.length = 0;
            fallingGifts.length = 0;

            if (root.parentNode) {
                root.parentNode.removeChild(root);
            }
        }

        // Bind events
        window.addEventListener('resize', resizeCanvas);
        document.addEventListener('click', handleSkyClick);
        document.addEventListener('keydown', handleKeydown);
        closeBannerBtn.addEventListener('click', function (ev) {
            ev.stopPropagation();
            closeImmediately();
        });
        popupCloseBtn.addEventListener('click', function (ev) {
            ev.stopPropagation();
            closeWishPopup();
        });

        // Start animation loop
        lastFrameTime = performance.now();
        rafId = window.requestAnimationFrame(renderFrame);

        // Start either with 5-second countdown or directly into 2-minute show
        if (options && options.withCountdown) {
            let remaining = options.syncToMidnight
                ? Math.max(1, Math.min(COUNTDOWN_SECONDS, Math.ceil((MIDNIGHT_TIME - Date.now()) / 1000)))
                : COUNTDOWN_SECONDS;

            countdownWrap.classList.add('is-visible');

            function showCountdownStep(sec) {
                if (destroyed) return;
                // Re-trigger pop animation cleanly
                countdownNum.style.animation = 'none';
                void countdownNum.offsetWidth;
                countdownNum.style.animation = '';
                countdownNum.textContent = String(sec);
                playBellChime(true);

                if (sec <= 1) {
                    const finalWait = options.syncToMidnight
                        ? Math.max(250, MIDNIGHT_TIME - Date.now())
                        : 1000;
                    countdownTimer = window.setTimeout(beginMainTwoMinuteShow, finalWait);
                } else {
                    countdownTimer = window.setTimeout(function () {
                        showCountdownStep(sec - 1);
                    }, 1000);
                }
            }

            showCountdownStep(remaining);
        } else {
            beginMainTwoMinuteShow();
        }
    }

    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', boot);
    } else {
        boot();
    }
})();
