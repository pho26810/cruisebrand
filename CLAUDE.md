# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## 工作方式

- 動手修改前，先寫出 plan 給使用者確認，確認後才開始做。
- 執行中遇到問題或不確定的地方，先停下來問使用者，不要自行假設。
- 使用者是 CSS 新手：少用自訂變數、選擇器保持單純，必要的觀念（如 `cqw`）在 CSS 裡加註解說明。
- 除非必要，不寫死寬高；優先由內容撐開，或用比例（`aspect-ratio`、百分比）計算。
- CSS 選擇器儘量只用 class，不用 `li`、`ul`、`a`、`span`、`p`、`img`、`picture` 等標籤選擇器（換標籤或多包一層就會失效）。唯一例外是 `.hero > *`（banner 的直接子元素自動成為圖層）。`:hover`、`:nth-child`、`:has`、`:not` 等狀態／順序選擇可以用。
- hover：手機沒有真正的 hover，點擊時還可能觸發 `:hover` 並卡住。重要資訊或功能不可只靠 hover 呈現；hover 效果一律包在 `@media (hover: hover) { ... }` 裡，只在有滑鼠的裝置生效。

## 專案說明

這是一個單一的靜態活動頁面（`cruisebrand.html`），由公司的「活動網頁範本」建立。沒有建置流程、套件管理、linter 或測試，直接編輯 HTML/CSS 即可。頁面需在公司的 classic ASP 伺服器上運行，無法單獨使用。

## 伺服器端相依（不在此資料夾內）

`cruisebrand.html` 依賴只存在於正式伺服器上的資源，因此在本機開啟時不會顯示 header/footer 與產品資料：

- ASP SSI include：`/public/header_app.asp`（活動頁專用 header）與 `/action/public/footer.asp`。
- ASP 變數：`<%=strlink%>`、`<%=strbanner%>`、`<%=bodyclass%>`、`<%=p_server_name%>`（用於 `og:url` / `og:image`）。
- 共用 JS：`/action/public/js/act_grup_multi_new.js`（以及 CDN 載入的 Vue 與 axios），必須放在 `</body>` 前引用。**請勿再引用 jQuery**：`/public` 已提供，重複引用會造成版本衝突。

## 產品（團號）資料綁定

`act_grup_multi_new.js` 會依團號自動填入資料：

- `mgrup="..."`：基本團號。`grup="..."` + `mgrup="..."`：個團。所有設定都必須有基本團號，且一個畫面中只能有一個基本團號。
- 帶有 `data-column="..."` 的子元素會被填入：`GRUP_SNM`（行程名稱）、`GRUP_POINT`（行程亮點）、`GRUP_DISCOUNT`（優惠活動）、`GRUP_DT`（出發日期）、`GRUP_PRICE`（售價）、`GRUP_IMG`（會在其中產生 `<img>`）、`GRUP_LINK`（設定 `href`）。
- 團號無效時（出發日已過、非正常出團、沒有價格、未上架、或已過報名截止日），該元素會被加上 `class="findout"`，`default.css` 會將 `.findout` 隱藏。
- `json/adsetting.json` 的 `Mgroup_list` 可依 `MGRUP_CD` 以自訂文字覆蓋系統抓到的 `GRUP_SNM`、`GRUP_POINT`、`GRUP_DISCOUNT`、`GRUP_DT`。

BBC 不要露出的元素，請加上 class `.no_bbc`。

## CSS 架構

載入順序很重要：`base.css` → `default.css` → `style.css`。

- `css/base.css`：`:root` 上的設計變數（字級 `--fs-*` 以 `--fs-df` 為 rem 基準，並在 1600/1440/1280/768/320 斷點縮小；色階 `--black*`、`--white*`、`--dark*`、`--pale*`；字型；`--max-width`）。Google Fonts 的 `@import` 也放在這裡，未使用的已註解。
- `css/default.css`：共用 reset 與範本工具 class，請優先沿用而不要重寫：`.wrapper`/`#wrapper`（頁面容器，最大 1920px）、`.df-width`（置中內容區）、`.pc`/`.tablet`/`.mobile` 顯示切換（≤768px、≤480px）、`.df-box`/`.df-mask`/`.df-close`（彈窗）、`.df-video`、`.gotop`、`.btn`。另外也會隱藏 `.topbanner*` 與 `.findout`。
- `css/style.css`：本活動頁專屬樣式，新增的樣式請寫在這裡。

## Banner（`.hero`）定位寫法

- `.hero` 只寫一次整體比例（電腦 `1920 / 1000`、手機 `450 / 750`），裡面的圖層全部 `position: absolute`。
- 所有位置、尺寸、字級、間距一律寫成「設計稿數字 ÷ 設計稿寬 × 100cqw」（電腦 ÷1920、手機 ÷450），例如 `top: calc(106 / 1920 * 100cqw)`。`.hero` 有 `container-type: inline-size`，所以 `cqw` = banner 寬度的 1%。
- 高度交給圖片原始比例。貼齊右邊的元素用 `right: 0`，不要算 left。
- 電腦 / 手機換圖用 HTML 的 `<picture>`，CSS 不寫圖片網址（桂冠背景例外）。只在單一裝置出現的元素用 `default.css` 的 `.pc`（>768 顯示）/ `.tablet`（≤768 顯示，含手機）；不要用 `.mobile`，它只在 ≤480 顯示。
- 同一元素的電腦版與手機版樣式寫在同一區塊，斷點 768px。
- 例外：`.hero-scroll` 是固定大小（>768px 寬 62px、字 13px；≤768px 寬 55px、字 11px），只有 `top` 跟著比例走。
- 命名：區塊用 `hero-xxx`，同一種東西的不同款式用 BEM 的 `--`（例如 `hero-wave--dark`、`hero-prism--center`），`is-` 只留給狀態（如 `is-active`）。主視覺叫 `.hero-kv`，對應圖檔 `kv.jpg`。
- 稜鏡（`.hero-prism`）與電腦版陽光（`.hero-light`）用 CSS `filter` 動畫（`brightness`、`hue-rotate`）做閃爍／變色，稜鏡與陽光明暗同節奏（1.6 秒 alternate），各稜鏡只用負的 `animation-delay` 錯開。波浪（SVG `dur` 4 秒，白浪 `begin=-2s` 晚半拍）與 scroll 浮動（2 秒 alternate = 來回 4 秒）同週期。手機版太陽畫在 `kv-m.png` 裡，沒有獨立圖層。
- 品牌深藍色用 `base.css` 的 `--navy`；`images/wave-*.svg` 裡是直接寫色碼，改色要一起改。
- 波浪：`images/wave-*.svg` 照設計稿輪廓描出，固定不水平移動；動畫用 SVG 內的 `<animate>`（SMIL，Safari 也支援）讓左右兩側輪流往上抬、中間 scroll 附近不動；只往上不往下（設計稿位置是最低點），否則電腦版右側會低於主視覺圖底部（870）而穿幫。SVG 上方預留起伏空間（電腦 10、手機 6），CSS 的 `top`/`height` 因此比設計稿多這個數。動畫寫在 SVG 裡，`prefers-reduced-motion` 關不掉。重新產生 SVG 的腳本不在專案內。

## 圖片

`images/` 的命名規則：`*_2x.png` 為高解析度（retina）版本，`-m` 結尾為手機版（例如 `kv.jpg` / `kv-m.png`、`h1_2x.png` / `h1-m_2x.png`、`prism-top.png` / `prism-top-m.png`）。
