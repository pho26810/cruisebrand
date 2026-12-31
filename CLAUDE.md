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

**開發期間首頁和各品牌頁（`index`、`msc`、`princess`、`rci`、`ej`、`viking-ocean`、`viking-river`、`hx`）用 `.html`，專案完成、或要上傳測試機時，再把檔名和頁面之間的連結（含 `data-brand-page`、`js/brand.js` 關閉時回到的首頁）改成 `.asp`**，因為 `.html` 不會執行 ASP（沒有標頭、側邊欄、footer）。測試機目前是 `.asp`，所以開發期間不要單獨上傳 `js/brand.js`。`cruiseslecture/index.asp` 是公司的另一個頁面，不要改。

這是一個單一的靜態活動頁面（`index.html`），由公司的「活動網頁範本」建立。沒有建置流程、套件管理、linter 或測試，直接編輯 HTML/CSS 即可。頁面需在公司的 classic ASP 伺服器上運行，無法單獨使用。

## 伺服器端相依（不在此資料夾內）

`index.html` 依賴只存在於正式伺服器上的資源，因此在本機開啟時不會顯示 header/footer 與產品資料：

- ASP SSI include：首頁和品牌頁都用 `/action/public/header_sidebar.asp`（含網站右側側邊欄），首頁另外引用 `/action/public/footer.asp`。不可再和 `/public/header_app.asp` 同時引用（首頁改成 `.asp` 上測試機時，兩個一起引用曾出現 500 錯誤）。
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

- `css/base.css`：`:root` 上的設計變數（hover 的 transition 時間 `--hover-duration`，style.css 新增 hover 效果時沿用，不寫死 `0.3s`；字級 `--fs-*` 以 `--fs-df` 為 rem 基準，並在 1600/1440/1280/768/320 斷點縮小；色階 `--black*`、`--white*`、`--dark*`、`--pale*`；字型；`--max-width`）。Google Fonts 的 `@import` 也放在這裡，未使用的已註解；自備字型的 `@font-face` 也寫在這裡，且必須放在所有 `@import` 後面（否則 `@import` 會失效）。
- `css/default.css`：共用 reset 與範本工具 class，請優先沿用而不要重寫：`.wrapper`/`#wrapper`（頁面容器，最大 1920px；螢幕 1921px 以上不限寬）、`.df-width`（置中內容區）、`.pc`/`.tablet`/`.mobile` 顯示切換（≤768px、≤480px）、`.df-box`/`.df-mask`/`.df-close`（彈窗）、`.df-video`、`.gotop`、`.btn`。另外也會隱藏 `.topbanner*` 與 `.findout`。
- `css/style.css`：本活動頁專屬樣式，新增的樣式請寫在這裡。

## 字型

- 全站字型是 Noto Serif TC（思源明體），由 `base.css` 的 `--font-family` 指定（`.wrapper`、`.df-box` 套用）。Google Fonts 載入 200～700 的粗細；用到新的粗細前先確認網址有載入，否則瀏覽器會用相近粗細或模擬。
- `--font-family3` 是黑體，目前用在地圖品牌清單的標語。它的第一順位 Noto Sans TC 沒有 `@import`，所以實際會顯示電腦內建的黑體（Windows 是微軟正黑體、Mac 是黑體-繁或蘋方）。
- 英文小字用 Perpetua Titling MT Light（`font/Perpetua Titling MT/PERTILI.woff2`（由 `PERTILI.TTF` 以 `woff2_compress` 轉出）），以 `@font-face` 寫在 `base.css`，`font-weight: 300`。品牌分頁的英文小字用 Bold（`PERTIBD.woff2`，由 `PERTIBD.TTF` 以 npm 套件 `ttf2woff2` 轉出），`font-weight: 700`。兩種粗細的網頁使用授權都已確認。
- 上線後若英文字型或圖片沒出現，檢查 IIS 是否有 `.woff2`（`font/woff2`）與 `.webp`（`image/webp`）的 MIME 類型。

## 首頁專用側邊欄（`.side-nav`）

- 只有首頁用，和品牌頁的公司側邊欄（下一節）完全分開：HTML 寫在 `index.html` 底部，樣式 `css/sidebar-home.css`，JS `js/sidebar-home.js`；首頁不載入 `sidebar.css`、`sidebar.js`，並隱藏公司的 `.main_sidebar` 和 `.mobile_footer .bottom-bar`。設計稿：Figma `Br1vSnrDS4EwLniUacvZBO` 的 `3:111`、`3:130`（電腦）、`4:376`、`4:395`（手機）。
- 4 項：查看遊輪產品（8 個分類，**網址未提供，目前是 `href="#"`**）、報名遊輪講座（藍色流動漸層，新分頁）、聯絡我們、分享資訊（展開後的內容沿用公司原本的樣子，圖示在 `images/sidebar/`，手機版用 `bar-*.png`；手機版文字是「FB客服」「Facebook」，電腦版是「FB私訊」「FB」，用 `.side-nav-word--m`／`--pc` 切換）。
- 961px 以上是右側直條（捲過主視覺 50% 加 `.is-shown` 滑入，滑鼠移上去展開）；960px 以下是底部橫條（載入 3.8 秒後滑上來，點擊展開，✕ 或點外面關閉）。展開的項目加 `.is-open`，灰色膠囊底是「目前選中」；分類 hover 時往上浮 9px。
- 分享的網址是目前頁面（公司手機版橫條分享的是固定網址，不沿用）。

## 網站右側側邊欄（`.main_sidebar`，品牌頁用）

- HTML 由公司的 `header_sidebar.asp` 產生，不改公用檔；外觀與滑入效果寫在本機的 `css/sidebar.css`、`js/sidebar.js`、`images/sidebar/`（參考 `https://www.bwt.com.tw/action/theme/europe2026/`），只有品牌頁用（首頁於 2026-12-30 改用自己的 `.side-nav`）。`sidebar.css` 必須在 header 引用之後、`brand.css` 之前載入。
- 平常藏在右邊外面，捲過主視覺（首頁 `.hero`、品牌頁 `.brand-kv`）高度 70% 後加 `.sidebar-effect` 滑入。769～960px 是底部橫條；768px 以下（電腦縮窄視窗，`www`）維持公司原本樣式。
- 真正的手機會自動轉到 `m.bwt.com.tw`，輸出的是另一種 HTML：沒有 `.main_sidebar`，改為底部橫條 `.mobile_footer .bottom-bar`（公司樣式 `m.bwt.com.tw/Content/css/mobile_footer.css`，比本機 CSS 晚載入，所以選擇器要多寫 `.mobile_footer`）。外觀寫在 `sidebar.css` 最下面：白底、`nav-icons.png` 線條圖示、載入 3.8 秒後從底部滑入、彈窗加「✕」。聯絡與分享合併成一個按鈕是公司原本的設計。測手機版要用手機的 User-Agent，只縮窄視窗看到的是 `www` 版。
- 內建的 top 按鈕隱藏，首頁和品牌頁都改用範本的 `.gotop`（`.is-shown` 時顯示，只有電腦版；顏色寫在 `sidebar.css`）。
- 品牌頁：側邊欄從置頂頁首下緣開始（避開關閉「X」），面板開關時和 `.gotop` 一起隱藏；iframe 裡的外部連結由 `js/sidebar.js` 改成新分頁開啟。

## Banner（`.hero`）定位寫法

- `.hero` 只寫一次整體比例（電腦 `1920 / 890`、手機 `450 / 634`，高度只算到青色浪底部，下面直接接地圖），裡面的圖層全部 `position: absolute`。
- 首頁電腦版（1024px 以上）的 `.wrapper` 在 `style.css` 設 `margin-top: -53px`，主視覺往上移到固定的網站標頭（53px）後面；手機、平板不移，否則主標題會被標頭切到。不要改用 `position: relative; top: -53px`，footer 上方會多出 53px 空隙。
- `.hero` 沒有 `overflow: hidden`（scroll 按鈕會超出底部，要壓在地圖上），並設 `z-index: 1` 疊在地圖上。需要裁切的圖層自己裁：陽光靠 `.hero-kv`、稜鏡靠 `.hero-prisms`。新增會超出 banner 的圖層時要記得自己加裁切。
- 所有位置、尺寸、字級、間距一律寫成「設計稿數字 ÷ 設計稿寬 × 100cqw」（電腦 ÷1920、手機 ÷450），例如 `top: calc(106 / 1920 * 100cqw)`。`.hero` 有 `container-type: inline-size`，所以 `cqw` = banner 寬度的 1%。
- 高度交給圖片原始比例。貼齊右邊的元素用 `right: 0`，不要算 left。
- 電腦 / 手機換圖用 HTML 的 `<picture>`，CSS 不寫圖片網址（桂冠背景例外）。只在單一裝置出現的元素用 `default.css` 的 `.pc`（>768 顯示）/ `.tablet`（≤768 顯示，含手機）；不要用 `.mobile`，它只在 ≤480 顯示。
- 同一元素的電腦版與手機版樣式寫在同一區塊，斷點 768px。
- `.hero-scroll`：白色圓底＋箭頭（`images/scroll-arrow.svg`，沒有文字，靠 `aria-label`）。電腦版寬 100（÷1920 縮放，最小 62px）；手機版是例外，固定 61px，只有 `top` 跟著比例走。
- 命名：區塊用 `hero-xxx`，同一種東西的不同款式用 BEM 的 `--`（例如 `hero-wave--dark`、`hero-prism--center`），`is-` 只留給狀態（如 `is-active`）。主視覺叫 `.hero-kv`，對應圖檔 `kv.webp`。
- 稜鏡（`.hero-prism`）與陽光（`.hero-light`）用 CSS `filter` 動畫（`brightness`、`hue-rotate`）做閃爍／變色，稜鏡與陽光明暗同節奏，各稜鏡只用負的 `animation-delay` 錯開。波浪來回 5 秒（SVG 裡的 `dur`）、scroll 浮動來回 2 秒，兩者不同步；波浪越往兩側青色浪越比深藍浪慢一點。陽光電腦／手機共用同一個 `.hero-light`（`<picture>` 換 `light_2x.webp` / `light-m_2x.webp`），動畫相同，手機版只在 768 以下改 `transform-origin`（太陽中心：電腦 679, 38；手機 314, 18）。
- 品牌深藍色用 `base.css` 的 `--navy`；`images/wave-*.svg` 裡是直接寫色碼，改色要一起改。
- 波浪：`images/wave-*.svg` 以設計稿輪廓為底（高低差有減少）；動畫用 SVG 內的 `<animate>`（SMIL，Safari 也支援）讓起伏由中間往左右兩邊傳；電腦版深藍浪任何時候都不可低於主視覺圖底部，否則會穿幫。SVG 上方預留起伏空間，CSS 的 `top`/`height` 因此和設計稿不同（數字見 CSS 註解）。動畫寫在 SVG 裡，`prefers-reduced-motion` 關不掉。重新產生 SVG 的腳本不在專案內。

## 航線地圖（`.map`）

- Figma 來源：電腦版 `section01`（node `70:603`）、手機版 `section1-m`（node `73:723`），檔案 key `8xcd3NwXKBnxjcMNGhgHZO`。
- 寫法同 banner：`.map` 只寫一次整體比例（電腦 `1920 / 916`、手機 `450 / 724`），裡面全部 `position: absolute`，數字一律「設計稿數字 ÷ 1920（手機 ÷450）× 100cqw」。
- 背景 `section01_bg.webp` / `section01-m_bg_2x.webp`（用 `<picture>` 換圖）已含地圖、光柱、光點；CSS 只疊文字、按鈕、logo。
- 電腦版定位：`.map-region--xxx` 的位置 = 設計稿上區域名稱框的左上角（例外：電腦版背景 `section01_bg.webp` 於 2026-12-22 換成使用者提供的新圖，極地、阿拉斯加、日本改依新背景手動對齊，不是設計稿座標）；`.map-brands--xxx` 以名稱框為基準偏移。區域代號：`med`（地中海、北歐）、`polar`（極地）、`alaska`（阿拉斯加）、`river`（萊茵河、多瑙河）、`japan`（日本）、`keelung`（基隆港）。
- 電腦版和手機版共用同一份品牌清單 HTML，改文字只改一處。手機版地圖上的小標（`.map-label`）和區域按鈕（`.map-tab`）是另外的元素。
- 手機版切換：6 個 `.map-region` 疊在同一位置，只顯示有 `is-active` 的那一個（預設地中海、北歐）。切換的 JS 寫在 `js/map.js`（`index.html` 底部引用），以按鈕的 `aria-controls` 找到對應區域，並更新 `aria-pressed`。事件綁在 `document` 上，不直接綁在按鈕上，以免頁面被 Vue（`act_grup_multi_new.js`）重新產生後失效。
- `.pc` / `.tablet` 會設定 `display`，會蓋掉（或被蓋掉）元素自己的 `display: flex / grid`。所以要用 flex、grid 的元素不直接加 `.pc` / `.tablet`，而是外面多包一層 div 來加。
- 區域名稱框（膠囊形白框，左右留 12，寬度由文字撐開）、手機版區域按鈕、清單框都用 CSS 畫，不用 Figma 的 SVG。
- 品牌項目：每一行是 `<a>`，logo 格固定寬、logo 置中，後面是品牌名（Noto Serif TC 粗體）＋標語（黑體）。電腦版 17px / 15px，手機版都是 16px。hover 效果（字級變 20 / 17、logo `scale(1.48)`、底線由上往下 8 淡入，皆 0.3 秒、緩動 `cubic-bezier(0.25, 0.8, 0.25, 1)`）只在 `@media (hover: hover) and (min-width: 769px)` 出現，鍵盤 focus 時（電腦版）也會套用。字級變大不用 `font-size` 動畫（會抖），而是 `.map-brand-text` 整組 `scale: 20/17`，標語再縮回 `(17/15)/(20/17)` 並左移 1.5 抵銷被放大的間距。文字同時左右移動 `--text-shift`，讓各品牌放大後 logo 和文字的間距都是 15；新增品牌 logo 時要設定，算法是「logo 寬 × 0.74 − 25」。底線寫在 `.map-brand-slogan::after`（`right: 0` 跟著標語縮放，`left` 往左拉長），多出來的左端由 `.map-brand-text` 的 `clip-path` 剪掉，所以長度剛好從品牌名開頭到標語結尾；標語平常就設 `scale: 1`，讓底線的定位基準固定在標語上。
- 區域標題（電腦 `.map-region-head`、手機 `.map-label`）捲到地圖時從模糊到清楚，到觸發線後先等 0.1 秒（`transition-delay`）再用 1 秒變清楚、只播一次；6 區依序錯開 0.1 秒（地中海 0.1s → 極地 → 萊茵河 → 日本 → 基隆港 → 阿拉斯加 0.6s，電腦／手機相同）。電腦版 `.map-region-head` 加了 `will-change: filter`，避免變清楚的最後一刻因切換繪製方式而跳一下。`js/map.js` 先在 `<html>` 加 `.map-anim`（模糊起始狀態），任一標題捲到觸發線（畫面高度的電腦 70%、手機 90%，`js/map.js` 開頭的 `TRIGGER_PC` / `TRIGGER_MOBILE`）以上再加 `.map-seen`（只看地圖上緣會太早觸發，標題還在畫面外就播完）；JS 沒執行時標題正常顯示。減少動態效果時不模糊。
- 品牌 logo 光暈（只有電腦版，整段寫在 `@media (min-width: 769px)` 裡）：`filter: drop-shadow` 白光（半徑 4、亮度 1，疊兩層讓光比較集中明顯），從無到有再到無，一直循環（2 秒變亮、2 秒變暗，`alternate`）。光暈半徑用 `--logo-glow`。減少動態效果時只顯示靜態光暈。
- 手機版區域按鈕：未選中是漸層 `linear-gradient(to top, #012749, #063756)`，選中（`.map-tab.is-active`，JS 同時切換按鈕和區域的 `is-active`）是 `#075e80`。漸層屬於背景圖片，選中樣式要用 `background` 而不是 `background-color` 才蓋得掉。
- 「報名遊輪講座」（每個品牌頁 2 個；首頁地圖上的圓形按鈕已於 2026-12-30 拿掉）連到 `https://www.bwt.com.tw/action/theme/cruiseslecture/index.asp`，一律用新分頁開啟（`target="_blank" rel="noopener"`），不然在品牌頁的 iframe 裡會直接取代品牌頁。

- 首頁修改稿（2026-12-30）：Figma 檔 key `Br1vSnrDS4EwLniUacvZBO`，電腦版 `3:2`、手機版 `4:256`。使用者決定：電腦版只採用 scroll 按鈕和拿掉講座按鈕；手機版採用主視覺、地圖構圖、桂冠、地圖小標放大；波浪、區域按鈕顏色不改；側邊欄另外做成首頁專用的 `.side-nav`。手機版 `kv-m.webp`（900×1254）已換成使用者提供的圖（圖裡已含太陽）；`section01-m_bg_2x.webp`（900×1448）也已換成使用者提供的圖（不含地名），最上緣和青色浪的色差用 `.map-bg::after` 漸層接起來。

## 圖片

`images/` 的命名規則：`*_2x` 為高解析度（retina）版本，`-m` 結尾為手機版（例如 `kv.webp` / `kv-m.webp`、`light_2x.webp` / `light-m_2x.webp`、`h1.webp` / `h1-m.png`、`prism-top.webp` / `prism-top-m.png`）。

大圖（主視覺、陽光、地圖背景、電腦版稜鏡、標題）用 WebP，以 `cwebp`（`brew install webp`）轉出：照片 `-q 80 -m 6`；有透明的 `-q 80 -alpha_q 90`，陽光的光暈用 `-alpha_q 80 -alpha_filter best`（再低會出現一圈圈色階斷層）。小於 20KB 的圖維持 PNG。

- 品牌 logo（皆為 2x 圖，CSS 設定顯示寬度）：`logo01` MSC、`logo02` RCI 皇家加勒比、`logo03` 公主（電腦版有大小兩種尺寸，共用同一張，小的加 `.map-logo--small`）、`logo04` 維京、`logo05` HX、`logo06` 意鉑 EJ。
- Figma MCP 只能下載原尺寸（1x）的圖；需要 2x 時，請使用者從 Figma 用 Export 2x 輸出到 `images/`。

## 品牌分頁（`princess.html` 等）

- Figma：舊檔 key `oWrTYFPOLNrDD6s00PBYMz`（電腦 `2:1826`、手機 `4:1317`）；小檔案後半起改用新檔 key `hg1dlYwiCjRkBfKTZ9Dq10`，電腦版 node `1:2`、手機版 node `1:1491`。05 起改用修改檔 key `ZbwJqkydUXAKI2AqO9tTRI`：電腦版 `1:2`（修改01）、艙房亮點下半部 `1:1527`（修改02，前兩張照片放在畫框外的 `princess_pc28`、`29`，`princess_pc27` 是優質海景艙）、手機版 `3:2578`（修改03）。新檔的照片是「大圖＋遮罩」，要依遮罩位置裁切後轉 WebP（用 Figma MCP 的 `download_assets` 匯出 Clip path group，2 倍；遮罩有圓角時圓角處會變成深灰 #1E1E1E，而手機版是直角，所以改匯出裡面的照片 Group，再用 `cwebp -crop` 依遮罩位置裁切）；部分照片放在畫布外（例如 `princess_pc05 1` 是小檔案灰色佔位的照片）。
- 區塊：02 小檔案（`.profile` 電腦版是拼貼，只寫整體比例、裡面 absolute）、03 明星設施（`.facility-*`，5 張在同一個清單，電腦版上 2 下 3，深藍底用 `.facilities::before`）、04 餐廳介紹（`.dining-*`）、05 設施和商店（`.shop-*`，手機版左右滑）、06 艙房和亮點（`.cabin-*`，13 張在同一個清單：電腦版 3 欄同餐廳，手機版是輪播；前 4 張照片上壓手寫英文 SVG `.cabin-script--xxx`，其餘右下角黑色英文標籤 `.cabin-label`；條列的紅點 `.cabin-point--key` 是艙房特色、灰點是基本配備）、07 兒童專屬（`.kids-*`，電腦版幼兒、兒童並排，青少年 `.kids-item--teen` 用負的 margin-top 往上拉到左下空白處；手機版三個一排左右滑，青少年的 3 張照片 `.teen-photo` 也設停點才滑得到底）、08 成人專屬（`.adults-*`，電腦版第 1 張滿版、後 3 張高低錯開；手機版 4 張左右滑，第 1 張用 `object-position: left` 裁成 370×310）、09 其他消費（`.others-*`）。07、08 共用手寫大標 `.club-script--xxx` 和俱樂部文字 `.club-name`、`.club-size`、`.club-desc`、`.club-note`、`.club-en`。
- 側欄目前章節：區塊頂端過畫面中線就算進入；最後一區很短，所以 `js/brand.js` 在捲到底時直接選最後一個。
- `default.css` 的 `ul` 有 `height: 100%`：清單放在卡片裡（例如 `.cabin-points`）要設 `height: auto`，不然會撐成整張卡的高度。
- 手機版輪播寫在 `js/brand.js`：`.js-carousel` 裡放 `.js-carousel-track`、`.js-carousel-prev/next`、`.js-carousel-current/total`，停點交給 CSS `scroll-snap`。只要左右滑、沒有箭頭的（小檔案照片、明星設施）直接用 `overflow-x: auto` + `scroll-snap`。
- 開啟方式：首頁地圖上有 `data-brand-page="xxx.html"` 的品牌連結，由 `js/brand-layer.js` 用全螢幕 iframe（`.brand-layer`）打開；品牌頁按關閉後 `postMessage({ type: "brand-close" })` 通知首頁收起。品牌頁保留範本的 ASP（`header_sidebar.asp` include、`<%=strlink%>`、og 的 `<%=p_server_name%>`、`<body class="<%=bodyclass%> brand-body brand--<品牌>">`、`<%=strbanner %>`），但不放 footer 和團號程式；`<%=strlink%>` 帶進的網站 CSS 可能有白底，所以 `<html>`（`.brand-html`）和 `<body>`（`.brand-body`）都要設透明。
- 共用：`css/brand.css`、`js/brand.js`、`images/brand/`（查看行程、報名講座的不規則圓形底圖）；各品牌圖片放 `images/<品牌>/`。
- 品牌專屬樣式：每頁 `<body>` 加品牌 class（`brand-body brand--princess`），並在 `brand.css` 之後載入自己的 `css/brand-<品牌>.css`，裡面每條規則都以 `.brand--<品牌>` 開頭。品牌代號：`princess`、`msc`、`rci`、`viking-river`、`viking-ocean`、`hx`、`ej`。目前的版面都還在 `brand.css` 共用；做其他品牌時發現版面不同，再把不同的部分移到各品牌的檔案。
- 版面：iframe（`style.css` 的 `.brand-layer`）電腦版、手機版都蓋滿整個畫面，包含網站 header。電腦版左邊 570（÷1920）透明露出首頁、右邊 1350 是面板；尺寸一樣用「設計稿數字 ÷ 1920（手機 ÷450）× 100cqw」，x 座標 = 設計稿 x − 570。固定位置的章節側欄放在 `.brand` 外面、用 `vw`（`container-type` 會讓 `position: fixed` 失效）。
- `default.css` 的 `ol li` 有 `margin: 0.5em 0`，品牌頁的清單項目要自己設 `margin: 0`。
- 手寫英文標題（Brittany Signature 字型）用 Figma 匯出外框後的 SVG；其他外框文字都改回真文字。
- 手機版品牌頁籤：各品牌頁在自己的頁籤加 `is-active` 和 `aria-current="page"`，`js/brand.js` 會把它捲到頁籤列中間（載入、字型載入完、畫面寬度改變時都會重算），不用另外設定；最前面（MSC）和最後面（EJ）捲不到正中間，會盡量靠近。
- 目前品牌頁籤下方的「點我看行程」（`.brand-subnav`，電腦版）和手機版往下滑的按鈕（`.brand-mbtn--line`）：來源是新檔的 node `47:2`（修改4，只採用這個改動），圖示共用 `images/brand/icon-like.svg`，文字和圖示都是 `#02627c`，點了捲到 `#sec01` 產品推薦。7 個品牌頁相同，新增品牌頁時要一起放。
- 電腦版頁首：`.brand-head` 是 `position: sticky; top: 53px`（停在固定的網站標頭 `.topbanner` 53px 下面），有底色 `#f7f7f7`；`.brand-section` 的 `scroll-margin-top` 要留「頁首 173 ＋ 53px」。
- 手機版面板（2026-12-31 修改稿）：固定的卡片，上方圓角 20、離網站標頭 44，空隙露出模糊的首頁（`style.css` 的 `.brand-layer.is-blur`，電腦、手機都有）。手機版頁面本身不捲動，捲動的是 `.brand-panel`（`overflow-y: auto`，高度 `100dvh − 53px − 44`），所以往上、往下滑時圓角都在；電腦版仍是整頁捲動。`js/brand.js` 要用捲動位置時一律用 `getScrollY()`、`isAtBottom()`、`onScroll()`，不要直接用 `window.scrollY`。
- 手機版頁首（Figma 新檔 `次頁面_m 2` 往下滑、`次頁面_m 3` 往上滑）：`.brand-head` 是 `position: sticky; top: 0`（停在面板最上面），`js/brand.js` 依捲動方向加 class：在最頂端沒有 class（頁籤列、不透明）；往上滑 `.is-scrolled`（頁籤列＋白色漸層）；往下滑 `.is-scrolled.is-down`（`.brand-mbtns` 的點我看行程、報名遊輪講座）。×、頁籤列、按鈕的 `top` 都從面板上緣開始算，三種狀態位置相同；區塊的 `scroll-margin-top` 是 116。電腦版頁首的 sticky 需要 `.brand-panel` 用 `overflow: clip`（`hidden` 會讓 sticky 失效）。
- MSC 頁（`msc.html`、`css/brand-msc.css`、`images/msc/`）：Figma 檔 key `LDRT0PSiDBrVES4bhrLA0P`，電腦版 node `1:3`（只有電腦版，寬 1350 = 面板，x 不用再減 570；艙房後半在 `2:36`；畫框外的 `次頁面_msc_pc01`～`04` 依序是遊輪氛圍第 2 張、全能運動館、La Brasserie 自助餐、兒童專屬右下）。沒有手機版設計稿，手機版照公主頁排法。MSC 深藍是 `#011e41`。主視覺標題 MSC Cruises（Bodoni MT）與三大特色的手寫英文（Kunstler Script）都轉成 SVG。義式美學區塊是整張圖 `images/msc/italy.svg`（使用者提供，434×215，文字已轉外框）。
- 「免費」標籤（`.facility-badge`）：電腦版在名稱旁邊；手機版在照片右上角（使用者決定，靠右 19、凸出照片上緣 15），包含 EJ 的設施和商店、HX 的特色活動體驗。「自費」標籤（`.facility-badge--paid`）電腦版、手機版都在名稱旁邊。
- 手機版輪播：可滑動＋左右箭頭，頁碼用微軟正黑體，第一張隱藏左箭頭、最後一張隱藏右箭頭，不循環。
- RCI 頁（`rci.html`、`css/brand-rci.css`、`images/rci/`）：Figma 檔 key `nLdK2OKHTqrYJp6gibOHvy`，電腦版 node `1:2`（只有電腦版，寬 1350 = 面板；畫框外的 `次頁面_rci_pc01 2` 是三大特色第 3 張、`pc01 3` 是百老匯級劇院、`pc02 1` 是艙房第 1 張，艙房第 5 張沒照片先用同一張）。手機版照公主頁排法。共 01～08 區。主題色是紫 `#5b33b9` → 粉紅 `#e636ae` 的漸層（主視覺、三大特色照 Figma 的放射狀漸層；明星設施底色照使用者給的參考圖 `https://www.bwt.com.tw/action/TEST/index0-3.jpg`：右上、左下粉紅）。主視覺標題、UNIQUE / DIVERSE / MULTI（Tw Cen MT Condensed）轉成 SVG；小檔案開頭的「將創新娛樂設施 帶到海上／ENTERTAINMENT AT SEA／海上娛樂／旗艦首選」是使用者提供的整張圖 `title.webp`（2 倍圖 916×402，顯示寬 458）；logo 用 SVG（Figma 匯出的 PNG 有深灰底）。三大特色每欄用 grid 分 6 列（第 2 欄沒有大字也能對齊）。設計稿錯字不修正。明星設施照片 `facility01`～`11` 是匯出遮罩裡的照片 Group（2 倍）再依遮罩位置裁切（不帶深灰圓角）；第 1 張照片比遮罩短 6，裁 808×1014 再放大成 818×1026；圓角位置比照 MSC（每排第 1 張左上、最後一張右下，第 1 排第 2 張右上）。04 餐廳 8 間、05 設施 2 項，版面同公主頁；照片遮罩是直角，直接匯出 Clip path group（2 倍）；網頁的餐廳區比設計稿高約 10，由 `.shops` 的 padding-top 補回。06 艙房亮點共 9 張：前 5 張是特色（`.cabin-script--ocean`、`--perch`、`--play`、`--luxury`、`--tap`，SVG 由 Brittany Signature 文字匯出），第 1 張照片是畫框外的 `pc02 1`，第 5 張 `cabin05.webp` 是使用者另外提供的照片；後 4 張是艙房型錄（內艙房、海景房、海景陽台房、精緻套房，結構同公主頁的 `.cabin-label` + `.cabin-points`），來源是修改版 `18:131`（內艙房）和 `18:1706`（另外 3 張）；`cabin07`～`09` 是使用者提供的 jpg（759×592）轉成 WebP（海景房、精緻套房設計稿沒照片）；第 5 張在中間欄，但設計稿也是右下圓角；Figma 沒給 SVG 的位置，是把 SVG 疊在設計稿截圖上比對出來的；手機版手寫字位置照公主頁手機版的比例推算。07、08 版面同公主頁（手寫大標沿用公主頁 SVG）：07 只有一個俱樂部「青少年與兒童俱樂部」，第 2 張和下一列 3 張正方形（Adventure Ocean）只有照片；08 避世池（The Hideaway），右下小照片在設計稿比遮罩短 30，改用使用者提供的 `adults04.webp`（536×612），CSS 照圖片比例顯示、底下留空同設計稿。08 是最後一區，下方留白見「頁尾留白」。
- EJ 頁（`ej.html`、`css/brand-ej.css`、`images/ej/`）：Figma 檔 key `gfZibW8ps4vOqP5WBb3TsL`，電腦版 node `2:1308`（只有電腦版，寬 1350 = 面板）。手機版照公主頁排法。共 01～07 區。主題色：米色底 `#e1dad1`、棕色字 `#956d4b`、深藍 `#0c2340`。版面同 MSC／RCI，但 02 以後各區內容比共用版面偏右約 8.5（各區的 padding-left 在 `brand-ej.css` 裡重設，手機版要在 @media 裡改回 brand.css 的手機版數字）。主視覺標題 Explora Journeys、三大特色與艙房的手寫英文、logo 都用 Figma 匯出的 SVG（匯出時多帶的 `#1E1E1E` 背景 rect 已刪）；SVG 四周有留白，所以 CSS 位置是「設計稿字的位置 − 留白」。小檔案開頭「海上版的 [logo] 陶朱隱園」是整張 SVG `hideaway.svg`（中間的 logo 是正確的，使用者已確認）。三大特色照片是膠囊形（`border-radius: 999px`）；第 2 欄有兩行手寫英文（Premium、Diversity），第 3 欄上方是橫排「1:1.5／服務人員比」＋直排「精品」。照片匯出時圓角遮罩處的深灰 #1E1E1E 用腳本由內側像素補滿；`cabin04` 照片比遮罩短，裁成 759×574。05 第 1 間名稱旁的免費標籤電腦版往上凸出（負 margin）。06 艙房 6 張：前 2 張是特色（`.cabin-script--sea`、`--comfor`，設計稿錯字 Refined Comfor 不修正），後 4 張是房型。07 只有一個俱樂部（兒童與青少年俱樂部，手寫大標沿用公主頁 SVG），是最後一區，下方留白見「頁尾留白」。
- 維京遊輪頁（`viking-ocean.html`、`css/brand-viking-ocean.css`、`images/viking-ocean/`）：Figma 檔 key `i29CpptSCorZMwfYjJED9l`，電腦版 node `1:2`（只有電腦版，寬 1350 = 面板，畫框外沒有照片）。手機版照公主頁排法。共 01～07 區，沒有兒童、成人專屬。主題色：米色底 `#e1dad1`、三大特色淺米色底 `#ebe6d8`、棕色字 `#84735e`。**文字全部照設計稿、錯字不修正**（使用者已確認），包含 04 照片英文 FlowRider、Rock Climbing Wall、「豪華隔台房」、「免费熨燙」；05「中餐廳」是正確的，03 最後一格大小字都是「含岸上觀光」也不換。區塊標題在面板正中間（x = 675），所以 `.brand-heading--center` 不留右邊的 42。02 開頭「大人系」沿用 `.brand-vacation`，但大字在上。03 一價全包服務（`.included-*`）和維京河輪頁、HX 頁共用，樣式在 `brand.css`：6 個線條圖示 SVG＋文字，電腦版 3 欄 2 列、手機版 2 欄 3 列。04 明星設施只有 2 張，第 2 張沒有名稱和標籤，用 `margin-top` 留出標題列高度，兩段說明才會同高。06 特別推薦沿用 `.shop-*`。07 艙房 4 張（`.cabin-script--sea-stillness`、`--comfortable-space` 是特色，後 2 張是房型）。`profile01`、`cabin03` 是使用者另外提供的照片。手機版主視覺 `kv-m.webp` 裁左邊有鋼琴的部分，白色 logo、標語才清楚。
- 維京河輪頁（`viking-river.html`、`css/brand-viking-river.css`、`images/viking-river/`）：Figma 檔 key `fC8M5jb87UfcOKWIp2NT4Z`，電腦版 node `1:2`（只有電腦版，寬 1350 = 面板，畫框外沒有照片）。以維京遊輪頁為底，手機版照公主頁排法。共 01～06 區（設計稿側欄第一處畫到 07，是多的）。主題色：淺米色底 `#f4ebdf`、棕色字 `#a5815e`。**文字全部照設計稿、錯字不修正**（使用者已確認），包含「法式露臺房」「巡味」「（實實際依…）」、03 最後一格兩個「含岸上觀光」。主視覺 `kv.webp` 是使用者提供、已調好色調的照片，CSS 不再疊色；`kv-m.webp` 裁教堂在左邊的範圍，logo、標語才落在天空上。logo 是彩色版（和維京遊輪頁的白色版不同）。02 開頭「大人系 Boutique 精品河輪」是 `.boutique`（只寫比例、裡面 absolute）；三大特色大字中間用固定高的 `.feature-mid`，三欄才會同高。03 圖示直接用 `images/viking-ocean/icon-*.svg`（維京遊輪、維京河輪、HX 三頁共用，不要刪）。05 只有第 1 格有英文和名稱，第 2、3 格用 margin 補高度；「免費」三格同高（設計稿第 1 格較低，使用者決定對齊）。06 艙房 7 張：前 2 張是特色（`.cabin-script--river-views`、`--room-to-choose`），後 5 張是房型；`cabin07` 是使用者另外提供的照片（設計稿的比遮罩短）。
- HX 頁（`hx.html`、`css/brand-hx.css`、`images/hx/`）：Figma 檔 key `VRoaEfjoTkxtTg2zlaP8b3`，電腦版 node `1:1495`（右邊完整的畫框，寬 1350 = 面板；左邊的 `1:2` 缺圖，不採用）；修改版 `6:2` 只採用 03 的改動（有 8 張照片沒顯示、三大特色的白色光暈不加，使用者已確認）。以維京遊輪頁為底，手機版照公主頁排法。共 01～08 區，沒有兒童、成人專屬。主題色：深藍 `#202835`。**文字照設計稿**（使用者已確認），包含探險者酒吧說明和雙層觀景甲板重複、04 的英文 Science Centre、06「暢游之際」；設計稿的「適合旅客」直排英文不放。主視覺 `kv.webp` 是使用者提供、已調好色調的照片，CSS 不疊色。03 全包式探險遊輪體驗有 9 項（電腦版 3 欄 3 列、三欄寬度不同；手機版一排 2 個、第 9 個單獨置中），版面寫在 `brand-hx.css`；餐具、小費、網路圖示用 `images/viking-ocean/icon-*.svg`，其餘 6 個在 `images/hx/icon-*.svg`（class `.included-icon-img--hx-xxx`）。04 明星設施 7 張（2 + 3 + 2，第 7 張只有照片），`facility04` 是使用者另外提供的照片。05「休閒小酒館」和其他餐廳對齊同一高度（使用者決定）。06 免費設施沿用 `.shop-*`，3 張（2 + 1）。07 艙房 4 張：第 1 張是特色（`.cabin-script--sea-breeze`），後 3 張是房型。08 特色活動體驗（`.activity-*`，只有 HX 頁有）：電腦版前 2 項高低錯開，第 3 項用負的 margin-top 往上拉到左下空白處、3 張正方形照片並排；手機版一排左右滑，照片都裁成直式，科學船活動的停點放在每張照片上，才滑得到最後一張。
- 頁尾留白：各品牌頁最後一區的下方留白統一為電腦版 128、手機版 126.9（使用者決定，不照各頁設計稿）。新增品牌頁也用這個數字。
- 手機版字級與版面（2026-12-31 修改稿，7 個品牌頁一起套用）：Figma 檔 key `6SmaRKD8zj9p4UR3tkDJ2a` 的 `1:3`。內文 19px、括號備註 14px、小標 24px、區塊標題 34px（產品推薦 30px）；餐廳、艙房照片 379 寬（和電腦版相同，所以手寫英文的位置直接用電腦版數字）；輪播箭頭 `images/brand/arrow-line.svg`。設計稿裡「舒享北歐頂級SPA設施」「法式露臺房」是誤植，不採用。
- Figma 匯出超出頁面畫框的照片 Group 時，超出的部分會被裁掉，裁切起點要從畫框邊緣算（例如 x = −12.5 的 Group，匯出圖的左邊是 x = 0）。
