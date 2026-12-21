/* 航線地圖用的 JS（由 index.html 底部引用，放在 act_grup_multi_new.js 之後） */

/* ===== 手機版：按區域按鈕，切換下方顯示的品牌清單 ===== */
// 監聽整個頁面的點擊，再判斷是不是點到區域按鈕
//（不直接綁在按鈕上，萬一頁面被其他程式重新產生，按鈕仍然有效）
document.addEventListener("click", function (event) {
    var tab = event.target.closest(".map-tab");
    if (!tab) return;

    // 先全部取消
    document.querySelectorAll(".map-tab").forEach(function (item) {
        item.setAttribute("aria-pressed", "false");
        item.classList.remove("is-active");
    });
    document.querySelectorAll(".map-region").forEach(function (item) {
        item.classList.remove("is-active");
    });

    // 再打開被按的那一個
    tab.setAttribute("aria-pressed", "true");
    tab.classList.add("is-active");
    document.getElementById(tab.getAttribute("aria-controls")).classList.add("is-active");
});

/* ===== 捲到地圖時，區域標題從模糊到清楚（樣式見 style.css「區域標題」） ===== */
// 先加 map-anim：標題進入模糊狀態（JS 沒執行就不會模糊）
document.documentElement.classList.add("map-anim");

// 每次捲動檢查標題是否捲到觸發線以上；看到一次就加 map-seen，之後不再檢查
//（每次重新抓標題、class 加在 <html>，頁面被 Vue 重新產生也不受影響）
// 觸發線 = 畫面高度的幾 %：數字越大越早觸發
var TRIGGER_PC = 0.7; // 電腦版：70%
var TRIGGER_MOBILE = 0.9; // 手機版：90%（螢幕矮、小標字小，要早一點）

function checkMapSeen() {
    var isMobile = window.matchMedia("(max-width: 768px)").matches;
    var triggerLine = window.innerHeight * (isMobile ? TRIGGER_MOBILE : TRIGGER_PC);

    // 電腦版看 .map-region-head、手機版看 .map-label；隱藏的那組高度是 0，跳過
    var titles = document.querySelectorAll(".map-region-head, .map-label");
    for (var i = 0; i < titles.length; i++) {
        var rect = titles[i].getBoundingClientRect();
        if (rect.height > 0 && rect.top < triggerLine && rect.bottom > 0) {
            document.documentElement.classList.add("map-seen");
            window.removeEventListener("scroll", checkMapSeen);
            return;
        }
    }
}
window.addEventListener("scroll", checkMapSeen, { passive: true });

// 開頁面時地圖已在畫面中也要觸發；等兩個畫格，讓模糊先畫出來，才看得到變清楚的過程
requestAnimationFrame(function () {
    requestAnimationFrame(checkMapSeen);
});
