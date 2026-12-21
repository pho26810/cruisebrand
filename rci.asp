<!doctype html>
<!-- brand-html：讓整頁背景透明，看得到 iframe 後面的首頁（css/brand.css） -->
<html class="brand-html" lang="zh-Hant">
    <head>
        <meta charset="utf-8" />
        <!-- 品牌分頁：由首頁用 iframe 從右側滑入（js/brand-layer.js），不放 footer / 團號程式 -->
        <!-- ↓↓↓ 引用header(header_app為活動頁專用) ↓↓↓ -->
        <!--#include virtual="/action/public/header_sidebar.asp" -->
        <%=strlink%>
        <title>RCI 皇家加勒比遊輪｜全球遊輪品牌專頁｜百威旅遊</title>
        <!-- 第一次畫面前決定面板的起始位置（css/brand.css 開關動畫），js/brand.js 載得再慢也不會先畫在錯的位置：
             - 從首頁打開：.brand-anim，面板藏在右邊外面，等 brand.js 加 .is-open 滑進來
             - 從品牌頁籤切換過來（brand.js 點頁籤時記下 brand-switch）：.brand-anim + .is-open，直接在原位、不滑入；關閉時照樣滑出 -->
        <script>
            (function () {
                var cls = ["brand-anim"];
                try {
                    var t = Number(sessionStorage.getItem("brand-switch"));
                    sessionStorage.removeItem("brand-switch");
                    // 10 秒內點的才算，避免換頁失敗時標記留著，下次從首頁打開也不滑入
                    if (t && Date.now() - t < 10000) cls.push("is-open");
                } catch (e) {} // 無痕模式等情況讀不到 sessionStorage：照常滑入
                document.documentElement.classList.add.apply(document.documentElement.classList, cls);
            })();
        </script>
        <meta http-equiv="X-UA-Compatible" content="IE=edge" />
        <meta name="viewport" content="width=device-width, initial-scale=1.0" />
        <meta name="keywords" runat="server" content="這裡設定關鍵字1,關鍵字2,可多組" />
        <meta name="description" content="這裡填入網頁主旨說明，會顯示在搜尋結果頁">
        <meta property="og:url" content="https://<%=p_server_name %>/action/設定您的專頁網址" />
        <meta property="og:type" content="website" />
        <meta property="og:title" content="分享連結時的標題" />
        <meta property="og:description" content="分享連結時的標題下方的說明" />
        <meta property="og:image" content="https://<%=p_server_name %>/action/設定FB縮圖片網址" />
        <meta name="robots" content="noindex" />
        <link rel="stylesheet" href="css/base.css" type="text/css" />
        <link rel="stylesheet" href="css/default.css" type="text/css" />
        <!-- 網站右側側邊欄的外觀、滑入效果；放在 brand.css 前面，brand.css 才蓋得掉 -->
        <link rel="stylesheet" href="css/sidebar.css" type="text/css" />
        <link rel="stylesheet" href="css/brand.css" type="text/css" />
        <!-- RCI 頁專屬樣式：規則都以 .brand--rci 開頭 -->
        <link rel="stylesheet" href="css/brand-rci.css" type="text/css" />
    </head>

    <!-- brand--rci：RCI 頁專屬樣式的開頭（css/brand-rci.css） -->
    <body class="<%=bodyclass%> brand-body brand--rci">
        <%=strbanner %>
        <!-- 電腦版左側透明區（看得到後面的首頁），點了關閉分頁 -->
        <div class="brand-backdrop js-brand-close"></div>

        <!-- 章節側欄 01–08：固定在畫面上，捲過主視覺後出現，目前章節加 is-active（js/brand.js） -->
        <nav class="brand-sidebar" aria-label="本頁章節">
            <ol class="brand-sidebar-list">
                <li class="brand-sidebar-item">
                    <a class="brand-sidebar-link is-active" href="#sec01">
                        <span class="brand-sidebar-num">01</span>
                        <span class="brand-sidebar-name">產品推薦</span>
                        <svg class="brand-sidebar-icon icon-anchor" viewBox="0 0 16 18" aria-hidden="true">
                            <circle cx="8" cy="3" r="2" />
                            <path d="M8 5v12M4.5 8h7M1.5 11.5c0 3 3 5.5 6.5 5.5s6.5-2.5 6.5-5.5" />
                        </svg>
                    </a>
                </li>
                <li class="brand-sidebar-item">
                    <a class="brand-sidebar-link" href="#sec02">
                        <span class="brand-sidebar-num">02</span>
                        <span class="brand-sidebar-name">小檔案</span>
                        <svg class="brand-sidebar-icon icon-anchor" viewBox="0 0 16 18" aria-hidden="true">
                            <circle cx="8" cy="3" r="2" />
                            <path d="M8 5v12M4.5 8h7M1.5 11.5c0 3 3 5.5 6.5 5.5s6.5-2.5 6.5-5.5" />
                        </svg>
                    </a>
                </li>
                <li class="brand-sidebar-item">
                    <a class="brand-sidebar-link" href="#sec03">
                        <span class="brand-sidebar-num">03</span>
                        <span class="brand-sidebar-name">明星設施</span>
                        <svg class="brand-sidebar-icon icon-anchor" viewBox="0 0 16 18" aria-hidden="true">
                            <circle cx="8" cy="3" r="2" />
                            <path d="M8 5v12M4.5 8h7M1.5 11.5c0 3 3 5.5 6.5 5.5s6.5-2.5 6.5-5.5" />
                        </svg>
                    </a>
                </li>
                <li class="brand-sidebar-item">
                    <a class="brand-sidebar-link" href="#sec04">
                        <span class="brand-sidebar-num">04</span>
                        <span class="brand-sidebar-name">餐廳介紹</span>
                        <svg class="brand-sidebar-icon icon-anchor" viewBox="0 0 16 18" aria-hidden="true">
                            <circle cx="8" cy="3" r="2" />
                            <path d="M8 5v12M4.5 8h7M1.5 11.5c0 3 3 5.5 6.5 5.5s6.5-2.5 6.5-5.5" />
                        </svg>
                    </a>
                </li>
                <li class="brand-sidebar-item">
                    <a class="brand-sidebar-link" href="#sec05">
                        <span class="brand-sidebar-num">05</span>
                        <span class="brand-sidebar-name">設施和商店</span>
                        <svg class="brand-sidebar-icon icon-anchor" viewBox="0 0 16 18" aria-hidden="true">
                            <circle cx="8" cy="3" r="2" />
                            <path d="M8 5v12M4.5 8h7M1.5 11.5c0 3 3 5.5 6.5 5.5s6.5-2.5 6.5-5.5" />
                        </svg>
                    </a>
                </li>
                <li class="brand-sidebar-item">
                    <a class="brand-sidebar-link" href="#sec06">
                        <span class="brand-sidebar-num">06</span>
                        <span class="brand-sidebar-name">艙房亮點</span>
                        <svg class="brand-sidebar-icon icon-anchor" viewBox="0 0 16 18" aria-hidden="true">
                            <circle cx="8" cy="3" r="2" />
                            <path d="M8 5v12M4.5 8h7M1.5 11.5c0 3 3 5.5 6.5 5.5s6.5-2.5 6.5-5.5" />
                        </svg>
                    </a>
                </li>
                <li class="brand-sidebar-item">
                    <a class="brand-sidebar-link" href="#sec07">
                        <span class="brand-sidebar-num">07</span>
                        <span class="brand-sidebar-name">兒童專屬</span>
                        <svg class="brand-sidebar-icon icon-anchor" viewBox="0 0 16 18" aria-hidden="true">
                            <circle cx="8" cy="3" r="2" />
                            <path d="M8 5v12M4.5 8h7M1.5 11.5c0 3 3 5.5 6.5 5.5s6.5-2.5 6.5-5.5" />
                        </svg>
                    </a>
                </li>
                <li class="brand-sidebar-item">
                    <a class="brand-sidebar-link" href="#sec08">
                        <span class="brand-sidebar-num">08</span>
                        <span class="brand-sidebar-name">成人專屬</span>
                        <svg class="brand-sidebar-icon icon-anchor" viewBox="0 0 16 18" aria-hidden="true">
                            <circle cx="8" cy="3" r="2" />
                            <path d="M8 5v12M4.5 8h7M1.5 11.5c0 3 3 5.5 6.5 5.5s6.5-2.5 6.5-5.5" />
                        </svg>
                    </a>
                </li>
            </ol>
        </nav>

        <div class="brand">
            <div class="brand-panel">
                <!-- ===== 頁首：品牌頁籤、報名講座、關閉 ===== -->
                <header class="brand-head">
                    <nav class="brand-tabs" aria-label="遊輪品牌">
                        <ul class="brand-tab-list">
                            <!-- 其他品牌頁還沒做，先連 # -->
                            <li class="brand-tab-item"><a class="brand-tab" href="msc.asp">MSC 地中海遊輪</a></li>
                            <li class="brand-tab-item">
                                <a class="brand-tab is-active" href="rci.asp" aria-current="page">RCI 皇家加勒比</a>
                                <a class="brand-subnav" href="#sec01"
                                    >產品推薦<svg class="brand-subnav-icon icon-anchor" viewBox="0 0 16 18" aria-hidden="true">
                                        <circle cx="8" cy="3" r="2" />
                                        <path d="M8 5v12M4.5 8h7M1.5 11.5c0 3 3 5.5 6.5 5.5s6.5-2.5 6.5-5.5" /></svg></a>
                            </li>
                            <li class="brand-tab-item"><a class="brand-tab" href="princess.asp">公主遊輪</a></li>
                            <li class="brand-tab-item"><a class="brand-tab" href="#">維京河輪</a></li>
                            <li class="brand-tab-item"><a class="brand-tab" href="#">維京遊輪</a></li>
                            <li class="brand-tab-item"><a class="brand-tab" href="#">HX遊輪</a></li>
                            <li class="brand-tab-item"><a class="brand-tab" href="#">EJ 意鉑遊輪</a></li>
                        </ul>
                    </nav>

                    <!-- 報名講座只有電腦版；.pc 包在外層，避免蓋掉按鈕自己的 display -->
                    <div class="pc">
                        <a class="brand-seminar" href="https://www.bwt.com.tw/action/theme/cruiseslecture/index.asp" target="_blank" rel="noopener">報名<br />遊輪講座</a>
                    </div>

                    <!-- 手機版往下滑時才出現（js/brand.js 在頁首加 .is-down）；.tablet 包在外層，避免蓋掉 flex -->
                    <div class="tablet">
                        <div class="brand-mbtns">
                            <a class="brand-mbtn brand-mbtn--line" href="#sec01">
                                產品推薦
                                <svg class="brand-mbtn-icon icon-anchor" viewBox="0 0 16 18" aria-hidden="true">
                                    <circle cx="8" cy="3" r="2" />
                                    <path d="M8 5v12M4.5 8h7M1.5 11.5c0 3 3 5.5 6.5 5.5s6.5-2.5 6.5-5.5" />
                                </svg>
                            </a>
                            <a class="brand-mbtn brand-mbtn--fill" href="https://www.bwt.com.tw/action/theme/cruiseslecture/index.asp" target="_blank" rel="noopener">報名遊輪講座</a>
                        </div>
                    </div>

                    <button class="brand-close js-brand-close" type="button" aria-label="關閉品牌介紹"></button>
                </header>

                <!-- ===== 主視覺 ===== -->
                <section class="brand-kv">
                    <picture class="brand-kv-photo">
                        <source media="(max-width: 768px)" srcset="images/rci/kv-m.webp" />
                        <img class="brand-kv-photo-img" src="images/rci/kv.webp" alt="" />
                    </picture>
                    <picture class="brand-kv-logo">
                        <img class="brand-kv-logo-img" src="images/rci/logo.svg" width="204" height="106" alt="ROYAL CARIBBEAN 皇家加勒比遊輪" />
                    </picture>
                    <p class="brand-kv-lead">突破想像的海上遊樂，遊輪本身就是目的地</p>
                    <!-- 兩行字（Tw Cen MT Condensed）各轉成一張 SVG，第二行是粉紅到橘的漸層 -->
                    <h1 class="brand-kv-title">
                        <img class="brand-kv-title-img" src="images/rci/title-royal-caribbean.svg" width="626" height="84" alt="Royal Caribbean" />
                        <img class="brand-kv-title-img rci-title-line2" src="images/rci/title-international.svg" width="544" height="83" alt="International" />
                    </h1>
                </section>
                <!-- ===== 01 產品推薦 ===== -->
                <section class="brand-section brand-products" id="sec01">
                    <h2 class="brand-heading">產品推薦</h2>
                    <ol class="product-list">
                        <li class="product-item">
                            <span class="product-num">01</span>
                            <div class="product-name-group">
                                <h3 class="product-name">亞洲</h3>
                                <span class="product-en">Asia</span>
                            </div>
                            <p class="product-desc">豪華渡假香港啟航，暢遊沖繩</p>
                            <a class="product-btn" href="https://www.bwt.com.tw/destination/5/SAREA00723" target="_blank" rel="noopener">查看行程</a>
                        </li>
                        <li class="product-item">
                            <span class="product-num">02</span>
                            <div class="product-name-group">
                                <h3 class="product-name">地中海‧愛琴海</h3>
                                <span class="product-en">Mediterranean</span>
                            </div>
                            <p class="product-desc">串聯星光熠熠的地中海明星大城</p>
                            <a class="product-btn" href="https://www.bwt.com.tw/destination/5/SAREA00623/OAREA00375" target="_blank" rel="noopener">查看行程</a>
                        </li>
                    </ol>
                </section>
                <!-- ===== 02 小檔案 ===== -->
                <div class="brand-section" id="sec02">
                    <!-- 海上娛樂（取代公主頁的「海上假期」）：四行字是一張圖 title.webp -->
                    <div class="rci-fun">
                        <img class="rci-fun-img" src="images/rci/title.webp" width="916" height="402" loading="lazy" alt="將創新娛樂設施 帶到海上 ENTERTAINMENT AT SEA 海上娛樂 旗艦首選" />
                    </div>
                    <section class="features">
                        <div class="features-inner">
                            <h2 class="features-title">三大特色</h2>
                            <!-- 手機版是左右滑動的一排。
                                 RCI 每欄由上往下：數字 → 上方的字（各欄排法不同）→ 英文（SVG）→ 大字 → 說明 → 照片。
                                 用 grid 分成固定的列，第 2 欄沒有大字，下面的說明和照片仍然對齊其他欄 -->
                            <ol class="feature-list">
                                <li class="feature-item feature-item--1">
                                    <span class="feature-num">1</span>
                                    <!-- 直排兩行：右行「空中飛行」，左行「衝浪模擬器」（模擬器是小字） -->
                                    <p class="feature-pre">空中飛行<br />衝浪<span class="feature-pre-small">模擬器</span></p>
                                    <img class="feature-script" src="images/rci/feature-unique.svg" width="114" height="37" loading="lazy" alt="Unique" />
                                    <h3 class="feature-key">獨創</h3>
                                    <p class="feature-caption"><span class="feature-zh">設施</span></p>
                                    <img class="feature-img" src="images/rci/feature01.webp" width="429" height="335" loading="lazy" alt="" />
                                </li>
                                <li class="feature-item feature-item--2">
                                    <span class="feature-num">2</span>
                                    <!-- 這欄的大字在上方，橫排兩行 -->
                                    <h3 class="feature-key feature-key--top">多元<br />主題</h3>
                                    <img class="feature-script" src="images/rci/feature-diverse.svg" width="120" height="34" loading="lazy" alt="Diverse" />
                                    <p class="feature-caption"><span class="feature-zh">分區玩法</span></p>
                                    <img class="feature-img" src="images/rci/feature02.webp" width="429" height="335" loading="lazy" alt="" />
                                </li>
                                <li class="feature-item feature-item--3">
                                    <span class="feature-num">3</span>
                                    <!-- 直排一行，「與多代」往右下錯開 -->
                                    <p class="feature-pre">親子<span class="feature-pre-shift"><span class="feature-pre-small">與</span>多代</span></p>
                                    <img class="feature-script" src="images/rci/feature-multi.svg" width="88" height="34" loading="lazy" alt="Multi" />
                                    <h3 class="feature-key">同遊</h3>
                                    <p class="feature-caption"><span class="feature-zh">活動體驗</span></p>
                                    <img class="feature-img" src="images/rci/feature03.webp" width="430" height="336" loading="lazy" alt="" />
                                </li>
                            </ol>
                        </div>
                    </section>
                    <!-- 遊輪氛圍、適合旅客 -->
                    <div class="profile">
                        <h3 class="profile-tag profile-tag--mood">遊輪氛圍</h3>
                        <p class="profile-lead profile-lead--mood">娛樂感極強且<br />充滿活力能量。</p>
                        <!-- 手機版是左右滑動的一排 -->
                        <div class="profile-photos">
                            <img class="profile-photo" src="images/rci/profile01.webp" loading="lazy" alt="" />
                            <img class="profile-photo profile-photo--2" src="images/rci/profile02.webp" loading="lazy" alt="" />
                        </div>
                        <p class="profile-en profile-en--mood">Highly entertaining.<br />Full of vibrant energy.</p>
                        <h3 class="profile-tag profile-tag--guest">適合旅客</h3>
                        <p class="profile-lead profile-lead--guest">適合親子家庭、青少年、多代同行。<br />喜歡大型郵輪設施。<br />豐富活動、熱鬧娛樂。</p>
                        <picture class="profile-glacier">
                            <img class="profile-glacier-img" src="images/rci/ship.webp" width="2298" height="1378" loading="lazy" alt="" />
                        </picture>
                        <!-- 電腦版在照片右上方，手機版在照片下面 -->
                        <p class="profile-en profile-en--guest">Enjoys the facilities on large cruise ships.<br />Rich Activities Lively Entertainment.</p>
                    </div>
                </div>
                <!-- ===== 03 明星設施 ===== -->
                <section class="brand-section facilities" id="sec03">
                    <h2 class="brand-heading brand-heading--center">明星設施</h2>
                    <!-- 電腦版：上排 2 張，下面每排 3 張（紫粉漸層底）；手機版：一排左右滑 -->
                    <ul class="facility-list">
                        <li class="facility-item">
                            <div class="facility-head">
                                <h3 class="facility-name">甲板衝浪</h3>
                                <span class="facility-badge"><span class="facility-badge-en">Free</span>免費</span>
                            </div>
                            <div class="facility-text">
                                <p class="facility-desc">擬海浪衝浪機，提供俯臥與站立衝浪體驗，幾乎全船隊標配。</p>
                            </div>
                            <img class="facility-photo" src="images/rci/facility01.webp" loading="lazy" alt="" />
                            <p class="facility-en">FlowRider</p>
                        </li>
                        <li class="facility-item">
                            <div class="facility-head">
                                <h3 class="facility-name">海上攀岩牆</h3>
                                <span class="facility-badge"><span class="facility-badge-en">Free</span>免費</span>
                            </div>
                            <div class="facility-text">
                                <p class="facility-desc">經典戶外極限設施，設有多種難度路線。</p>
                            </div>
                            <img class="facility-photo" src="images/rci/facility02.webp" loading="lazy" alt="" />
                            <p class="facility-en">Rock Climbing Wall</p>
                        </li>
                        <li class="facility-item">
                            <div class="facility-head">
                                <h3 class="facility-name">水上樂園</h3>
                                <span class="facility-badge"><span class="facility-badge-en">Free</span>免費</span>
                            </div>
                            <div class="facility-text">
                                <p class="facility-desc">全球最大的海上水上樂園，命名象徵超越颶風等級的極致水花與速度感，擁有6條破紀錄滑水道，涵蓋單人自由落體、雙人趴墊競速與多人家庭橡皮筏。</p>
                            </div>
                            <img class="facility-photo" src="images/rci/facility03.webp" loading="lazy" alt="" />
                            <p class="facility-en">Category 6（標誌級限定設施）</p>
                        </li>
                        <li class="facility-item">
                            <div class="facility-head">
                                <h3 class="facility-name">皇冠之巔</h3>
                                <span class="facility-badge"><span class="facility-badge-en">Free</span>免費</span>
                            </div>
                            <div class="facility-text">
                                <p class="facility-desc">最刺激的招牌高空設施，結合了空中步道、高空繩索障礙挑戰與高空滑索，整座軌道直接懸掛在船身外側、距離海面 47 公尺的半空中，挑戰自我極限！</p>
                            </div>
                            <img class="facility-photo" src="images/rci/facility04.webp" loading="lazy" alt="" />
                            <p class="facility-en">Crown&#39;s Edge（標誌級限定設施）</p>
                        </li>
                        <li class="facility-item">
                            <div class="facility-head">
                                <h3 class="facility-name">水穹頂劇場</h3>
                                <span class="facility-badge"><span class="facility-badge-en">Free</span>免費</span>
                            </div>
                            <div class="facility-text">
                                <p class="facility-desc">55 英尺高的瀑布從天花板傾瀉而下，結合高空跳水特技與瀑布光影的室內穹頂劇場。</p>
                            </div>
                            <img class="facility-photo" src="images/rci/facility05.webp" loading="lazy" alt="" />
                            <p class="facility-en">AquaDome（標誌級限定設施）</p>
                        </li>
                        <li class="facility-item">
                            <div class="facility-head">
                                <h3 class="facility-name">絕對零度真冰溜冰場</h3>
                                <span class="facility-badge"><span class="facility-badge-en">Free</span>免費</span>
                            </div>
                            <div class="facility-text">
                                <p class="facility-desc">圓形真冰溜冰場，提供免費滑冰體驗與大型冰上特技秀。</p>
                            </div>
                            <img class="facility-photo" src="images/rci/facility06.webp" loading="lazy" alt="" />
                            <p class="facility-en">Absolute Zero（標誌級限定設施）</p>
                        </li>
                        <li class="facility-item">
                            <div class="facility-head">
                                <h3 class="facility-name">海上多功能運動館</h3>
                                <span class="facility-badge"><span class="facility-badge-en">Free</span>免費</span>
                            </div>
                            <div class="facility-text">
                                <p class="facility-desc">船上最熱鬧、刺激有趣的綜合娛樂中心，整合碰碰車、螢光雷射槍戰Laser Tag與AR擴增實境遊戲。</p>
                            </div>
                            <img class="facility-photo" src="images/rci/facility07.webp" loading="lazy" alt="" />
                            <p class="facility-en">SeaPlex（量子級限定設施）</p>
                        </li>
                        <li class="facility-item">
                            <div class="facility-head">
                                <h3 class="facility-name">270 度景觀廳</h3>
                                <span class="facility-badge"><span class="facility-badge-en">Free</span>免費</span>
                            </div>
                            <div class="facility-text">
                                <p class="facility-desc">兩層樓挑高、270度落地窗，白天飽覽海景，夜晚化為巨型投影幕，上演震撼聲光秀。</p>
                            </div>
                            <img class="facility-photo" src="images/rci/facility08.webp" loading="lazy" alt="" />
                            <p class="facility-en">Two70（量子級限定設施）</p>
                        </li>
                        <li class="facility-item">
                            <div class="facility-head">
                                <h3 class="facility-name">北極星觀景艙</h3>
                                <span class="facility-badge facility-badge--paid">自費</span>
                            </div>
                            <div class="facility-text">
                                <p class="facility-desc">由高度達91公尺的機械懸臂將景觀艙緩緩升起,帶您登上海拔3000呎高處環繞一圈眺望360度廣闊汪洋以及周邊沿岸最壯麗的景致風光。</p>
                            </div>
                            <img class="facility-photo" src="images/rci/facility09.webp" loading="lazy" alt="" />
                            <p class="facility-en">North Star（量子級限定設施）</p>
                        </li>
                        <li class="facility-item">
                            <div class="facility-head">
                                <h3 class="facility-name">甲板跳傘</h3>
                                <span class="facility-badge facility-badge--paid">自費</span>
                            </div>
                            <div class="facility-text">
                                <p class="facility-desc">全球首創在郵輪甲板上打造的垂直風洞模擬跳傘體驗，讓玩家不需要真正跳出飛機就能體驗漂浮在半空中。。</p>
                            </div>
                            <img class="facility-photo" src="images/rci/facility10.webp" loading="lazy" alt="" />
                            <p class="facility-en">RipCord by iFLY（量子級限定設施）</p>
                        </li>
                        <li class="facility-item">
                            <div class="facility-head">
                                <h3 class="facility-name">機器人酒吧</h3>
                                <span class="facility-badge facility-badge--paid">自費</span>
                            </div>
                            <div class="facility-text">
                                <p class="facility-desc">首創的未來科技酒吧，吧台內兩支大型機械手臂，能精準模擬真人調酒師的調酒動作，平均約1分鐘就能完成一杯客製化飲品。有時沒有訂單的空檔，機械臂還會隨著音樂節奏擺動跳起可愛的機械舞。</p>
                            </div>
                            <img class="facility-photo" src="images/rci/facility11.webp" loading="lazy" alt="" />
                            <p class="facility-en">Bionic Bar</p>
                        </li>
                    </ul>
                </section>

                <!-- ===== 04 餐廳介紹 ===== -->
                <section class="brand-section dining" id="sec04">
                    <h2 class="brand-heading brand-heading--center">餐廳介紹</h2>
                    <!-- 電腦版：3 欄；手機版：一次一張的輪播（js/brand.js） -->
                    <div class="carousel js-carousel">
                        <div class="tablet">
                            <p class="carousel-count">
                                <span class="carousel-current js-carousel-current">1</span>
                                <span class="carousel-total js-carousel-total"></span>
                            </p>
                        </div>
                        <ul class="dining-list js-carousel-track">
                            <li class="dining-item">
                                <p class="dining-en">Main Dining Room</p>
                                <img class="dining-photo" src="images/rci/dining01.webp" loading="lazy" alt="" />
                                <h3 class="dining-name">主餐廳</h3>
                                <p class="dining-desc">提供早、午、晚餐多道式西式與環球料理，晚餐菜單每晚輪換，著裝建議多為 Smart Casual。</p>
                                <p class="dining-price">免費</p>
                            </li>
                            <li class="dining-item">
                                <p class="dining-en">Windjammer</p>
                                <img class="dining-photo" src="images/rci/dining02.webp" loading="lazy" alt="" />
                                <h3 class="dining-name">帆船自助餐廳</h3>
                                <p class="dining-desc">提供早、午、晚餐自助餐，菜色豐富且涵蓋多元風味與素食、兒童友善選項。</p>
                                <p class="dining-price">免費</p>
                            </li>
                            <li class="dining-item">
                                <p class="dining-en">Sorrento's</p>
                                <img class="dining-photo" src="images/rci/dining03.webp" loading="lazy" alt="" />
                                <h3 class="dining-name">索倫特披薩店</h3>
                                <p class="dining-desc">主打現烤披薩與輕食，是午餐直至宵夜的熱門選擇。</p>
                                <p class="dining-price">免費</p>
                            </li>
                            <li class="dining-item">
                                <p class="dining-en">Café Promenade</p>
                                <img class="dining-photo" src="images/rci/dining04.webp" loading="lazy" alt="" />
                                <h3 class="dining-name">皇家大道咖啡廳</h3>
                                <p class="dining-desc">24 小時營業，提供方便快速美味的三明治、沙拉、糕點與輕食。</p>
                                <p class="dining-price">免費</p>
                            </li>
                            <li class="dining-item">
                                <p class="dining-en">Park Café</p>
                                <img class="dining-photo" src="images/rci/dining05.webp" loading="lazy" alt="" />
                                <h3 class="dining-name">公園咖啡廳</h3>
                                <p class="dining-desc">24 小時營業，提供方便快速美味的三明治、沙拉、糕點與輕食。</p>
                                <p class="dining-price">免費</p>
                            </li>
                            <li class="dining-item">
                                <p class="dining-en">Chops Grille</p>
                                <img class="dining-photo" src="images/rci/dining06.webp" loading="lazy" alt="" />
                                <h3 class="dining-name">美式牛排館</h3>
                                <p class="dining-desc">船上最熱門的餐廳，主打現點現切的手工優質牛排與經典美式高級餐飲體驗。 晚餐時段建議穿著 Smart Casual商務休閒服飾。</p>
                                <p class="dining-price dining-price--paid">自費</p>
                            </li>
                            <li class="dining-item">
                                <p class="dining-en">Izumi</p>
                                <img class="dining-photo" src="images/rci/dining07.webp" loading="lazy" alt="" />
                                <h3 class="dining-name">泉日本料理與鐵板燒</h3>
                                <p class="dining-desc">分為日本料理（壽司與和食）與鐵板燒（Hibachi）兩區，主打現點現做的日式料理與充滿互動感的鐵板燒主廚花式料理秀。</p>
                                <p class="dining-price dining-price--paid">自費</p>
                            </li>
                            <li class="dining-item">
                                <p class="dining-en">Chef's Table</p>
                                <img class="dining-photo" src="images/rci/dining08.webp" loading="lazy" alt="" />
                                <h3 class="dining-name">主廚餐桌</h3>
                                <p class="dining-desc">提供最私密且頂級的美食體驗，採全預約制，在船上的專屬包廂舉行，適合喜愛精緻西餐與葡萄酒搭配的旅客。提供 5 至 6 道式套餐，由行政主廚與侍酒師親自逐道介紹菜色與餐酒搭配。服裝要求為正式或時尚休閒款式。</p>
                                <p class="dining-price dining-price--paid">自費</p>
                            </li>
                        </ul>
                        <!-- 左右箭頭只有手機版；.tablet 包在外層，第一張隱藏左箭頭、最後一張隱藏右箭頭 -->
                        <div class="tablet">
                            <button class="carousel-btn carousel-btn--prev js-carousel-prev" type="button" aria-label="上一個"></button>
                            <button class="carousel-btn carousel-btn--next js-carousel-next" type="button" aria-label="下一個"></button>
                        </div>
                    </div>
                </section>

                <!-- ===== 05 設施和商店 ===== -->
                <section class="brand-section shops" id="sec05">
                    <h2 class="brand-heading brand-heading--center">設施和商店</h2>
                    <!-- 電腦版：2 張並排；手機版：一排左右滑 -->
                    <ul class="shop-list">
                        <li class="shop-item">
                            <div class="shop-text">
                                <h3 class="shop-name">泳池甲板與日光浴場</h3>
                                <p class="shop-desc">包含主泳池、按摩池，以及僅限成人進入的玻璃穹頂靜謐泳池區（Solarium）。</p>
                            </div>
                            <img class="shop-photo" src="images/rci/shop01.webp" loading="lazy" alt="" />
                            <p class="shop-en">Solarium</p>
                        </li>
                        <li class="shop-item">
                            <div class="shop-text">
                                <h3 class="shop-name">百老匯級劇院與現場秀</h3>
                                <p class="shop-desc">劇院每晚輪番上演原創歌舞劇、特技或魔術秀。</p>
                            </div>
                            <img class="shop-photo" src="images/rci/shop02.webp" loading="lazy" alt="" />
                            <p class="shop-en">Royal Theater</p>
                        </li>
                    </ul>
                </section>

                <!-- ===== 06 艙房亮點 ===== -->
                <section class="brand-section cabins" id="sec06">
                    <h2 class="brand-heading brand-heading--center">艙房亮點</h2>
                    <!-- 電腦版：3 欄（同餐廳介紹）；手機版：一次一張的輪播（js/brand.js）。
                         5 張都是特色（照片上壓手寫英文 SVG、一段說明） -->
                    <div class="carousel js-carousel">
                        <div class="tablet">
                            <p class="carousel-count">
                                <span class="carousel-current js-carousel-current">1</span>
                                <span class="carousel-total js-carousel-total"></span>
                            </p>
                        </div>
                        <ul class="cabin-list js-carousel-track">
                            <li class="cabin-item">
                                <div class="cabin-photo-box">
                                    <img class="cabin-photo" src="images/rci/cabin01.webp" loading="lazy" alt="" />
                                    <img class="cabin-script cabin-script--ocean" src="images/rci/title-ocean-reverie.svg" width="276" height="81" loading="lazy" alt="Ocean Reverie" />
                                </div>
                                <h3 class="cabin-name">獨特的「內艙房」設計</h3>
                                <p class="cabin-desc">虛擬陽台（Virtual Balcony）： 皇家加勒比在許多船型的標準內艙中，安裝了從天花板到地面的實時高解析度LED螢幕，播送船外即時海景與音效，讓無窗的內艙房多了一層視覺延伸感，這在同級大眾品牌中相對少見。</p>
                            </li>
                            <li class="cabin-item">
                                <div class="cabin-photo-box">
                                    <img class="cabin-photo" src="images/rci/cabin02.webp" loading="lazy" alt="" />
                                    <img class="cabin-script cabin-script--perch" src="images/rci/title-quiet-perch.svg" width="228" height="83" loading="lazy" alt="Quiet Perch" />
                                </div>
                                <h3 class="cabin-name">獨特的「特殊景觀房」設計</h3>
                                <p class="cabin-desc">內向型陽台（Neighborhood Balconies）：標誌級（Icon Class）郵輪，如海洋標誌號、，除了傳統向海的陽台外，還設計了面向船內「中央公園（Central Park）」或「漫步大道（Boardwalk）」的陽台房，讓旅客在房內就能俯瞰船中繁華的街區景色與街頭表演，與一般郵輪單純只有「向海」或「內艙」的格局做出區隔。</p>
                            </li>
                            <li class="cabin-item">
                                <div class="cabin-photo-box">
                                    <img class="cabin-photo" src="images/rci/cabin03.webp" loading="lazy" alt="" />
                                    <img class="cabin-script cabin-script--play" src="images/rci/title-play-all-day.svg" width="279" height="96" loading="lazy" alt="Play All Day" />
                                </div>
                                <h3 class="cabin-name">親子樂園般的「頂級家庭套房 」</h3>
                                <p class="cabin-desc">皇家加勒比針對親子家庭市場，開發了內部附設私人滑梯、攀岩牆、小型電影院、卡拉OK，甚至是直接連通水上樂園的三層樓超大型家庭套房，將套房空間設計完整呈現「極致玩樂」主義！</p>
                            </li>
                            <li class="cabin-item">
                                <div class="cabin-photo-box">
                                    <img class="cabin-photo" src="images/rci/cabin04.webp" loading="lazy" alt="" />
                                    <img class="cabin-script cabin-script--luxury" src="images/rci/title-touch-of-luxury.svg" width="351" height="104" loading="lazy" alt="A Touch of Luxury" />
                                </div>
                                <h3 class="cabin-name">「皇家套房系列」頂級禮遇</h3>
                                <p class="cabin-desc">分為三個等級：Sea（海洋級）、Sky（天空級）、Star（星級），最高階的Star級配備專屬私人管家，協助訂位和客製化服務，並可將特色餐廳料理送到房內，服務規格直逼超豪華（Luxury）等級郵輪，打破了大眾郵輪一般不提供貼身管家的慣例。<br />入住高階套房可享用專屬的 Coastal Kitchen 餐廳，融合地中海與加州風料理，這與一般大眾郵輪套房僅能去主餐廳或自助餐享有優先權有所不同。</p>
                            </li>
                            <li class="cabin-item">
                                <div class="cabin-photo-box">
                                    <img class="cabin-photo" src="images/rci/cabin05.webp" loading="lazy" alt="" />
                                    <img class="cabin-script cabin-script--tap" src="images/rci/title-comfort-on-tap.svg" width="262" height="95" loading="lazy" alt="Comfort on Tap" />
                                </div>
                                <h3 class="cabin-name">插座與科技配置</h3>
                                <p class="cabin-desc">在量子級（Quantum Class）或標誌級（Icon Class）等新船上，房內USB充電插口與智慧電視整合控制（可用手機App開關空調、燈光）相當普及。</p>
                            </li>
                        </ul>
                        <!-- 左右箭頭只有手機版；.tablet 包在外層，第一張隱藏左箭頭、最後一張隱藏右箭頭 -->
                        <div class="tablet">
                            <button class="carousel-btn carousel-btn--prev js-carousel-prev" type="button" aria-label="上一個"></button>
                            <button class="carousel-btn carousel-btn--next js-carousel-next" type="button" aria-label="下一個"></button>
                        </div>
                    </div>
                </section>

                <!-- ===== 07 兒童專屬 ===== -->
                <section class="brand-section kids" id="sec07">
                    <img class="club-script club-script--kids" src="images/princess/title-kids-tweens-club.svg" width="432" height="90" loading="lazy" alt="Kids Club. Tweens Club." />
                    <h2 class="brand-heading club-heading">兒童專屬</h2>

                    <!-- 電腦版：俱樂部文字＋第 1 張照片、第 2 張照片（往下錯開）並排，下面一列 3 張正方形照片；
                         手機版：一排左右滑。版面同公主頁，只有一個俱樂部，第 2、3 項只有照片 -->
                    <ul class="kids-list">
                        <li class="kids-item kids-item--kids">
                            <h3 class="club-name">青少年與兒童俱樂部</h3>
                            <p class="club-desc">分齡託管與遊戲空間，讓親子家庭能輕鬆放電。</p>
                            <img class="kids-photo" src="images/rci/kids01.webp" loading="lazy" alt="" />
                        </li>
                        <li class="kids-item kids-item--tweens">
                            <img class="kids-photo" src="images/rci/kids02.webp" loading="lazy" alt="" />
                        </li>
                        <li class="kids-item kids-item--teen">
                            <div class="teen-photos">
                                <img class="teen-photo" src="images/rci/kids03.webp" loading="lazy" alt="" />
                                <img class="teen-photo" src="images/rci/kids04.webp" loading="lazy" alt="" />
                                <img class="teen-photo" src="images/rci/kids05.webp" loading="lazy" alt="" />
                                <p class="club-en teen-en">Adventure Ocean</p>
                            </div>
                        </li>
                    </ul>
                </section>

                <!-- ===== 08 成人專屬 ===== -->
                <section class="brand-section adults" id="sec08">
                    <img class="club-script club-script--adults" src="images/princess/title-adults-only-club.svg" width="332" height="95" loading="lazy" alt="Adults Only Club." />
                    <!-- 電腦版：標題在左、俱樂部介紹在右 -->
                    <div class="adults-head">
                        <h2 class="brand-heading club-heading adults-heading">成人專屬</h2>
                        <div class="adults-text">
                            <h3 class="club-name">避世池</h3>
                            <p class="club-desc">僅限成人的度假勝地，擁有無邊際游泳池和開闊海景。</p>
                        </div>
                    </div>

                    <!-- 電腦版：第 1 張滿版，後 3 張高低錯開；手機版：4 張一排左右滑 -->
                    <ul class="adults-photos">
                        <li class="adults-item adults-item--wide">
                            <img class="adults-photo" src="images/rci/adults01.webp" loading="lazy" alt="" />
                            <p class="club-en">The Hideaway</p>
                        </li>
                        <li class="adults-item adults-item--left">
                            <img class="adults-photo" src="images/rci/adults02.webp" loading="lazy" alt="" />
                        </li>
                        <li class="adults-item adults-item--middle">
                            <img class="adults-photo" src="images/rci/adults03.webp" loading="lazy" alt="" />
                            <p class="club-en">The Hideaway</p>
                        </li>
                        <li class="adults-item adults-item--small">
                            <img class="adults-photo" src="images/rci/adults04.webp" loading="lazy" alt="" />
                        </li>
                    </ul>
                </section>

            </div>
            <!-- /brand-panel -->
        </div>
        <!-- /brand -->

        <!--在頁面最後</body>前 需要引用以下這隻JS就才可以生效-->
        <script src="https://cdn.jsdelivr.net/npm/vue/dist/vue.js"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/axios/0.21.0/axios.min.js"></script>
        <script src="/action/public/js/act_grup_multi_new.js"></script>

        <script src="js/brand.js"></script>
        <!-- 回到頂端按鈕、網站右側側邊欄：捲過主視覺後出現 -->
        <button class="gotop" type="button" aria-label="回到頂端"></button>
        <script src="js/sidebar.js"></script>
    </body>
</html>
