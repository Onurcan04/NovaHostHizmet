/* ═══════════════════════════════════════════════════════
   NOVAHOST - Global Components (Header & Footer)
   components.js - Automatically injected into all pages
═══════════════════════════════════════════════════════ */

(function () {
  'use strict';

  // ─── Icons (Inline SVG helpers) ───────────────────────
  const icon = {
    server: `<svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><rect x="2" y="2" width="20" height="8" rx="2"/><rect x="2" y="14" width="20" height="8" rx="2"/><circle cx="6" cy="6" r="1" fill="currentColor"/><circle cx="6" cy="18" r="1" fill="currentColor"/></svg>`,
    cloud: `<svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M17.5 19c.7 0 1.3-.2 1.8-.7.5-.5.7-1.1.7-1.8 0-1.5-1.2-2.8-2.8-3-.3-1.8-1.8-3.2-3.6-3.5-2.2-.4-4.3 1.1-4.8 3.2-.5-.1-1-.2-1.5-.2-2.2 0-4 1.8-4 4s1.8 4 4 4h10z"/></svg>`,
    wordpress: `<svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"/><path d="M12 2a14.5 14.5 0 0 0 0 20 14.5 14.5 0 0 0 0-20"/><path d="M2 12h20"/></svg>`,
    reseller: `<svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg>`,
    shop: `<svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M6 2L3 6v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2V6l-3-4z"/><line x1="3" y1="6" x2="21" y2="6"/><path d="M16 10a4 4 0 0 1-8 0"/></svg>`,
    lightning: `<svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><polygon points="13 2 3 14 12 14 11 22 21 10 12 10 13 2"/></svg>`,
    dedicated: `<svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><rect x="2" y="2" width="20" height="20" rx="2"/><rect x="7" y="7" width="10" height="10" rx="1"/><path d="M2 12h5M17 12h5M12 2v5M12 17v5"/></svg>`,
    vds: `<svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z"/></svg>`,
    globe: `<svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><circle cx="12" cy="12" r="10"/><line x1="2" y1="12" x2="22" y2="12"/><path d="M12 2a15.3 15.3 0 0 1 4 10 15.3 15.3 0 0 1-4 10 15.3 15.3 0 0 1-4-10 15.3 15.3 0 0 1 4-10z"/></svg>`,
    mail: `<svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"/><polyline points="22,6 12,13 2,6"/></svg>`,
    phone: `<svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6 19.79 19.79 0 0 1-3.07-8.67A2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72 12.84 12.84 0 0 0 .7 2.81 2 2 0 0 1-.45 2.11L8.09 9.91a16 16 0 0 0 6 6l1.27-1.27a2 2 0 0 1 2.11-.45 12.84 12.84 0 0 0 2.81.7A2 2 0 0 1 22 16.92z"/></svg>`,
    location: `<svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"/><circle cx="12" cy="10" r="3"/></svg>`,
    shield: `<svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/></svg>`,
    headphones: `<svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M3 18v-6a9 9 0 0 1 18 0v6"/><path d="M21 19a2 2 0 0 1-2 2h-1a2 2 0 0 1-2-2v-3a2 2 0 0 1 2-2h3zM3 19a2 2 0 0 0 2 2h1a2 2 0 0 0 2-2v-3a2 2 0 0 0-2-2H3z"/></svg>`,
    users: `<svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg>`,
    activity: `<svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><polyline points="22 12 18 12 15 21 9 3 6 12 2 12"/></svg>`,
    arrow: `<svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><line x1="5" y1="12" x2="19" y2="12"/><polyline points="12 5 19 12 12 19"/></svg>`,
    chevron: `<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3"><polyline points="6 9 12 15 18 9"/></svg>`,
    check: `<svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3"><polyline points="20 6 9 17 4 12"/></svg>`,
    home: `<svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"/><polyline points="9 22 9 12 15 12 15 22"/></svg>`,
    credit: `<svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><rect x="1" y="4" width="22" height="16" rx="2" ry="2"/><line x1="1" y1="10" x2="23" y2="10"/></svg>`,
    tag: `<svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M20.59 13.41l-7.17 7.17a2 2 0 0 1-2.83 0L2 12V2h10l8.59 8.59a2 2 0 0 1 0 2.82z"/><line x1="7" y1="7" x2="7.01" y2="7"/></svg>`,
    grid: `<svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><rect x="3" y="3" width="7" height="7"/><rect x="14" y="3" width="7" height="7"/><rect x="14" y="14" width="7" height="7"/><rect x="3" y="14" width="7" height="7"/></svg>`,
    logout: `<svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/><polyline points="16 17 21 12 16 7"/><line x1="21" y1="12" x2="9" y2="12"/></svg>`,
    ticket: `<svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M2 9a3 3 0 0 1 0 6v2a2 2 0 0 0 2 2h16a2 2 0 0 0 2-2v-2a3 3 0 0 1 0-6V7a2 2 0 0 0-2-2H4a2 2 0 0 0-2 2v2z"/></svg>`,
    info: `<svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="12"/><line x1="12" y1="16" x2="12.01" y2="16"/></svg>`,
  };

  // ─── Render Header ────────────────────────────────────
  function renderHeader() {
    // Skip header on auth pages to avoid layout conflicts
    if (document.body.classList.contains('auth-split-page')) return;

    const header = document.createElement('header');
    header.className = 'site-header';
    header.id = 'site-header';

    const isLoggedIn = localStorage.getItem('isLoggedIn') === 'true';
    let navActionsHtml = '';

    if (isLoggedIn) {
      navActionsHtml = `
        <a href="/dashboard.html" class="btn btn-primary btn-sm">
          ${icon.grid} <span style="margin-left:8px;">Kullanıcı Paneli</span>
        </a>
        <a href="#" onclick="localStorage.removeItem('isLoggedIn'); window.location.reload();" class="nav-action-link" style="color:var(--rose);">${icon.logout}</a>
      `;
    } else {
      navActionsHtml = `
        <a href="/login.html" class="nav-action-link">Giriş Yap</a>
        <a href="/register.html" class="btn btn-primary btn-sm">
          Hemen Başla ${icon.arrow}
        </a>
      `;
    }

    header.innerHTML = `
      <div class="container header-inner">

        <!-- Logo -->
        <a href="/index.html" class="logo" style="display: flex; align-items: center; overflow: visible;">
          <img src="img/logo.png" alt="icroHOST Logo" style="height: 200px; width: auto; display: block; margin: -62px 0 -78px 0; max-width: none;">
        </a>

        <!-- Center Nav -->
        <nav class="nav-center" id="main-nav">
          <!-- ... (nav items stay same) ... -->
          <div class="nav-item">
            <a href="/index.html" class="nav-link">Anasayfa</a>
          </div>

          <!-- Hosting Dropdown -->
          <div class="nav-item">
            <a href="/hosting.html" class="nav-link">
              Hosting ${icon.chevron}
            </a>
            <div class="dropdown">
              <div class="dropdown-body">
                <a href="/hosting-linux.html" class="dd-item">
                  <div class="dd-item-icon ib-indigo">${icon.server}</div>
                  <div class="dd-item-text">
                    <div class="dd-item-title">Linux Hosting</div>
                    <div class="dd-item-desc">LiteSpeed altyapılı, hızlı SSD paketler</div>
                  </div>
                </a>
                <a href="/hosting-windows.html" class="dd-item">
                  <div class="dd-item-icon" style="background:#0078d4;">${icon.server}</div>
                  <div class="dd-item-text">
                    <div class="dd-item-title">Windows Hosting</div>
                    <div class="dd-item-desc">ASP.NET & MSSQL destekli panel</div>
                  </div>
                </a>
                <a href="/hosting-wordpress.html" class="dd-item">
                  <div class="dd-item-icon ib-cyan">${icon.wordpress}</div>
                  <div class="dd-item-text">
                    <div class="dd-item-title">WordPress Hosting</div>
                    <div class="dd-item-desc">Optimize WP altyapı, 1-klik kurulum</div>
                  </div>
                </a>
                <a href="/hosting-reseller.html" class="dd-item">
                  <div class="dd-item-icon ib-violet">${icon.reseller}</div>
                  <div class="dd-item-text">
                    <div class="dd-item-title">Reseller</div>
                    <div class="dd-item-desc">Kendi hosting şirketini kur</div>
                  </div>
                </a>
                <a href="/hosting-eticaret.html" class="dd-item">
                  <div class="dd-item-icon ib-rose">${icon.shop}</div>
                  <div class="dd-item-text">
                    <div class="dd-item-title">E-Ticaret Hosting</div>
                    <div class="dd-item-desc">WooCommerce, OpenCart, Magento</div>
                  </div>
                </a>
                <a href="/hosting-kurumsal.html" class="dd-item">
                  <div class="dd-item-icon ib-orange">${icon.lightning}</div>
                  <div class="dd-item-text">
                    <div class="dd-item-title">Kurumsal Hosting</div>
                    <div class="dd-item-desc">Yüksek kaynak, dedicated destek</div>
                  </div>
                </a>
                <a href="/hosting-seo.html" class="dd-item">
                  <div class="dd-item-icon ib-green">${icon.activity}</div>
                  <div class="dd-item-text">
                    <div class="dd-item-title">SEO Hosting</div>
                    <div class="dd-item-desc">Farklı C-Class IP, çoklu lokasyon</div>
                  </div>
                </a>
                <a href="/hosting-oyun.html" class="dd-item">
                  <div class="dd-item-icon ib-amber">${icon.lightning}</div>
                  <div class="dd-item-text">
                    <div class="dd-item-title">Oyun Hosting</div>
                    <div class="dd-item-desc">Minecraft, CS2, Rust, FiveM</div>
                  </div>
                </a>
                <a href="/hosting-radyo.html" class="dd-item">
                  <div class="dd-item-icon ib-pink">${icon.headphones}</div>
                  <div class="dd-item-text">
                    <div class="dd-item-title">Radyo Hosting</div>
                    <div class="dd-item-desc">Shoutcast & Icecast, 7/24 yayın</div>
                  </div>
                </a>
              </div>
              <div class="dd-footer">
                <a href="/hosting.html" class="dd-footer-link">Tüm Hosting Paketleri ${icon.arrow}</a>
              <a href="/hosting-reseller.html" class="dd-footer-link">Reseller ${icon.arrow}</a>
              </div>
            </div>
          </div>

          <!-- Sunucu Dropdown -->
          <div class="nav-item">
            <a href="/server.html" class="nav-link">
              Sunucu ${icon.chevron}
            </a>
            <div class="dropdown">
              <div class="dropdown-body">
                <a href="/server-vds.html" class="dd-item">
                  <div class="dd-item-icon ib-blue">${icon.vds}</div>
                  <div class="dd-item-text">
                    <div class="dd-item-title">VDS Sunucu</div>
                    <div class="dd-item-desc">Tam izolasyonlu sanal sunucular</div>
                  </div>
                </a>
                <a href="/server-cloud.html" class="dd-item">
                  <div class="dd-item-icon ib-cyan">${icon.cloud}</div>
                  <div class="dd-item-text">
                    <div class="dd-item-title">Cloud Sunucu</div>
                    <div class="dd-item-desc">Elastik, bulut tabanlı altyapı</div>
                  </div>
                </a>
                <a href="/server-vps.html" class="dd-item">
                  <div class="dd-item-icon ib-violet">${icon.server}</div>
                  <div class="dd-item-text">
                    <div class="dd-item-title">VPS Paketleri</div>
                    <div class="dd-item-desc">Uygun maliyetli sanal sunucu</div>
                  </div>
                </a>
                <a href="/server-dedicated.html" class="dd-item">
                  <div class="dd-item-icon ib-purple">${icon.dedicated}</div>
                  <div class="dd-item-text">
                    <div class="dd-item-title">Dedicated Server</div>
                    <div class="dd-item-desc">Size özel fiziksel donanım</div>
                  </div>
                </a>
                <a href="/server-colocation.html" class="dd-item">
                  <div class="dd-item-icon ib-orange">${icon.lightning}</div>
                  <div class="dd-item-text">
                    <div class="dd-item-title">Colocation</div>
                    <div class="dd-item-desc">Sunucunuzu veri merkezimizde barındırın</div>
                  </div>
                </a>
                <a href="/server-yedekleme.html" class="dd-item">
                  <div class="dd-item-icon ib-green">${icon.shield}</div>
                  <div class="dd-item-text">
                    <div class="dd-item-title">Yedekleme</div>
                    <div class="dd-item-desc">Otomatik yedek & felaket kurtarma</div>
                  </div>
                </a>
              </div>
              <div class="dd-footer">
                <a href="/server.html" class="dd-footer-link">Tüm Sunucu Paketleri ${icon.arrow}</a>
              </div>
            </div>
          </div>

          <!-- Hizmetler Dropdown -->
          <div class="nav-item">
            <a href="#" class="nav-link">
              Hizmetler ${icon.chevron}
            </a>
            <div class="dropdown">
              <div class="dropdown-body">
                <a href="/domain.html" class="dd-item">
                  <div class="dd-item-icon ib-blue">${icon.globe}</div>
                  <div class="dd-item-text">
                    <div class="dd-item-title">Domain <span class="nav-pill nav-pill-blue" style="margin-left:6px;font-size:0.6rem;padding:2px 6px;">PREMIUM</span></div>
                    <div class="dd-item-desc">Alan adı tescil ve transferi</div>
                  </div>
                </a>
                <a href="/email-services.html" class="dd-item">
                  <div class="dd-item-icon ib-rose">${icon.mail}</div>
                  <div class="dd-item-text">
                    <div class="dd-item-title">Kurumsal E-Posta</div>
                    <div class="dd-item-desc">Kesintisiz e-posta iletişimi</div>
                  </div>
                </a>
                <a href="/brand-registration.html" class="dd-item">
                  <div class="dd-item-icon ib-green">${icon.shield}</div>
                  <div class="dd-item-text">
                    <div class="dd-item-title">Marka Tescil <span class="nav-pill nav-pill-green" style="margin-left:6px;font-size:0.6rem;padding:2px 6px;">YENİ</span></div>
                    <div class="dd-item-desc">Markanızı yasal olarak koruyun</div>
                  </div>
                </a>
                <a href="/panel-cpanel.html" class="dd-item">
                  <div class="dd-item-icon ib-orange">${icon.grid}</div>
                  <div class="dd-item-text">
                    <div class="dd-item-title">cPanel Lisansı</div>
                    <div class="dd-item-desc">Dünyanın en popüler web paneli</div>
                  </div>
                </a>
                <a href="/panel-plesk.html" class="dd-item">
                  <div class="dd-item-icon ib-cyan">${icon.grid}</div>
                  <div class="dd-item-text">
                    <div class="dd-item-title">Plesk Lisansı</div>
                    <div class="dd-item-desc">Windows & Linux için profesyonel panel</div>
                  </div>
                </a>
                <a href="/panel-directadmin.html" class="dd-item">
                  <div class="dd-item-icon ib-indigo">${icon.grid}</div>
                  <div class="dd-item-text">
                    <div class="dd-item-title">DirectAdmin Lisansı</div>
                    <div class="dd-item-desc">Hafif ve hızlı sunucu yönetimi</div>
                  </div>
                </a>
              </div>
            </div>
          </div>

          <!-- Kurumsal Dropdown -->
          <div class="nav-item">
            <a href="/corporate.html" class="nav-link">
              Kurumsal ${icon.chevron}
            </a>
            <div class="dropdown">
              <div class="dropdown-body">
                <a href="/corporate.html" class="dd-item">
                  <div class="dd-item-icon ib-indigo">${icon.users}</div>
                  <div class="dd-item-text">
                    <div class="dd-item-title">Hakkımızda</div>
                    <div class="dd-item-desc">Biz kimiz, vizyonumuz ve misyonumuz</div>
                  </div>
                </a>
                <a href="/corporate.html#altyapi" class="dd-item">
                  <div class="dd-item-icon ib-blue">${icon.server}</div>
                  <div class="dd-item-text">
                    <div class="dd-item-title">Altyapımız</div>
                    <div class="dd-item-desc">Tier III veri merkezi ve donanımlarımız</div>
                  </div>
                </a>
                <a href="/contact.html" class="dd-item">
                  <div class="dd-item-icon ib-green">${icon.phone}</div>
                  <div class="dd-item-text">
                    <div class="dd-item-title">İletişim</div>
                    <div class="dd-item-desc">7/24 destek ve ofis adreslerimiz</div>
                  </div>
                </a>
                <a href="/policies.html" class="dd-item">
                  <div class="dd-item-icon ib-rose">${icon.shield}</div>
                  <div class="dd-item-text">
                    <div class="dd-item-title">Yasal & Sözleşmeler</div>
                    <div class="dd-item-desc">Hizmet sözleşmesi, KVKK ve iade politikası</div>
                  </div>
                </a>
              </div>
            </div>
          </div>
        </nav>

        <!-- Actions -->
        <div class="nav-actions">
          ${navActionsHtml}
        </div>

      </div>
    `;

    document.body.prepend(header);

    // Scroll effect
    window.addEventListener('scroll', () => {
      header.classList.toggle('scrolled', window.scrollY > 10);
    }, { passive: true });
  }

  // ─── Render Footer ────────────────────────────────────
  function renderFooter() {
    // Skip footer on auth pages to avoid layout conflicts
    if (document.body.classList.contains('auth-split-page')) return;

    const year = new Date().getFullYear();
    const footer = document.createElement('footer');
    footer.className = 'site-footer';

    footer.innerHTML = `
      <!-- Trust Stats Bar -->
      <div class="footer-trust">
        <div class="container">
          <div class="footer-trust-grid">
            <div class="ft-item">
              <div class="ft-icon">${icon.shield}</div>
              <div>
                <div class="ft-value">ISO 27001</div>
                <div class="ft-label">Sertifikalı altyapı</div>
              </div>
            </div>
            <div class="ft-item">
              <div class="ft-icon">${icon.users}</div>
              <div>
                <div class="ft-value">100K+ Müşteri</div>
                <div class="ft-label">Tüm Türkiye'de</div>
              </div>
            </div>
            <div class="ft-item">
              <div class="ft-icon">${icon.activity}</div>
              <div>
                <div class="ft-value">%99.9 Uptime</div>
                <div class="ft-label">SLA garantisi</div>
              </div>
            </div>
            <div class="ft-item">
              <div class="ft-icon">${icon.headphones}</div>
              <div>
                <div class="ft-value">7/24 Destek</div>
                <div class="ft-label">Türkçe teknik ekip</div>
              </div>
            </div>
          </div>
        </div>
      </div>

      <!-- Main footer content -->
      <div class="footer-main">
        <div class="container">
          <div class="footer-grid">
            <!-- Brand -->
            <div class="footer-brand">
              <a href="/index.html" class="logo" style="margin-bottom: 0.5rem; display: block; overflow: hidden; height: 80px;">
                <img src="img/logo.png" alt="icroHOST Logo" style="height: 240px; width: auto; display: block; margin: -77px 0 -93px 0;">
              </a>
              <p class="footer-brand-desc">
                Türkiye'nin önde gelen kurumsal hosting ve sunucu hizmet sağlayıcısıyız.
                Tier III veri merkezimizle 100.000'den fazla projeyi güvenle barındırıyoruz.
              </p>
              <div class="footer-contacts">
                <div class="footer-contact-line">
                  ${icon.phone}
                  <span>0850 123 45 67</span>
                </div>
                <div class="footer-contact-line">
                  ${icon.mail}
                  <span>destek@icrohost.com.tr</span>
                </div>
                <div class="footer-contact-line">
                  ${icon.location}
                  <span>Bilişim Vadisi, Teknoloji Blv. No:1, Gebze/Kocaeli</span>
                </div>
              </div>
            </div>

            <!-- Hosting Links -->
            <div class="footer-col">
              <h5>Hosting</h5>
              <div class="footer-links">
                <a href="/hosting.html" class="footer-link">Linux Hosting</a>
                <a href="/hosting.html#windows" class="footer-link">Windows Hosting</a>
                <a href="/hosting.html#wordpress" class="footer-link">WordPress Hosting</a>
                <a href="/hosting.html#reseller" class="footer-link">Reseller Hosting</a>
                <a href="/hosting.html#eticaret" class="footer-link">E-Ticaret Hosting</a>
                <a href="/hosting.html#kurumsal" class="footer-link">Kurumsal Hosting</a>
              </div>
            </div>

            <!-- Sunucu Links -->
            <div class="footer-col">
              <h5>Sunucu</h5>
              <div class="footer-links">
                <a href="/server.html#vds" class="footer-link">VDS Sunucu</a>
                <a href="/server.html#cloud" class="footer-link">Cloud Sunucu</a>
                <a href="/server.html#vps" class="footer-link">VPS Paketleri</a>
                <a href="/server.html#dedicated" class="footer-link">Dedicated Server</a>
                <a href="/server.html#colocation" class="footer-link">Colocation</a>
                <a href="/server.html#yedekleme" class="footer-link">Yedekleme</a>
              </div>
            </div>

            <!-- Kurumsal Links -->
            <div class="footer-col">
              <h5>Kurumsal</h5>
              <div class="footer-links">
                <a href="/corporate.html" class="footer-link">Hakkımızda</a>
                <a href="/corporate.html#altyapi" class="footer-link">Altyapımız</a>
                <a href="/contact.html" class="footer-link">İletişim</a>
                <a href="/policies.html" class="footer-link">Hizmet Sözleşmesi</a>
                <a href="/policies.html#kvkk" class="footer-link">KVKK Aydınlatma</a>
                <a href="/domain.html" class="footer-link">Domain Sorgula</a>
              </div>
            </div>
          </div>
        </div>
      </div>

      <!-- Footer Bottom -->
      <div class="container">
        <div class="footer-bottom">
          <p class="footer-copy">© ${year} icroHOST Teknoloji A.Ş. Tüm hakları saklıdır.</p>
          <div class="footer-legal">
            <a href="/policies.html" class="footer-link">Gizlilik</a>
            <a href="/policies.html#kvkk" class="footer-link">KVKK</a>
            <a href="/policies.html#iade" class="footer-link">İade</a>
            <span style="color:var(--dark-border);">|</span>
            <span style="font-size:0.75rem; font-weight:600; letter-spacing:0.04em; color:var(--text-dark-muted);">VISA · MASTERCARD · AMEX</span>
          </div>
        </div>
      </div>
    `;

    document.body.appendChild(footer);
  }

  // ─── Main padding offset ──────────────────────────────
  function setMainPadding() {
    if (document.body.classList.contains('auth-split-page')) return;
    const main = document.querySelector('main');
    if (main) main.style.paddingTop = 'var(--header-h)';
  }

  // ─── Init ─────────────────────────────────────────────
  document.addEventListener('DOMContentLoaded', function () {
    renderHeader();
    renderFooter();
    setMainPadding();
  });

})();
