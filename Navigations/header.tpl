[% server:prepare_decpayd_addons_mvcfragmentvars_currentroute %]
[% server:if_globaldiscountactive %]
    <div id="mainheader2"
        class="zn-global-discount default-global-discount"
        data-discount-expiry="[% server:value_isunlimited_expirytimestamp_data_discount_expiry %]">
        [% text:all_products %] <strong>%[% server:value_globaldiscount %] [% text:discount_uppercase %]</strong>
    </div>
[% server:end_globaldiscountactive %]
<nav class="zn-navbar elvyn-navbar navbar navbar-expand-xl sticky-top" id="zonely_header">
    <div class="container-xxl d-flex align-items-center gap-3">
        <button class="mobile-menu-toggle navbar-toggler"
            id="mobileMenuToggle"
            type="button"
            data-bs-toggle="offcanvas"
            data-bs-target="#mobileNavbarMenu"
            aria-controls="mobileNavbarMenu"
            aria-expanded="false"
            aria-label="[% text:open_menu %]">
            <i data-feather="menu"></i>
        </button>

        <div class="offcanvas-xl offcanvas-start align-self-stretch" id="mobileNavbarMenu" tabindex="-1" aria-labelledby="developer-mobile-menu-title">
            <div class="offcanvas-header">
                <h2 class="offcanvas-title h5" id="developer-mobile-menu-title">[% t "Menü" %]</h2>
                <button type="button" class="btn-close" data-bs-dismiss="offcanvas" data-bs-target="#mobileNavbarMenu" aria-label="[% t "Kapat" %]"></button>
            </div>
            <div class="offcanvas-body d-xl-flex align-items-xl-center gap-3">

            [% server:loop_parents_as_parent %]

                [% server:prepare_parentid_haschildren_parentlink_routekey_active_currentroute %]

                [% server:if_haschildren %]
                    <div class="nav-item-mega pages-mega position-relative">
                        <a class="nav-link d-flex align-items-center gap-2 zn-nav-link pages-trigger[% server:value_active_css_class %]" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                            [% server:value_parent_icon_parent_title %] <span>[% server:value_parent_title %]</span>
                            <i class="mega-indicator" data-feather="chevron-down"></i>
                        </a>

                        <div class="mega-menu dropdown-menu p-3">
                            <div class="mega-menu-title d-flex justify-content-between align-items-center pb-2 mb-2 border-bottom">
                                <strong>[% server:value_parent_title_primary %]</strong>
                                <i data-feather="layers"></i>
                            </div>

                            <div class="mega-grid row row-cols-1 row-cols-md-2 g-2">

                                [% server:loop_childmap_parentid_as_child %]

                                    [% server:prepare_ismodal_childhref %]
                                    <div class="col"><a class="mega-link dropdown-item d-flex align-items-center gap-2"
                                        href="[% server:value_childhref_url %]"
                                        [% server:value_child_id_child_target %]>
                                        <span class="mega-icon">[% server:value_child_icon_child_title %]</span>
                                        <span>
                                            <strong>[% server:value_child_title %]</strong>

                                            [% server:if_not_empty_child_description %]
                                                <small>[% server:value_child_description %]</small>

                                            [% server:end_not_empty_child_description %]
                                        </span>
                                    </a></div>

                                [% server:end_childmap_parentid_as_child %]
                            </div>
                        </div>
                    </div>

                [% server:else_haschildren %]
                    <a class="nav-link d-flex align-items-center gap-2 zn-nav-link[% server:value_active %]"
                        href="[% server:value_parentlink_url %]"
                        target="[% server:value_parent_target %]"
                        [% server:value_parent_modal_attrs %] [% server:value_parent_full_navigation %]>
                        [% server:value_parent_icon_parent_title_primary %] <span>[% server:value_parent_title_tertiary %]</span>
                    </a>

                [% server:end_haschildren %]

            [% server:end_parents_as_parent %]
            </div>
        </div>

        <div class="d-flex align-items-center gap-1 flex-shrink-0 ms-auto elvyn-nav-actions">

            [% server:prepare_host_issandbox %]

            
            <div class="nav-action">
                <button class="nav-profile btn btn-sm"
                    type="button"
                    id="zonely_header_user_menu_toggle"
                    style="display:none!important;">
                    <span class="profile-avatar avatar-stack" id="userAvatarStack">
                        <img id="userimg" class="avatar-img" alt="">
                    </span>
                    <span class="profile-name" id="usernamees"></span>
                </button>

                <div class="nav-popover profile-popover" id="developer-account-menu">
                    <div class="profile-popover-head">
                        <span class="profile-avatar avatar-stack">
                            <img class="avatar-img" data-profile-popover-avatar alt="">
                        </span>
                        <strong data-profile-popover-name></strong>
                    </div>
                    <div class="developer-account-balance" hidden>
                        <div><span class="small text-body-secondary">[% t "Kredi Bakiyesi" %]</span><strong data-header-credit aria-live="polite"></strong></div>
                        <a class="btn btn-primary btn-sm" data-header-credit-link hidden></a>
                    </div>
                    <div id="permissionpages" class="profile-permissions"></div>
                </div>
            </div>

            [% server:if_addons_notifications_equal %]
                <div class="nav-action">
                    <button class="nav-icon developer-unread-toggle zonely_notification"
                        id="zonely_activities_toggle"
                        type="button"
                        style="display:none;"
                        aria-label="[% text:notifications %]"
                        data-tooltip="[% text:notifications %]">
                        <i data-feather="bell"></i>
                        <span class="bildiri_main nav-badge-slot" aria-live="polite"></span>
                    </button>
                    <div class="nav-popover">
                        <div class="popover-title">[% text:notifications_latest_five %]</div>
                        <div class="beta_main popover-dynamic">[% text:loading %]</div>
                        <a class="popover-footer-link" href="/profile/notifications">[% text:view_all %]</a>
                    </div>
                </div>

            [% server:end_addons_notifications_equal %]

            [% server:if_addons_inboxes_equal %]
                <div class="nav-action inbox-action">
                    <button class="nav-icon developer-unread-toggle zonely_notification_sender"
                        id="zonely_activities_toggle_sender"
                        type="button"
                        style="display:none;"
                        aria-label="[% text:inbox %]"
                        data-tooltip="[% text:inbox %]">
                        <i data-feather="mail"></i>
                        <span class="bildiri_main_sender nav-badge-slot" aria-live="polite"></span>
                    </button>
                    <div class="nav-popover">
                        <div class="popover-title">[% text:inbox_latest_five %]</div>
                        <div class="beta_main_sender popover-dynamic">[% text:loading %]</div>
                        <a class="popover-footer-link" href="/profile/mail">[% text:view_all %]</a>
                    </div>
                </div>

            [% server:end_addons_inboxes_equal %]
            <div class="nav-action">
                <button class="nav-icon cartCreate btn btn-outline-secondary btn-sm" type="button" aria-label="[% text:cart %]" data-tooltip="[% text:cart %]">
                    <i data-feather="shopping-cart"></i>
                    <span id="shopping-cart-symbol" data-zonely-cart-count aria-live="polite" aria-atomic="true"></span>
                </button>
            </div>

            <a href="[% server:value_loginurl_url %]"
                class="nav-icon"
                id="loginButtonHeader"
                style="display:none!important;"
                aria-label="[% text:login %]"
                data-tooltip="[% text:login %]"
                [% server:value_spaallowed %]>
                <i data-feather="log-in"></i>
            </a>

            [% server:if_loginurl_equal_login_getsettings_registerstatus_equal_addons %]
                <a href="/register"
                    id="loginButtonRegister"
                    class="nav-icon"
                    style="display:none!important;"
                    aria-label="[% text:registration %]"
                    data-tooltip="[% text:registration %]">
                    <i data-feather="user-plus"></i>
                </a>

            [% server:end_loginurl_equal_login_getsettings_registerstatus_equal_addons %]
            <button class="nav-icon theme-toggle btn btn-outline-secondary btn-sm" id="themeToggle" type="button" aria-label="[% text:theme %]" data-tooltip="[% text:theme %]">
                <span class="moon-icon theme-icon-light" aria-hidden="true"><i data-feather="moon"></i></span>
                <span class="sun-icon theme-icon-dark" aria-hidden="true"><i data-feather="sun"></i></span>
            </button>
        </div>
    </div>
</nav>
<header class="elvyn-masthead" id="zonely-hero-header"
    [% server:if_headerbgurl_not_equal %]
    style="--elvyn-header-image:url('[% server:value_headerbgurl %]');"
    [% server:end_headerbgurl_not_equal %]>
    <div class="container-xxl elvyn-masthead-inner">
        <div class="elvyn-hero-copy">
            <strong class="elvyn-site-name">[% server:value_teamname %]</strong>
            [% server:if_addons_ingame_equal %]
            <button class="btn btn-zonely elvyn-copy copy-ip" type="button" data-ip="[% server:value_serverip_data_ip %]"
                data-copy-message="[% text:ip_address_copied %]" data-launcher-title="[% text:launcher_download %]">
                <i data-feather="play" aria-hidden="true"></i> [% t "IP Kopyala" %]
            </button>
            [% server:end_addons_ingame_equal %]
        </div>
        <div class="elvyn-server-card">
            <a href="/" id="zonelyLogo" class="header-logo-wrap text-decoration-none" aria-label="[% server:value_teamname_aria_label %]">
                    <img class="header-logo img-fluid"
                        src="[% server:value_logo_source %]"
                        width="140"
                        height="140"
                        fetchpriority="high"
                        decoding="async"
                        alt="[% server:value_teamname_alt_text %]">
                </a>
            [% server:if_addons_ingame_equal %]
            <span class="elvyn-address">[% server:value_serverip %]</span>
            <span class="elvyn-status"><strong><span data-players="[% server:value_serverip_data_players %]"[% server:attr_gtavi_players_ready %]>[% server:value_gtavi_players %]</span></strong> [% text:player_active_uppercase %]</span>
            [% server:end_addons_ingame_equal %]
        </div>
    </div>
</header>
[% server:if_addons_ingame_equal %]
    

    <script>
    (function(d,w){
        function install(){
            if(d.__znxCopyIpDelegated)return;
            if(typeof w.initCopyAndStatusWidgets==='function'){
                w.initCopyAndStatusWidgets();
                if(d.__znxCopyIpDelegated)return;
            }
            d.__znxCopyIpDelegated=true;
            d.addEventListener('click',function(e){
                var btn=e.target&&e.target.closest?e.target.closest('.copy-ip'):null;if(!btn)return;
                var ip=btn.getAttribute('data-ip')||'';if(!ip)return;e.preventDefault();
                var launcher=w.ZonelyScript&&typeof w.ZonelyScript.value==='function'&&Number(w.ZonelyScript.value('navigations_scripts_login_form','addons_launcher'))===1;
                if(launcher&&w.Swal&&typeof w.Swal.fire==='function'){
                    w.ZonelyUIComponents.alert({title:btn.getAttribute('data-launcher-title')||'Launcher',html:'<button type="button" id="launcher-download-windows" class="btn btn-success px-4 py-3">WINDOWS</button>',showConfirmButton:false,showCloseButton:true,didOpen:function(p){var x=p.querySelector('#launcher-download-windows');if(x)x.addEventListener('click',function(){w.open('/launcher/windows/download','_blank');});}});return;
                }
                function done(){w.ZonelyUIComponents?.copiedServerAddress(ip,btn.dataset.copyMessage||'IP copied');}
                function legacy(){var input=d.createElement('input');input.value=ip;input.readOnly=true;input.style.cssText='position:fixed;opacity:0;pointer-events:none';d.body.appendChild(input);input.select();var copied=false;try{copied=d.execCommand('copy');}catch(_e){}input.remove();if(copied)done();}
                if(navigator.clipboard&&navigator.clipboard.writeText)navigator.clipboard.writeText(ip).then(done,legacy);else legacy();
            },true);
        }
        if(d.readyState==='loading')d.addEventListener('DOMContentLoaded',function(){w.setTimeout(install,0);},{once:true});else install();
    })(document,window);
    </script>

[% server:end_addons_ingame_equal %]


<div id="cart-container"></div>

<div id="profilecurrency" class="d-none">
    <select id="currencySwitcher2">

        [% server:prepare_mvcfragmentvars %]
        <option value="[% server:value_currency_cpay_field_value %]"
            [% server:value_cookie_active_currency_cpay %]>
            [% server:value_currency_label %] </option>

    [% server:end_prepare_decpayd_addons_mvcfragmentvars_currentroute %]
</select>
</div>

[% server:discord_header_status %]
