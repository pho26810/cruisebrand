<!doctype html>
<!-- brand-html：讓整頁背景透明，看得到 iframe 後面的首頁（css/brand.css） -->
<html class="brand-html" lang="zh-Hant">
    <head>
        <meta charset="utf-8" />
        <!-- 品牌分頁：由首頁用 iframe 從右側滑入（js/brand-layer.js），不放 footer / 團號程式 -->
        <!-- ↓↓↓ 引用header(header_app為活動頁專用) ↓↓↓ -->
        <!--#include virtual="/action/public/header_sidebar.asp" -->
        <%=strlink%>
        <title>MSC 地中海遊輪｜全球遊輪品牌專頁｜百威旅遊</title>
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
        <!-- MSC 頁專屬樣式：規則都以 .brand--msc 開頭 -->
        <link rel="stylesheet" href="css/brand-msc.css" type="text/css" />
    </head>

    <!-- brand--msc：MSC 頁專屬樣式的開頭（css/brand-msc.css） -->
    <body class="<%=bodyclass%> brand-body brand--msc">
        <%=strbanner %>
        <!-- 電腦版左側透明區（看得到後面的首頁），點了關閉分頁 -->
        <div class="brand-backdrop js-brand-close"></div>

        <!-- 章節側欄 01–07：固定在畫面上，捲過主視覺後出現，目前章節加 is-active（js/brand.js） -->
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
                <!-- 03–09 的區塊還沒做，先連到之後會用的 id -->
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
            </ol>
        </nav>

        <div class="brand">
            <div class="brand-panel">
                <!-- ===== 頁首：品牌頁籤、報名講座、關閉 ===== -->
                <header class="brand-head">
                    <nav class="brand-tabs" aria-label="遊輪品牌">
                        <ul class="brand-tab-list">
                            <!-- 其他品牌頁還沒做，先連 # -->
                            <li class="brand-tab-item">
                                <a class="brand-tab is-active" href="msc.asp" aria-current="page">MSC 地中海遊輪</a>
                                <a class="brand-subnav" href="#sec01"
                                    >產品推薦<svg class="brand-subnav-icon icon-anchor" viewBox="0 0 16 18" aria-hidden="true">
                                        <circle cx="8" cy="3" r="2" />
                                        <path d="M8 5v12M4.5 8h7M1.5 11.5c0 3 3 5.5 6.5 5.5s6.5-2.5 6.5-5.5" /></svg></a>
                            </li>
                            <li class="brand-tab-item"><a class="brand-tab" href="rci.asp">RCI 皇家加勒比</a></li>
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
                        <source media="(max-width: 768px)" srcset="images/msc/kv-m.webp" />
                        <img class="brand-kv-photo-img" src="images/msc/kv.webp" alt="" />
                    </picture>
                    <picture class="brand-kv-logo">
                        <img class="brand-kv-logo-img" src="images/msc/logo.webp" width="456" height="164" alt="MSC CRUISES 地中海遊輪" />
                    </picture>
                    <p class="brand-kv-lead">鮮明義式享樂，提供多元娛樂與全齡度假體驗</p>
                    <h1 class="brand-kv-title">
                        <img class="brand-kv-title-img" src="images/msc/title-msc-cruises.svg" width="608" height="82" alt="MSC Cruises 地中海遊輪" />
                    </h1>
                </section>
                <!-- ===== 01 產品推薦 ===== -->
                <section class="brand-section brand-products" id="sec01">
                    <h2 class="brand-heading">產品推薦</h2>
                    <ol class="product-list">
                        <li class="product-item">
                            <span class="product-num">01</span>
                            <div class="product-name-group">
                                <h3 class="product-name">台灣出發</h3>
                                <span class="product-en">Taiwan</span>
                            </div>
                            <p class="product-desc">高CP值體驗遊輪．暢遊沖繩．日韓</p>
                            <a class="product-btn" href="https://www.bwt.com.tw/destination/5/SAREA00721?groupShowType=horizontal&featuretags=MSC%E9%81%8A%E8%BC%AA" target="_blank" rel="noopener">查看行程</a>
                        </li>
                        <li class="product-item">
                            <span class="product-num">02</span>
                            <div class="product-name-group">
                                <h3 class="product-name">阿拉斯加</h3>
                                <span class="product-en">Alaska</span>
                            </div>
                            <p class="product-desc">聽見．冰河崩落的天籟</p>
                            <a class="product-btn" href="https://www.bwt.com.tw/destination/5/SAREA00051?groupShowType=horizontal&featuretags=MSC%E9%81%8A%E8%BC%AA" target="_blank" rel="noopener">查看行程</a>
                        </li>
                        <li class="product-item">
                            <span class="product-num">03</span>
                            <div class="product-name-group">
                                <h3 class="product-name">地中海‧愛琴海</h3>
                                <span class="product-en">Mediterranean</span>
                            </div>
                            <p class="product-desc">串聯星光熠熠的地中海明星大城</p>
                            <a class="product-btn" href="https://www.bwt.com.tw/destination/5/SAREA00623?groupShowType=horizontal&featuretags=MSC%E9%81%8A%E8%BC%AA" target="_blank" rel="noopener">查看行程</a>
                        </li>
                        <li class="product-item">
                            <span class="product-num">04</span>
                            <div class="product-name-group">
                                <h3 class="product-name">北歐</h3>
                                <span class="product-en">Northern Europe</span>
                            </div>
                            <p class="product-desc">冰與火．地質奇觀日不落夢幻風情</p>
                            <a class="product-btn" href="https://www.bwt.com.tw/destination/5/SAREA00624/OAREA00378?groupShowType=horizontal" target="_blank" rel="noopener">查看行程</a>
                        </li>
                    </ol>
                </section>
                <!-- ===== 02 小檔案 ===== -->
                <div class="brand-section" id="sec02">
                    <!-- 義式美學：整張是圖（文字也在圖裡，2 倍圖），alt 寫出圖上的文字 -->
                    <div class="msc-italy">
                        <img class="msc-italy-img" src="images/msc/italy.webp" width="868" height="430" loading="lazy" alt="Italian Aesthetics 融合歐洲 航海傳承 ITALY 義式美學與多元國際化服務" />
                    </div>
                    <section class="features">
                        <div class="features-inner">
                            <h2 class="features-title">三大特色</h2>
                            <!-- 手機版是左右滑動的一排。
                                 MSC 的字全部直排，三欄的排列順序不同；手寫英文（SVG）用負的 margin 疊在中文字上 -->
                            <ol class="feature-list">
                                <li class="feature-item feature-item--1">
                                    <span class="feature-num">1</span>
                                    <h3 class="feature-key">義式</h3>
                                    <img class="feature-script" src="images/msc/script-style.svg" width="92" height="48" loading="lazy" alt="Style" />
                                    <span class="feature-pre">設計</span>
                                    <p class="feature-caption"><span class="feature-zh">與款待</span></p>
                                    <img class="feature-img" src="images/msc/feature01.webp" width="429" height="335" loading="lazy" alt="" />
                                </li>
                                <li class="feature-item feature-item--2">
                                    <span class="feature-num">2</span>
                                    <span class="feature-pre">多元</span>
                                    <img class="feature-script" src="images/msc/script-facilities.svg" width="129" height="37" loading="lazy" alt="Facilities" />
                                    <h3 class="feature-key">娛樂</h3>
                                    <p class="feature-caption"><span class="feature-zh">與親子設施</span></p>
                                    <img class="feature-img" src="images/msc/feature02.webp" width="429" height="335" loading="lazy" alt="" />
                                </li>
                                <li class="feature-item feature-item--3">
                                    <span class="feature-num">3</span>
                                    <span class="feature-pre">大眾</span>
                                    <span class="feature-pre feature-pre--small">到</span>
                                    <h3 class="feature-key">高階</h3>
                                    <img class="feature-script" src="images/msc/script-services.svg" width="109" height="36" loading="lazy" alt="Services" />
                                    <p class="feature-caption"><span class="feature-zh">尊享服務 任你選</span></p>
                                    <img class="feature-img" src="images/msc/feature03.webp" width="429" height="335" loading="lazy" alt="" />
                                </li>
                            </ol>
                        </div>
                    </section>
                    <!-- 遊輪氛圍、適合旅客 -->
                    <div class="profile">
                        <h3 class="profile-tag profile-tag--mood">遊輪氛圍</h3>
                        <p class="profile-lead profile-lead--mood">樂享大型度假村歡愉氛圍<br />享受船上活動日夜不停歇玩樂體驗。</p>
                        <!-- 手機版是左右滑動的一排 -->
                        <div class="profile-photos">
                            <img class="profile-photo" src="images/msc/profile01.webp" loading="lazy" alt="" />
                            <img class="profile-photo profile-photo--2" src="images/msc/profile02.webp" loading="lazy" alt="" />
                        </div>
                        <p class="profile-en profile-en--mood">Enjoy a Large-Scale Resort.<br />Activities continue day and night without pause.</p>
                        <h3 class="profile-tag profile-tag--guest">適合旅客</h3>
                        <p class="profile-lead profile-lead--guest">重視船上設施與娛樂選擇。<br />多代同行的家庭。<br />大型郵輪體驗與專屬服務兼享。</p>
                        <picture class="profile-glacier">
                            <img class="profile-glacier-img" src="images/msc/ship.webp" width="1562" height="1378" loading="lazy" alt="" />
                        </picture>
                        <!-- 電腦版直排在照片右邊（由下往上讀） -->
                        <p class="profile-en profile-en--guest">Onboard Facilities and Entertainment.<br />Multi-generational travelers.</p>
                    </div>
                </div>
                <!-- ===== 03 明星設施 ===== -->
                <section class="brand-section facilities" id="sec03">
                    <h2 class="brand-heading brand-heading--center">明星設施</h2>
                    <!-- 電腦版：上排 2 張，下面每排 3 張（深藍底）；手機版：一排左右滑 -->
                    <ul class="facility-list">
                        <li class="facility-item">
                            <div class="facility-head">
                                <h3 class="facility-name">世界大道</h3>
                                <span class="facility-badge"><span class="facility-badge-en">Free</span>免費</span>
                            </div>
                            <div class="facility-text">
                                <p class="facility-desc">104公尺長的半露天步行街，結合餐飲、購物與絕美海景，是整艘船的靈魂社交空間。</p>
                            </div>
                            <img class="facility-photo" src="images/msc/facility01.webp" loading="lazy" alt="" />
                            <p class="facility-en">World Promenade（亞細亞號、歐羅巴號限定）</p>
                        </li>
                        <li class="facility-item">
                            <div class="facility-head">
                                <h3 class="facility-name">世界藝廊</h3>
                                <span class="facility-badge"><span class="facility-badge-en">Free</span>免費</span>
                            </div>
                            <div class="facility-text">
                                <p class="facility-desc">位於室內的繁華長廊，上方配有 LED 穹頂幕屏，會根據時段變換令人驚艷的數位藝術。</p>
                            </div>
                            <img class="facility-photo" src="images/msc/facility02.webp" loading="lazy" alt="" />
                            <p class="facility-en">World Galleria（亞細亞號、歐羅巴號限定）</p>
                        </li>
                        <li class="facility-item">
                            <div class="facility-head">
                                <h3 class="facility-name">螺旋旋滑梯</h3>
                                <span class="facility-badge"><span class="facility-badge-en">Free</span>免費</span>
                            </div>
                            <div class="facility-text">
                                <p class="facility-desc">橫跨11層樓的不鏽鋼螺旋旋滑梯，是海上最高的乾燥滑梯，提供極致的速度感與視覺震撼。</p>
                            </div>
                            <img class="facility-photo" src="images/msc/facility03.webp" loading="lazy" alt="" />
                            <p class="facility-en">Venom Drop @ The Spiral（亞細亞號、歐羅巴號限定）</p>
                        </li>
                        <li class="facility-item">
                            <div class="facility-head">
                                <h3 class="facility-name">大劇院</h3>
                                <span class="facility-badge"><span class="facility-badge-en">Free</span>免費</span>
                            </div>
                            <div class="facility-text">
                                <p class="facility-desc">提供全新製作國際級百老匯演出，無論是馬戲特技、歌舞秀還是魔術表演，高科技的舞台設備將帶來世界級的視聽饗宴。</p>
                            </div>
                            <img class="facility-photo" src="images/msc/facility04.webp" loading="lazy" alt="" />
                            <p class="facility-en">Theatre</p>
                        </li>
                        <li class="facility-item">
                            <div class="facility-head">
                                <h3 class="facility-name">海港家庭遊樂區</h3>
                                <span class="facility-badge"><span class="facility-badge-en">Free</span>免費</span>
                            </div>
                            <div class="facility-text">
                                <p class="facility-desc">位於船頂的全新概念露天家庭遊樂區。結合了水上設施、互動遊戲與舒適的休憩空間，讓不同年齡層的家庭成員都能找到專屬的歡樂時光。</p>
                            </div>
                            <img class="facility-photo" src="images/msc/facility05.webp" loading="lazy" alt="" />
                            <p class="facility-en">The Harbour（亞細亞號限定）</p>
                        </li>
                        <li class="facility-item">
                            <div class="facility-head">
                                <h3 class="facility-name">穹頂溫水泳池區</h3>
                                <span class="facility-badge"><span class="facility-badge-en">Free</span>免費</span>
                            </div>
                            <div class="facility-text">
                                <p class="facility-desc">以亞洲靜謐的自然景觀為靈感，即使在微涼的季節，旅客也能在充滿熱帶風情的室內空間愜意暢游。</p>
                            </div>
                            <img class="facility-photo" src="images/msc/facility06.webp" loading="lazy" alt="" />
                            <p class="facility-en">Coral Cove Indoor Pool（亞細亞號限定）</p>
                        </li>
                        <li class="facility-item">
                            <div class="facility-head">
                                <h3 class="facility-name">全能運動館</h3>
                                <span class="facility-badge"><span class="facility-badge-en">Free</span>免費</span>
                            </div>
                            <div class="facility-text">
                                <p class="facility-desc">提供籃球、網球甚至碰碰車等多項運動休閒設施，是各年齡層都能盡情揮灑精力的場域。</p>
                            </div>
                            <img class="facility-photo" src="images/msc/facility07.webp" loading="lazy" alt="" />
                            <p class="facility-en">Sportplex</p>
                        </li>
                        <li class="facility-item">
                            <div class="facility-head">
                                <h3 class="facility-name">長廊大道</h3>
                                <span class="facility-badge"><span class="facility-badge-en">Free</span>免費</span>
                            </div>
                            <div class="facility-text">
                                <p class="facility-desc">全船的心臟地帶。上方覆蓋著超過80公尺長的巨型 LED 天幕，隨時變換著極光、海底世界或歷史古蹟。這裡兩側林立著精品免稅店與特色主題餐廳。</p>
                            </div>
                            <img class="facility-photo" src="images/msc/facility08.webp" loading="lazy" alt="" />
                            <p class="facility-en">Galleria（神女號、榮耀號、珍愛號限定）</p>
                        </li>
                        <li class="facility-item">
                            <div class="facility-head">
                                <h3 class="facility-name">旋轉木馬全景酒廊</h3>
                                <span class="facility-badge"><span class="facility-badge-en">Free</span>免費</span>
                            </div>
                            <div class="facility-text">
                                <p class="facility-desc">位於船尾的全新多功能演藝空間。白天是欣賞尾浪最美的全景咖啡廳，晚上則化身為海上大樂隊的舞台，帶來震撼的現場演唱與樂團表演。</p>
                            </div>
                            <img class="facility-photo" src="images/msc/facility09.webp" loading="lazy" alt="" />
                            <p class="facility-en">Carousel Lounge（神女號、榮耀號、珍愛號限定）</p>
                        </li>
                        <li class="facility-item">
                            <div class="facility-head">
                                <h3 class="facility-name">水上樂園</h3>
                                <span class="facility-badge"><span class="facility-badge-en">Free</span>免費</span>
                            </div>
                            <div class="facility-text">
                                <p class="facility-desc">擁有三條刺激的高空滑水道、各式互動噴水池，以及橫跨甲板的喜馬拉雅探險吊橋和一系列適合所有年齡段的水池和活動。</p>
                            </div>
                            <img class="facility-photo" src="images/msc/facility10.webp" loading="lazy" alt="" />
                            <p class="facility-en">Aquapark（神女號、榮耀號、珍愛號限定）</p>
                        </li>
                        <li class="facility-item">
                            <div class="facility-head">
                                <h3 class="facility-name">施華洛世奇水晶旋梯</h3>
                                <span class="facility-badge"><span class="facility-badge-en">Free</span>免費</span>
                            </div>
                            <div class="facility-text">
                                <p class="facility-desc">使用超過61,000顆奧地利水晶，這座水晶旋梯連接了船上的三層樓，旋梯的設計也非常精緻，結合了現代感與豪華感，使整個空間顯得更加高貴、典雅。</p>
                            </div>
                            <img class="facility-photo" src="images/msc/facility11.webp" loading="lazy" alt="" />
                            <p class="facility-en">Swarovski crystal staircase（神女號、榮耀號、珍愛號限定）</p>
                        </li>
                        <li class="facility-item">
                            <div class="facility-head">
                                <h3 class="facility-name">多功能娛樂空間</h3>
                                <span class="facility-badge facility-badge--paid">自費</span>
                            </div>
                            <div class="facility-text">
                                <p class="facility-desc">白天進行家庭活動與講座，到了晚上則轉變為熱鬧的派對與多媒體娛樂場地。</p>
                                <p class="facility-note">(活動依節目／場次標示收費)</p>
                            </div>
                            <img class="facility-photo" src="images/msc/facility12.webp" loading="lazy" alt="" />
                            <p class="facility-en">Luna Park Arena（亞細亞號、歐羅巴號限定）</p>
                        </li>
                        <li class="facility-item">
                            <div class="facility-head">
                                <h3 class="facility-name">水療中心</h3>
                                <span class="facility-badge facility-badge--paid">自費</span>
                            </div>
                            <div class="facility-text">
                                <p class="facility-desc">設施涵蓋熱療區、美容沙龍與理容院，提供多元的水療養生與美容療程，讓您全然放鬆、倍感寵愛並煥發身心活力。</p>
                            </div>
                            <img class="facility-photo" src="images/msc/facility13.webp" loading="lazy" alt="" />
                            <p class="facility-en">Aurea Spa</p>
                        </li>
                        <li class="facility-item">
                            <div class="facility-head">
                                <h3 class="facility-name">F1模擬賽車</h3>
                                <span class="facility-badge facility-badge--paid">自費</span>
                            </div>
                            <div class="facility-text">
                                <p class="facility-desc">配備虛擬一級方程式賽車模擬器，化身F1職業賽車手，體驗漂移、甩尾、高速追車超快感，模擬真實競速。</p>
                            </div>
                            <img class="facility-photo" src="images/msc/facility14.webp" loading="lazy" alt="" />
                            <p class="facility-en">F1 Simulator</p>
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
                                <p class="dining-en">Main Dining Rooms</p>
                                <img class="dining-photo" src="images/msc/dining01.webp" loading="lazy" alt="" />
                                <h3 class="dining-name">主餐廳</h3>
                                <p class="dining-desc">優雅的多層主餐廳，提供精緻的點餐服務。每日變化的菜單融合了地中海經典與國際風味，滿足所有挑剔的味蕾。</p>
                                <p class="dining-price">免費</p>
                            </li>
                            <li class="dining-item">
                                <p class="dining-en">Buffet</p>
                                <img class="dining-photo" src="images/msc/dining02.webp" loading="lazy" alt="" />
                                <h3 class="dining-name">自助餐廳</h3>
                                <p class="dining-desc">自助餐廳，提供多種國際百匯、披薩與經典熱菜，滿足旅客在任何時段的飢餓感。</p>
                                <p class="dining-price">免費</p>
                            </li>
                            <li class="dining-item">
                                <p class="dining-en">Pizza&amp;Burger</p>
                                <img class="dining-photo" src="images/msc/dining03.webp" loading="lazy" alt="" />
                                <h3 class="dining-name">披薩漢堡店</h3>
                                <p class="dining-desc">最受年輕族群喜愛的輕食區。現烤的義式薄皮披薩與多汁的美式漢堡，是玩樂空檔補充體力的最佳選擇。</p>
                                <p class="dining-price">免費</p>
                            </li>
                            <li class="dining-item">
                                <p class="dining-en">La Brasserie Buffet</p>
                                <img class="dining-photo" src="images/msc/dining04.webp" loading="lazy" alt="" />
                                <h3 class="dining-name">餐酒館自助餐廳</h3>
                                <p class="dining-desc">另一座充滿歐洲風情的自助空間，提供多種國際百匯與經典熱菜，有效分散用餐人潮，提供更舒適的取餐體驗。</p>
                                <p class="dining-note">(亞細亞號限定)</p>
                                <p class="dining-price">免費</p>
                            </li>
                            <li class="dining-item">
                                <p class="dining-en">Kaito Teppanyaki &amp; Sushi Bar</p>
                                <img class="dining-photo" src="images/msc/dining05.webp" loading="lazy" alt="" />
                                <h3 class="dining-name">海渡鐵板燒 &amp; 壽司吧</h3>
                                <p class="dining-desc">宛如置身日本職人壽司專門店，提供現點現做的日式握壽司，以及互動式鐵板燒料理，由主廚（常帶有幽默感與烹飪特技，如拋刀具、現場互動）進行近距離的精彩料理秀。</p>
                                <p class="dining-note">(神女號、榮耀號、珍愛號、歐羅巴號限定)</p>
                                <p class="dining-price dining-price--paid">自費</p>
                            </li>
                            <li class="dining-item">
                                <p class="dining-en">Hola! Tacos &amp; Cantina</p>
                                <img class="dining-photo" src="images/msc/dining06.webp" loading="lazy" alt="" />
                                <h3 class="dining-name">墨西哥料理</h3>
                                <p class="dining-desc">色彩鮮豔的拉丁風格餐廳。提供道地的墨西哥夾餅、捲餅與多樣化的 Salsa 醬料，適合好友聚會共享熱情氛圍。</p>
                                <p class="dining-price dining-price--paid">自費</p>
                            </li>
                            <li class="dining-item">
                                <p class="dining-en">Butcher's Cut</p>
                                <img class="dining-photo" src="images/msc/dining07.webp" loading="lazy" alt="" />
                                <h3 class="dining-name">美式牛排屋</h3>
                                <p class="dining-desc">在優雅的環境中細品專業烹調的頂級肉塊，同時也是新鮮風味愛好者的首選。</p>
                                <p class="dining-price dining-price--paid">自費</p>
                            </li>
                            <li class="dining-item">
                                <p class="dining-en">Sweet Temptations</p>
                                <img class="dining-photo" src="images/msc/dining08.webp" loading="lazy" alt="" />
                                <h3 class="dining-name">主題冰淇淋店</h3>
                                <p class="dining-desc">供應冰淇淋、冷凍優格、可麗餅和華夫餅，並設有戶外長廊座位區。</p>
                                <p class="dining-price dining-price--paid">自費</p>
                            </li>
                            <li class="dining-item">
                                <p class="dining-en">Le Grill</p>
                                <img class="dining-photo" src="images/msc/dining09.webp" loading="lazy" alt="" />
                                <h3 class="dining-name">法式牛排餐酒館</h3>
                                <p class="dining-desc">結合了法式小酒館的優雅氛圍與高級牛排館的特色，提供單點與多道式套餐服務，主打熟成安格斯黑牛與法式經典海鮮料。</p>
                                <p class="dining-note">(神女號限定)</p>
                                <p class="dining-price dining-price--paid">自費</p>
                            </li>
                            <li class="dining-item">
                                <p class="dining-en">Sea Pavilion</p>
                                <img class="dining-photo" src="images/msc/dining10.webp" loading="lazy" alt="" />
                                <h3 class="dining-name">海中閣餐廳</h3>
                                <p class="dining-desc">專為亞洲及華人旅客打造的特色中式麻辣火鍋餐廳。</p>
                                <p class="dining-note">(榮耀號限定)</p>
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
                    <!-- MSC 只有一個項目（健身中心）：上面一段文字、下面 2 張照片（電腦版並排，手機版一排左右滑）、右下角英文 -->
                    <div class="shop-text">
                        <h3 class="shop-name">健身中心</h3>
                        <p class="shop-desc">配備全球頂尖品牌 Technogym 的最新運動器材。在遼闊的海景環繞下，旅客可以享受個人化訓練，維持旅途中的完美體態。</p>
                    </div>
                    <ul class="shop-list">
                        <li class="shop-item"><img class="shop-photo" src="images/msc/shop01.webp" loading="lazy" alt="" /></li>
                        <li class="shop-item"><img class="shop-photo" src="images/msc/shop02.webp" loading="lazy" alt="" /></li>
                    </ul>
                    <p class="shop-en">Gym by Technogym</p>
                </section>

                <!-- ===== 06 艙房亮點 ===== -->
                <section class="brand-section cabins" id="sec06">
                    <h2 class="brand-heading brand-heading--center">艙房亮點</h2>
                    <!-- 電腦版：3 欄（同餐廳介紹）；手機版：一次一張的輪播（js/brand.js）。第 1 張是特色（船中船），後 11 張是艙房型錄 -->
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
                                    <img class="cabin-photo" src="images/msc/cabin01.webp" loading="lazy" alt="" />
                                    <!-- 手寫字沿用公主頁的 SVG -->
                                    <img class="cabin-script cabin-script--sea" src="images/princess/title-sea-breeze.svg" width="237" height="87" loading="lazy" alt="Sea Breeze" />
                                </div>
                                <h3 class="cabin-name">船中船</h3>
                                <p class="cabin-desc">入住 MSC Yacht Club 的旅客，提供 24小時私人管家、專屬餐廳、私人泳池與日光甲板、免費酒精飲料與熱水按摩池。相比一般郵輪的頂級套房，MSC 的 Yacht Club 規模更完整、獨立性極高，且性價比在同級豪華專區中常被認為極具競爭力。</p>
                            </li>
                            <li class="cabin-item">
                                <div class="cabin-photo-box">
                                    <img class="cabin-photo" src="images/msc/cabin02.webp" loading="lazy" alt="" />
                                    <p class="cabin-label">Interior Cabin</p>
                                </div>
                                <h3 class="cabin-name">內艙<span class="cabin-size">(約4.41坪)</span></h3>
                                <!-- 紅點（cabin-point--key）是該艙房的特色，灰點是基本配備 -->
                                <ul class="cabin-points">
                                    <li class="cabin-point">雙人床可換成2張單人床</li>
                                    <li class="cabin-point">浴室配有淋浴，寬敞的衣櫃</li>
                                    <li class="cabin-point">互動電視、迷你酒吧、吹風機</li>
                                </ul>
                                <p class="cabin-note">（實際依房型與船隊略有不同）</p>
                            </li>
                            <li class="cabin-item">
                                <div class="cabin-photo-box">
                                    <img class="cabin-photo" src="images/msc/cabin03.webp" loading="lazy" alt="" />
                                    <p class="cabin-label">Ocean View Cabin</p>
                                </div>
                                <h3 class="cabin-name">海景房<span class="cabin-size">(約4.8坪)</span></h3>
                                <ul class="cabin-points">
                                    <li class="cabin-point cabin-point--key">有窗戶(不可開)可欣賞海景</li>
                                    <li class="cabin-point">雙人床可換成2張單人床</li>
                                    <li class="cabin-point">浴室配有淋浴，寬敞的衣櫃</li>
                                    <li class="cabin-point">扶手椅、互動電視、迷你酒吧、吹風機</li>
                                </ul>
                                <p class="cabin-note">（實際依房型與船隊略有不同）</p>
                            </li>
                            <li class="cabin-item">
                                <div class="cabin-photo-box">
                                    <img class="cabin-photo" src="images/msc/cabin04.webp" loading="lazy" alt="" />
                                    <p class="cabin-label">Deluxe Ocean View Cabin</p>
                                </div>
                                <h3 class="cabin-name">豪華海景房<span class="cabin-size">(約7.7坪)</span></h3>
                                <ul class="cabin-points">
                                    <li class="cabin-point cabin-point--key">有窗戶(不可開)可欣賞海景</li>
                                    <li class="cabin-point">雙人床可換成2張單人床</li>
                                    <li class="cabin-point">浴室配有淋浴，寬敞的衣櫃</li>
                                    <li class="cabin-point">扶手椅、互動電視、迷你酒吧、吹風機</li>
                                </ul>
                                <p class="cabin-note">（實際依房型與船隊略有不同）</p>
                            </li>
                            <li class="cabin-item">
                                <div class="cabin-photo-box">
                                    <img class="cabin-photo" src="images/msc/cabin05.webp" loading="lazy" alt="" />
                                    <p class="cabin-label">Balcony Cabin</p>
                                </div>
                                <h3 class="cabin-name">陽台房<span class="cabin-size">(約6.06坪)</span></h3>
                                <ul class="cabin-points">
                                    <li class="cabin-point cabin-point--key">約1坪私人陽台</li>
                                    <li class="cabin-point cabin-point--key">陽台休息區</li>
                                    <li class="cabin-point">雙人床可換成2張單人床</li>
                                    <li class="cabin-point">浴室配有淋浴，寬敞的衣櫃</li>
                                    <li class="cabin-point">互動電視、迷你酒吧、吹風機</li>
                                </ul>
                                <p class="cabin-note">（實際依房型與船隊略有不同）</p>
                            </li>
                            <li class="cabin-item">
                                <div class="cabin-photo-box">
                                    <img class="cabin-photo" src="images/msc/cabin06.webp" loading="lazy" alt="" />
                                    <p class="cabin-label">Deluxe Balcony Cabin</p>
                                </div>
                                <h3 class="cabin-name">豪華陽台房<span class="cabin-size">(約8.7坪)</span></h3>
                                <ul class="cabin-points">
                                    <li class="cabin-point cabin-point--key">約1坪私人陽台</li>
                                    <li class="cabin-point cabin-point--key">陽台休息區</li>
                                    <li class="cabin-point">雙人床可換成2張單人床</li>
                                    <li class="cabin-point">浴室配有淋浴，寬敞的衣櫃</li>
                                    <li class="cabin-point">互動電視、迷你酒吧、吹風機</li>
                                </ul>
                                <p class="cabin-note">（實際依房型與船隊略有不同）</p>
                            </li>
                            <li class="cabin-item">
                                <div class="cabin-photo-box">
                                    <img class="cabin-photo" src="images/msc/cabin07.webp" loading="lazy" alt="" />
                                    <p class="cabin-label">Grand Deluxe Balcony Cabin</p>
                                </div>
                                <h3 class="cabin-name">大豪華陽台房<span class="cabin-size">(約16.04坪)</span></h3>
                                <ul class="cabin-points">
                                    <li class="cabin-point cabin-point--key">約7.87坪、配有按摩池的船頭景觀私人陽台</li>
                                    <li class="cabin-point cabin-point--key">特大雙人床可換成2張單人床</li>
                                    <li class="cabin-point cabin-point--key">設有沙發床的獨立起居空間</li>
                                    <li class="cabin-point">浴室配有淋浴，寬敞的衣櫃</li>
                                    <li class="cabin-point">互動電視、迷你酒吧、吹風機</li>
                                </ul>
                                <p class="cabin-note">（實際依房型與船隊略有不同）</p>
                            </li>
                            <li class="cabin-item">
                                <div class="cabin-photo-box">
                                    <img class="cabin-photo" src="images/msc/cabin08.webp" loading="lazy" alt="" />
                                    <p class="cabin-label">Yacht Club Interior Suite</p>
                                </div>
                                <h3 class="cabin-name">YC地中海遊艇會 內艙套房<span class="cabin-size">(約4.42坪)</span></h3>
                                <ul class="cabin-points">
                                    <li class="cabin-point cabin-point--key">雙人床可換成2張單人床</li>
                                    <li class="cabin-point">浴室配有淋浴，寬敞的衣櫃</li>
                                    <li class="cabin-point">互動電視、迷你酒吧、吹風機</li>
                                </ul>
                                <p class="cabin-note">（實際依房型與船隊略有不同）</p>
                            </li>
                            <li class="cabin-item">
                                <div class="cabin-photo-box">
                                    <img class="cabin-photo" src="images/msc/cabin09.webp" loading="lazy" alt="" />
                                    <p class="cabin-label">Yacht Club Deluxe Suite</p>
                                </div>
                                <h3 class="cabin-name">YC地中海遊艇會 豪華套房<span class="cabin-size">(約9.22坪)</span></h3>
                                <ul class="cabin-points">
                                    <li class="cabin-point cabin-point--key">高樓層陽台景觀套房，陽台約1.5坪</li>
                                    <li class="cabin-point">雙人床可換成2張單人床</li>
                                    <li class="cabin-point">浴室配有淋浴，寬敞的衣櫃</li>
                                    <li class="cabin-point">沙發休息區、互動電視、迷你酒吧、吹風機</li>
                                </ul>
                                <p class="cabin-note">（實際依房型與船隊略有不同）</p>
                            </li>
                            <li class="cabin-item">
                                <div class="cabin-photo-box">
                                    <img class="cabin-photo" src="images/msc/cabin10.webp" loading="lazy" alt="" />
                                    <p class="cabin-label">Yacht Club Swarovski Crystal Cabin</p>
                                </div>
                                <h3 class="cabin-name">YC地中海遊艇會 施華洛世奇水晶套房<span class="cabin-size">(約9.22坪)</span></h3>
                                <ul class="cabin-points">
                                    <li class="cabin-point cabin-point--key">全船僅一間，共70萬顆水晶鑲嵌咖啡桌、床頭櫃等</li>
                                    <li class="cabin-point cabin-point--key">高樓層陽台景觀套房，陽台約1.5坪</li>
                                    <li class="cabin-point">雙人床可換成2張單人床</li>
                                    <li class="cabin-point">浴室配有淋浴，寬敞的衣櫃</li>
                                    <li class="cabin-point">沙發休息區、互動電視、迷你酒吧、吹風機</li>
                                </ul>
                                <p class="cabin-note">（實際依房型與船隊略有不同）</p>
                            </li>
                            <li class="cabin-item">
                                <div class="cabin-photo-box">
                                    <img class="cabin-photo" src="images/msc/cabin11.webp" loading="lazy" alt="" />
                                    <p class="cabin-label">MSC Yacht Club Duplex Suite</p>
                                </div>
                                <h3 class="cabin-name">YC地中海遊艇會 複合式套房<span class="cabin-size">(約24.78坪)</span></h3>
                                <ul class="cabin-points">
                                    <li class="cabin-point cabin-point--key">雙層陽台景觀套房，可加住至三人</li>
                                    <li class="cabin-point cabin-point--key">陽台約6.8坪，設有按摩池</li>
                                    <li class="cabin-point cabin-point--key">上層為一特大雙人床主臥空間</li>
                                    <li class="cabin-point cabin-point--key">下層有浴室、開放式客廳，配有雙人沙發床</li>
                                    <li class="cabin-point cabin-point--key">浴室配有淋浴，步入式衣帽間</li>
                                    <li class="cabin-point">互動電視、迷你酒吧、吹風機</li>
                                </ul>
                                <p class="cabin-note">（實際依房型與船隊略有不同）</p>
                            </li>
                            <li class="cabin-item">
                                <div class="cabin-photo-box">
                                    <img class="cabin-photo" src="images/msc/cabin12.webp" loading="lazy" alt="" />
                                    <p class="cabin-label">MSC Yacht Club Owner&#39;s Suite</p>
                                </div>
                                <h3 class="cabin-name">YC地中海遊艇會 帝王套房<span class="cabin-size">(約29.32坪)</span></h3>
                                <ul class="cabin-points">
                                    <li class="cabin-point cabin-point--key">高樓層船頭陽台景觀套房</li>
                                    <li class="cabin-point cabin-point--key">陽台約12坪，有餐桌、按摩池</li>
                                    <li class="cabin-point cabin-point--key">起居室、臥房皆有陽台景致和電視</li>
                                    <li class="cabin-point cabin-point--key">含浴缸及沐浴設備的浴室</li>
                                    <li class="cabin-point cabin-point--key">步入式衣櫃</li>
                                    <li class="cabin-point">互動電視、迷你酒吧、吹風機</li>
                                </ul>
                                <p class="cabin-note">（實際依房型與船隊略有不同）</p>
                            </li>
                        </ul>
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
                    <!-- 電腦版：LEGO（左）、分齡俱樂部（右，往下錯開）並排；手機版：一排左右滑 -->
                    <ul class="kids-list">
                        <li class="kids-item kids-item--kids">
                            <h3 class="club-name">LEGO樂高創意樂園</h3>
                            <p class="club-desc">與樂高集團獨家合作。擁有上萬塊積木的自由組裝區、互動數位牆與樂高主題競賽，是各年齡層孩子的想像力天堂。</p>
                            <img class="kids-photo" src="images/msc/kids01.webp" loading="lazy" alt="" />
                            <p class="club-en">Miniclub Lego</p>
                        </li>
                        <li class="kids-item kids-item--tweens">
                            <h3 class="club-name">0-17歲分齡俱樂部</h3>
                            <!-- 字樣同 .club-desc，一行一個年齡層 -->
                            <ul class="club-desc kids-ages">
                                <li class="kids-age">3歲以下 智高嬰幼兒俱樂部</li>
                                <li class="kids-age">3-6歲 樂高迷你俱樂部</li>
                                <li class="kids-age">7-11歲 魔力趣味園</li>
                                <li class="kids-age">12-17歲 青少年俱樂部</li>
                                <li class="kids-age">全齡段 哆來咪實驗室</li>
                            </ul>
                            <img class="kids-photo" src="images/msc/kids02.webp" loading="lazy" alt="" />
                            <p class="club-en">Juniors Club Lego</p>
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
