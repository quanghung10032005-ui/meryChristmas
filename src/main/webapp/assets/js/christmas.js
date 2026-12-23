(function () {
    'use strict';

    const SVG_NS = 'http://www.w3.org/2000/svg';
    const CHRISTMAS_2026_TARGET = new Date('2026-12-25T00:00:00+07:00').getTime();

    const ITEM_LABELS = {
        bauble: 'Quả châu thủy tinh',
        gift: 'Hộp quà 3D gốc cây',
        bell: 'Chuông vàng Giáng sinh',
        candy: 'Kẹo gậy Noel',
        stocking: 'Tất Giáng sinh'
    };

    const DEFAULT_STAR_FALLBACK = {
        author: 'Noël ’26',
        content: 'Chúc bạn một mùa Giáng Sinh 2026 an lành, rực rỡ và ấm áp bên những người thương yêu. Hãy treo điều ước của bạn để thắp sáng cây thông nhé!'
    };

    // Shared gentle horizontal wind impulse influenced by pointer parallax
    let pointerWindBias = 0;

    // Compact tree slots (360x440 on card.jsp)
    const COMPACT_CANOPY_SLOTS = [
        { cx: 180, cy: 118, stringLen: 12 },
        { cx: 146, cy: 158, stringLen: 14 },
        { cx: 214, cy: 162, stringLen: 14 },
        { cx: 176, cy: 196, stringLen: 13 },
        { cx: 124, cy: 224, stringLen: 15 },
        { cx: 236, cy: 228, stringLen: 15 },
        { cx: 162, cy: 258, stringLen: 14 },
        { cx: 206, cy: 266, stringLen: 14 },
        { cx: 104, cy: 298, stringLen: 16 },
        { cx: 256, cy: 302, stringLen: 16 },
        { cx: 148, cy: 326, stringLen: 15 },
        { cx: 214, cy: 332, stringLen: 15 }
    ];

    // Panoramic 3D Volumetric Tree canopy slots (640x580 on index.jsp) — 15 balanced 3D anchors
    const PANORAMIC_CANOPY_SLOTS = [
        { cx: 320, cy: 142, stringLen: 13 },
        { cx: 282, cy: 180, stringLen: 14 },
        { cx: 358, cy: 182, stringLen: 14 },
        { cx: 320, cy: 220, stringLen: 14 },
        { cx: 252, cy: 248, stringLen: 15 },
        { cx: 388, cy: 250, stringLen: 15 },
        { cx: 290, cy: 284, stringLen: 15 },
        { cx: 352, cy: 286, stringLen: 15 },
        { cx: 220, cy: 324, stringLen: 16 },
        { cx: 420, cy: 326, stringLen: 16 },
        { cx: 276, cy: 354, stringLen: 15 },
        { cx: 364, cy: 356, stringLen: 15 },
        { cx: 186, cy: 404, stringLen: 16 },
        { cx: 320, cy: 414, stringLen: 15 },
        { cx: 454, cy: 404, stringLen: 16 }
    ];

    // 8 Perspective Isometric 3D Gift Box slots arranged in a wide crescent around the snow base (640x580)
    // Back-to-front ordering ensures natural painter's depth without occlusion
    const PANORAMIC_GIFT_SLOTS = [
        { x: 104, y: 478, scale: 0.94 },
        { x: 536, y: 478, scale: 0.94 },
        { x: 174, y: 496, scale: 1.04 },
        { x: 466, y: 496, scale: 1.04 },
        { x: 122, y: 526, scale: 1.14 },
        { x: 518, y: 526, scale: 1.14 },
        { x: 234, y: 534, scale: 1.22 },
        { x: 406, y: 534, scale: 1.22 }
    ];

    document.addEventListener('DOMContentLoaded', function () {
        initThreeLayerSnowCanvas();
        init3DStageParallax();
        initCountdown();
        initAutoOpenCreateModal();
        initMusicController();
        initEnvelopeAndTypewriter();
        initHeartButton();
        initShareLinkCopy();
        initWishTreeAndForms();
        initAdminDashboard();
    });

    /* ======================================================================
       1. Interactive 3D Depth Parallax (Desktop Cursor + Smooth Lerp)
       Only transforms outer wrappers — NEVER touches .wish-anchor SVG nodes!
       ====================================================================== */
    function init3DStageParallax() {
        const tiltStage = document.getElementById('scene-tilt-stage');
        if (!tiltStage) return;

        const auroraLayer = document.getElementById('parallax-aurora');
        const horizonLayer = document.getElementById('parallax-horizon');
        const groundLayer = document.getElementById('parallax-ground');
        const desktopMq = window.matchMedia('(hover: hover) and (min-width: 1024px)');

        let targetX = 0;
        let targetY = 0;
        let curX = 0;
        let curY = 0;

        window.addEventListener('pointermove', function (e) {
            if (!desktopMq.matches) return;
            const w = window.innerWidth || 1;
            const h = window.innerHeight || 1;
            targetX = (e.clientX / w - 0.5) * 2; // [-1, 1]
            targetY = (e.clientY / h - 0.5) * 2; // [-1, 1]
        });

        document.addEventListener('mouseleave', function () {
            targetX = 0;
            targetY = 0;
        });

        function animateParallax() {
            if (!desktopMq.matches) {
                curX += (0 - curX) * 0.08;
                curY += (0 - curY) * 0.08;
                pointerWindBias = 0;
                tiltStage.style.transform = '';
                if (auroraLayer) auroraLayer.style.transform = '';
                if (horizonLayer) horizonLayer.style.transform = '';
                if (groundLayer) groundLayer.style.transform = '';
                window.requestAnimationFrame(animateParallax);
                return;
            }

            curX += (targetX - curX) * 0.065;
            curY += (targetY - curY) * 0.065;
            pointerWindBias = curX * 0.85;

            // Gentle 3D tilt capped within ±3.8 deg for stable readability & exact hit-testing
            const rotX = (-curY * 3.2).toFixed(2);
            const rotY = (curX * 3.6).toFixed(2);
            tiltStage.style.transform = 'rotateX(' + rotX + 'deg) rotateY(' + rotY + 'deg)';

            // Layered horizontal/vertical parallax shifts by Z-depth
            if (auroraLayer) {
                auroraLayer.style.transform = 'translate3d(' + (-curX * 10).toFixed(1) + 'px, ' + (-curY * 6).toFixed(1) + 'px, 0)';
            }
            if (horizonLayer) {
                horizonLayer.style.transform = 'translate3d(' + (-curX * 18).toFixed(1) + 'px, ' + (-curY * 8).toFixed(1) + 'px, 0)';
            }
            if (groundLayer) {
                groundLayer.style.transform = 'translate3d(' + (-curX * 24).toFixed(1) + 'px, ' + (-curY * 6).toFixed(1) + 'px, 0)';
            }

            window.requestAnimationFrame(animateParallax);
        }

        window.requestAnimationFrame(animateParallax);
    }

    /* ======================================================================
       2. 3-Depth Z-Axis Snow Canvas + Expanding Light Ring & Cyan-Gold Sparks
       ====================================================================== */
    function initThreeLayerSnowCanvas() {
        const canvas = document.getElementById('snow-canvas');
        if (!canvas) return;
        const ctx = canvas.getContext('2d');
        if (!ctx) return;

        const isWarmStage = document.body.classList.contains('theme-stage-3d');
        let width = window.innerWidth;
        let height = window.innerHeight;
        let starDustBg = [];
        let midFlakes = [];
        let bokehOrbs = [];
        const tapDust = [];
        const lightRings = [];

        function getCounts() {
            if (width < 576) return { stars: 26, mid: 36, bokeh: 9 };
            if (width < 1024) return { stars: 40, mid: 52, bokeh: 13 };
            return { stars: 56, mid: 70, bokeh: 18 };
        }

        function createStar(randomY) {
            return {
                x: Math.random() * width,
                y: randomY ? Math.random() * height : -4,
                r: 0.65 + Math.random() * 1.0,
                speedY: 0.08 + Math.random() * 0.14,
                phase: Math.random() * Math.PI * 2,
                phaseSpeed: 0.015 + Math.random() * 0.02,
                baseAlpha: 0.2 + Math.random() * 0.34,
                warm: Math.random() > 0.45
            };
        }

        function createMidFlake(randomY) {
            return {
                x: Math.random() * width,
                y: randomY ? Math.random() * height : -10,
                r: 1.4 + Math.random() * 1.9,
                speedY: 0.65 + Math.random() * 0.78,
                windX: 0.22 + Math.random() * 0.32,
                swayPhase: Math.random() * Math.PI * 2,
                swayAmp: 0.25 + Math.random() * 0.45,
                alpha: 0.45 + Math.random() * 0.42
            };
        }

        function createBokeh(randomY) {
            return {
                x: Math.random() * width,
                y: randomY ? Math.random() * height : -36,
                r: 10 + Math.random() * 18,
                speedY: 0.38 + Math.random() * 0.46,
                windX: 0.18 + Math.random() * 0.28,
                alpha: 0.055 + Math.random() * 0.085,
                warm: Math.random() > 0.55
            };
        }

        function resize() {
            width = window.innerWidth;
            height = window.innerHeight;
            const dpr = Math.min(window.devicePixelRatio || 1, 2);
            canvas.width = Math.floor(width * dpr);
            canvas.height = Math.floor(height * dpr);
            canvas.style.width = width + 'px';
            canvas.style.height = height + 'px';
            ctx.setTransform(dpr, 0, 0, dpr, 0, 0);

            const counts = getCounts();
            while (starDustBg.length < counts.stars) starDustBg.push(createStar(true));
            while (midFlakes.length < counts.mid) midFlakes.push(createMidFlake(true));
            while (bokehOrbs.length < counts.bokeh) bokehOrbs.push(createBokeh(true));
            starDustBg.length = counts.stars;
            midFlakes.length = counts.mid;
            bokehOrbs.length = counts.bokeh;
        }

        function spawnDigitalPulse(x, y) {
            if (lightRings.length < 8) {
                lightRings.push({
                    x: x,
                    y: y,
                    r: 4,
                    maxR: 54,
                    alpha: 0.68,
                    cyan: Math.random() > 0.35
                });
            }

            const count = 9;
            for (let i = 0; i < count; i++) {
                const angle = Math.random() * Math.PI * 2;
                const speed = 0.45 + Math.random() * 1.25;
                tapDust.push({
                    x: x + (Math.random() - 0.5) * 8,
                    y: y + (Math.random() - 0.5) * 8,
                    vx: Math.cos(angle) * speed,
                    vy: Math.sin(angle) * speed * 0.65 - 0.3,
                    gravity: 0.022 + Math.random() * 0.014,
                    r: 1.1 + Math.random() * 1.5,
                    alpha: 0.88,
                    decay: 0.016 + Math.random() * 0.01,
                    cyan: i % 3 === 0
                });
            }
        }

        window.addEventListener('resize', resize);
        window.addEventListener('pointerdown', function (e) {
            spawnDigitalPulse(e.clientX, e.clientY);
        });

        resize();

        function tick() {
            ctx.clearRect(0, 0, width, height);

            // Far Z-layer: distant twinkling stardust
            for (let i = 0; i < starDustBg.length; i++) {
                const s = starDustBg[i];
                s.y += s.speedY;
                s.x += pointerWindBias * 0.12;
                s.phase += s.phaseSpeed;
                if (s.y > height + 6) {
                    starDustBg[i] = createStar(false);
                    continue;
                }
                if (s.x > width + 6) s.x = -6;
                if (s.x < -6) s.x = width + 6;

                const alpha = s.baseAlpha * (0.45 + 0.55 * Math.sin(s.phase));
                ctx.beginPath();
                ctx.fillStyle = s.warm
                    ? 'rgba(245, 223, 170, ' + alpha.toFixed(3) + ')'
                    : 'rgba(230, 240, 255, ' + alpha.toFixed(3) + ')';
                ctx.arc(s.x, s.y, s.r, 0, Math.PI * 2);
                ctx.fill();
            }

            // Mid Z-layer: crisp snowflakes leaning gently with cursor wind
            for (let i = 0; i < midFlakes.length; i++) {
                const f = midFlakes[i];
                f.y += f.speedY;
                f.swayPhase += 0.014;
                f.x += f.windX + pointerWindBias * 0.55 + Math.sin(f.swayPhase) * f.swayAmp;

                if (f.y > height + 10) {
                    midFlakes[i] = createMidFlake(false);
                    continue;
                }
                if (f.x > width + 10) f.x = -10;
                if (f.x < -10) f.x = width + 10;

                ctx.beginPath();
                ctx.fillStyle = 'rgba(255, 252, 246, ' + f.alpha.toFixed(3) + ')';
                ctx.arc(f.x, f.y, f.r, 0, Math.PI * 2);
                ctx.fill();
            }

            // Near Z-layer: large foreground lens-bokeh snow orbs responding strongly to parallax wind
            for (let i = 0; i < bokehOrbs.length; i++) {
                const b = bokehOrbs[i];
                b.y += b.speedY;
                b.x += b.windX + pointerWindBias * 1.15;
                if (b.y > height + b.r * 2) {
                    bokehOrbs[i] = createBokeh(false);
                    continue;
                }
                if (b.x > width + b.r * 2) b.x = -b.r * 2;
                if (b.x < -b.r * 2) b.x = width + b.r * 2;

                const grad = ctx.createRadialGradient(b.x, b.y, 0, b.x, b.y, b.r);
                const rgb = isWarmStage
                    ? (b.warm ? '251, 191, 36' : '248, 113, 113')
                    : (b.warm ? '245, 223, 170' : '186, 230, 253');
                grad.addColorStop(0, 'rgba(' + rgb + ', ' + b.alpha.toFixed(3) + ')');
                grad.addColorStop(0.6, 'rgba(' + rgb + ', ' + (b.alpha * 0.45).toFixed(3) + ')');
                grad.addColorStop(1, 'rgba(' + rgb + ', 0)');

                ctx.beginPath();
                ctx.fillStyle = grad;
                ctx.arc(b.x, b.y, b.r, 0, Math.PI * 2);
                ctx.fill();
            }

            // Expanding thin light rings on tap
            for (let i = lightRings.length - 1; i >= 0; i--) {
                const ring = lightRings[i];
                ring.r += (ring.maxR - ring.r) * 0.11 + 0.65;
                ring.alpha -= 0.024;

                if (ring.alpha <= 0 || ring.r >= ring.maxR) {
                    lightRings.splice(i, 1);
                    continue;
                }

                ctx.beginPath();
                ctx.lineWidth = 1.25;
                if (isWarmStage) {
                    ctx.strokeStyle = ring.cyan
                        ? 'rgba(251, 191, 36, ' + Math.max(0, ring.alpha).toFixed(3) + ')'
                        : 'rgba(248, 113, 113, ' + Math.max(0, ring.alpha).toFixed(3) + ')';
                } else {
                    ctx.strokeStyle = ring.cyan
                        ? 'rgba(56, 189, 248, ' + Math.max(0, ring.alpha).toFixed(3) + ')'
                        : 'rgba(245, 197, 99, ' + Math.max(0, ring.alpha).toFixed(3) + ')';
                }
                ctx.arc(ring.x, ring.y, ring.r, 0, Math.PI * 2);
                ctx.stroke();
            }

            // Festive glowing sparks falling softly
            for (let i = tapDust.length - 1; i >= 0; i--) {
                const d = tapDust[i];
                d.x += d.vx;
                d.y += d.vy;
                d.vy += d.gravity;
                d.vx *= 0.984;
                d.alpha -= d.decay;

                if (d.alpha <= 0) {
                    tapDust.splice(i, 1);
                    continue;
                }

                ctx.beginPath();
                if (isWarmStage) {
                    ctx.fillStyle = d.cyan
                        ? 'rgba(248, 113, 113, ' + Math.max(0, d.alpha).toFixed(3) + ')'
                        : 'rgba(253, 224, 71, ' + Math.max(0, d.alpha).toFixed(3) + ')';
                } else {
                    ctx.fillStyle = d.cyan
                        ? 'rgba(56, 189, 248, ' + Math.max(0, d.alpha).toFixed(3) + ')'
                        : 'rgba(245, 197, 99, ' + Math.max(0, d.alpha).toFixed(3) + ')';
                }
                ctx.arc(d.x, d.y, d.r, 0, Math.PI * 2);
                ctx.fill();
            }

            window.requestAnimationFrame(tick);
        }

        window.requestAnimationFrame(tick);
    }

    /* ======================================================================
       3. Digital HUD Countdown to 2026-12-25T00:00:00+07:00
       ====================================================================== */
    function initCountdown() {
        const gridEl = document.getElementById('countdown-grid');
        const bannerEl = document.getElementById('countdown-celebrate');
        if (!gridEl || !bannerEl) return;

        const daysEl = document.getElementById('cd-days');
        const hoursEl = document.getElementById('cd-hours');
        const minutesEl = document.getElementById('cd-minutes');
        const secondsEl = document.getElementById('cd-seconds');

        function pad(n) {
            return n < 10 ? '0' + n : String(n);
        }

        function update() {
            const diff = CHRISTMAS_2026_TARGET - Date.now();
            if (diff <= 0) {
                gridEl.classList.add('d-none');
                bannerEl.classList.remove('d-none');
                return false;
            }

            const totalSeconds = Math.floor(diff / 1000);
            const days = Math.floor(totalSeconds / 86400);
            const hours = Math.floor((totalSeconds % 86400) / 3600);
            const minutes = Math.floor((totalSeconds % 3600) / 60);
            const seconds = totalSeconds % 60;

            if (daysEl) daysEl.textContent = String(days);
            if (hoursEl) hoursEl.textContent = pad(hours);
            if (minutesEl) minutesEl.textContent = pad(minutes);
            if (secondsEl) secondsEl.textContent = pad(seconds);
            return true;
        }

        if (update()) {
            const timerId = window.setInterval(function () {
                if (!update()) window.clearInterval(timerId);
            }, 1000);
        }
    }

    /* ======================================================================
       4. Auto-open Create Card Modal if present (card.jsp / fallback)
       ====================================================================== */
    function initAutoOpenCreateModal() {
        if (document.body.dataset.openCreateModal === 'true') {
            const modalEl = document.getElementById('createCardModal');
            if (modalEl && window.bootstrap) {
                window.bootstrap.Modal.getOrCreateInstance(modalEl).show();
            }
        }
    }

    /* ======================================================================
       5. Music Controller: jingle.mp3 Primary + Web Audio Music Box Fallback
       ====================================================================== */
    function createWebAudioMusicBox() {
        const AudioCtx = window.AudioContext || window.webkitAudioContext;
        let ctx = null;
        let stepTimer = null;
        let playing = false;
        let noteIdx = 0;

        // Gentle Jingle Bells melody (freq Hz, duration beats)
        const MELODY = [
            [659.25, 1], [659.25, 1], [659.25, 2],
            [659.25, 1], [659.25, 1], [659.25, 2],
            [659.25, 1], [783.99, 1], [523.25, 1.5], [587.33, 0.5], [659.25, 3], [0, 1],
            [698.46, 1], [698.46, 1], [698.46, 1.5], [698.46, 0.5],
            [698.46, 1], [659.25, 1], [659.25, 1], [659.25, 1],
            [659.25, 1], [587.33, 1], [587.33, 1], [659.25, 1], [587.33, 2], [783.99, 2]
        ];

        function playChime(freq, durSec) {
            if (!ctx || freq <= 0) return;
            const now = ctx.currentTime;
            const osc = ctx.createOscillator();
            const overtone = ctx.createOscillator();
            const gain = ctx.createGain();

            osc.type = 'sine';
            osc.frequency.setValueAtTime(freq, now);
            overtone.type = 'triangle';
            overtone.frequency.setValueAtTime(freq * 2, now);

            const overtoneGain = ctx.createGain();
            overtoneGain.gain.setValueAtTime(0.16, now);

            gain.gain.setValueAtTime(0.0001, now);
            gain.gain.exponentialRampToValueAtTime(0.075, now + 0.025);
            gain.gain.exponentialRampToValueAtTime(0.0001, now + Math.max(0.35, durSec * 1.4));

            osc.connect(gain);
            overtone.connect(overtoneGain);
            overtoneGain.connect(gain);
            gain.connect(ctx.destination);

            osc.start(now);
            overtone.start(now);
            osc.stop(now + Math.max(0.4, durSec * 1.45));
            overtone.stop(now + Math.max(0.4, durSec * 1.45));
        }

        function scheduleNext() {
            if (!playing) return;
            const entry = MELODY[noteIdx % MELODY.length];
            noteIdx++;
            const beatMs = 310;
            const durSec = (entry[1] * beatMs) / 1000;
            playChime(entry[0], durSec);
            stepTimer = window.setTimeout(scheduleNext, entry[1] * beatMs);
        }

        return {
            start: function () {
                if (!AudioCtx) return false;
                if (!ctx) ctx = new AudioCtx();
                if (ctx.state === 'suspended') {
                    ctx.resume().catch(function () {});
                }
                if (playing) return true;
                playing = true;
                scheduleNext();
                return true;
            },
            stop: function () {
                playing = false;
                if (stepTimer) {
                    window.clearTimeout(stepTimer);
                    stepTimer = null;
                }
            },
            isPlaying: function () {
                return playing;
            }
        };
    }

    function initMusicController() {
        const audio = document.getElementById('bg-music');
        const musicBtn = document.getElementById('music-toggle-btn');
        const welcomeOverlay = document.getElementById('welcome-overlay');
        const welcomeOpenBtn = document.getElementById('welcome-open-btn');
        if (!musicBtn) return;

        const CHRISTMAS_2026_END = new Date('2026-12-26T00:00:00+07:00').getTime();
        const TARGET_VOLUME = 0.6;
        const FADE_MS = 700;

        const defaultSrc = audio ? (audio.dataset.defaultSrc || '') : '';
        const midnightSrc = audio ? (audio.dataset.midnightSrc || '') : '';

        const statusLabel = musicBtn.querySelector('.lx-music-label');
        const synthBox = createWebAudioMusicBox();
        let mediaBroken = false;
        let userMutedManually = false;
        let firstGestureBound = false;
        let currentTrack = 'default';
        let fadeRafId = null;
        let switchGeneration = 0;
        let isSwitchingTrack = false;
        let previewSoundPill = null;

        // Detect preview mode early so helpers can reference it
        let isPreviewNoel = false;
        try {
            isPreviewNoel = new URLSearchParams(window.location.search).get('preview') === 'noel';
        } catch (err) {
            isPreviewNoel = false;
        }

        function showPreviewSoundPill() {
            if (!isPreviewNoel || userMutedManually || isCurrentlyPlaying() || previewSoundPill) return;
            const btn = document.createElement('button');
            btn.type = 'button';
            btn.id = 'preview-audio-pill';
            btn.className = 'lx-preview-sound-pill';
            btn.setAttribute('aria-label', 'Chạm bất kỳ đâu để bật nhạc Giáng sinh');
            btn.textContent = '🔊 Chạm bất kỳ đâu để bật nhạc Giáng sinh';
            btn.addEventListener('click', function (ev) {
                ev.stopPropagation();
                userMutedManually = false;
                playMusicSync(true, false);
            });
            document.body.appendChild(btn);
            previewSoundPill = btn;
        }

        function hidePreviewSoundPill() {
            if (!previewSoundPill) return;
            const el = previewSoundPill;
            previewSoundPill = null;
            el.classList.add('is-hiding');
            window.setTimeout(function () {
                if (el.parentNode) el.parentNode.removeChild(el);
            }, 260);
        }

        function cancelVolumeFade() {
            if (fadeRafId !== null) {
                window.cancelAnimationFrame(fadeRafId);
                fadeRafId = null;
            }
        }

        function setAudioVolumeSafe(val) {
            if (!audio) return;
            try {
                audio.volume = Math.max(0, Math.min(1, val));
            } catch (e) {
                // Read-only volume on iOS Safari — safe no-op
            }
        }

        function fadeAudioVolume(fromVal, toVal, durationMs, onDone) {
            cancelVolumeFade();
            if (!audio || durationMs <= 0) {
                setAudioVolumeSafe(toVal);
                if (typeof onDone === 'function') onDone();
                return;
            }
            const startTime = performance.now();
            setAudioVolumeSafe(fromVal);

            function step(now) {
                const progress = Math.min(1, (now - startTime) / durationMs);
                const eased = progress * (2 - progress);
                setAudioVolumeSafe(fromVal + (toVal - fromVal) * eased);
                if (progress < 1) {
                    fadeRafId = window.requestAnimationFrame(step);
                } else {
                    fadeRafId = null;
                    setAudioVolumeSafe(toVal);
                    if (typeof onDone === 'function') onDone();
                }
            }

            fadeRafId = window.requestAnimationFrame(step);
        }

        function setAudioSource(url, trackName) {
            if (!audio || !url) return false;
            currentTrack = trackName;
            mediaBroken = false;
            const srcEl = audio.querySelector('source');
            if (srcEl) {
                srcEl.setAttribute('src', url);
            }
            audio.src = url;
            audio.loop = true;
            audio.load();
            return true;
        }

        if (audio) {
            audio.loop = true;
            setAudioVolumeSafe(TARGET_VOLUME);
        }

        function isCurrentlyPlaying() {
            return Boolean((audio && !audio.paused && !audio.ended) || synthBox.isPlaying());
        }

        function syncState(isPlaying) {
            musicBtn.classList.toggle('is-playing', isPlaying);
            musicBtn.setAttribute('aria-pressed', isPlaying ? 'true' : 'false');
            if (statusLabel) {
                statusLabel.textContent = isPlaying ? 'Đang phát' : 'Nhạc';
            }
        }

        function startFallbackSynth() {
            if (userMutedManually) return;
            if (audio && !audio.paused) audio.pause();
            const started = synthBox.start();
            syncState(started);
        }

        // Must be called synchronously inside a user gesture for iOS Safari / Zalo / Messenger
        function playMusicSync(allowFallback, fadeInFromZero) {
            if (userMutedManually) return;
            if (isCurrentlyPlaying()) {
                syncState(true);
                return;
            }

            if (audio && !mediaBroken) {
                synthBox.stop();
                audio.loop = true;
                if (fadeInFromZero) {
                    setAudioVolumeSafe(0);
                } else {
                    cancelVolumeFade();
                    setAudioVolumeSafe(TARGET_VOLUME);
                }

                const promise = audio.play();
                if (promise && typeof promise.then === 'function') {
                    promise.then(function () {
                        if (userMutedManually) {
                            cancelVolumeFade();
                            audio.pause();
                            syncState(false);
                        } else {
                            syncState(true);
                            detachFirstGestureUnlock();
                            hidePreviewSoundPill();
                            if (fadeInFromZero) {
                                fadeAudioVolume(0, TARGET_VOLUME, FADE_MS);
                            }
                        }
                    }).catch(function (err) {
                        setAudioVolumeSafe(TARGET_VOLUME);
                        if (err && err.name === 'AbortError') {
                            // Interrupted by a track switch or newer load() — not a broken file
                            return;
                        }
                        if (err && err.name === 'NotAllowedError') {
                            // Autoplay blocked before gesture — keep current audio src & listeners armed
                            syncState(false);
                            if (isPreviewNoel && !userMutedManually) {
                                attachFirstGestureUnlock();
                                showPreviewSoundPill();
                            }
                            return;
                        }
                        // Real file/decode error — fall back cleanly without double playback
                        mediaBroken = true;
                        if (allowFallback && !userMutedManually) {
                            startFallbackSynth();
                        } else {
                            syncState(false);
                        }
                    });
                } else {
                    syncState(true);
                    detachFirstGestureUnlock();
                    hidePreviewSoundPill();
                    if (fadeInFromZero) {
                        fadeAudioVolume(0, TARGET_VOLUME, FADE_MS);
                    }
                }
            } else if (allowFallback) {
                startFallbackSynth();
                detachFirstGestureUnlock();
                hidePreviewSoundPill();
            }
        }

        function handleFirstGestureUnlock(e) {
            if (userMutedManually) {
                detachFirstGestureUnlock();
                hidePreviewSoundPill();
                return;
            }
            if (e.target && typeof e.target.closest === 'function' &&
                e.target.closest('#music-toggle-btn, #preview-audio-pill')) {
                return;
            }
            if (isCurrentlyPlaying()) {
                detachFirstGestureUnlock();
                hidePreviewSoundPill();
                return;
            }
            // Do NOT detach before play() succeeds — guarantees Safari/iOS click/touchend unlocks audio
            playMusicSync(true, false);
        }

        function attachFirstGestureUnlock() {
            if (firstGestureBound || userMutedManually) return;
            firstGestureBound = true;
            document.addEventListener('click', handleFirstGestureUnlock, true);
            document.addEventListener('touchend', handleFirstGestureUnlock, true);
            document.addEventListener('keydown', handleFirstGestureUnlock, true);
        }

        function detachFirstGestureUnlock() {
            if (!firstGestureBound) return;
            firstGestureBound = false;
            document.removeEventListener('click', handleFirstGestureUnlock, true);
            document.removeEventListener('touchend', handleFirstGestureUnlock, true);
            document.removeEventListener('keydown', handleFirstGestureUnlock, true);
        }

        // Smooth single-<audio> transition to jingle1.mp3 at 00:00 (or after 5s preview countdown)
        function switchToMidnightTrack(opts) {
            if (!audio || !midnightSrc) return;
            const reason = (opts && opts.reason) || 'midnight';
            const myGen = ++switchGeneration;

            // Already switched to midnight track (e.g. opened page on Dec 25)
            if (currentTrack === 'midnight') {
                if (!userMutedManually && reason === 'preview' && !isCurrentlyPlaying()) {
                    attachFirstGestureUnlock();
                    playMusicSync(false, true);
                }
                return;
            }

            // User manually muted earlier -> silently switch source only, NEVER force play
            if (userMutedManually) {
                cancelVolumeFade();
                setAudioSource(midnightSrc, 'midnight');
                setAudioVolumeSafe(TARGET_VOLUME);
                syncState(false);
                return;
            }

            const wasAudioPlaying = !audio.paused && !audio.ended;
            const wasSynthPlaying = synthBox.isPlaying();

            // Case 1: jingle.mp3 is actively playing -> 0.7s fade-out -> swap src -> load -> play -> 0.7s fade-in
            if (wasAudioPlaying) {
                isSwitchingTrack = true;
                const startVol = typeof audio.volume === 'number' ? audio.volume : TARGET_VOLUME;
                fadeAudioVolume(startVol, 0, FADE_MS, function () {
                    if (myGen !== switchGeneration) {
                        isSwitchingTrack = false;
                        return;
                    }
                    if (userMutedManually) {
                        isSwitchingTrack = false;
                        setAudioSource(midnightSrc, 'midnight');
                        setAudioVolumeSafe(TARGET_VOLUME);
                        syncState(false);
                        return;
                    }

                    audio.pause();
                    setAudioSource(midnightSrc, 'midnight');
                    setAudioVolumeSafe(0);

                    const p = audio.play();
                    if (p && typeof p.then === 'function') {
                        p.then(function () {
                            isSwitchingTrack = false;
                            if (myGen !== switchGeneration || userMutedManually) {
                                audio.pause();
                                syncState(false);
                                return;
                            }
                            syncState(true);
                            detachFirstGestureUnlock();
                            fadeAudioVolume(0, TARGET_VOLUME, FADE_MS);
                        }).catch(function (err) {
                            isSwitchingTrack = false;
                            setAudioVolumeSafe(TARGET_VOLUME);
                            if (err && err.name === 'AbortError') {
                                return;
                            }
                            if (err && err.name === 'NotAllowedError') {
                                syncState(false);
                                attachFirstGestureUnlock();
                                if (isPreviewNoel && !userMutedManually) {
                                    showPreviewSoundPill();
                                }
                            } else {
                                mediaBroken = true;
                                syncState(false);
                            }
                        });
                    } else {
                        isSwitchingTrack = false;
                        syncState(true);
                        fadeAudioVolume(0, TARGET_VOLUME, FADE_MS);
                    }
                });
                return;
            }

            // Case 2: Web Audio fallback was playing -> stop synth cleanly, swap & fade in jingle1.mp3
            if (wasSynthPlaying) {
                synthBox.stop();
                setAudioSource(midnightSrc, 'midnight');
                playMusicSync(true, true);
                return;
            }

            // Case 3: Not currently playing & not manually muted
            setAudioSource(midnightSrc, 'midnight');
            setAudioVolumeSafe(TARGET_VOLUME);
            if (reason === 'preview') {
                // In ?preview=noel: try playing jingle1.mp3 immediately; if blocked, start on first tap
                attachFirstGestureUnlock();
                playMusicSync(false, true);
            }
        }

        if (audio) {
            audio.addEventListener('error', function () { mediaBroken = true; });
            const srcEl = audio.querySelector('source');
            if (srcEl) {
                srcEl.addEventListener('error', function () { mediaBroken = true; });
            }
            audio.addEventListener('play', function () {
                synthBox.stop();
                detachFirstGestureUnlock();
                hidePreviewSoundPill();
                syncState(true);
            });
            audio.addEventListener('pause', function () {
                if (!isSwitchingTrack && !synthBox.isPlaying()) syncState(false);
            });
            audio.addEventListener('ended', function () {
                if (!isSwitchingTrack && !synthBox.isPlaying()) syncState(false);
            });
        }

        // Manual navbar music button toggle (controls whichever track is active on #bg-music)
        musicBtn.addEventListener('click', function (e) {
            e.stopPropagation();
            detachFirstGestureUnlock();
            hidePreviewSoundPill();
            cancelVolumeFade();
            isSwitchingTrack = false;
            switchGeneration++;

            if (isCurrentlyPlaying()) {
                userMutedManually = true;
                if (audio && !audio.paused) audio.pause();
                synthBox.stop();
                setAudioVolumeSafe(TARGET_VOLUME);
                syncState(false);
                return;
            }

            userMutedManually = false;
            playMusicSync(true, false);
        });

        // Expose unified single-<audio> controller for midnight-show.js
        window.NoelMusic = {
            switchToMidnightTrack: switchToMidnightTrack,
            isUserMuted: function () { return userMutedManually; },
            getCurrentTrack: function () { return currentTrack; }
        };

        const nowMs = Date.now();
        const isChristmasDay = nowMs >= CHRISTMAS_2026_TARGET && nowMs < CHRISTMAS_2026_END;

        // If user opens page during Dec 25 (non-preview), preload jingle1.mp3 from the start
        if (!isPreviewNoel && isChristmasDay && midnightSrc) {
            setAudioSource(midnightSrc, 'midnight');
            setAudioVolumeSafe(TARGET_VOLUME);
        } else if (defaultSrc) {
            currentTrack = 'default';
        }

        if (isPreviewNoel) {
            if (welcomeOverlay && welcomeOverlay.parentNode) {
                welcomeOverlay.parentNode.removeChild(welcomeOverlay);
            }
            // Start default jingle.mp3 during 5s countdown if allowed; midnight-show switches to jingle1.mp3 at 0
            attachFirstGestureUnlock();
            playMusicSync(false, false);
        } else if (welcomeOverlay && welcomeOpenBtn) {
            let dismissed = false;
            function openWithMusic(e) {
                if (dismissed) return;
                dismissed = true;
                if (e) e.stopPropagation();

                userMutedManually = false;
                // Call audio.play() SYNCHRONOUSLY inside click handler (no setTimeout!)
                playMusicSync(true, false);

                welcomeOverlay.classList.add('is-closing');
                window.setTimeout(function () {
                    if (welcomeOverlay.parentNode) {
                        welcomeOverlay.parentNode.removeChild(welcomeOverlay);
                    }
                }, 580);
            }

            welcomeOpenBtn.addEventListener('click', openWithMusic);
        }
    }

    /* ======================================================================
       6. Luxury Envelope Reveal & Typewriter (card.jsp)
       ====================================================================== */
    function initEnvelopeAndTypewriter() {
        const overlay = document.getElementById('gift-overlay');
        const envelope = document.getElementById('envelope-trigger');
        const openBtn = document.getElementById('open-card-btn');
        const audio = document.getElementById('bg-music');
        const sourceEl = document.getElementById('card-message-source');
        const displayEl = document.getElementById('card-message-display');
        const skipBtn = document.getElementById('skip-typewriter-btn');

        if (!overlay && !displayEl) return;

        const fullMessage = sourceEl ? sourceEl.textContent : '';
        let typewriterTimer = null;
        let hasOpened = false;

        function finishTypewriter() {
            if (typewriterTimer) {
                window.clearTimeout(typewriterTimer);
                typewriterTimer = null;
            }
            if (displayEl) displayEl.textContent = fullMessage;
            if (skipBtn) skipBtn.classList.add('d-none');
        }

        function startTypewriter() {
            if (!displayEl) return;
            const chars = Array.from(fullMessage);
            let idx = 0;
            displayEl.textContent = '';

            if (skipBtn && chars.length > 0) {
                skipBtn.classList.remove('d-none');
            }

            const cursor = document.createElement('span');
            cursor.className = 'lx-type-cursor';

            function step() {
                if (idx >= chars.length) {
                    finishTypewriter();
                    return;
                }
                idx++;
                displayEl.textContent = chars.slice(0, idx).join('');
                displayEl.appendChild(cursor);

                const ch = chars[idx - 1];
                const delay = (ch === '\n' || ch === '.' || ch === '!' || ch === '?') ? 85 : 26;
                typewriterTimer = window.setTimeout(step, delay);
            }

            step();
        }

        if (skipBtn) skipBtn.addEventListener('click', finishTypewriter);

        function triggerOpen() {
            if (hasOpened) return;
            hasOpened = true;

            if (envelope) envelope.classList.add('is-opening');

            if (audio) {
                const promise = audio.play();
                if (promise && typeof promise.catch === 'function') {
                    promise.catch(function () {});
                }
            }

            window.setTimeout(function () {
                if (overlay) overlay.classList.add('is-dismissed');
                startTypewriter();
            }, 720);
        }

        if (openBtn) openBtn.addEventListener('click', triggerOpen);
        if (envelope) {
            envelope.addEventListener('click', triggerOpen);
            envelope.addEventListener('keydown', function (e) {
                if (e.key === 'Enter' || e.key === ' ') {
                    e.preventDefault();
                    triggerOpen();
                }
            });
        }
    }

    /* ======================================================================
       7. Heart Interaction (card.jsp)
       ====================================================================== */
    function initHeartButton() {
        const heartBtn = document.getElementById('heart-btn');
        const heartCountEl = document.getElementById('heart-count');
        if (!heartBtn || !heartCountEl) return;

        const iconEl = heartBtn.querySelector('.lx-heart-icon');

        function spawnFloatingHearts(originBtn) {
            const rect = originBtn.getBoundingClientRect();
            const startX = rect.left + rect.width / 2;
            const startY = rect.top + rect.height / 2;

            for (let i = 0; i < 6; i++) {
                const el = document.createElement('i');
                el.className = 'bi bi-heart-fill lx-float-heart';
                const offsetX = (Math.random() - 0.5) * 40;
                const driftX = (Math.random() - 0.5) * 58;
                el.style.left = (startX + offsetX) + 'px';
                el.style.top = startY + 'px';
                el.style.setProperty('--tx', driftX + 'px');
                el.style.animationDelay = (i * 0.05) + 's';
                document.body.appendChild(el);

                window.setTimeout(function () { el.remove(); }, 1300);
            }
        }

        heartBtn.addEventListener('click', async function () {
            const url = heartBtn.dataset.heartUrl;
            const code = heartBtn.dataset.cardCode;
            if (!url || !code) return;

            heartBtn.classList.add('is-liked');
            if (iconEl) iconEl.className = 'bi bi-heart-fill lx-heart-icon';
            spawnFloatingHearts(heartBtn);
            heartBtn.disabled = true;

            try {
                const res = await fetch(url, {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/x-www-form-urlencoded; charset=UTF-8',
                        'X-Requested-With': 'fetch'
                    },
                    body: new URLSearchParams({ code: code })
                });

                if (res.ok) {
                    const data = await res.json();
                    if (typeof data.heartCount === 'number') {
                        heartCountEl.textContent = String(data.heartCount);
                    }
                }
            } catch (err) {
                // Silent network fallback
            } finally {
                heartBtn.disabled = false;
            }
        });
    }

    /* ======================================================================
       8. Share Link Copy (card.jsp)
       ====================================================================== */
    function initShareLinkCopy() {
        const inputEl = document.getElementById('share-link-input');
        const copyBtn = document.getElementById('copy-share-btn');
        if (!inputEl || !copyBtn) return;

        const cleanUrlObj = new URL(window.location.href);
        cleanUrlObj.searchParams.delete('created');
        const cleanUrl = cleanUrlObj.toString();
        inputEl.value = cleanUrl;

        const iconEl = copyBtn.querySelector('.lx-copy-icon');
        const labelEl = copyBtn.querySelector('.lx-copy-label');
        let resetTimer = null;

        function markCopied() {
            if (resetTimer) window.clearTimeout(resetTimer);
            copyBtn.classList.add('is-copied');
            if (iconEl) iconEl.className = 'bi bi-check-circle-fill lx-copy-icon';
            if (labelEl) labelEl.textContent = 'Đã chép link';

            resetTimer = window.setTimeout(function () {
                copyBtn.classList.remove('is-copied');
                if (iconEl) iconEl.className = 'bi bi-link-45deg lx-copy-icon';
                if (labelEl) labelEl.textContent = 'Sao chép link';
            }, 2500);
        }

        function fallbackCopy(text) {
            const ta = document.createElement('textarea');
            ta.value = text;
            ta.setAttribute('readonly', '');
            ta.style.position = 'fixed';
            ta.style.opacity = '0';
            document.body.appendChild(ta);
            ta.select();
            try {
                document.execCommand('copy');
                markCopied();
            } catch (e) {
                // ignore
            }
            ta.remove();
        }

        copyBtn.addEventListener('click', function () {
            if (navigator.clipboard && typeof navigator.clipboard.writeText === 'function') {
                navigator.clipboard.writeText(cleanUrl).then(markCopied).catch(function () {
                    fallbackCopy(cleanUrl);
                });
            } else {
                fallbackCopy(cleanUrl);
            }
        });
    }

    /* ======================================================================
       9. 2-Layer Volumetric 3D SVG Ornaments & 3-Face Isometric 3D Gift Boxes
       ====================================================================== */
    function sanitizeHex(hex) {
        return /^#[0-9A-Fa-f]{6}$/.test(hex || '') ? hex : '#F5C563';
    }

    function darkenHex(hex, factor) {
        const clean = sanitizeHex(hex);
        const r = Math.max(0, Math.floor(parseInt(clean.slice(1, 3), 16) * factor));
        const g = Math.max(0, Math.floor(parseInt(clean.slice(3, 5), 16) * factor));
        const b = Math.max(0, Math.floor(parseInt(clean.slice(5, 7), 16) * factor));
        return '#' + [r, g, b].map(function (v) { return v.toString(16).padStart(2, '0'); }).join('');
    }

    function lightenHex(hex, amount) {
        const clean = sanitizeHex(hex);
        const r = Math.min(255, Math.floor(parseInt(clean.slice(1, 3), 16) + (255 - parseInt(clean.slice(1, 3), 16)) * amount));
        const g = Math.min(255, Math.floor(parseInt(clean.slice(3, 5), 16) + (255 - parseInt(clean.slice(3, 5), 16)) * amount));
        const b = Math.min(255, Math.floor(parseInt(clean.slice(5, 7), 16) + (255 - parseInt(clean.slice(5, 7), 16)) * amount));
        return '#' + [r, g, b].map(function (v) { return v.toString(16).padStart(2, '0'); }).join('');
    }

    function svgEl(tag, attrs) {
        const el = document.createElementNS(SVG_NS, tag);
        if (attrs) {
            Object.keys(attrs).forEach(function (k) {
                el.setAttribute(k, String(attrs[k]));
            });
        }
        return el;
    }

    function appendBaubleLocal(container, defs, color, idx) {
        const gradId = 'lxBaubleGrad-' + idx;
        if (defs) {
            const rad = svgEl('radialGradient', { id: gradId, cx: '30%', cy: '26%', r: '74%' });
            rad.appendChild(svgEl('stop', { offset: '0%', 'stop-color': lightenHex(color, 0.8) }));
            rad.appendChild(svgEl('stop', { offset: '34%', 'stop-color': color }));
            rad.appendChild(svgEl('stop', { offset: '100%', 'stop-color': darkenHex(color, 0.28) }));
            defs.appendChild(rad);
        }

        const r = 12.5;
        // Soft 3D cast shadow on foliage behind bauble
        container.appendChild(svgEl('ellipse', { cx: 3.5, cy: 5, rx: 11.5, ry: 11, fill: 'rgba(2, 7, 16, 0.48)' }));
        container.appendChild(svgEl('circle', { cx: 0, cy: -r - 3.2, r: 2, fill: 'none', stroke: '#F5DFAA', 'stroke-width': 1 }));
        container.appendChild(svgEl('circle', {
            cx: 0, cy: 0, r: r,
            fill: defs ? ('url(#' + gradId + ')') : color,
            stroke: 'rgba(255,248,232,0.45)', 'stroke-width': 0.9
        }));
        container.appendChild(svgEl('rect', { x: -3.8, y: -r - 2.4, width: 7.6, height: 4.5, rx: 1.4, fill: '#E8C87E' }));
        // Glass specular highlights
        container.appendChild(svgEl('ellipse', {
            cx: -4.2, cy: -4.6, rx: 3.8, ry: 2.1,
            transform: 'rotate(-34 -4.2 -4.6)',
            fill: 'rgba(255,255,255,0.78)'
        }));
        container.appendChild(svgEl('circle', { cx: 4.5, cy: 5.2, r: 1.6, fill: 'rgba(186,230,253,0.42)' }));
    }

    function appendBellLocal(container, defs, idx) {
        const gradId = 'lxBellGrad-' + idx;
        if (defs) {
            const lin = svgEl('linearGradient', { id: gradId, x1: '0', y1: '0', x2: '1', y2: '1' });
            lin.appendChild(svgEl('stop', { offset: '0%', 'stop-color': '#FFF5D0' }));
            lin.appendChild(svgEl('stop', { offset: '46%', 'stop-color': '#E8C067' }));
            lin.appendChild(svgEl('stop', { offset: '100%', 'stop-color': '#855A18' }));
            defs.appendChild(lin);
        }

        container.appendChild(svgEl('ellipse', { cx: 3.5, cy: 4.5, rx: 12, ry: 10, fill: 'rgba(2, 7, 16, 0.45)' }));
        container.appendChild(svgEl('circle', { cx: 0, cy: 11, r: 3.2, fill: '#C8963E', stroke: '#FFF0BA', 'stroke-width': 0.6 }));
        container.appendChild(svgEl('path', {
            d: 'M 0 -11.5 C -8.5 -10.5, -10 3, -13.5 8.8 Q 0 12, 13.5 8.8 C 10 3, 8.5 -10.5, 0 -11.5 Z',
            fill: defs ? ('url(#' + gradId + ')') : '#E8C067',
            stroke: 'rgba(255,244,210,0.58)', 'stroke-width': 0.8
        }));
        container.appendChild(svgEl('path', {
            d: 'M -3.8 -6.2 Q -6.4 1, -8.5 5.8',
            fill: 'none', stroke: 'rgba(255,255,255,0.68)', 'stroke-width': 1.9, 'stroke-linecap': 'round'
        }));
        container.appendChild(svgEl('ellipse', { cx: -4.4, cy: -12, rx: 4.4, ry: 2.5, transform: 'rotate(-18 -4.4 -12)', fill: '#C0323D' }));
        container.appendChild(svgEl('ellipse', { cx: 4.4, cy: -12, rx: 4.4, ry: 2.5, transform: 'rotate(18 4.4 -12)', fill: '#C0323D' }));
        container.appendChild(svgEl('circle', { cx: 0, cy: -11.6, r: 2.2, fill: '#E8505B' }));
    }

    function appendCandyLocal(container) {
        const canePath = 'M 5 -6 A 5.5 5.5 0 0 0 -5.5 -6 L -5.5 12.5';
        container.appendChild(svgEl('path', {
            d: 'M 8 -3 A 5.5 5.5 0 0 0 -2.5 -3 L -2.5 15.5',
            fill: 'none', stroke: 'rgba(2, 7, 16, 0.45)', 'stroke-width': 7.5, 'stroke-linecap': 'round'
        }));
        container.appendChild(svgEl('path', {
            d: canePath, fill: 'none', stroke: '#FFF9F0', 'stroke-width': 6.6, 'stroke-linecap': 'round'
        }));
        container.appendChild(svgEl('path', {
            d: canePath, fill: 'none', stroke: '#C82834', 'stroke-width': 6.4,
            'stroke-dasharray': '4.2 4.6', 'stroke-linecap': 'butt'
        }));
        container.appendChild(svgEl('path', {
            d: canePath, fill: 'none', stroke: 'rgba(255,255,255,0.52)', 'stroke-width': 1.5, 'stroke-linecap': 'round'
        }));
        container.appendChild(svgEl('circle', { cx: -5.5, cy: 1, r: 2.3, fill: '#F5DFAA' }));
        container.appendChild(svgEl('path', {
            d: 'M -10 -1 L -5.5 1 L -1 -1',
            fill: 'none', stroke: '#F5DFAA', 'stroke-width': 1.6, 'stroke-linecap': 'round'
        }));
    }

    function appendStockingLocal(container, color) {
        const sockColor = color === '#F5C563' ? '#B82732' : color;
        container.appendChild(svgEl('ellipse', { cx: 4, cy: 5, rx: 10, ry: 12, fill: 'rgba(2, 7, 16, 0.44)' }));
        container.appendChild(svgEl('path', {
            d: 'M -5.2 -9 L 5.2 -9 L 5.2 2 C 5.2 8, 12.4 7, 12.4 11.5 C 12.4 15.2, 5.2 16.2, -1 14.8 C -5.6 13.8, -6.6 8, -5.6 2 Z',
            fill: sockColor, stroke: 'rgba(255,244,225,0.48)', 'stroke-width': 0.9
        }));
        container.appendChild(svgEl('circle', { cx: 9.4, cy: 11.4, r: 2.9, fill: 'rgba(255,245,228,0.4)' }));
        container.appendChild(svgEl('rect', {
            x: -6.8, y: -12.6, width: 13.6, height: 5.4, rx: 2.6,
            fill: '#FAF3E4', stroke: '#D8AD5C', 'stroke-width': 0.85
        }));
    }

    // 2-layer canopy ornament: Outer fixed .wish-anchor + transparent hitbox + Inner .wish-visual
    function buildCanopyOrnament(slot, wish, defs, idx, isPanoramic) {
        const anchor = svgEl('g', {
            'class': 'wish-anchor',
            transform: 'translate(' + slot.cx + ', ' + slot.cy + ')',
            role: 'button',
            tabindex: '0',
            'aria-label': 'Đọc lời chúc của ' + wish.author
        });
        anchor.dataset.wishAuthor = wish.author;
        anchor.dataset.wishContent = wish.content;
        anchor.dataset.wishColor = wish.color;
        anchor.dataset.wishType = wish.itemType;
        anchor.dataset.wishStar = 'false';

        // Generous stationary transparent hitbox
        anchor.appendChild(svgEl('rect', {
            'class': 'wish-anchor-hitbox',
            x: -25, y: -(18 + slot.stringLen), width: 50, height: 44 + slot.stringLen,
            fill: 'transparent'
        }));

        // Static size boost wrapper for real wishes on panoramic tree (never on .wish-visual!)
        const itemScale = isPanoramic ? 1.18 : 1.0;
        const scaler = svgEl('g', { transform: 'scale(' + itemScale + ')' });

        const visual = svgEl('g', { 'class': 'wish-visual' });
        const sway = svgEl('g', { 'class': 'lx-sway-inner' });
        sway.style.setProperty('--sway-dur', (4.2 + (idx % 4) * 0.65).toFixed(2) + 's');
        sway.style.setProperty('--sway-del', (-0.65 * idx).toFixed(2) + 's');

        // Subtle interactive halo ring behind real clickable wish items on panoramic tree
        if (isPanoramic) {
            sway.appendChild(svgEl('circle', {
                cx: 0, cy: 0, r: 16.5,
                fill: 'rgba(251, 191, 36, 0.14)',
                stroke: 'rgba(253, 224, 71, 0.24)',
                'stroke-width': 0.7
            }));
        }

        sway.appendChild(svgEl('line', {
            x1: 0, y1: -(12.5 + slot.stringLen), x2: 0, y2: -12.5,
            stroke: 'rgba(253, 224, 164, 0.85)', 'stroke-width': 1.1
        }));

        if (wish.itemType === 'bell') {
            appendBellLocal(sway, defs, idx);
        } else if (wish.itemType === 'candy') {
            appendCandyLocal(sway);
        } else if (wish.itemType === 'stocking') {
            appendStockingLocal(sway, wish.color);
        } else {
            appendBaubleLocal(sway, defs, wish.color, idx);
        }

        visual.appendChild(sway);
        scaler.appendChild(visual);
        anchor.appendChild(scaler);
        return anchor;
    }

    // 2-layer True 3-Face Isometric 3D Gift Box (Top Lid Brightest + Mid Left + Shaded Right + Contact Shadow)
    function buildBaseGiftBox(slot, wish) {
        const color = sanitizeHex(wish.color);
        const topLidColor = lightenHex(color, 0.36);
        const leftLidColor = lightenHex(color, 0.14);
        const rightLidColor = darkenHex(color, 0.44);
        const leftFaceColor = lightenHex(color, 0.05);
        const rightFaceColor = darkenHex(color, 0.50);

        const anchor = svgEl('g', {
            'class': 'wish-anchor',
            transform: 'translate(' + slot.x + ', ' + slot.y + ')',
            role: 'button',
            tabindex: '0',
            'aria-label': 'Mở hộp quà 3D của ' + wish.author
        });
        anchor.dataset.wishAuthor = wish.author;
        anchor.dataset.wishContent = wish.content;
        anchor.dataset.wishColor = color;
        anchor.dataset.wishType = 'gift';
        anchor.dataset.wishStar = 'false';

        // Wide stationary transparent hitbox covering entire isometric gift + bow + shadow
        anchor.appendChild(svgEl('rect', {
            'class': 'wish-anchor-hitbox',
            x: -32, y: -36, width: 64, height: 66,
            fill: 'transparent'
        }));

        // Perspective distance scaler wrapper (keeps .wish-visual free of SVG transform attribute)
        const scaler = svgEl('g', { transform: 'scale(' + slot.scale + ')' });

        // Inner visual layer (smooth in-place scale + dual-tone neon glow on hover, zero jump)
        const visual = svgEl('g', { 'class': 'wish-visual wish-visual-gift' });

        // 1. Contact shadow anchoring box firmly on the snow
        visual.appendChild(svgEl('ellipse', { cx: 0, cy: 21, rx: 27, ry: 7.5, fill: 'rgba(2, 6, 15, 0.62)' }));

        // 2. Isometric Box Body: Left Face (mid-lit) & Right Face (deep shaded)
        visual.appendChild(svgEl('polygon', {
            points: '-21,-5 0,6 0,22 -21,11',
            fill: leftFaceColor, stroke: 'rgba(255,248,235,0.22)', 'stroke-width': 0.6
        }));
        visual.appendChild(svgEl('polygon', {
            points: '0,6 21,-5 21,11 0,22',
            fill: rightFaceColor, stroke: 'rgba(0,0,0,0.28)', 'stroke-width': 0.6
        }));

        // 3. Vertical Ribbons Hugging Both Isometric Faces
        visual.appendChild(svgEl('polygon', {
            points: '-13.2,-1.1 -7.8,1.7 -7.8,17.7 -13.2,14.9',
            fill: '#E8C87E'
        }));
        visual.appendChild(svgEl('polygon', {
            points: '7.8,1.7 13.2,-1.1 13.2,14.9 7.8,17.7',
            fill: '#A87A2E'
        }));

        // 4. Overhanging Isometric Lid (3 Faces: Top Diamond Brightest, Left Skirt, Right Shaded Skirt)
        visual.appendChild(svgEl('polygon', {
            points: '-23,-11 0,1 0,6.5 -23,-5.5',
            fill: leftLidColor, stroke: 'rgba(255,250,235,0.28)', 'stroke-width': 0.55
        }));
        visual.appendChild(svgEl('polygon', {
            points: '0,1 23,-11 23,-5.5 0,6.5',
            fill: rightLidColor, stroke: 'rgba(0,0,0,0.25)', 'stroke-width': 0.55
        }));
        visual.appendChild(svgEl('polygon', {
            points: '0,-23 23,-11 0,1 -23,-11',
            fill: topLidColor, stroke: 'rgba(255,252,240,0.45)', 'stroke-width': 0.7
        }));

        // 5. Crossed Ribbons Across Top Diamond Lid & Lid Skirts
        visual.appendChild(svgEl('polygon', {
            points: '-14.4,-15.5 -8.8,-18.4 14.4,-6.5 8.8,-3.6',
            fill: '#F5DFAA'
        }));
        visual.appendChild(svgEl('polygon', {
            points: '8.8,-18.4 14.4,-15.5 -8.8,-3.6 -14.4,-6.5',
            fill: '#FFF3CE'
        }));
        visual.appendChild(svgEl('polygon', {
            points: '-14.4,-6.5 -8.8,-3.6 -8.8,1.9 -14.4,-1.0',
            fill: '#E8C87E'
        }));
        visual.appendChild(svgEl('polygon', {
            points: '8.8,-3.6 14.4,-6.5 14.4,-1.0 8.8,1.9',
            fill: '#B68635'
        }));

        // 6. Sharp 3D Specular Ridge Line on Front Corner
        visual.appendChild(svgEl('line', {
            x1: 0, y1: 1, x2: 0, y2: 22,
            stroke: 'rgba(255, 250, 235, 0.36)', 'stroke-width': 0.85
        }));

        // 7. Sculpted 3D Champagne Bow on Top Center
        visual.appendChild(svgEl('ellipse', {
            cx: -7.5, cy: -14.5, rx: 7.2, ry: 3.8,
            transform: 'rotate(-24 -7.5 -14.5)',
            fill: 'rgba(245, 223, 170, 0.25)', stroke: '#FFF3CE', 'stroke-width': 2.2
        }));
        visual.appendChild(svgEl('ellipse', {
            cx: 7.5, cy: -14.5, rx: 7.2, ry: 3.8,
            transform: 'rotate(24 7.5 -14.5)',
            fill: 'rgba(232, 200, 126, 0.25)', stroke: '#F5DFAA', 'stroke-width': 2.2
        }));
        visual.appendChild(svgEl('circle', { cx: 0, cy: -12, r: 3.1, fill: '#FFF7DF', stroke: '#D8AD5C', 'stroke-width': 0.8 }));

        scaler.appendChild(visual);
        anchor.appendChild(scaler);
        return anchor;
    }

    function initWishTreeAndForms() {
        const treeSvg = document.querySelector('.lx-tree-svg');
        const ornamentLayer = document.getElementById('tree-ornaments-layer');
        const giftsLayer = document.getElementById('tree-gifts-layer');
        const ornamentDefs = document.getElementById('ornament-defs');
        const hiddenDataStore = document.getElementById('tree-wishes-data');
        const wishListContainer = document.getElementById('wish-cards-list');
        const isPanoramicTree = Boolean(treeSvg && treeSvg.dataset.treeMode === 'panoramic');

        const starAnchorEl = document.getElementById('tree-star-anchor');
        const starPillBtn = document.getElementById('star-wish-pill-btn');

        const viewWishModalEl = document.getElementById('viewWishModal');
        const viewWishAuthor = document.getElementById('view-wish-author');
        const viewWishContent = document.getElementById('view-wish-content');
        const viewWishDot = document.getElementById('view-wish-dot');
        const viewWishCrown = document.getElementById('view-wish-crown');
        const viewWishKicker = document.getElementById('view-wish-kicker');
        const viewWishItemTag = document.getElementById('view-wish-item-tag');

        const toastEl = document.getElementById('wish-toast');
        const toastMsgEl = document.getElementById('wish-toast-message');

        function showToast(message) {
            if (!toastEl || !window.bootstrap) return;
            if (toastMsgEl && message) {
                toastMsgEl.textContent = message;
            }
            window.bootstrap.Toast.getOrCreateInstance(toastEl).show();
        }

        function openWishDetail(opts) {
            if (!viewWishModalEl || !window.bootstrap) return;

            const isStar = Boolean(opts.isStar);
            viewWishModalEl.classList.toggle('is-star-modal', isStar);

            if (viewWishCrown) {
                viewWishCrown.classList.toggle('d-none', !isStar);
            }
            if (viewWishDot) {
                viewWishDot.classList.toggle('d-none', isStar);
                viewWishDot.style.backgroundColor = sanitizeHex(opts.color);
            }
            if (viewWishKicker) {
                viewWishKicker.textContent = isStar ? 'Tỏa sáng trên đỉnh cây thông' : 'Điều ước từ';
            }
            if (viewWishItemTag) {
                if (isStar) {
                    viewWishItemTag.classList.add('d-none');
                } else {
                    viewWishItemTag.textContent = ITEM_LABELS[opts.itemType] || ITEM_LABELS.bauble;
                    viewWishItemTag.classList.remove('d-none');
                }
            }
            if (viewWishAuthor) viewWishAuthor.textContent = opts.author || '';
            if (viewWishContent) viewWishContent.textContent = opts.content || '';

            window.bootstrap.Modal.getOrCreateInstance(viewWishModalEl).show();
        }

        function openWishFromAnchor(anchor) {
            const isStar = anchor.dataset.wishStar === 'true';
            const author = (anchor.dataset.wishAuthor || '').trim();
            const content = (anchor.dataset.wishContent || '').trim();
            const color = anchor.dataset.wishColor || '#F5C563';
            const itemType = anchor.dataset.wishType || 'bauble';

            if (isStar && !content) {
                openWishDetail({
                    isStar: true,
                    author: DEFAULT_STAR_FALLBACK.author,
                    content: DEFAULT_STAR_FALLBACK.content,
                    color: '#F5C563',
                    itemType: 'bauble'
                });
                return;
            }

            openWishDetail({
                isStar: isStar,
                author: author,
                content: content,
                color: color,
                itemType: itemType
            });
        }

        // Unified Event Delegation on SVG tree (Star + Canopy Ornaments + Base Isometric Gift Boxes)
        if (treeSvg) {
            treeSvg.addEventListener('click', function (e) {
                const anchor = e.target.closest('.wish-anchor');
                if (!anchor) return;
                openWishFromAnchor(anchor);
            });

            treeSvg.addEventListener('keydown', function (e) {
                if (e.key !== 'Enter' && e.key !== ' ') return;
                const anchor = e.target.closest('.wish-anchor');
                if (!anchor) return;
                e.preventDefault();
                openWishFromAnchor(anchor);
            });
        }

        if (starPillBtn && starAnchorEl) {
            starPillBtn.addEventListener('click', function () {
                openWishFromAnchor(starAnchorEl);
            });
        }

        function collectPublicWishes() {
            const nodes = hiddenDataStore
                ? Array.from(hiddenDataStore.querySelectorAll('.js-wish-item'))
                : (wishListContainer ? Array.from(wishListContainer.querySelectorAll('.lx-wish-card')) : []);

            return nodes.map(function (node) {
                return {
                    author: node.dataset.author || '',
                    content: node.dataset.content || '',
                    color: sanitizeHex(node.dataset.color),
                    itemType: (node.dataset.itemType || 'bauble').toLowerCase()
                };
            });
        }

        function renderTreeItems() {
            if (!ornamentLayer) return;

            while (ornamentLayer.firstChild) ornamentLayer.removeChild(ornamentLayer.firstChild);
            if (giftsLayer) {
                while (giftsLayer.firstChild) giftsLayer.removeChild(giftsLayer.firstChild);
            }
            if (ornamentDefs) {
                while (ornamentDefs.firstChild) ornamentDefs.removeChild(ornamentDefs.firstChild);
            }

            const allWishes = collectPublicWishes();
            const canopyWishes = [];
            const giftWishes = [];

            allWishes.forEach(function (w) {
                if (giftsLayer && w.itemType === 'gift') {
                    giftWishes.push(w);
                } else {
                    canopyWishes.push(w);
                }
            });

            const slots = isPanoramicTree ? PANORAMIC_CANOPY_SLOTS : COMPACT_CANOPY_SLOTS;
            const canopyLimit = Math.min(canopyWishes.length, slots.length);
            for (let i = 0; i < canopyLimit; i++) {
                ornamentLayer.appendChild(buildCanopyOrnament(slots[i], canopyWishes[i], ornamentDefs, i, isPanoramicTree));
            }

            if (giftsLayer) {
                const giftLimit = Math.min(giftWishes.length, PANORAMIC_GIFT_SLOTS.length);
                for (let i = 0; i < giftLimit; i++) {
                    giftsLayer.appendChild(buildBaseGiftBox(PANORAMIC_GIFT_SLOTS[i], giftWishes[i]));
                }
            }
        }

        function bindWishCardClick(cardBtn) {
            cardBtn.addEventListener('click', function () {
                openWishDetail({
                    isStar: false,
                    author: cardBtn.dataset.author || '',
                    content: cardBtn.dataset.content || '',
                    color: cardBtn.dataset.color || '#F5C563',
                    itemType: cardBtn.dataset.itemType || 'bauble'
                });
            });
        }

        if (wishListContainer) {
            wishListContainer.querySelectorAll('.lx-wish-card').forEach(bindWishCardClick);
        }

        renderTreeItems();

        // Bind live character counters
        document.querySelectorAll('textarea[data-char-target]').forEach(function (ta) {
            const target = document.querySelector(ta.dataset.charTarget);
            if (!target) return;
            const sync = function () { target.textContent = String(ta.value.length); };
            ta.addEventListener('input', sync);
            sync();
        });

        const legacyTextarea = document.getElementById('wishContent');
        const legacyCounter = document.getElementById('wish-char-count');
        if (legacyTextarea && legacyCounter && !legacyTextarea.dataset.charTarget) {
            const syncLegacy = function () { legacyCounter.textContent = String(legacyTextarea.value.length); };
            legacyTextarea.addEventListener('input', syncLegacy);
            syncLegacy();
        }

        function prependPublicWishData(wish) {
            const itemType = wish.itemType || 'bauble';
            const color = sanitizeHex(wish.ornamentColor);

            if (hiddenDataStore) {
                const span = document.createElement('span');
                span.className = 'js-wish-item';
                span.dataset.author = wish.authorName || '';
                span.dataset.content = wish.wishContent || '';
                span.dataset.color = color;
                span.dataset.itemType = itemType;
                hiddenDataStore.prepend(span);

                while (hiddenDataStore.children.length > 20) {
                    hiddenDataStore.removeChild(hiddenDataStore.lastElementChild);
                }
            }

            if (wishListContainer) {
                const emptyHint = document.getElementById('wish-empty-hint');
                if (emptyHint) emptyHint.remove();

                const btn = document.createElement('button');
                btn.type = 'button';
                btn.className = 'lx-wish-card';
                btn.dataset.author = wish.authorName || '';
                btn.dataset.content = wish.wishContent || '';
                btn.dataset.color = color;
                btn.dataset.itemType = itemType;

                const orb = document.createElement('span');
                orb.className = 'lx-wish-orb';
                orb.style.backgroundColor = color;

                const body = document.createElement('div');
                body.className = 'min-w-0 flex-grow-1';

                const authorEl = document.createElement('div');
                authorEl.className = 'lx-wish-author';
                authorEl.textContent = wish.authorName || '';

                const snippetEl = document.createElement('div');
                snippetEl.className = 'lx-wish-snippet';
                snippetEl.textContent = wish.wishContent || '';

                body.appendChild(authorEl);
                body.appendChild(snippetEl);
                btn.appendChild(orb);
                btn.appendChild(body);

                bindWishCardClick(btn);
                wishListContainer.prepend(btn);

                while (wishListContainer.children.length > 20) {
                    wishListContainer.removeChild(wishListContainer.lastElementChild);
                }
            }

            renderTreeItems();
        }

        const wishForms = new Set();
        document.querySelectorAll('.js-wish-ajax-form').forEach(function (f) { wishForms.add(f); });
        const legacyForm = document.getElementById('wish-form');
        if (legacyForm) wishForms.add(legacyForm);

        wishForms.forEach(function (form) {
            form.addEventListener('submit', async function (e) {
                e.preventDefault();

                form.querySelectorAll('[data-wish-error]').forEach(function (el) {
                    el.textContent = '';
                    el.classList.add('d-none');
                });

                const submitBtn = form.querySelector('button[type="submit"]');
                if (submitBtn) submitBtn.disabled = true;

                try {
                    const formData = new FormData(form);
                    const params = new URLSearchParams();
                    formData.forEach(function (val, key) {
                        params.append(key, String(val));
                    });

                    const res = await fetch(form.action, {
                        method: 'POST',
                        headers: {
                            'Content-Type': 'application/x-www-form-urlencoded; charset=UTF-8',
                            'X-Requested-With': 'fetch'
                        },
                        body: params
                    });

                    let data;
                    try {
                        data = await res.json();
                    } catch (parseErr) {
                        window.location.reload();
                        return;
                    }

                    if (!res.ok || !data.success) {
                        const errs = data.errors || { general: data.message || 'Không thể lưu lời chúc, vui lòng thử lại.' };
                        Object.keys(errs).forEach(function (key) {
                            const errEl = form.querySelector('[data-wish-error="' + key + '"]');
                            if (errEl) {
                                errEl.textContent = errs[key];
                                errEl.classList.remove('d-none');
                            }
                        });
                        return;
                    }

                    if (!data.isPrivate && data.wish) {
                        prependPublicWishData(data.wish);
                    }

                    form.reset();
                    form.querySelectorAll('textarea[data-char-target]').forEach(function (ta) {
                        const target = document.querySelector(ta.dataset.charTarget);
                        if (target) target.textContent = '0';
                    });
                    if (form === legacyForm && legacyCounter) {
                        legacyCounter.textContent = '0';
                    }

                    const owningModal = form.closest('.modal');
                    if (owningModal && window.bootstrap) {
                        window.bootstrap.Modal.getOrCreateInstance(owningModal).hide();
                    }

                    showToast(data.message || (data.isPrivate
                        ? 'Đã gửi lời chúc riêng tới Hưng thành công!'
                        : 'Đã treo lời chúc lên cây thông thành công!'));
                } catch (err) {
                    const genEl = form.querySelector('[data-wish-error="general"]');
                    if (genEl) {
                        genEl.textContent = 'Lỗi kết nối mạng, vui lòng thử lại.';
                        genEl.classList.remove('d-none');
                    }
                } finally {
                    if (submitBtn) submitBtn.disabled = false;
                }
            });
        });
    }

    /* ======================================================================
       10. Admin Dashboard Tabs & Delete Confirmation Modal
       ====================================================================== */
    function initAdminDashboard() {
        if (window.location.hash === '#private-tab') {
            const privateTabBtn = document.getElementById('private-tab-btn');
            if (privateTabBtn && window.bootstrap) {
                window.bootstrap.Tab.getOrCreateInstance(privateTabBtn).show();
            }
        }

        document.querySelectorAll('[data-bs-toggle="tab"][data-tab-hash]').forEach(function (btn) {
            btn.addEventListener('shown.bs.tab', function () {
                const hash = btn.dataset.tabHash;
                if (hash && window.history && window.history.replaceState) {
                    window.history.replaceState(null, '', hash);
                }
            });
        });

        const deleteModalEl = document.getElementById('deleteConfirmModal');
        const deleteIdInput = document.getElementById('delete-wish-id');
        const deleteTabInput = document.getElementById('delete-wish-tab');
        const deleteAuthorEl = document.getElementById('delete-wish-author');

        if (deleteModalEl && deleteIdInput) {
            document.querySelectorAll('.js-delete-trigger').forEach(function (btn) {
                btn.addEventListener('click', function () {
                    deleteIdInput.value = btn.dataset.wishId || '';
                    if (deleteTabInput) deleteTabInput.value = btn.dataset.wishTab || 'public';
                    if (deleteAuthorEl) deleteAuthorEl.textContent = btn.dataset.wishAuthor || '';
                    if (window.bootstrap) {
                        window.bootstrap.Modal.getOrCreateInstance(deleteModalEl).show();
                    }
                });
            });
        }
    }
})();
