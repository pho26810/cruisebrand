/* =================================================
   首頁：品牌分頁圖層
   - 點有 data-brand-page 的連結（地圖上的品牌）→ 用 iframe 打開品牌頁
   - 品牌頁開始滑入時會傳 { type: "brand-opening" } 過來 → 背景模糊出現（和滑入同步）
   - 品牌頁開始滑出時會傳 { type: "brand-closing" } 過來 → 背景模糊淡掉（和滑出同步）
   - 品牌頁滑出完畢會傳 { type: "brand-close" } 過來（js/brand.js）→ 收起 iframe
   - 事件綁在 document 上，頁面被 Vue（act_grup_multi_new.js）重新產生後也不會失效
   - JS 沒執行時，連結會直接換頁到品牌頁
================================================= */
(function () {
    var root = document.documentElement;
    var layer = document.querySelector(".brand-layer");
    var frame = document.querySelector(".brand-layer-frame");
    var opener = null; // 記住是哪個連結打開的，關閉後把焦點還給它

    if (!layer || !frame) return;

    function openBrand(page, link) {
        opener = link;
        frame.src = page;
        layer.hidden = false;
        root.classList.add("is-brand-open");
        frame.focus();
        // 背景模糊（css/style.css）不在這裡加：要等品牌頁開始滑入、傳 brand-opening 過來才加，
        // 否則品牌頁還在載入時，首頁就先模糊了
    }

    function closeBrand() {
        layer.classList.remove("is-blur");
        layer.hidden = true;
        frame.src = "about:blank";
        root.classList.remove("is-brand-open");
        if (opener) opener.focus();
    }

    document.addEventListener("click", function (e) {
        var link = e.target.closest("[data-brand-page]");
        if (!link) return;
        e.preventDefault();
        openBrand(link.getAttribute("data-brand-page"), link);
    });

    window.addEventListener("message", function (e) {
        // 只接受 iframe 裡的品牌頁傳來的訊息
        if (e.source !== frame.contentWindow) return;
        if (!e.data) return;
        if (e.data.type === "brand-opening" && !layer.hidden) layer.classList.add("is-blur");
        if (e.data.type === "brand-closing") layer.classList.remove("is-blur");
        if (e.data.type === "brand-close") closeBrand();
    });
})();
