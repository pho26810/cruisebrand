/* =================================================
   首頁專用側邊欄（.side-nav），樣式見 css/sidebar-home.css
   - 捲過主視覺高度的 50%：側邊欄和回到頂端按鈕加 .is-shown（底部橫條一直顯示，不受影響）
   - 點「查看遊輪產品、聯絡我們、分享資訊」：該項目加 .is-open 展開選單，一次只開一個
   - 電腦版滑鼠移上去就會展開（寫在 CSS），點擊給觸控和鍵盤使用
   事件都綁在 document 上，頁面被 Vue（act_grup_multi_new.js）重新產生也不受影響
================================================= */
(function () {
    var SHOW_AT = 0.5; // 捲過主視覺高度的幾 % 才出現

    function updateShown() {
        var hero = document.querySelector(".hero");
        if (!hero) return;
        var show = window.scrollY > hero.offsetHeight * SHOW_AT;
        document.querySelectorAll(".side-nav, .gotop").forEach(function (el) {
            el.classList.toggle("is-shown", show);
        });
    }

    window.addEventListener("scroll", updateShown, { passive: true });
    window.addEventListener("resize", updateShown);
    window.addEventListener("load", updateShown);
    updateShown();

    // 只展開 item，其他都收起來；item 是 null 就全部收起來
    function openOnly(item) {
        document.querySelectorAll(".side-nav-item").forEach(function (el) {
            var open = el === item;
            el.classList.toggle("is-open", open);
            var btn = el.querySelector(".side-nav-btn[aria-expanded]");
            if (btn) btn.setAttribute("aria-expanded", open);
        });
    }

    // 分享的網址：目前頁面，去掉 # 後面的部分
    function pageUrl() {
        return location.href.split("#")[0];
    }

    var SHARE = {
        line: "https://timeline.line.me/social-plugin/share?url=",
        fb: "https://www.facebook.com/sharer/sharer.php?u=",
    };

    // 複製連結，文字暫時改成「複製完成」
    function copyLink(btn) {
        var text = btn.querySelector(".side-nav-link-text");
        function show(message) {
            text.textContent = message;
            setTimeout(function () {
                text.textContent = "複製連結";
            }, 1500);
        }
        // 只有 https 網頁才有 navigator.clipboard
        if (!navigator.clipboard) return show("複製失敗");
        navigator.clipboard.writeText(pageUrl()).then(
            function () {
                show("複製完成");
            },
            function () {
                show("複製失敗");
            },
        );
    }

    document.addEventListener("click", function (e) {
        // 回到頂端（減少動態效果時直接跳）
        if (e.target.closest(".gotop")) {
            var reduce = window.matchMedia("(prefers-reduced-motion: reduce)").matches;
            window.scrollTo({ top: 0, behavior: reduce ? "auto" : "smooth" });
        }

        // 還沒填網址的連結（href="#"）：點了不要跳到頁面最上面
        if (e.target.closest('.side-nav-link[href="#"]')) e.preventDefault();

        // 分享到 LINE、FB
        var share = e.target.closest("[data-share]");
        if (share) window.open(SHARE[share.dataset.share] + encodeURIComponent(pageUrl()), "_blank", "noopener");

        var copy = e.target.closest(".js-copy-link");
        if (copy) copyLink(copy);

        // 展開、收起選單
        var btn = e.target.closest(".side-nav-btn[aria-expanded]");
        if (btn) {
            var item = btn.closest(".side-nav-item");
            openOnly(item.classList.contains("is-open") ? null : item);
        } else if (e.target.closest(".side-nav-close") || !e.target.closest(".side-nav-panel")) {
            openOnly(null); // 點 ✕ 或選單以外的地方
        }
    });

    document.addEventListener("keydown", function (e) {
        if (e.key === "Escape") openOnly(null);
    });

    // 電腦版：滑鼠離開側邊欄就收起來，不然點過的選單會一直開著
    var nav = document.querySelector(".side-nav");
    if (nav && window.matchMedia("(hover: hover) and (min-width: 961px)").matches) {
        nav.addEventListener("mouseleave", function () {
            openOnly(null);
        });
    }
})();
