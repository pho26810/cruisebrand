/* =================================================
   品牌分頁共用 JS（princess.html 等品牌頁底部引用）
   - 開啟：面板從右側滑入
   - 關閉：× / 左側透明區 / Esc → 面板滑出，再通知首頁收起 iframe（js/brand-layer.js）
   - 章節側欄：捲過主視覺後出現，標出目前章節
   - 手機版頁籤：把目前品牌捲到中間
================================================= */
(function () {
    var root = document.documentElement;
    var reduceMotion = window.matchMedia("(prefers-reduced-motion: reduce)").matches;
    var inFrame = window.parent !== window;
    var SLIDE_TIME = 600; // 要和 brand.css 的 .brand-panel transition 時間一樣

    /* ---------- 開啟動畫 ---------- */
    // 先加 .brand-anim（面板在右邊外面），等瀏覽器畫完一格再加 .is-open 滑進來
    root.classList.add("brand-anim");
    requestAnimationFrame(function () {
        requestAnimationFrame(function () {
            root.classList.add("is-open");
        });
    });

    /* ---------- 關閉 ---------- */
    var closing = false;

    function closeBrand() {
        if (closing) return;
        closing = true;
        root.classList.remove("is-open");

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

        sidebar.classList.toggle("is-shown", firstSection.getBoundingClientRect().top <= line);

        var current = links[0];
        links.forEach(function (link) {
            var section = document.getElementById(link.getAttribute("href").slice(1));
            if (section && section.getBoundingClientRect().top <= line) current = link;
        });
        links.forEach(function (link) {
            link.classList.toggle("is-active", link === current);
        });
    }

    window.addEventListener("scroll", updateSidebar, { passive: true });
    window.addEventListener("resize", updateSidebar);
    updateSidebar();

    /* ---------- 手機版頁籤：目前品牌捲到中間 ---------- */
    var tabs = document.querySelector(".brand-tabs");
    var activeItem = document.querySelector(".brand-tab.is-active");
    activeItem = activeItem && activeItem.closest(".brand-tab-item");

    if (tabs && activeItem && tabs.scrollWidth > tabs.clientWidth) {
        tabs.scrollLeft = activeItem.offsetLeft + activeItem.offsetWidth / 2 - tabs.clientWidth / 2;
    }
})();
