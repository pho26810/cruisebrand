/* =================================================
   品牌分頁共用 JS（princess.html 等品牌頁底部引用）
   - 開啟：面板從右側滑入
   - 切換品牌（頁籤）：在首頁 iframe 裡不換頁，請首頁在底下載入新頁、準備好再換掉（js/brand-layer.js），才不會閃
   - 關閉：× / 左側透明區 / Esc → 面板滑出，再通知首頁收起 iframe（js/brand-layer.js）
   - 章節側欄：捲過主視覺後出現，標出目前章節
   - 手機版頁籤：把目前品牌捲到中間
================================================= */
(function () {
    var root = document.documentElement;
    var reduceMotion = window.matchMedia("(prefers-reduced-motion: reduce)").matches;
    var inFrame = window.parent !== window;
    var SLIDE_TIME = 600; // 要和 brand.css 的 .brand-panel transition 時間一樣

    /* ---------- 捲動 ----------
       電腦版：整個頁面捲動。手機版：頁面不動，只有面板（.brand-panel）裡面捲動（css/brand.css）。
       下面幾個功能都用這裡的函式，不用分別判斷是哪一種 */
    var panel = document.querySelector(".brand-panel");

    // 是不是手機版的「面板裡面捲動」
    function isPanelScroll() {
        return !!panel && getComputedStyle(panel).overflowY === "auto";
    }

    // 目前捲了多少
    function getScrollY() {
        return isPanelScroll() ? panel.scrollTop : window.scrollY;
    }

    // 是不是捲到底了
    function isAtBottom() {
        var box = isPanelScroll() ? panel : document.documentElement;
        return getScrollY() + box.clientHeight >= box.scrollHeight - 2;
    }

    // 兩種捲動都監聽
    function onScroll(callback) {
        window.addEventListener("scroll", callback, { passive: true });
        if (panel) panel.addEventListener("scroll", callback, { passive: true });
    }

    /* ---------- 開啟動畫 ---------- */
    // 先加 .brand-anim（面板在右邊外面），等瀏覽器畫完一格再加 .is-open 滑進來
    // .brand-anim 其實已經由品牌頁 <head> 的 inline script 加過（避免本檔載太慢、面板先畫在原位），這裡重複加不影響
    // 從品牌頁籤切換過來時，<head> 已經連 .is-open 一起加好，這裡再加也不會有動畫
    var switched = root.classList.contains("is-open");
    root.classList.add("brand-anim");

    if (switched) {
        // 切換過來的新頁：這時還疊在舊頁底下（js/brand-layer.js）。
        // 等主視覺圖片載好、畫上畫面，才通知首頁拿掉舊頁，換過去時不會看到圖片晚一步出現
        whenKvReady(function () {
            if (inFrame) window.parent.postMessage({ type: "brand-opening" }, "*");
        });
    } else {
        requestAnimationFrame(function () {
            requestAnimationFrame(function () {
                root.classList.add("is-open");
                // 通知首頁：面板開始滑入，背景模糊同時出現（js/brand-layer.js）
                if (inFrame) window.parent.postMessage({ type: "brand-opening" }, "*");
            });
        });
    }

    // 主視覺圖片載好並解碼後執行 callback；最多等 1.5 秒，圖片太慢或載入失敗也照樣繼續
    function whenKvReady(callback) {
        var done = false;
        function go() {
            if (done) return;
            done = true;
            // 再等兩格，確定圖片已經畫上畫面
            requestAnimationFrame(function () {
                requestAnimationFrame(callback);
            });
        }

        setTimeout(go, 1500);
        var img = document.querySelector(".brand-kv-photo-img");
        if (!img) return go();
        // decode() 會等圖片下載完再解碼，完成後 resolve；失敗也照樣繼續
        if (img.decode) {
            img.decode().then(go, go);
        } else if (img.complete) {
            go();
        } else {
            img.addEventListener("load", go);
            img.addEventListener("error", go);
        }
    }

    /* ---------- 切換品牌：不播滑入、不閃 ---------- */
    document.addEventListener("click", function (e) {
        var tab = e.target.closest(".brand-tab");
        if (!tab) return;
        var href = tab.getAttribute("href");
        // 還沒做的品牌（#）、目前這一頁、或按著 Ctrl / ⌘ / Shift 開新分頁時，照連結原本的行為
        if (!href || href.charAt(0) === "#" || tab.classList.contains("is-active")) return;
        if (e.ctrlKey || e.metaKey || e.shiftKey) return;

        // 記下時間，新頁 <head> 的 inline script 看到就直接顯示面板、不滑入
        try {
            sessionStorage.setItem("brand-switch", String(Date.now()));
        } catch (err) {} // 寫不進去就照常滑入

        // 直接開這一頁時（不在 iframe 裡）照常換頁：整頁換頁時瀏覽器會留著舊畫面到新頁畫好，不會閃
        if (!inFrame) return;

        // 在 iframe 裡換頁，舊頁清掉到新頁畫好之間會透出首頁（閃一下）。
        // 改成請首頁在底下另開一個 iframe 載入新頁，準備好再換掉這一頁
        e.preventDefault();
        var current = document.querySelector(".brand-tab.is-active");
        if (current) {
            current.classList.remove("is-active");
            current.removeAttribute("aria-current");
        }
        tab.classList.add("is-active"); // 先換選取樣式，讓人知道點到了
        window.parent.postMessage({ type: "brand-switch", page: tab.href }, "*");
    });

    /* ---------- 關閉 ---------- */
    var closing = false;

    function closeBrand() {
        if (closing) return;
        closing = true;
        root.classList.remove("is-open");

        // 通知首頁：面板開始滑出，背景模糊跟著淡掉（js/brand-layer.js）
        if (inFrame) window.parent.postMessage({ type: "brand-closing" }, "*");

        setTimeout(
            function () {
                if (inFrame) {
                    // 在首頁的 iframe 裡：請首頁把 iframe 收起來
                    window.parent.postMessage({ type: "brand-close" }, "*");
                    closing = false;
                } else {
                    // 直接開這一頁時：回首頁
                    location.href = "index.html";
                }
            },
            reduceMotion ? 0 : SLIDE_TIME
        );
    }

    // 事件綁在 document 上，元素之後被換掉也不會失效
    document.addEventListener("click", function (e) {
        if (e.target.closest(".js-brand-close")) {
            e.preventDefault();
            closeBrand();
        }
    });

    document.addEventListener("keydown", function (e) {
        if (e.key === "Escape") closeBrand();
    });

    /* ---------- 章節側欄 ---------- */
    var sidebar = document.querySelector(".brand-sidebar");
    var links = Array.prototype.slice.call(document.querySelectorAll(".brand-sidebar-link"));
    var firstSection = document.getElementById("sec01");

    function updateSidebar() {
        if (!sidebar || !firstSection) return;
        var line = window.innerHeight / 2; // 區塊頂端捲過畫面中線，就算進入該區塊

        // 先把位置全部讀完，最後才改 class：改完 class 又讀位置，瀏覽器得當場重算版面
        var shown = firstSection.getBoundingClientRect().top <= line;
        var current = links[0];
        links.forEach(function (link) {
            var section = document.getElementById(link.getAttribute("href").slice(1));
            if (section && section.getBoundingClientRect().top <= line) current = link;
        });
        // 最後一區（其他消費）很短，捲到底時頂端還過不了中線，所以捲到底就直接選最後一個
        if (isAtBottom()) {
            current = links[links.length - 1];
        }

        sidebar.classList.toggle("is-shown", shown);
        links.forEach(function (link) {
            link.classList.toggle("is-active", link === current);
        });
    }

    // 捲動事件可能一格觸發好幾次，合併成每個畫格最多算一次
    var sidebarQueued = false;
    function queueSidebar() {
        if (sidebarQueued) return;
        sidebarQueued = true;
        requestAnimationFrame(function () {
            sidebarQueued = false;
            updateSidebar();
        });
    }

    onScroll(queueSidebar);
    window.addEventListener("resize", queueSidebar);
    updateSidebar();

    /* ---------- 手機版頁籤：目前品牌捲到中間 ----------
       找 .brand-tab.is-active（各品牌頁在自己的頁籤加 is-active），
       讓它的中心對齊頁籤列的中心。7 個品牌頁共用這段，不用另外設定。
       排在最前面（MSC）或最後面（EJ）的頁籤，前後沒有足夠的空間可以捲，會盡量靠近中間。
       字型晚載入、轉向或改變視窗寬度時，頁籤寬度會變，所以這些時候都重算一次。 */
    var tabs = document.querySelector(".brand-tabs");
    var activeTab = document.querySelector(".brand-tab.is-active");

    function centerActiveTab() {
        if (!tabs || !activeTab || tabs.scrollWidth <= tabs.clientWidth) return;
        var box = tabs.getBoundingClientRect();
        var r = activeTab.getBoundingClientRect();
        tabs.scrollLeft += r.left + r.width / 2 - (box.left + box.width / 2);
    }

    centerActiveTab();

    // 手機捲動時網址列伸縮也會觸發 resize，只有寬度真的變了才重算，免得把使用者滑過的頁籤拉回來
    var lastWidth = window.innerWidth;
    window.addEventListener("resize", function () {
        if (window.innerWidth === lastWidth) return;
        lastWidth = window.innerWidth;
        centerActiveTab();
    });
    if (document.fonts && document.fonts.ready) document.fonts.ready.then(centerActiveTab);

    /* ---------- 手機版頁首：依捲動方向切換樣式 ----------
       在最頂端：不加 class（頁籤列，背景不透明）
       往上滑：.is-scrolled（頁籤列，白色漸層背景）
       往下滑：.is-scrolled + .is-down（點我看行程、報名遊輪講座）
       電腦版的 CSS 沒有用到這兩個 class，所以電腦版不受影響。 */
    var head = document.querySelector(".brand-head");
    var lastY = getScrollY();
    var MIN_MOVE = 5; // 移動小於 5px 不切換，免得手指輕微晃動時一直閃

    function updateHead() {
        if (!head) return;
        var y = getScrollY();

        // 到頂了（iOS 往下拉過頭時會是負的）：恢復原本的樣子
        if (y <= 0) {
            head.classList.remove("is-scrolled", "is-down");
            lastY = y;
            return;
        }

        head.classList.add("is-scrolled");
        if (Math.abs(y - lastY) < MIN_MOVE) return;
        head.classList.toggle("is-down", y > lastY);
        lastY = y;
    }

    onScroll(updateHead);
    updateHead();

    /* ---------- 手機版輪播（.js-carousel） ----------
       HTML：.js-carousel 裡放 .js-carousel-track（可左右滑的清單）、
       .js-carousel-prev / .js-carousel-next（箭頭）、.js-carousel-current / .js-carousel-total（頁碼）。
       滑動停在哪一張由 CSS 的 scroll-snap 決定；JS 只負責箭頭、頁碼，
       第一張隱藏左箭頭、最後一張隱藏右箭頭，不循環。 */

    // 目前是第幾張（從 0 算）：中心離清單中心最近的那一張
    function currentIndex(track) {
        var box = track.getBoundingClientRect();
        var center = box.left + box.width / 2;
        var best = 0;
        var bestDist = Infinity;
        for (var i = 0; i < track.children.length; i++) {
            var r = track.children[i].getBoundingClientRect();
            var dist = Math.abs(r.left + r.width / 2 - center);
            if (dist < bestDist) {
                bestDist = dist;
                best = i;
            }
        }
        return best;
    }

    function updateCarousel(carousel) {
        var track = carousel.querySelector(".js-carousel-track");
        if (!track) return;
        var index = currentIndex(track);
        var last = track.children.length - 1;
        var current = carousel.querySelector(".js-carousel-current");
        var total = carousel.querySelector(".js-carousel-total");
        var prev = carousel.querySelector(".js-carousel-prev");
        var next = carousel.querySelector(".js-carousel-next");

        if (current) current.textContent = index + 1;
        if (total) total.textContent = last + 1;
        if (prev) prev.hidden = index === 0;
        if (next) next.hidden = index === last;
    }

    // 捲到第 index 張，讓它停在清單中間
    function goTo(track, index) {
        var slide = track.children[index];
        if (!slide) return;
        var box = track.getBoundingClientRect();
        var r = slide.getBoundingClientRect();
        track.scrollBy({
            left: r.left + r.width / 2 - (box.left + box.width / 2),
            behavior: reduceMotion ? "auto" : "smooth",
        });
    }

    document.addEventListener("click", function (e) {
        var btn = e.target.closest(".js-carousel-prev, .js-carousel-next");
        if (!btn) return;
        var carousel = btn.closest(".js-carousel");
        var track = carousel && carousel.querySelector(".js-carousel-track");
        if (!track) return;
        var step = btn.classList.contains("js-carousel-next") ? 1 : -1;
        goTo(track, currentIndex(track) + step);
    });

    // scroll 事件不會往上傳，用 capture（第三個參數 true）才能在 document 上收到清單的捲動
    document.addEventListener(
        "scroll",
        function (e) {
            var el = e.target;
            if (el.classList && el.classList.contains("js-carousel-track")) {
                updateCarousel(el.closest(".js-carousel"));
            }
        },
        true
    );

    function updateAllCarousels() {
        document.querySelectorAll(".js-carousel").forEach(updateCarousel);
    }

    window.addEventListener("resize", updateAllCarousels);
    updateAllCarousels();

    /* ---------- 左右滑動的清單：快進入畫面時，先載入整組圖片 ----------
       圖片有 loading="lazy"，瀏覽器不會先載右邊還沒滑到的圖，滑過去會先看到空白。
       清單離畫面剩一個螢幕高時，把裡面的圖改成立即載入。
       電腦版清單不能左右滑動（全部攤開），照原本的 lazy 就好 */
    var SLIDE_LISTS =
        ".feature-list, .profile-photos, .facility-list, .dining-list, .shop-list, .cabin-list, .kids-list, .adults-photos, .activity-list";

    if ("IntersectionObserver" in window) {
        var slideObserver = new IntersectionObserver(
            function (entries) {
                entries.forEach(function (entry) {
                    var list = entry.target;
                    if (!entry.isIntersecting || list.scrollWidth <= list.clientWidth) return;
                    list.querySelectorAll('img[loading="lazy"]').forEach(function (img) {
                        img.loading = "eager";
                    });
                    slideObserver.unobserve(list);
                });
            },
            // root 要指定（手機版是面板、電腦版是 document）：品牌頁在 iframe 裡，不指定的話 rootMargin 不會生效
            { root: isPanelScroll() ? panel : document, rootMargin: "100% 0px" }
        );
        document.querySelectorAll(SLIDE_LISTS).forEach(function (list) {
            slideObserver.observe(list);
        });
    }
})();
