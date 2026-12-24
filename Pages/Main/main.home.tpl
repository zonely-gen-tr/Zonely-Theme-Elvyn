[% server:prepare_widgetsbytype_sliders_broadcastrows_catrows_catmap %]
[% server:prepare_dovra_home %]
[% server:if_not_empty_sliders %]
    <section class="developer-hero-section elvyn-slider">
        <div class="container-xxl">
            <div id="zonelyHeroSlider" data-zonely-carousel class="carousel slide developer-hero-carousel" data-bs-ride="carousel" data-bs-interval="6500">
                <div class="carousel-inner">

                    [% server:loop_sliders_as_index_item_primary %]

                        [% server:prepare_imagepath %]
                        <div class="carousel-item[% server:value_index %]">
                            <article class="developer-hero-slide">
                                <img class="zn-slide-bg"
                                    src="[% server:value_imagepath_source %]"
                                    alt="[% server:value_item_name_alt_text %]"
                                    width="1296"
                                    height="300"
                                    [% server:value_index_primary %]
                                    decoding="async">

                                <div class="developer-hero-caption">

                                    [% server:if_not_empty_item_name %]
                                        [% server:value_index_tertiary %]
                                        [% server:value_item_name %]
                                        [% server:value_index_alternate %]

                                    [% server:end_not_empty_item_name %]

                                    [% server:if_not_empty_item_content %]
                                        <div class="developer-hero-description">[% server:value_item_content %]</div>

                                    [% server:end_not_empty_item_content %]
                                </div>
                            </article>
                        </div>

                    [% server:end_sliders_as_index_item_primary %]
                </div>

                [% server:if_count_sliders %]<div class="developer-hero-controls d-flex align-items-center justify-content-between gap-2">
                    <button class="carousel-control-prev" type="button" data-bs-target="#zonelyHeroSlider" data-bs-slide="prev">
                        <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                        <span class="visually-hidden">[% text:previous %]</span>
                    </button>
                    <button class="carousel-control-next" type="button" data-bs-target="#zonelyHeroSlider" data-bs-slide="next">
                        <span class="carousel-control-next-icon" aria-hidden="true"></span>
                        <span class="visually-hidden">[% text:next_alternate %]</span>
                    </button>

                <div class="carousel-indicators">

                    [% server:loop_sliders_as_index_item %]
                        <button type="button"
                            data-bs-target="#zonelyHeroSlider"
                            data-bs-slide-to="[% server:value_index_slide_index %]"
                            class="[% server:value_index_css_class %]"
                            aria-current="[% server:value_index_aria_current %]"
                            aria-label="[% server:value_item_name_aria_label %]"></button>

                    [% server:end_sliders_as_index_item %]
                </div></div>[% server:end_count_sliders %]
            </div>
        </div>
    </section>

[% server:end_not_empty_sliders %]




<main class="zn-main elvyn-home py-4" data-zonely-home-main>
    <div class="container-xxl">
        <div class="elvyn-home-layout row g-4">
            <section class="elvyn-home-news col-12">

                [% server:if_iswidgetactive_announcements %]
                    <div class="announcement-grid row row-cols-1 row-cols-md-2 row-cols-xl-3 g-3" id="announcementGrid">

                        [% server:prepare_visiblebroadcastindex %]

                        [% server:loop_broadcastrows_as_getbroadcasts %]

                            [% server:prepare_rawtimeout_isscheduled_timeoutts_isfirstbroadcast_visiblebroadcastindex_catid %]
        <div class="col" data-announcement-item>
            <article class="card announcement-card elvyn-news[% server:value_elvyn_featured_class %] h-100 overflow-hidden">
                <a class="announcement-image" href="/broadcast/[% server:value_getbroadcasts_id_url %]/[% server:value_getbroadcasts_slug_url %]">
                    <img src="[% server:value_imagepath %]" width="640" height="360"
                        alt="[% server:value_getbroadcasts_title_alt_text %]" loading="[% server:value_isfirstbroadcast %]"
                        [% server:value_isfirstbroadcast_primary %] decoding="async">
                    [% server:if_cat %]
                        <span class="announcement-badge" style="background:[% server:value_cat_color %]">[% server:value_cat_name %]</span>
                    [% server:end_cat %]
                </a>
                <div class="card-body announcement-body d-flex flex-column">
                    <header class="announcement-meta d-flex flex-wrap align-items-center justify-content-between gap-2 mb-2">
                        <span class="announcement-date"><i data-feather="calendar" data-zonely-home-stat aria-hidden="true"></i> [% server:value_getbroadcasts_created_kick %]</span>
                        <div class="announcement-stats d-inline-flex align-items-center gap-3"><span class="d-inline-flex align-items-center gap-1" title="[% text:views %]">
            <i data-feather="eye" aria-hidden="true" data-zonely-home-stat></i>
            <span class="visually-hidden">[% text:views %]</span>
            <span class="announcement-views">[% server:value_getbroadcasts_views %]</span>
        </span><span class="d-inline-flex align-items-center gap-1" title="[% text:comment %]">
            <i data-feather="message-circle" aria-hidden="true" data-zonely-home-stat></i>
            <span class="visually-hidden">[% text:comment %]</span>
            <span class="announcement-comments">[% server:value_getbroadcasts_commentscount %]</span>
        </span></div>
                    </header>
                    <h3 class="announcement-title">[% server:value_getbroadcasts_title %]</h3>
                    <p class="announcement-text">[% server:value_getbroadcasts_content %]</p>
                    <footer class="d-flex justify-content-end mt-auto pt-3">
                        <a href="/broadcast/[% server:value_getbroadcasts_id %]/[% server:value_getbroadcasts_slug %]" class="btn btn-zonely">
                            [% text:read_more %] <i data-feather="arrow-right" data-zonely-home-stat aria-hidden="true"></i>
                        </a>
                    </footer>
                </div>
            </article>
        </div>

[% server:end_broadcastrows_as_getbroadcasts %]
                    </div>

                    <nav hidden class="announcement-pagination-wrap" aria-label="[% text:announcement_pages %]">
                        <span class="announcement-pagination-count" id="announcementPaginationCount"></span>
                        <ul class="announcement-pagination pagination pagination-sm mb-0" id="announcementPagination"></ul>
                    </nav>

                [% server:end_iswidgetactive_announcements %]
            [% server:community_home_wide_widgets %]
</section>

            <aside class="elvyn-sidebar col-12">
                [% server:if_dovra_discord %]
                    <section class="elvyn-discord-card">
                        <svg class="elvyn-discord-mark" aria-hidden="true" width="40" height="40" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg" focusable="false">
                            <path fill="currentColor" d="M19.5 5.34A16.3 16.3 0 0 0 15.44 4l-.5 1.02a15.2 15.2 0 0 0-5.88 0L8.56 4A16.3 16.3 0 0 0 4.5 5.34C1.93 9.18 1.23 12.92 1.58 16.6A16.5 16.5 0 0 0 6.56 19l1.22-1.67a10.7 10.7 0 0 1-1.92-.92l.47-.36c3.7 1.72 7.72 1.72 11.38 0l.46.36c-.6.35-1.24.66-1.91.92L17.48 19a16.5 16.5 0 0 0 4.98-2.4c.42-4.27-.72-7.98-2.96-11.26ZM8.68 14.36c-1.11 0-2.02-1.02-2.02-2.27s.89-2.27 2.02-2.27c1.14 0 2.04 1.03 2.02 2.27 0 1.25-.9 2.27-2.02 2.27Zm6.64 0c-1.11 0-2.02-1.02-2.02-2.27s.89-2.27 2.02-2.27c1.14 0 2.04 1.03 2.02 2.27 0 1.25-.88 2.27-2.02 2.27Z"/>
                        </svg>
                        <div class="elvyn-discord-copy">
                            <h2>[% text:discord_community %]</h2>
                        [% server:if_dovra_discord_count %]
                            <p class="elvyn-discord-online">
                                <span data-discord-id="[% server:value_discordid_data_discord_id %]">0</span> [% text:member_online_uppercase %]
                            </p>
                        [% server:end_dovra_discord_count %]
                        </div>
                        <a class="elvyn-discord-join" href="[% server:value_discordurl_url %]" target="_blank" rel="noopener">[% t "Hemen Katıl" %] <i data-feather="arrow-up-right" data-zonely-home-stat aria-hidden="true"></i></a>
                    </section>
                [% server:end_dovra_discord %]

                [% server:if_iswidgetactive_top_credit_loaders %]
                    [% server:prepare_mvcfragmentvars_tertiary %]
                    <section class="elvyn-rank-card">
                        <header class="elvyn-rank-head">
                            <h3>[% server:text_top_total_credit_loaders %]</h3>

                        </header>
                        [% server:if_topcreditrows %]
                            <ol class="elvyn-rank-list" data-zonely-list="top-credit-loaders">
                                [% server:loop_topcreditrows_as_index_row %]
                                    
                                    <li class="elvyn-rank-row">
                                        <span class="elvyn-rank-number" aria-hidden="true">[% server:value_index_detail %]</span>
                                        <div class="elvyn-rank-person">
                                            <img class="elvyn-rank-avatar" src="[% server:value_dovra_credit_avatar %]" alt="" width="38" height="38" loading="lazy" decoding="async">
                                            <span class="elvyn-rank-user">[% server:value_row_user_id_primary %]</span>
                                        </div>
                                        <span class="elvyn-rank-value">[% server:value_row_totalprice %]</span>
                                    </li>
                                [% server:end_topcreditrows_as_index_row %]
                            </ol>
                        [% server:else_topcreditrows %]
                            <div class="elvyn-empty">[% text:data_not_found_alert %]</div>
                        [% server:end_topcreditrows %]
                    </section>
                [% server:end_prepare_mvcfragmentvars_tertiary %]

                [% server:if_iswidgetactive_last_credit_loaders %]
                    [% server:prepare_mvcfragmentvars_primary %]
                    <section class="elvyn-rank-card">
                        <header class="elvyn-rank-head">
                            <h3>[% server:text_latest_credit_loaders %]</h3>

                        </header>
                        [% server:if_lastcreditrows %]
                            <ol class="elvyn-rank-list" data-zonely-list="last-credit-loaders">
                                [% server:loop_lastcreditrows_as_row %]
                                    
                                    <li class="elvyn-rank-row">
                                        <span class="elvyn-rank-number" aria-hidden="true"></span>
                                        <div class="elvyn-rank-person">
                                            <img class="elvyn-rank-avatar" src="[% server:value_dovra_credit_avatar %]" alt="" width="38" height="38" loading="lazy" decoding="async">
                                            <span class="elvyn-rank-user">[% server:value_row_user_id %]</span>
                                        </div>
                                        <span class="elvyn-rank-value">[% server:value_row_price %]</span>
                                    </li>
                                [% server:end_lastcreditrows_as_row %]
                            </ol>
                        [% server:else_lastcreditrows %]
                            <div class="elvyn-empty">[% text:data_not_found_alert %]</div>
                        [% server:end_lastcreditrows %]
                    </section>
                [% server:end_prepare_mvcfragmentvars_primary %]

                [% server:if_iswidgetactive_last_orders %]
                    [% server:prepare_mvcfragmentvars %]
                    <section class="elvyn-rank-card">
                        <header class="elvyn-rank-head">
                            <h3>[% text:latest_orders %]</h3>

                        </header>
                        [% server:if_lastordersrows %]
                            <ol class="elvyn-rank-list" data-zonely-list="last-orders">
                                [% server:loop_lastordersrows_as_row %]
                                    [% server:prepare_displaylabel_mvcfragmentvars_versionrow_plugindata_order %]
                                    <li class="elvyn-rank-row">
                                        <span class="elvyn-rank-number" aria-hidden="true"></span>
                                        <div class="elvyn-rank-person">
                                            <img class="elvyn-rank-avatar" src="[% server:value_dovra_order_avatar %]" alt="" width="38" height="38" loading="lazy" decoding="async">
                                            <span class="elvyn-rank-user">[% server:value_userid %]</span>
                                        </div>
                                        <span class="elvyn-rank-value">[% server:value_orderlabel %]</span>
                                    </li>
                                [% server:end_lastordersrows_as_row %]
                            </ol>
                        [% server:else_lastordersrows %]
                            <div class="elvyn-empty">[% text:data_not_found_alert %]</div>
                        [% server:end_lastordersrows %]
                    </section>
                [% server:end_prepare_mvcfragmentvars %]
            [% server:community_home_short_widgets %]
</aside>
        </div>
    </div>

    [% script "Scripts/Main/main.home.php" bundle="announcement-pagination" config="pages_main_main_home_announcement_pagination"  %]

[% server:community_home_widgets %]
</main>


