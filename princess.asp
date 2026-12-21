<!doctype html>
<!-- brand-html：讓整頁背景透明，看得到 iframe 後面的首頁（css/brand.css） -->
<html class="brand-html" lang="zh-Hant">
    <head>
        <meta charset="utf-8" />
        <!-- 品牌分頁：由首頁用 iframe 從右側滑入（js/brand-layer.js），不放 footer / 團號程式 -->
        <!-- ↓↓↓ 引用header(header_app為活動頁專用) ↓↓↓ -->
        <!--#include virtual="/action/public/header_sidebar.asp" -->
        <%=strlink%>
        <title>公主遊輪｜全球遊輪品牌專頁｜百威旅遊</title>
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
        <!-- 公主頁專屬樣式：規則都以 .brand--princess 開頭 -->
        <link rel="stylesheet" href="css/brand-princess.css" type="text/css" />
    </head>

    <!-- brand--princess：公主頁專屬樣式的開頭（css/brand-princess.css），其他品牌頁改成 brand--msc 等 -->
    <body class="<%=bodyclass%> brand-body brand--princess">
        <%=strbanner %>
        <!-- 電腦版左側透明區（看得到後面的首頁），點了關閉分頁 -->
        <div class="brand-backdrop js-brand-close"></div>

        <!-- 章節側欄 01–09：固定在畫面上，捲過主視覺後出現，目前章節加 is-active（js/brand.js） -->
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
                <li class="brand-sidebar-item">
                    <a class="brand-sidebar-link" href="#sec09">
                        <span class="brand-sidebar-num">09</span>
                        <span class="brand-sidebar-name">其他消費</span>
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
                            <li class="brand-tab-item"><a class="brand-tab" href="rci.asp">RCI 皇家加勒比</a></li>
                            <li class="brand-tab-item">
                                <a class="brand-tab is-active" href="princess.asp" aria-current="page">公主遊輪</a>
                                <a class="brand-subnav" href="#sec01"
                                    >產品推薦<svg class="brand-subnav-icon icon-anchor" viewBox="0 0 16 18" aria-hidden="true">
                                        <circle cx="8" cy="3" r="2" />
                                        <path d="M8 5v12M4.5 8h7M1.5 11.5c0 3 3 5.5 6.5 5.5s6.5-2.5 6.5-5.5" /></svg></a>
                            </li>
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
                        <source media="(max-width: 768px)" srcset="images/princess/kv-m.webp" />
                        <img class="brand-kv-photo-img" src="images/princess/kv.webp" alt="" />
                    </picture>
                    <picture class="brand-kv-logo">
                        <img class="brand-kv-logo-img" src="images/princess/logo.png" width="223" height="223" alt="PRINCESS 公主遊輪" />
                    </picture>
                    <p class="brand-kv-lead">以「優雅不拘束」和「高品質岸上觀光」著稱</p>
                    <h1 class="brand-kv-title">
                        <img class="brand-kv-title-img" src="images/princess/title-princess-cruises.svg" width="659" height="207" alt="Princess Cruises 公主遊輪" />
                    </h1>
                </section>

                <!-- ===== 01 產品推薦 ===== -->
                <section class="brand-section brand-products" id="sec01">
                    <h2 class="brand-heading">產品推薦</h2>
                    <ol class="product-list">
                        <li class="product-item">
                            <span class="product-num">01</span>
                            <div class="product-name-group">
                                <h3 class="product-name">阿拉斯加</h3>
                                <span class="product-en">Alaska</span>
                            </div>
                            <p class="product-desc">聽見．冰河崩落的天籟</p>
                            <a class="product-btn" href="https://www.bwt.com.tw/destination/5/SAREA00051?groupShowType=horizontal&featuretags=%E5%85%AC%E4%B8%BB%E9%81%8A%E8%BC%AA" target="_blank" rel="noopener">查看行程</a>
                        </li>
                        <li class="product-item">
                            <span class="product-num">02</span>
                            <div class="product-name-group">
                                <h3 class="product-name">日本</h3>
                                <span class="product-en">Japan</span>
                            </div>
                            <p class="product-desc">大城與離島秘境．一次揭曉</p>
                            <a class="product-btn" href="https://www.bwt.com.tw/destination/5/SAREA00737?groupShowType=horizontal&featuretags=%E5%85%AC%E4%B8%BB%E9%81%8A%E8%BC%AA" target="_blank" rel="noopener">查看行程</a>
                        </li>
                        <li class="product-item">
                            <span class="product-num">03</span>
                            <div class="product-name-group">
                                <h3 class="product-name">地中海‧愛琴海</h3>
                                <span class="product-en">Mediterranean</span>
                            </div>
                            <p class="product-desc">串聯星光熠熠的地中海明星大城</p>
                            <a class="product-btn" href="https://www.bwt.com.tw/destination/5/SAREA00623/OAREA00372?groupShowType=horizontal" target="_blank" rel="noopener">查看行程</a>
                        </li>
                        <li class="product-item">
                            <span class="product-num">04</span>
                            <div class="product-name-group">
                                <h3 class="product-name">北歐</h3>
                                <span class="product-en">Northern Europe</span>
                            </div>
                            <p class="product-desc">冰與火．地質奇觀日不落夢幻風情</p>
                            <a class="product-btn" href="https://www.bwt.com.tw/destination/5/SAREA00624?groupShowType=horizontal" target="_blank" rel="noopener">查看行程</a>
                        </li>
                        <li class="product-item">
                            <span class="product-num">05</span>
                            <div class="product-name-group">
                                <h3 class="product-name">紐澳</h3>
                                <span class="product-en">New Zealand and Australia</span>
                            </div>
                            <p class="product-desc">紐西蘭．澳洲．大洋洲</p>
                            <a class="product-btn" href="https://www.bwt.com.tw/destination/5/SAREA00625?groupShowType=horizontal&featuretags=%E5%85%AC%E4%B8%BB%E9%81%8A%E8%BC%AA" target="_blank" rel="noopener">查看行程</a>
                        </li>
                    </ol>
                </section>

                <!-- ===== 02 小檔案 ===== -->
                <div class="brand-section" id="sec02">
                    <div class="brand-vacation">
                        <p class="brand-vacation-sub">舒享優雅恣意　的</p>
                        <p class="brand-vacation-main">海上假期</p>
                        <img class="brand-vacation-title" src="images/princess/title-vacation-at-sea.svg" width="285" height="83" loading="lazy" alt="Vacation at Sea" />
                    </div>

                    <section class="features">
                        <div class="features-inner">
                            <h2 class="features-title">三大特色</h2>
                            <!-- 手機版是左右滑動的一排 -->
                            <ol class="feature-list">
                                <li class="feature-item">
                                    <span class="feature-num">1</span>
                                    <span class="feature-pre">細膩</span>
                                    <h3 class="feature-key">貼心</h3>
                                    <p class="feature-caption">
                                        <span class="feature-en">Thoughtful</span>
                                        <span class="feature-zh">的服務體驗</span>
                                    </p>
                                    <img class="feature-img" src="images/princess/feature01.webp" width="429" height="335" loading="lazy" alt="" />
                                </li>
                                <li class="feature-item">
                                    <span class="feature-num">2</span>
                                    <span class="feature-pre">浪漫</span>
                                    <h3 class="feature-key">優雅</h3>
                                    <p class="feature-caption">
                                        <span class="feature-en">Elegant</span>
                                        <span class="feature-zh">的度假氛圍</span>
                                    </p>
                                    <img class="feature-img" src="images/princess/feature02.webp" width="429" height="335" loading="lazy" alt="" />
                                </li>
                                <li class="feature-item">
                                    <span class="feature-num">3</span>
                                    <span class="feature-pre">多元</span>
                                    <h3 class="feature-key">精緻</h3>
                                    <p class="feature-caption">
                                        <span class="feature-en">Exquisite</span>
                                        <span class="feature-zh">的餐飲饗宴</span>
                                    </p>
                                    <img class="feature-img" src="images/princess/feature03.webp" width="429" height="335" loading="lazy" alt="" />
                                </li>
                            </ol>
                        </div>
                    </section>

                    <!-- 遊輪氛圍、適合旅客 -->
                    <div class="profile">
                        <h3 class="profile-tag profile-tag--mood">遊輪氛圍</h3>
                        <p class="profile-lead profile-lead--mood">介於奢華靜謐的高級遊輪與<br />熱鬧喧嘩的大型派對郵輪之間。</p>
                        <!-- 手機版是左右滑動的一排 -->
                        <div class="profile-photos">
                            <img class="profile-photo" src="images/princess/profile01.webp" loading="lazy" alt="" />
                            <img class="profile-photo profile-photo--2" src="images/princess/profile02.webp" loading="lazy" alt="" />
                        </div>
                        <p class="profile-en profile-en--mood">A Luxurious and Serene High-End Cruise Ship.<br />Large Party Cruise Ship.</p>

                        <h3 class="profile-tag profile-tag--guest">適合旅客</h3>
                        <p class="profile-lead profile-lead--guest">重視優雅。<br />旅遊舒適度。<br />行程規劃完整性。</p>
                        <picture class="profile-glacier">
                            <source media="(max-width: 768px)" srcset="images/princess/glacier-m.webp" width="900" height="746" />
                            <img class="profile-glacier-img" src="images/princess/glacier.webp" width="2298" height="1378" loading="lazy" alt="" />
                        </picture>
                        <p class="profile-en profile-en--guest">Elegant Travel Comfort.<br />Completeness of Itinerary Planning.</p>
                    </div>
                </div>

                <!-- ===== 03 明星設施 ===== -->
                <section class="brand-section facilities" id="sec03">
                    <h2 class="brand-heading brand-heading--center">明星設施</h2>
                    <!-- 電腦版：上排 2 張、下排 3 張（深藍底）；手機版：一排左右滑 -->
                    <ul class="facility-list">
                        <li class="facility-item">
                            <div class="facility-head">
                                <h3 class="facility-name">星空露天電影院</h3>
                                <span class="facility-badge"><span class="facility-badge-en">Free</span>免費</span>
                            </div>
                            <div class="facility-text">
                                <p class="facility-desc">公主經典設施，在星空下的巨型螢幕觀賞電影，配備頂級環繞音響與舒適躺椅。提供新鮮爆米花與保暖毛毯，盡情體驗海上極致觀影。</p>
                            </div>
                            <img class="facility-photo" src="images/princess/facility01.webp" loading="lazy" alt="" />
                            <p class="facility-en">Movies Under the Stars</p>
                        </li>
                        <li class="facility-item">
                            <div class="facility-head">
                                <h3 class="facility-name">公主劇院</h3>
                                <span class="facility-badge"><span class="facility-badge-en">Free</span>免費</span>
                            </div>
                            <div class="facility-text">
                                <p class="facility-desc">欣賞國際級精彩歌舞與舞台演出；環球級 Princess Arena 採可變換的舞台配置，呈現多元觀演體驗。</p>
                                <p class="facility-note">(環球等級與皇家等級設計各有差異)</p>
                            </div>
                            <img class="facility-photo" src="images/princess/facility02.webp" loading="lazy" alt="" />
                            <p class="facility-en">Princess Theater<br />Princess Arena（依船型）</p>
                        </li>
                        <li class="facility-item">
                            <div class="facility-head">
                                <h3 class="facility-name">中庭廣場</h3>
                                <span class="facility-badge"><span class="facility-badge-en">Free</span>免費</span>
                            </div>
                            <div class="facility-text">
                                <p class="facility-desc">船上的社交與娛樂核心，安排現場音樂及多元活動；環球級另以挑高玻璃球體設計，帶來開闊海景。</p>
                                <p class="facility-note">(環球等級與皇家等級設計各有差異)</p>
                            </div>
                            <img class="facility-photo" src="images/princess/facility03.webp" loading="lazy" alt="" />
                            <p class="facility-en">The Piazza</p>
                        </li>
                        <li class="facility-item">
                            <div class="facility-head">
                                <h3 class="facility-name">玻璃穹頂</h3>
                                <span class="facility-badge"><span class="facility-badge-en">Free</span>免費</span>
                            </div>
                            <div class="facility-text">
                                <p class="facility-desc">首創全玻璃多層室內甲板。白天能在室內／外泳池享獨特水景；夜晚化為如邁阿密海灘絢爛氛圍的迷人舞台。</p>
                            </div>
                            <img class="facility-photo" src="images/princess/facility04.webp" loading="lazy" alt="" />
                            <p class="facility-en">The Dome（環球等級專屬）</p>
                        </li>
                        <li class="facility-item">
                            <div class="facility-head">
                                <h3 class="facility-name">蓮花水療</h3>
                                <span class="facility-badge facility-badge--paid">自費</span>
                            </div>
                            <div class="facility-text">
                                <p class="facility-desc">提供按摩、臉部及身體護理等付費療程；部分船隻另設 The Enclave 熱療休憩空間，設施依船隻配置。</p>
                                <p class="facility-note">(環球等級與皇家等級設計各有差異)</p>
                            </div>
                            <img class="facility-photo" src="images/princess/facility05.webp" loading="lazy" alt="" />
                            <p class="facility-en">Lotus Spa</p>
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
                                <img class="dining-photo" src="images/princess/dining01.webp" loading="lazy" alt="" />
                                <h3 class="dining-name">主餐廳</h3>
                                <p class="dining-desc">挑高壯闊海景餐廳，採點餐式服務，品嘗由行政主廚設計的多樣化料理。</p>
                                <p class="dining-price">免費</p>
                            </li>
                            <li class="dining-item">
                                <p class="dining-en">The Eatery／World Fresh Marketplace／Horizon Court</p>
                                <img class="dining-photo" src="images/princess/dining02.webp" loading="lazy" alt="" />
                                <h3 class="dining-name">自助餐廳</h3>
                                <p class="dining-desc">開闊的自助餐空間，提供多樣化國際料理，依船上公告時段供應早、午、晚餐及點心。</p>
                                <p class="dining-note">(名稱依船隻配置而不同)</p>
                                <p class="dining-price">免費</p>
                            </li>
                            <li class="dining-item">
                                <p class="dining-en">International Café</p>
                                <img class="dining-photo" src="images/princess/dining03.webp" loading="lazy" alt="" />
                                <h3 class="dining-name">國際點心吧</h3>
                                <p class="dining-desc">位於中庭廣場旁，24 小時營業，是享受早點或午夜點心的首選。</p>
                                <p class="dining-note">(部分飲品另計)</p>
                                <p class="dining-price">免費</p>
                            </li>
                            <li class="dining-item">
                                <p class="dining-en">Crown Grill</p>
                                <img class="dining-photo" src="images/princess/dining04.webp" loading="lazy" alt="" />
                                <h3 class="dining-name">皇冠海鮮牛排餐廳</h3>
                                <p class="dining-desc">公主遊輪最經典的招牌餐廳。提供頂級熟成牛肉與龍蝦，擁有開放式劇場風格廚房。</p>
                                <p class="dining-price dining-price--paid">自費</p>
                            </li>
                            <li class="dining-item">
                                <p class="dining-en">Sabatini's Italian Trattoria</p>
                                <img class="dining-photo" src="images/princess/dining05.webp" loading="lazy" alt="" />
                                <h3 class="dining-name">莎芭堤妮義麵餐廳</h3>
                                <p class="dining-desc">強調每日現做的手工義大利麵、傳統醬汁與傳承百年的家族食譜，以及各式義大利酒。</p>
                                <p class="dining-price dining-price--paid">自費</p>
                            </li>
                            <li class="dining-item">
                                <p class="dining-en">Alfredo's / Gigi’s Pizzeria</p>
                                <img class="dining-photo" src="images/princess/dining06.webp" loading="lazy" alt="" />
                                <h3 class="dining-name">阿非列德披薩餐廳</h3>
                                <p class="dining-desc">提供全手工現做的窯烤披薩，曾被評為海上最棒的披薩。</p>
                                <p class="dining-price dining-price--paid">自費</p>
                            </li>
                            <li class="dining-item">
                                <p class="dining-en">The Catch by Rudi</p>
                                <img class="dining-photo" src="images/princess/dining07.webp" loading="lazy" alt="" />
                                <h3 class="dining-name">魯迪的漁獲</h3>
                                <p class="dining-desc">由名廚 Rudi Sodamin 合作的海鮮主題餐廳。主打當地採購的新鮮漁獲、龍蝦與生蠔吧。</p>
                                <p class="dining-note">(太陽、星辰、尋夢、奇緣、盛世、星空公主號限定)</p>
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
                                <h3 class="shop-name">公主商店</h3>
                                <p class="shop-desc">海上免稅購物天堂，彙集眾多精品品牌，部分折扣高達7折。<span class="shop-note">(品牌依船上供應為主)</span></p>
                            </div>
                            <img class="shop-photo" src="images/princess/shop01.webp" loading="lazy" alt="" />
                            <p class="shop-en">The Shops of Princess</p>
                        </li>
                        <li class="shop-item">
                            <div class="shop-text">
                                <h3 class="shop-name">賭場</h3>
                                <p class="shop-desc">博弈遊戲場</p>
                            </div>
                            <img class="shop-photo" src="images/princess/shop02.webp" loading="lazy" alt="" />
                            <p class="shop-en">Casino</p>
                        </li>
                    </ul>
                </section>

                <!-- ===== 06 艙房和亮點 ===== -->
                <section class="brand-section cabins" id="sec06">
                    <h2 class="brand-heading brand-heading--center">艙房和亮點</h2>
                    <!-- 電腦版：3 欄（同餐廳介紹）；手機版：一次一張的輪播（js/brand.js） -->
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
                                    <img class="cabin-photo" src="images/princess/cabin01.webp" loading="lazy" alt="" />
                                    <img class="cabin-script cabin-script--sea" src="images/princess/title-sea-breeze.svg" width="237" height="87" loading="lazy" alt="Sea Breeze" />
                                </div>
                                <h3 class="cabin-name">高比例的陽台艙</h3>
                                <p class="cabin-desc">船隊擁有業界極高比例的陽台艙設計（甚至推出「豪華陽台艙 Deluxe Balcony」，比標準陽台艙稍大並附設雙人沙發）。</p>
                            </li>
                            <li class="cabin-item">
                                <div class="cabin-photo-box">
                                    <img class="cabin-photo" src="images/princess/cabin02.webp" loading="lazy" alt="" />
                                    <img class="cabin-script cabin-script--dreams" src="images/princess/title-sweet-dreams.svg" width="270" height="82" loading="lazy" alt="Sweet Dreams" />
                                </div>
                                <h3 class="cabin-name">公主奢享床墊<span class="cabin-size">(Princess Luxury Bed)</span></h3>
                                <p class="cabin-desc">與睡眠科學家 Dr. Michael Breus 合作設計，採用中等硬度、獨立筒彈簧與2英吋高支撐枕頭套，是業界少數標榜「科學化睡眠」的專屬床組。</p>
                            </li>
                            <li class="cabin-item">
                                <div class="cabin-photo-box">
                                    <img class="cabin-photo" src="images/princess/cabin03.webp" loading="lazy" alt="" />
                                    <img class="cabin-script cabin-script--luxury" src="images/princess/title-quiet-luxury.svg" width="239" height="96" loading="lazy" alt="Quiet Luxury" />
                                </div>
                                <h3 class="cabin-name">高品質沐浴備品</h3>
                                <p class="cabin-desc">客艙提供知名品牌或特製植物香氛沐浴用品（如近年全面導入 Beekman 1802 等草本系列），在備品與棉麻織物上更具精緻感。</p>
                            </li>
                            <li class="cabin-item">
                                <div class="cabin-photo-box">
                                    <img class="cabin-photo" src="images/princess/cabin04.webp" loading="lazy" alt="" />
                                    <img class="cabin-script cabin-script--treats" src="images/princess/title-anytime-treats.svg" width="291" height="104" loading="lazy" alt="Anytime Treats" />
                                </div>
                                <h3 class="cabin-name">24小時免費與特色餐飲</h3>
                                <p class="cabin-desc">提供24小時客房服務，且中庭設有24小時全天候開放的「國際咖啡廳（International Café）」，方便夜貓子隨時取用輕食與點心。</p>
                            </li>
                            <li class="cabin-item">
                                <div class="cabin-photo-box">
                                    <img class="cabin-photo" src="images/princess/cabin05.webp" loading="lazy" alt="" />
                                    <p class="cabin-label">Interior</p>
                                </div>
                                <h3 class="cabin-name">內艙<span class="cabin-size">(約4坪)</span></h3>
                                <ul class="cabin-points">
                                    <li class="cabin-point">客艙內設有兩張單人床或一張大床</li>
                                    <li class="cabin-point">冰箱、吹風機、電視、衣櫃和淋浴室</li>
                                </ul>
                                <p class="cabin-note">（實際依房型與船隊略有不同）</p>
                            </li>
                            <li class="cabin-item">
                                <div class="cabin-photo-box">
                                    <img class="cabin-photo" src="images/princess/cabin06.webp" loading="lazy" alt="" />
                                    <p class="cabin-label">Premium Oceanview</p>
                                </div>
                                <h3 class="cabin-name">優質海景艙<span class="cabin-size">(約6坪)</span></h3>
                                <!-- 紅點（cabin-point--key）是該艙房的特色，灰點是基本配備 -->
                                <ul class="cabin-points">
                                    <li class="cabin-point cabin-point--key">可觀海景窗(窗戶不可開)</li>
                                    <li class="cabin-point">客艙內設有兩張單人床或一張大床</li>
                                    <li class="cabin-point">冰箱、吹風機、電視、衣櫃和淋浴室</li>
                                </ul>
                                <p class="cabin-note">（實際依房型與船隊略有不同）</p>
                            </li>
                            <li class="cabin-item">
                                <div class="cabin-photo-box">
                                    <img class="cabin-photo" src="images/princess/cabin07.webp" loading="lazy" alt="" />
                                    <p class="cabin-label">Deluxe Balcony</p>
                                </div>
                                <h3 class="cabin-name">豪華陽台艙<span class="cabin-size">(約7坪含陽台)</span></h3>
                                <ul class="cabin-points">
                                    <li class="cabin-point cabin-point--key">落地玻璃門、私人陽台及戶外桌椅</li>
                                    <li class="cabin-point">客艙內設有兩張單人床或一張大床</li>
                                    <li class="cabin-point">冰箱、吹風機、電視、衣櫃和淋浴室</li>
                                </ul>
                                <p class="cabin-note">（實際依房型與船隊略有不同）</p>
                            </li>
                            <li class="cabin-item">
                                <div class="cabin-photo-box">
                                    <img class="cabin-photo" src="images/princess/cabin08.webp" loading="lazy" alt="" />
                                    <p class="cabin-label">Mini-Suite</p>
                                </div>
                                <h3 class="cabin-name">迷你套房艙<span class="cabin-size">(約9坪含陽台)</span></h3>
                                <ul class="cabin-points">
                                    <li class="cabin-point cabin-point--key">私人陽台及戶外桌椅</li>
                                    <li class="cabin-point cabin-point--key">設有沙發床的獨立起居空間</li>
                                    <li class="cabin-point cabin-point--key">比陽台艙更大的室內空間與陽台</li>
                                    <li class="cabin-point">客艙內設有兩張單人床或一張大床</li>
                                    <li class="cabin-point">冰箱、吹風機、電視、衣櫃和淋浴室</li>
                                </ul>
                                <p class="cabin-note">（實際依房型與船隊略有不同）</p>
                            </li>
                            <li class="cabin-item">
                                <div class="cabin-photo-box">
                                    <img class="cabin-photo" src="images/princess/cabin09.webp" loading="lazy" alt="" />
                                    <p class="cabin-label">Cabana Mini-Suite</p>
                                </div>
                                <h3 class="cabin-name">小屋迷你套房艙<span class="cabin-size">(約10坪含小屋空間)</span></h3>
                                <ul class="cabin-points">
                                    <li class="cabin-point cabin-point--key">環球等級獨有房型</li>
                                    <li class="cabin-point cabin-point--key">臥室和私人陽台外之間多了一個私人露天小屋 (Cabana) 休憩室</li>
                                    <li class="cabin-point">客艙內設有兩張單人床或一張大床</li>
                                    <li class="cabin-point">冰箱、吹風機、電視、衣櫃和淋浴室</li>
                                </ul>
                                <p class="cabin-note">（實際依房型與船隊略有不同）</p>
                            </li>
                            <li class="cabin-item">
                                <div class="cabin-photo-box">
                                    <img class="cabin-photo" src="images/princess/cabin10.webp" loading="lazy" alt="" />
                                    <p class="cabin-label">Sanctuary Balcony</p>
                                </div>
                                <h3 class="cabin-name">聖殿陽台艙<span class="cabin-size">(約7坪含陽台)</span></h3>
                                <ul class="cabin-points">
                                    <li class="cabin-point cabin-point--key">私人陽台及戶外桌椅</li>
                                    <li class="cabin-point cabin-point--key">享聖殿系列的所有服務</li>
                                    <li class="cabin-point">客艙內設有兩張單人床或一張大床</li>
                                    <li class="cabin-point">沙發床、冰箱、吹風機、電視、衣櫃和淋浴室</li>
                                </ul>
                                <p class="cabin-note">（實際依房型與船隊略有不同）</p>
                            </li>
                            <li class="cabin-item">
                                <div class="cabin-photo-box">
                                    <img class="cabin-photo" src="images/princess/cabin11.webp" loading="lazy" alt="" />
                                    <p class="cabin-label">Sanctuary Mini-Suite</p>
                                </div>
                                <h3 class="cabin-name">聖殿迷你套房艙<span class="cabin-size">(約9坪含陽台)</span></h3>
                                <ul class="cabin-points">
                                    <li class="cabin-point cabin-point--key">私人陽台及戶外桌椅</li>
                                    <li class="cabin-point cabin-point--key">設有沙發床的獨立起居空間</li>
                                    <li class="cabin-point cabin-point--key">享聖殿系列的所有服務</li>
                                    <li class="cabin-point">客艙內設有兩張單人床或一張大床</li>
                                    <li class="cabin-point">沙發床、冰箱、吹風機、電視、衣櫃和淋浴室</li>
                                </ul>
                                <p class="cabin-note">（實際依房型與船隊略有不同）</p>
                            </li>
                            <li class="cabin-item">
                                <div class="cabin-photo-box">
                                    <img class="cabin-photo" src="images/princess/cabin12.webp" loading="lazy" alt="" />
                                    <p class="cabin-label">Sanctuary Suite</p>
                                </div>
                                <h3 class="cabin-name">聖殿標準套房艙<span class="cabin-size">(約13坪含陽台)</span></h3>
                                <ul class="cabin-points">
                                    <li class="cabin-point cabin-point--key">私人陽台及戶外桌椅</li>
                                    <li class="cabin-point cabin-point--key">享聖殿系列的所有服務</li>
                                    <li class="cabin-point">寬敞豪華的室內空間與陽台</li>
                                    <li class="cabin-point">客艙內設有特大床、沙發床、冰箱、吹風機、電視、衣櫃和配有浴缸及淋浴設備</li>
                                </ul>
                                <p class="cabin-note">（實際依房型與船隊略有不同）</p>
                            </li>
                            <li class="cabin-item">
                                <div class="cabin-photo-box">
                                    <img class="cabin-photo" src="images/princess/cabin13.webp" loading="lazy" alt="" />
                                    <p class="cabin-label">Sanctuary Sky Suite</p>
                                </div>
                                <h3 class="cabin-name">聖殿星空套房艙<span class="cabin-size">(約35坪含巨型景觀陽台)</span></h3>
                                <ul class="cabin-points">
                                    <li class="cabin-point cabin-point--key">船上最頂級艙型</li>
                                    <li class="cabin-point cabin-point--key">擁有 270 度景觀陽台</li>
                                    <li class="cabin-point cabin-point--key">提供套房體驗經理，協助安排船上活動與服務</li>
                                    <li class="cabin-point cabin-point--key">私人陽台及戶外桌椅</li>
                                    <li class="cabin-point cabin-point--key">享聖殿系列的所有服務</li>
                                    <li class="cabin-point">寬敞豪華的室內空間與陽台</li>
                                    <li class="cabin-point">設有兩間臥室、兩間浴室，其一配有附浴缸和獨立淋浴的完整沐浴設備</li>
                                    <li class="cabin-point">客艙內設有特大床、沙發床、冰箱、吹風機、電視、衣櫃</li>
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
                    <p class="kids-lead">(環球等級與皇家等級設施名稱各有差異)</p>

                    <!-- 電腦版：幼兒、兒童並排，青少年在下面；手機版：三個一排左右滑 -->
                    <ul class="kids-list">
                        <li class="kids-item kids-item--kids">
                            <h3 class="club-name">螢火蟲樂園幼兒俱樂部<span class="club-size">(環球等級)</span></h3>
                            <p class="club-desc">專為公主遊輪小小賓客設計,富有想像的親子空間。</p>
                            <p class="club-note">(適合3～7歲兒童；6個月～2歲須於指定親子時段由家長陪同)</p>
                            <img class="kids-photo" src="images/princess/kids01.webp" loading="lazy" alt="" />
                            <p class="club-en">Firefly Park Kids Club</p>
                        </li>
                        <li class="kids-item kids-item--tweens">
                            <h3 class="club-name">霓虹果園兒童俱樂部<span class="club-size">(環球等級)</span></h3>
                            <p class="club-desc">獨立區域為青少年兒童提供適合學習、社交和玩樂的誘人空間。俱樂部均設有色彩繽紛、舒適的沙發和休閒座椅、遊戯機以及空氣曲棍球、桌上足球和滾球。</p>
                            <p class="club-note">(適合8- 12歲的兒童)</p>
                            <img class="kids-photo" src="images/princess/kids02.webp" loading="lazy" alt="" />
                            <p class="club-en">Neon Grove Tweens Club</p>
                        </li>
                        <li class="kids-item kids-item--teen">
                            <h3 class="club-name">地下青少年俱樂部<span class="club-size">(環球等級)</span></h3>
                            <p class="club-desc">尋寶遊戲、電影欣賞之夜、友誼賽和舞會。</p>
                            <p class="club-note">(適合13-17 歲的青少年)</p>
                            <div class="teen-photos">
                                <img class="teen-photo" src="images/princess/kids03.webp" loading="lazy" alt="" />
                                <img class="teen-photo" src="images/princess/kids04.webp" loading="lazy" alt="" />
                                <img class="teen-photo" src="images/princess/kids05.webp" loading="lazy" alt="" />
                                <p class="club-en teen-en">The Underground Teen Lounge</p>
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
                            <h3 class="club-name">聖殿俱樂部<span class="club-size">(指定 Sanctuary Collection 艙房旅客專享)</span></h3>
                            <p class="club-desc">專為「聖殿系列」艙房賓客設計的限16歲以上成人專屬休閒區。位於船頂高處，設有私人泳池、SPA 水療池、特製飲品與輕食，並提供奢華私人包廂 (Cabana) 服務。</p>
                        </div>
                    </div>

                    <!-- 電腦版：第 1 張滿版，後 3 張高低錯開；手機版：4 張一排左右滑 -->
                    <ul class="adults-photos">
                        <li class="adults-item adults-item--wide">
                            <img class="adults-photo" src="images/princess/adults01.webp" loading="lazy" alt="" />
                            <p class="club-en">The Sanctuary Club</p>
                        </li>
                        <li class="adults-item adults-item--left">
                            <img class="adults-photo" src="images/princess/adults02.webp" loading="lazy" alt="" />
                        </li>
                        <li class="adults-item adults-item--middle">
                            <img class="adults-photo" src="images/princess/adults03.webp" loading="lazy" alt="" />
                            <p class="club-en">The Sanctuary Club</p>
                        </li>
                        <li class="adults-item adults-item--small">
                            <img class="adults-photo" src="images/princess/adults04.webp" loading="lazy" alt="" />
                        </li>
                    </ul>
                </section>

                <!-- ===== 09 其他消費 ===== -->
                <section class="brand-section others" id="sec09">
                    <h2 class="brand-heading">其他消費</h2>
                    <p class="others-text">酒精飲料、特調咖啡、罐裝汽水、網路（Wi&#8209;Fi）、岸上觀光行程、船上免稅精品購物、付費送餐服務（若未購買特定升級套餐如公主Plus或Premier方案）。</p>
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
