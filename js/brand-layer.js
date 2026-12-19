/* =================================================
   首頁：品牌分頁圖層
   - 點有 data-brand-page 的連結（地圖上的品牌）→ 用 iframe 打開品牌頁
   - 品牌頁開始滑入時會傳 { type: "brand-opening" } 過來 → 背景模糊出現（和滑入同步）
   - 品牌頁開始滑出時會傳 { type: "brand-closing" } 過來 → 背景模糊淡掉（和滑出同步）
   - 品牌頁滑出完畢會傳 { type: "brand-close" } 過來（js/brand.js）→ 收起 iframe
   - 品牌頁點頁籤切換品牌時會傳 { type: "brand-switch", page } 過來 →
     在目前的 iframe 底下另開一個載入新頁，新頁準備好（傳 brand-opening）才拿掉舊的。
     不直接在原本的 iframe 換頁：iframe 換頁時，舊頁清掉到新頁畫好之間是透明的，會閃出後面的首頁
   - 事件綁在 document 上，頁面被 Vue（act_grup_multi_new.js）重新產生後也不會失效
   - JS 沒執行時，連結會直接換頁到品牌頁
================================================= */
(function () {
    var root = document.documentElement;
    var layer = document.querySelector(".brand-layer");
    var frame = document.querySelector(".brand-layer-frame"); // 目前顯示的品牌頁
    var pending = null; // 切換品牌時，在底下載入中的新頁
    var pendingTimer = null;
    var opener = null; // 記住是哪個連結打開的，關閉後把焦點還給它

    if (!layer || !frame) return;

    function openBrand(page, link) {
        opener = link;
        // 從首頁打開一定要滑入：清掉切換品牌的標記（js/brand.js 點頁籤時寫的）。
        // 切換到一半就關閉時，新頁還沒讀到標記就被拿掉，標記會留下來
        try {
            sessionStorage.removeItem("brand-switch");
        } catch (e) {}
        frame.src = page;
        layer.hidden = false;
        root.classList.add("is-brand-open");
        frame.focus();
        // 背景模糊（css/style.css）不在這裡加：要等品牌頁開始滑入、傳 brand-opening 過來才加，
        // 否則品牌頁還在載入時，首頁就先模糊了
    }

    function closeBrand() {
        removePending();
        layer.classList.remove("is-blur");
        layer.hidden = true;
        frame.src = "about:blank";
        root.classList.remove("is-brand-open");
        if (opener) opener.focus();
    }

    /* ---------- 切換品牌 ---------- */

    function switchBrand(page) {
        removePending(); // 連點兩個品牌時，只留最後點的
        pending = frame.cloneNode(false);
        pending.src = page;
        // 載入中的新頁還不能操作：不讓螢幕閱讀器讀到、Tab 也跳不進去
        pending.setAttribute("aria-hidden", "true");
        pending.setAttribute("tabindex", "-1");
        // 插在目前這個前面：HTML 裡排在前面的疊在下面，新頁畫好前都被舊頁蓋住
        layer.insertBefore(pending, frame);

        // 保險：新頁一直沒傳 brand-opening（例如載入失敗），載完 2 秒後還是換過去，不要卡在舊頁
        pending.addEventListener("load", function () {
            clearTimeout(pendingTimer);
            pendingTimer = setTimeout(showPending, 2000);
        });
    }

    // 新頁準備好了：拿掉舊頁，新頁變成目前顯示的
    function showPending() {
        if (!pending) return;
        clearTimeout(pendingTimer);
        layer.removeChild(frame);
        frame = pending;
        pending = null;
        frame.removeAttribute("aria-hidden");
        frame.removeAttribute("tabindex");
        frame.focus();
    }

    function removePending() {
        clearTimeout(pendingTimer);
        if (pending) layer.removeChild(pending);
        pending = null;
    }

    /* ---------- 事件 ---------- */

    document.addEventListener("click", function (e) {
        var link = e.target.closest("[data-brand-page]");
        if (!link) return;
        e.preventDefault();
        openBrand(link.getAttribute("data-brand-page"), link);
    });

    window.addEventListener("message", function (e) {
        if (!e.data) return;

        // 載入中的新頁準備好了
        if (pending && e.source === pending.contentWindow) {
            if (e.data.type === "brand-opening") showPending();
            return;
        }

        // 其他訊息只接受目前顯示的品牌頁
        if (e.source !== frame.contentWindow) return;
        if (e.data.type === "brand-opening" && !layer.hidden) layer.classList.add("is-blur");
        if (e.data.type === "brand-closing") {
            removePending(); // 切換到一半就關閉：新頁不用再載了
            layer.classList.remove("is-blur");
        }
        if (e.data.type === "brand-close") closeBrand();
        if (e.data.type === "brand-switch" && e.data.page) switchBrand(e.data.page);
    });
})();
