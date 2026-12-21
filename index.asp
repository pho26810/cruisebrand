<!doctype html>
<html lang="zh-Hant">
    <head>
        <meta charset="utf-8" />
        <!-- ↓↓↓ 引用header(header_app為活動頁專用) ↓↓↓ -->
        <!--#include virtual="/action/public/header_sidebar.asp" -->
        <%=strlink%>
        <title>全球遊輪品牌專頁｜百威旅遊</title>
        <meta http-equiv="X-UA-Compatible" content="IE=edge" />
        <meta name="viewport" content="width=device-width, initial-scale=1.0" />
        <meta name="keywords" runat="server" content="這裡設定關鍵字1,關鍵字2,可多組" />
        <meta name="description" content="百威旅遊，遊輪，日不落航線。專業團隊 操盤遊輪大小事！" />
        <meta property="og:url" content="https://<%=p_server_name %>/action/設定您的專頁網址" />
        <meta property="og:type" content="website" />
        <meta property="og:title" content="全球遊輪品牌專頁｜百威旅遊" />
        <meta property="og:description" content="百威旅遊，遊輪，日不落航線。專業團隊 操盤遊輪大小事！" />
        <meta property="og:image" content="https://<%=p_server_name %>/action/設定FB縮圖片網址" />
        <!-- ↓↓↓ 其他需要引用的CSS和JS可以放這裡或是最後面，記得注意先後順序 ↓↓↓ -->
        <link rel="stylesheet" href="css/base.css" type="text/css" />
        <link rel="stylesheet" href="css/default.css" type="text/css" />
        <link rel="stylesheet" href="css/style.css" type="text/css" />
        <!-- 網站右側側邊欄的外觀、滑入效果 -->
        <link rel="stylesheet" href="css/sidebar.css" type="text/css" />

        <!-- /public裡有共用CSS和JS可以使用，如果需要其他版本可以放在自己資料夾內或使用cdn -->
        <!-- jquery的JS請勿再重複引用，引免造成版本錯誤!! -->
    </head>

    <body class="<%=bodyclass%>">
        <%=strbanner %>

        <div class="wrapper">
            <!-- ========== Banner ========== -->
            <section class="hero" aria-labelledby="hero-title">
                <div class="hero-kv">
                    <picture>
                        <source media="(max-width: 768px)" srcset="images/kv-m.webp" />
                        <img
                            class="hero-img hero-kv-img"
                            src="images/kv.webp"
                            fetchpriority="high"
                            alt="公主遊輪、意鉑遊輪、MSC 地中海郵輪、皇家加勒比遊輪及維京遊輪航行於海上"
                        />
                    </picture>
                    <picture>
                        <source media="(max-width: 768px)" srcset="images/light-m_2x.webp" />
                        <img class="hero-light" src="images/light_2x.webp" alt="" />
                    </picture>
                </div>

                <!-- 手機版才有的圖層（.tablet = 768 以下顯示，含手機；見 default.css） -->
                <img class="hero-logos tablet" src="images/logos-m.png" alt="" />

                <!-- 波浪：圖片在 CSS 設定（images/wave-*.svg） -->
                <div class="hero-wave hero-wave--dark" aria-hidden="true"></div>
                <div class="hero-wave hero-wave--teal" aria-hidden="true"></div>

                <h1 class="hero-title" id="hero-title">
                    <picture>
                        <source media="(max-width: 768px)" srcset="images/h1-m.png" />
                        <img class="hero-img" src="images/h1.webp" alt="百威旅遊｜遊輪，日不落航線" />
                    </picture>
                </h1>

                <p class="hero-subtitle">
                    <picture>
                        <source media="(max-width: 768px)" srcset="images/h2-m_2x.png" />
                        <img class="hero-img" src="images/h2_2x.png" alt="專業團隊 操盤遊輪大小事！" />
                    </picture>
                </p>

                <!-- 桂冠：文字直接改這裡 -->
                <ul class="hero-laurels">
                    <li class="hero-laurel">網羅<br />全球名輪</li>
                    <li class="hero-laurel">集結<br />人氣品牌</li>
                    <li class="hero-laurel">匯聚<br />頂級名輪</li>
                    <li class="hero-laurel">涵蓋<br />探險度假</li>
                    <li class="hero-laurel">囊括<br />全球航線</li>
                    <li class="hero-laurel">配備<br />專業領隊</li>
                    <li class="hero-laurel">深耕<br />郵輪操作</li>
                </ul>

                <!-- 稜鏡光（center 有兩層，第二層較淡） -->
                <div class="hero-prisms" aria-hidden="true">
                    <picture class="hero-prism hero-prism--center">
                        <source media="(max-width: 768px)" srcset="images/prism-center-m.png" />
                        <img class="hero-img" src="images/prism-center.webp" alt="" />
                    </picture>
                    <picture class="hero-prism hero-prism--center hero-prism--faint">
                        <source media="(max-width: 768px)" srcset="images/prism-center-m.png" />
                        <img class="hero-img" src="images/prism-center.webp" alt="" />
                    </picture>
                    <picture class="hero-prism hero-prism--top">
                        <source media="(max-width: 768px)" srcset="images/prism-top-m.png" />
                        <img class="hero-img" src="images/prism-top.webp" alt="" />
                    </picture>
                    <picture class="hero-prism hero-prism--right">
                        <source media="(max-width: 768px)" srcset="images/prism-right-m.png" />
                        <img class="hero-img" src="images/prism-right.png" alt="" />
                    </picture>
                    <picture class="hero-prism hero-prism--lower">
                        <source media="(max-width: 768px)" srcset="images/prism-lower-m.png" />
                        <img class="hero-img" src="images/prism-lower.webp" alt="" />
                    </picture>
                    <picture class="hero-prism hero-prism--left">
                        <source media="(max-width: 768px)" srcset="images/prism-left-m.png" />
                        <img class="hero-img" src="images/prism-left.webp" alt="" />
                    </picture>
                </div>

                <a class="hero-scroll" href="#hero-end" aria-label="scroll 向下捲動">scroll</a>
            </section>
            <div id="hero-end"></div>
            <!-- ========== /Banner ========== -->

            <!-- ========== 航線地圖 ========== -->
            <!-- 電腦版：6 個區域的名稱與品牌清單直接排在地圖上
                 手機版：地圖上只有小標，按下方區域按鈕切換顯示哪一區的品牌清單（JS 在頁面最下面） -->
            <section class="map" aria-label="遊輪航線地圖">
                <!-- 背景（地圖、光柱、光點都已畫在圖裡） -->
                <picture class="map-bg">
                    <source media="(max-width: 768px)" srcset="images/section01-m_bg_2x.webp" />
                    <img class="map-bg-img" src="images/section01_bg.webp" alt="" loading="lazy" />
                </picture>

                <a class="map-seminar" href="https://www.bwt.com.tw/action/theme/cruiseslecture/index.asp" target="_blank" rel="noopener">
                    <span class="map-seminar-line">報名</span>
                    <span class="map-seminar-line">遊輪講座</span>
                </a>

                <!-- 手機版：地圖上的小標 -->
                <div class="tablet" aria-hidden="true">
                    <p class="map-label map-label--med">地中海、北歐</p>
                    <p class="map-label map-label--polar">極地</p>
                    <p class="map-label map-label--alaska">阿拉斯加</p>
                    <p class="map-label map-label--river">萊茵河、多瑙河</p>
                    <p class="map-label map-label--japan">日本</p>
                    <p class="map-label map-label--keelung">基隆港</p>
                </div>

                <!-- 手機版：區域按鈕（aria-controls 寫要切換的清單 id） -->
                <div class="tablet">
                    <div class="map-tabs">
                        <button
                            class="map-tab map-tab--med is-active"
                            type="button"
                            aria-controls="map-region-med"
                            aria-pressed="true"
                        >
                            地中海、北歐
                        </button>
                        <button
                            class="map-tab map-tab--polar"
                            type="button"
                            aria-controls="map-region-polar"
                            aria-pressed="false"
                        >
                            極地
                        </button>
                        <button
                            class="map-tab map-tab--alaska"
                            type="button"
                            aria-controls="map-region-alaska"
                            aria-pressed="false"
                        >
                            阿拉斯加
                        </button>
                        <button
                            class="map-tab map-tab--river"
                            type="button"
                            aria-controls="map-region-river"
                            aria-pressed="false"
                        >
                            萊茵河、多瑙河
                        </button>
                        <button
                            class="map-tab map-tab--japan"
                            type="button"
                            aria-controls="map-region-japan"
                            aria-pressed="false"
                        >
                            日本
                        </button>
                        <button
                            class="map-tab map-tab--keelung"
                            type="button"
                            aria-controls="map-region-keelung"
                            aria-pressed="false"
                        >
                            基隆港
                        </button>
                    </div>
                </div>

                <!-- 區域：電腦版全部顯示；手機版只顯示有 is-active 的那一個 -->
                <div class="map-region map-region--med is-active" id="map-region-med">
                    <div class="pc">
                        <div class="map-region-head">
                            <h2 class="map-region-name">地中海、北歐</h2>
                            <p class="map-region-en">Mediterranean<br />Northern Europe</p>
                        </div>
                    </div>
                    <ul class="map-brands map-brands--med">
                        <li class="map-brand-item">
                            <a class="map-brand" href="msc.asp" data-brand-page="msc.asp">
                                <span class="map-brand-logo"
                                    ><img class="map-logo map-logo--msc" src="images/logo01.png" alt=""
                                /></span>
                                <span class="map-brand-text">
                                    <span class="map-brand-name">MSC 地中海遊輪</span>
                                    <span class="map-brand-slogan">歐式時尚度假</span>
                                </span>
                            </a>
                        </li>
                        <li class="map-brand-item">
                            <a class="map-brand" href="rci.asp" data-brand-page="rci.asp">
                                <span class="map-brand-logo"
                                    ><img class="map-logo map-logo--rci" src="images/logo02.png" alt=""
                                /></span>
                                <span class="map-brand-text">
                                    <span class="map-brand-name">RCI 皇家加勒比</span>
                                    <span class="map-brand-slogan">海上娛樂旗艦</span>
                                </span>
                            </a>
                        </li>
                        <li class="map-brand-item">
                            <a class="map-brand" href="princess.asp" data-brand-page="princess.asp">
                                <span class="map-brand-logo"
                                    ><img class="map-logo map-logo--princess" src="images/logo03.png" alt=""
                                /></span>
                                <span class="map-brand-text">
                                    <span class="map-brand-name">公主遊輪</span>
                                    <span class="map-brand-slogan">海上優雅假期</span>
                                </span>
                            </a>
                        </li>
                        <li class="map-brand-item">
                            <a class="map-brand" href="#">
                                <span class="map-brand-logo"
                                    ><img class="map-logo map-logo--viking" src="images/logo04.png" alt=""
                                /></span>
                                <span class="map-brand-text">
                                    <span class="map-brand-name">維京遊輪</span>
                                    <span class="map-brand-slogan">成人寧靜海上之家</span>
                                </span>
                            </a>
                        </li>
                    </ul>
                </div>

                <div class="map-region map-region--polar" id="map-region-polar">
                    <div class="pc">
                        <div class="map-region-head">
                            <h2 class="map-region-name">極地</h2>
                            <p class="map-region-en">Polar Region</p>
                        </div>
                    </div>
                    <ul class="map-brands map-brands--polar">
                        <li class="map-brand-item">
                            <a class="map-brand" href="#">
                                <span class="map-brand-logo"
                                    ><img class="map-logo map-logo--hx" src="images/logo05.png" alt=""
                                /></span>
                                <span class="map-brand-text">
                                    <span class="map-brand-name">HX遊輪</span>
                                    <span class="map-brand-slogan">專家領航探索秘境</span>
                                </span>
                            </a>
                        </li>
                    </ul>
                </div>

                <div class="map-region map-region--alaska" id="map-region-alaska">
                    <div class="pc">
                        <div class="map-region-head">
                            <h2 class="map-region-name">阿拉斯加</h2>
                            <p class="map-region-en">Alaska</p>
                        </div>
                    </div>
                    <ul class="map-brands map-brands--alaska">
                        <li class="map-brand-item">
                            <a class="map-brand" href="princess.asp" data-brand-page="princess.asp">
                                <span class="map-brand-logo"
                                    ><img class="map-logo map-logo--princess" src="images/logo03.png" alt=""
                                /></span>
                                <span class="map-brand-text">
                                    <span class="map-brand-name">公主遊輪</span>
                                    <span class="map-brand-slogan">海上優雅假期</span>
                                </span>
                            </a>
                        </li>
                    </ul>
                </div>

                <div class="map-region map-region--river" id="map-region-river">
                    <div class="pc">
                        <div class="map-region-head">
                            <h2 class="map-region-name">萊茵河、多瑙河</h2>
                            <p class="map-region-en">River</p>
                        </div>
                    </div>
                    <ul class="map-brands map-brands--river">
                        <li class="map-brand-item">
                            <a class="map-brand" href="#">
                                <span class="map-brand-logo"
                                    ><img class="map-logo map-logo--viking" src="images/logo04.png" alt=""
                                /></span>
                                <span class="map-brand-text">
                                    <span class="map-brand-name">維京河輪</span>
                                    <span class="map-brand-slogan">萊茵河．多瑙河之旅</span>
                                </span>
                            </a>
                        </li>
                    </ul>
                </div>

                <div class="map-region map-region--japan" id="map-region-japan">
                    <div class="pc">
                        <div class="map-region-head">
                            <h2 class="map-region-name">日本</h2>
                            <p class="map-region-en">Japan</p>
                        </div>
                    </div>
                    <ul class="map-brands map-brands--japan">
                        <li class="map-brand-item">
                            <a class="map-brand" href="#">
                                <span class="map-brand-logo"
                                    ><img class="map-logo map-logo--viking" src="images/logo04.png" alt=""
                                /></span>
                                <span class="map-brand-text">
                                    <span class="map-brand-name">維京遊輪</span>
                                    <span class="map-brand-slogan">成人寧靜海上之家</span>
                                </span>
                            </a>
                        </li>
                        <li class="map-brand-item">
                            <a class="map-brand" href="#">
                                <span class="map-brand-logo"
                                    ><img class="map-logo map-logo--ej" src="images/logo06.png" alt=""
                                /></span>
                                <span class="map-brand-text">
                                    <span class="map-brand-name">EJ 意鉑遊輪</span>
                                    <span class="map-brand-slogan">海上陶朱隱園</span>
                                </span>
                            </a>
                        </li>
                    </ul>
                </div>

                <div class="map-region map-region--keelung" id="map-region-keelung">
                    <div class="pc">
                        <div class="map-region-head">
                            <h2 class="map-region-name">基隆港</h2>
                            <p class="map-region-en">Keelung</p>
                        </div>
                    </div>
                    <ul class="map-brands map-brands--keelung">
                        <li class="map-brand-item">
                            <a class="map-brand" href="msc.asp" data-brand-page="msc.asp">
                                <span class="map-brand-logo"
                                    ><img class="map-logo map-logo--msc" src="images/logo01.png" alt=""
                                /></span>
                                <span class="map-brand-text">
                                    <span class="map-brand-name">MSC 地中海遊輪</span>
                                    <span class="map-brand-slogan">歐式時尚度假</span>
                                </span>
                            </a>
                        </li>
                    </ul>
                </div>
            </section>
            <!-- ========== /航線地圖 ========== -->

            <!--以下開始放置網頁內容，如有BBC不要露出的項目，請於該項目添加上class值「.no_bbc」，BBC就會隱藏-->
        </div>
        <!-- /wrapper -->

        <!--在頁面最後</body>前 需要引用以下這隻JS就才可以生效-->
        <script src="https://cdn.jsdelivr.net/npm/vue/dist/vue.js"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/axios/0.21.0/axios.min.js"></script>
        <script src="/action/public/js/act_grup_multi_new.js"></script>

        <!-- 航線地圖：手機版區域切換、標題模糊到清楚 -->
        <script src="js/map.js"></script>

        <!-- 品牌分頁：點地圖上的品牌，從右側滑入（iframe 載入 princess.asp 等品牌頁） -->
        <div class="brand-layer" hidden>
            <iframe class="brand-layer-frame" title="品牌介紹"></iframe>
        </div>
        <script src="js/brand-layer.js"></script>

        <!-- 回到頂端按鈕、網站右側側邊欄：捲過主視覺後出現 -->
        <button class="gotop" type="button" aria-label="回到頂端"></button>
        <script src="js/sidebar.js"></script>

        <!-- ↓↓↓ 引用footer ↓↓↓ -->
        <footer class="footer">
            <!--#include virtual="/action/public/footer.asp" -->
        </footer>
    </body>
</html>
