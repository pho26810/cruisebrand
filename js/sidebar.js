/* =================================================
   網站右側側邊欄（首頁、品牌頁共用），樣式見 css/sidebar.css
   - 捲過主視覺高度的 70%：側邊欄加 .sidebar-effect 滑入，回到頂端按鈕加 .is-shown
   - 捲回去：拿掉 class，側邊欄藏回右邊外面
   側邊欄的 HTML 由公司的 header_sidebar.asp 產生，本機預覽時沒有它，程式會自動略過
================================================= */
(function () {
    var SHOW_AT = 0.7; // 捲過主視覺高度的幾 % 才出現

    function updateSidebar() {
        // 每次重新抓元素，頁面被 Vue（act_grup_multi_new.js）重新產生也不受影響
        var kv = document.querySelector(".hero, .brand-kv"); // 首頁 .hero、品牌頁 .brand-kv
        if (!kv) return;
        var show = window.scrollY > kv.offsetHeight * SHOW_AT;

        var sidebar = document.querySelector(".main_sidebar");
        var gotop = document.querySelector(".gotop");
        if (sidebar) sidebar.classList.toggle("sidebar-effect", show);
        if (gotop) gotop.classList.toggle("is-shown", show);
    }

    window.addEventListener("scroll", updateSidebar, { passive: true });
    window.addEventListener("resize", updateSidebar);
    window.addEventListener("load", updateSidebar);
    updateSidebar();

    document.addEventListener("click", function (e) {
        // 回到頂端（減少動態效果時直接跳）
        if (e.target.closest(".gotop")) {
            var reduce = window.matchMedia("(prefers-reduced-motion: reduce)").matches;
            window.scrollTo({ top: 0, behavior: reduce ? "auto" : "smooth" });
        }

        // 手機版「聯絡/分享」彈窗的 ✕（屬於 .msg-box-item-icon）：代替使用者再點一次「聯絡/分享」來關閉。
        // 公司的程式打開彈窗時會加 .btm-msg-now，有這個 class 才點，避免連點又打開
        var msgButton = document.querySelector(".btm-msg-now");
        if (msgButton && e.target.closest(".msg-box-item-icon")) msgButton.click();

        // 品牌頁在 iframe 裡：側邊欄的 LINE、FB、門市等連結改用新分頁開，
        // 不然會載入在 iframe 裡，取代品牌頁或被對方網站拒絕連線
        if (window.parent !== window) {
            var link = e.target.closest(".main_sidebar a[href^='http']");
            if (link) {
                link.target = "_blank";
                link.rel = "noopener";
            }
        }
    });
})();
