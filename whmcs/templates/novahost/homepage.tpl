{literal}
<style>

    /* Page-specific tweaks */

    /* Partners strip */
    .partners {
      padding: 3rem 0;
      background: var(--white);
      border-bottom: 1px solid var(--gray-200);
      border-top: 1px solid var(--gray-200);
    }

    .partners-label {
      font-size: 0.7rem;
      font-weight: 800;
      letter-spacing: 0.12em;
      text-transform: uppercase;
      color: var(--gray-500);
      text-align: center;
      margin-bottom: 1.5rem;
    }

    .partners-row {
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 3rem;
      flex-wrap: wrap;
    }

    .partner-logo {
      font-size: 1rem;
      font-weight: 800;
      color: var(--gray-400);
      letter-spacing: 0.02em;
      white-space: nowrap;
    }

    .onboarding-section {
      position: relative;
      padding: 6rem 0;
      background:
        radial-gradient(circle at top left, rgba(59, 130, 246, 0.18), transparent 34%),
        radial-gradient(circle at bottom right, rgba(16, 185, 129, 0.14), transparent 28%),
        linear-gradient(180deg, #0f172a 0%, #111827 100%);
      overflow: hidden;
    }

    .onboarding-section::before {
      content: "";
      position: absolute;
      inset: 0;
      background-image: linear-gradient(rgba(255, 255, 255, 0.04) 1px, transparent 1px),
        linear-gradient(90deg, rgba(255, 255, 255, 0.04) 1px, transparent 1px);
      background-size: 42px 42px;
      mask-image: radial-gradient(circle at center, black 35%, transparent 100%);
      pointer-events: none;
    }

    .onboarding-head {
      position: relative;
      z-index: 1;
      max-width: 720px;
      margin-bottom: 2.75rem;
    }

    .onboarding-head .section-title {
      color: #fff;
      max-width: 620px;
    }

    .onboarding-head .section-desc {
      color: rgba(255, 255, 255, 0.68);
    }

    .onboarding-grid {
      position: relative;
      z-index: 1;
      display: grid;
      grid-template-columns: repeat(4, minmax(0, 1fr));
      gap: 1.25rem;
      margin-bottom: 1.5rem;
    }

    .onboarding-card {
      min-height: 240px;
      padding: 1.5rem;
      border-radius: 1.5rem;
      border: 1px solid rgba(255, 255, 255, 0.08);
      background: rgba(255, 255, 255, 0.05);
      backdrop-filter: blur(10px);
      -webkit-backdrop-filter: blur(10px);
      display: flex;
      flex-direction: column;
      gap: 1rem;
      box-shadow: 0 18px 50px rgba(3, 7, 18, 0.22);
    }

    .onboarding-step {
      width: fit-content;
      padding: 0.4rem 0.75rem;
      border-radius: 999px;
      background: rgba(255, 255, 255, 0.08);
      color: rgba(255, 255, 255, 0.92);
      font-size: 0.72rem;
      font-weight: 800;
      letter-spacing: 0.08em;
      text-transform: uppercase;
    }

    .onboarding-card h3 {
      font-size: 1.25rem;
      font-weight: 800;
      color: #fff;
      letter-spacing: -0.03em;
      margin: 0;
    }

    .onboarding-card p {
      font-size: 0.95rem;
      line-height: 1.7;
      color: rgba(255, 255, 255, 0.68);
      margin: 0;
    }

    .onboarding-card strong {
      color: rgba(255, 255, 255, 0.98);
    }

    .onboarding-metric {
      margin-top: auto;
      padding-top: 1rem;
      border-top: 1px solid rgba(255, 255, 255, 0.08);
      font-size: 0.82rem;
      font-weight: 700;
      color: #93c5fd;
    }

    .onboarding-note {
      position: relative;
      z-index: 1;
      display: grid;
      grid-template-columns: repeat(3, minmax(0, 1fr));
      gap: 1rem;
    }

    .onboarding-note-item {
      padding: 1rem 1.125rem;
      border-radius: 1rem;
      border: 1px solid rgba(255, 255, 255, 0.08);
      background: rgba(255, 255, 255, 0.04);
      color: rgba(255, 255, 255, 0.8);
      font-size: 0.9rem;
      font-weight: 600;
    }

    .faq-section {
      padding-top: 1rem;
    }

    .faq-shell {
      display: grid;
      grid-template-columns: 420px minmax(0, 1fr);
      gap: 2rem;
      align-items: start;
    }

    .faq-intro {
      position: sticky;
      top: calc(var(--header-h) + 1.5rem);
    }

    .faq-list {
      display: flex;
      flex-direction: column;
      gap: 1rem;
    }

    .faq-item {
      border: 1px solid var(--gray-200);
      border-radius: 1.25rem;
      background: var(--white);
      box-shadow: 0 18px 45px rgba(15, 23, 42, 0.06);
      overflow: hidden;
    }

    .faq-item summary {
      list-style: none;
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 1rem;
      cursor: pointer;
      padding: 1.25rem 1.4rem;
      font-size: 1rem;
      font-weight: 800;
      color: var(--gray-900);
    }

    .faq-item summary::-webkit-details-marker {
      display: none;
    }

    .faq-item summary::after {
      content: "+";
      width: 2rem;
      height: 2rem;
      border-radius: 999px;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      background: var(--gray-100);
      color: var(--blue-500);
      font-size: 1.2rem;
      font-weight: 700;
      flex-shrink: 0;
      transition: transform 0.25s ease, background 0.25s ease;
    }

    .faq-item[open] summary::after {
      transform: rotate(45deg);
      background: rgba(0, 102, 255, 0.08);
    }

    .faq-answer {
      padding: 0 1.4rem 1.35rem;
      color: var(--gray-600);
      line-height: 1.75;
      max-width: 70ch;
    }

    .faq-answer p {
      margin: 0;
    }

    @media (max-width: 1100px) {
      .onboarding-grid {
        grid-template-columns: repeat(2, minmax(0, 1fr));
      }

      .onboarding-note {
        grid-template-columns: 1fr;
      }

      .faq-shell {
        grid-template-columns: 1fr;
      }

      .faq-intro {
        position: static;
      }
    }

    @media (max-width: 768px) {
      .onboarding-grid {
        grid-template-columns: 1fr;
      }

      .onboarding-card {
        min-height: unset;
      }

      .faq-item summary {
        font-size: 0.95rem;
        padding: 1.1rem 1.1rem;
      }

      .faq-answer {
        padding: 0 1.1rem 1.15rem;
      }
    }
  
</style>
{/literal}


    <!-- ═══ HERO ═══ -->
    <section class="hero">
      <div class="container">
        <div class="hero-grid">

          <!-- Left: Content -->
          <div class="hero-content">
            <div class="hero-badge">
              <span class="hero-badge-icon"><svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/></svg></span>
              Kurumsal Düzey Bulut Altyapısı
            </div>

            <h1 class="hero-title">
              İşletmeniz İçin<br>
              <span class="text-highlight">Güvenilir</span> Altyapı
            </h1>

            <p class="hero-desc">
              Yüksek erişilebilirlik, maksimum performans ve üst düzey veri güvenliği standartlarıyla donatılmış yeni nesil sunucu çözümleriyle tanışın.
            </p>

            <div class="hero-actions">
              <a href="corporate.php" class="btn btn-primary btn-xl">Çözümleri Keşfet</a>
              <a href="contact.php" class="btn btn-outline-light btn-xl">Satış Ekibiyle Görüşün</a>
            </div>

            <div class="hero-stats-mini">
              <div class="hs-item">
                <span class="hs-val">99.9%</span>
                <span class="hs-lbl">SLA Garantisi</span>
              </div>
              <div class="hs-divider"></div>
              <div class="hs-item">
                <span class="hs-val">Tier III</span>
                <span class="hs-lbl">Veri Merkezi</span>
              </div>
              <div class="hs-divider"></div>
              <div class="hs-item">
                <span class="hs-val">7/24</span>
                <span class="hs-lbl">Teknik Destek</span>
              </div>
            </div>
          </div>

          <!-- Right: Visual Showcase -->
          <div class="hero-visual">
            <div class="domain-panel-mockup">
              <div class="dp-header">
                <div class="dp-dots"><span></span><span></span><span></span></div>
                <div class="dp-title">Domain Yönetim Paneli</div>
              </div>
              <div class="dp-body">
                <div class="dp-grid">
                  <div class="dp-item">
                    <div class="dp-icon" style="color: #f59e0b;">
                      <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="2" y="2" width="20" height="8" rx="2" y="14"/></svg>
                    </div>
                    <div class="dp-text">DNS Yönetimi</div>
                  </div>
                  <div class="dp-item">
                    <div class="dp-icon" style="color: #8b5cf6;">
                      <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M17.94 17.94A10.07 10.07 0 0 1 12 20c-7 0-11-8-11-8a18.45 18.45 0 0 1 5.06-5.94M9.9 4.24A9.12 9.12 0 0 1 12 4c7 0 11 8 11 8a18.5 18.5 0 0 1-2.16 3.19m-6.72-1.07a3 3 0 1 1-4.24-4.24"/><line x1="1" y1="1" x2="23" y2="23"/></svg>
                    </div>
                    <div class="dp-text">WHOIS Gizleme</div>
                  </div>
                  <div class="dp-item">
                    <div class="dp-icon" style="color: #10b981;">
                      <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="16 3 21 3 21 8"/><line x1="4" y1="20" x2="21" y2="3"/><polyline points="21 16 21 21 16 21"/><line x1="15" y1="15" x2="21" y2="21"/><line x1="4" y1="4" x2="9" y2="9"/></svg>
                    </div>
                    <div class="dp-text">Transfer</div>
                  </div>
                  <div class="dp-item">
                    <div class="dp-icon" style="color: #06b6d4;">
                      <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"/><line x1="2" y1="12" x2="22" y2="12"/><path d="M12 2a15.3 15.3 0 0 1 4 10 15.3 15.3 0 0 1-4 10 15.3 15.3 0 0 1-4-10 15.3 15.3 0 0 1 4-10z"/></svg>
                    </div>
                    <div class="dp-text">Nameserver</div>
                  </div>
                  <div class="dp-item">
                    <div class="dp-icon" style="color: #ef4444;">
                      <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="11" width="18" height="11" rx="2" ry="2"/><path d="M7 11V7a5 5 0 0 1 10 0v4"/></svg>
                    </div>
                    <div class="dp-text">Kilit Durumu</div>
                  </div>
                  <div class="dp-item">
                    <div class="dp-icon" style="color: #f97316;">
                      <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="23 4 23 10 17 10"/><polyline points="1 20 1 14 7 14"/><path d="M3.51 9a9 9 0 0 1 14.85-3.36L23 10M1 14l4.64 4.36A9 9 0 0 0 20.49 15"/></svg>
                    </div>
                    <div class="dp-text">Yenileme</div>
                  </div>
                </div>
              </div>
            </div>

          </div>
        </div>
      </div>

    </section>

    <!-- Partners Bar -->
    <div class="partners">
      <div class="container">
        <p class="partners-label">Güvenilen markalar altyapımızı tercih ediyor</p>
        <div class="partners-row">
          <span class="partner-logo">GARANTI BBVA</span>
          <span class="partner-logo">TURKCELL</span>
          <span class="partner-logo">HEPSIBURADA</span>
          <span class="partner-logo">AKBANK</span>
          <span class="partner-logo">TRENDYOL</span>
          <span class="partner-logo">VODAFONE</span>
        </div>
      </div>
    </div>

    <!-- ═══ STATS ═══ -->
    <section class="stats-bar">
      <div class="container">
        <div class="stats-grid">
          <div class="stat-card">
            <div class="stat-icon"><svg width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg></div>
            <div class="stat-value" data-count="100000">0</div>
            <div class="stat-label">Aktif Müşteri</div>
          </div>
          <div class="stat-card">
            <div class="stat-icon"><svg width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="22 12 18 12 15 21 9 3 6 12 2 12"/></svg></div>
            <div class="stat-value" data-count="99.9">0</div>
            <div class="stat-label">Uptime SLA</div>
          </div>
          <div class="stat-card">
            <div class="stat-icon"><svg width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"/><polyline points="22 4 12 14.01 9 11.01"/></svg></div>
            <div class="stat-value" data-count="20">0</div>
            <div class="stat-label">Yıllık Tecrübe</div>
          </div>
          <div class="stat-card">
            <div class="stat-icon"><svg width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M3 18v-6a9 9 0 0 1 18 0v6"/><path d="M21 19a2 2 0 0 1-2 2h-1a2 2 0 0 1-2-2v-3a2 2 0 0 1 2-2h3zM3 19a2 2 0 0 0 2 2h1a2 2 0 0 0 2-2v-3a2 2 0 0 0-2-2H3z"/></svg></div>
            <div class="stat-value" data-count="24">0</div>
            <div class="stat-label">7/24 Destek</div>
          </div>
        </div>
      </div>
    </section>

    <!-- ═══ SERVICES ═══ -->
    <section class="section" id="hizmetler">
      <div class="container">
        <div class="services-header">
          <span class="label-text">Hizmetlerimiz</span>
          <h2 class="section-title">Uçtan uca bilişim çözümleri</h2>
          <p class="section-desc">İhtiyacınız olan tüm altyapı hizmetleri, kurumsal standartlarda tek bir platformda.
          </p>
        </div>

        <div class="services-grid">

          <div class="service-card sc-indigo">
            <div class="service-card-header">
              <div class="icon-box icon-box-md ib-indigo">
                <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5">
                  <rect x="2" y="2" width="20" height="8" rx="2" />
                  <rect x="2" y="14" width="20" height="8" rx="2" />
                  <circle cx="6" cy="6" r="1" fill="currentColor" />
                  <circle cx="6" cy="18" r="1" fill="currentColor" />
                </svg>
              </div>
              <div class="service-card-price">başlangıç <strong>₺29/ay</strong></div>
            </div>
            <h3>Web Hosting</h3>
            <p>LiteSpeed altyapılı, NVMe SSD diskli kurumsal hosting paketleri. cPanel ile kolay yönetim.</p>
            <a href="hosting.php" class="service-card-link">
              İncele
              <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3">
                <line x1="5" y1="12" x2="19" y2="12" />
                <polyline points="12 5 19 12 12 19" />
              </svg>
            </a>
          </div>

          <div class="service-card sc-cyan">
            <div class="service-card-header">
              <div class="icon-box icon-box-md ib-cyan">
                <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5">
                  <path
                    d="M17.5 19c.7 0 1.3-.2 1.8-.7.5-.5.7-1.1.7-1.8 0-1.5-1.2-2.8-2.8-3-.3-1.8-1.8-3.2-3.6-3.5-2.2-.4-4.3 1.1-4.8 3.2-.5-.1-1-.2-1.5-.2-2.2 0-4 1.8-4 4s1.8 4 4 4h10z" />
                </svg>
              </div>
              <div class="service-card-price">başlangıç <strong>₺199/ay</strong></div>
            </div>
            <h3>Cloud Sunucu</h3>
            <p>Saniyelik faturalama, anlık ölçeklenebilir bulut sunucu çözümleri. Yüksek erişilebilirlik.</p>
            <a href="server.php#cloud" class="service-card-link">
              İncele
              <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3">
                <line x1="5" y1="12" x2="19" y2="12" />
                <polyline points="12 5 19 12 12 19" />
              </svg>
            </a>
          </div>

          <div class="service-card sc-purple">
            <div class="service-card-header">
              <div class="icon-box icon-box-md ib-purple">
                <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5">
                  <rect x="2" y="2" width="20" height="20" rx="2" />
                  <rect x="7" y="7" width="10" height="10" rx="1" />
                  <path d="M2 12h5M17 12h5M12 2v5M12 17v5" />
                </svg>
              </div>
              <div class="service-card-price">başlangıç <strong>₺2.499/ay</strong></div>
            </div>
            <h3>Dedicated Server</h3>
            <p>Tüm donanım kaynakları size özel, izole fiziksel sunucular. Root erişim, tam kontrol.</p>
            <a href="server.php#dedicated" class="service-card-link">
              İncele
              <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3">
                <line x1="5" y1="12" x2="19" y2="12" />
                <polyline points="12 5 19 12 12 19" />
              </svg>
            </a>
          </div>

          <div class="service-card sc-green">
            <div class="service-card-header">
              <div class="icon-box icon-box-md ib-green">
                <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5">
                  <circle cx="12" cy="12" r="10" />
                  <line x1="2" y1="12" x2="22" y2="12" />
                  <path
                    d="M12 2a15.3 15.3 0 0 1 4 10 15.3 15.3 0 0 1-4 10 15.3 15.3 0 0 1-4-10 15.3 15.3 0 0 1 4-10z" />
                </svg>
              </div>
              <div class="service-card-price">başlangıç <strong>₺99/yıl</strong></div>
            </div>
            <h3>Domain Tescil</h3>
            <p>.com.tr, .com, .net dahil 500+ uzantıda alan adı tescili. Anında aktif, ücretsiz DNS.</p>
            <a href="domain.php" class="service-card-link">
              İncele
              <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3">
                <line x1="5" y1="12" x2="19" y2="12" />
                <polyline points="12 5 19 12 12 19" />
              </svg>
            </a>
          </div>

          <div class="service-card sc-rose">
            <div class="service-card-header">
              <div class="icon-box icon-box-md ib-rose">
                <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5">
                  <path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z" />
                  <polyline points="22,6 12,13 2,6" />
                </svg>
              </div>
              <div class="service-card-price">başlangıç <strong>₺19/ay</strong></div>
            </div>
            <h3>Kurumsal E-Posta</h3>
            <p>Anti-spam korumalı, %100 inbox garantili e-posta barındırma. Microsoft 365 entegrasyonu.</p>
            <a href="email-services.php" class="service-card-link">
              İncele
              <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3">
                <line x1="5" y1="12" x2="19" y2="12" />
                <polyline points="12 5 19 12 12 19" />
              </svg>
            </a>
          </div>

          <div class="service-card sc-orange">
            <div class="service-card-header">
              <div class="icon-box icon-box-md ib-orange">
                <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5">
                  <polygon points="13 2 3 14 12 14 11 22 21 10 12 10 13 2" />
                </svg>
              </div>
              <div class="service-card-price">başlangıç <strong>₺149/ay</strong></div>
            </div>
            <h3>Kurumsal Hosting</h3>
            <p>Yüksek e-posta kotası, paylaşımsız CPU ve özel destek. Büyük kurumlar için tasarlandı.</p>
            <a href="hosting.php#kurumsal" class="service-card-link">
              İncele
              <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3">
                <line x1="5" y1="12" x2="19" y2="12" />
                <polyline points="12 5 19 12 12 19" />
              </svg>
            </a>
          </div>

        </div>
      </div>
    </section>

    <!-- ═══ INFRASTRUCTURE ═══ -->
    <section class="infra-section" id="altyapi">
      <div class="container">
        <div class="infra-grid">
          <!-- Image -->
          <div class="infra-img-wrap">
            <img
              src="https://sunucucozumleri.com/blog/wp-content/uploads/2024/09/Bulut-Sunucu-mu-Fiziksel-Sunucu-mu-Hangisini-Tercih-Etmelisiniz.jpg"
              alt="Tier III Veri Merkezi" loading="lazy">
            <div class="infra-status">
              <div class="infra-status-icon">
                <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5">
                  <path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z" />
                </svg>
              </div>
              <div>
                <h6>Tier III Veri Merkezi</h6>
                <p>Tüm sistemler operasyonel · 99.998% Uptime (son 30 gün)</p>
              </div>
            </div>
          </div>

          <!-- Content -->
          <div class="infra-content">
            <span class="label-text">Altyapımız</span>
            <h2 class="section-title" style="max-width:480px;">Tier III standartlarında veri merkezi mimarisi</h2>
            <p class="section-desc">
              Tüm donanımlarımız Türkiye'nin en güvenli veri merkezlerinde, N+1 yedekli enerji
              ve iklimlendirme sistemleri ile barındırılır.
            </p>

            <div class="check-grid">
              <div class="check-item">
                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3">
                  <polyline points="20 6 9 17 4 12" />
                </svg>
                Tam yedekli %99.9 Uptime garantili network altyapısı
              </div>
              <div class="check-item">
                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3">
                  <polyline points="20 6 9 17 4 12" />
                </svg>
                7/24 Proaktif sunucu ve network izleme (NOC)
              </div>
              <div class="check-item">
                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3">
                  <polyline points="20 6 9 17 4 12" />
                </svg>
                Donanımsal DDoS koruması (40 Gbps+ filtreleme)
              </div>
              <div class="check-item">
                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3">
                  <polyline points="20 6 9 17 4 12" />
                </svg>
                Felaket kurtarma ve otomatik uzak yedekleme
              </div>
              <div class="check-item">
                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3">
                  <polyline points="20 6 9 17 4 12" />
                </svg>
                Tier III standartlarında veri merkezi mimarisi
              </div>
              <div class="check-item">
                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3">
                  <polyline points="20 6 9 17 4 12" />
                </svg>
                ISO 27001 sertifikalı bilgi güvenliği yönetimi
              </div>
            </div>

            <a href="corporate.php#altyapi" class="btn btn-primary">
              Altyapımızı keşfedin
              <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5">
                <line x1="5" y1="12" x2="19" y2="12" />
                <polyline points="12 5 19 12 12 19" />
              </svg>
            </a>
          </div>
        </div>
      </div>
    </section>

    <!-- ═══ ONBOARDING ═══ -->
    <section class="onboarding-section">
      <div class="container">
        <div class="onboarding-head">
          <span class="label-text">Geçiş Süreci</span>
          <h2 class="section-title">icroHOST'a geçiş 4 net adımda tamamlanır</h2>
          <p class="section-desc">
            Hosting, sunucu veya e-posta taşıma süreçlerini teknik ekibimiz planlar, uygular ve yayına aldıktan sonra
            birlikte doğrular. Siz işinize odaklanırsınız.
          </p>
        </div>

        <div class="onboarding-grid">
          <div class="onboarding-card">
            <div class="onboarding-step">01 · Analiz</div>
            <h3>Mevcut yapıyı çıkarıyoruz</h3>
            <p>Alan adı, DNS, e-posta, veritabanı ve uygulama bağımlılıklarını tek tek inceleyip <strong>riskli
                noktaları önceden</strong> tespit ediyoruz.</p>
            <div class="onboarding-metric">Ortalama ön analiz süresi: 30-60 dakika</div>
          </div>

          <div class="onboarding-card">
            <div class="onboarding-step">02 · Planlama</div>
            <h3>Kesintisiz geçiş takvimi hazırlıyoruz</h3>
            <p>Düşük trafik saatine göre taşıma penceresi oluşturuyor, TTL ayarlarını düzenliyor ve ihtiyaç varsa
              <strong>geçici paralel yayın</strong> senaryosu kuruyoruz.</p>
            <div class="onboarding-metric">İş yüküne göre özel geçiş planı</div>
          </div>

          <div class="onboarding-card">
            <div class="onboarding-step">03 · Taşıma</div>
            <h3>Verileri güvenli şekilde aktarıyoruz</h3>
            <p>Dosyalar, veritabanları, SSL sertifikaları ve e-postalar kontrollü biçimde yeni altyapıya taşınıyor;
              son senkron ile farklar kapatılıyor.</p>
            <div class="onboarding-metric">Ücretsiz taşıma desteği dahil</div>
          </div>

          <div class="onboarding-card">
            <div class="onboarding-step">04 · İzleme</div>
            <h3>Yayına aldıktan sonra takip ediyoruz</h3>
            <p>Geçiş sonrası servisler, loglar ve kaynak kullanımı NOC ekibimiz tarafından izleniyor. İlk saatlerde
              <strong>aktif doğrulama</strong> yaparak süreci kapatıyoruz.</p>
            <div class="onboarding-metric">7/24 operasyon takibi ve hızlı müdahale</div>
          </div>
        </div>

        <div class="onboarding-note">
          <div class="onboarding-note-item">cPanel, Plesk, özel VPS ve Dedicated yapılar için taşıma desteği</div>
          <div class="onboarding-note-item">DNS, SSL ve e-posta yönlendirmeleri aynı ekip tarafından koordine edilir
          </div>
          <div class="onboarding-note-item">Kurulum sonrası performans ve güvenlik önerileri ayrıca paylaşılır</div>
        </div>
      </div>
    </section>

    <!-- ═══ TESTIMONIALS ═══ -->
    <section class="testimonials-section">
      <div class="container">
        <div class="testimonials-header">
          <span class="label-text">Referanslar</span>
          <h2 class="section-title">100.000'den fazla işletme bize güveniyor</h2>
          <div class="rating-block">
            <div class="rating-stars">★★★★★</div>
            <div class="rating-text">4.9 / 5.0 — 12.480 değerlendirme</div>
          </div>
        </div>

        <div class="testimonials-grid">

          <div class="testimonial-card">
            <div class="t-stars">★★★★★</div>
            <p class="t-quote">"Migrasyonu sıfır kesintiyle tamamladılar. Performans gerçekten kurumsal düzeyde. Önceki
              providerimizle yaşadığımız sorunları unuttuk."</p>
            <div class="t-author">
              <div class="t-avatar" style="background:var(--indigo);">M</div>
              <div>
                <div class="t-name">Mehmet Y.</div>
                <div class="t-role">CTO, FinTech A.Ş.</div>
              </div>
            </div>
          </div>

          <div class="testimonial-card">
            <div class="t-stars">★★★★★</div>
            <p class="t-quote">"Black Friday trafiğini kaldırdılar. Destek ekibi her an yanımızda oldu. 100K eş zamanlı
              kullanıcıda bile yavaşlama yaşamadık."</p>
            <div class="t-author">
              <div class="t-avatar" style="background:var(--cyan);">A</div>
              <div>
                <div class="t-name">Ayşe K.</div>
                <div class="t-role">E-Ticaret Müdürü</div>
              </div>
            </div>
          </div>

          <div class="testimonial-card">
            <div class="t-stars">★★★★★</div>
            <p class="t-quote">"Cloud panelleri çok pratik. Dakikalar içinde sunucu ölçekleyebiliyoruz. Fiyat-performans
              oranı sektörün en iyisi."</p>
            <div class="t-author">
              <div class="t-avatar" style="background:var(--purple);">B</div>
              <div>
                <div class="t-name">Burak T.</div>
                <div class="t-role">Yazılım Direktörü</div>
              </div>
            </div>
          </div>

        </div>

        <!-- Trust bar -->
        <div class="trust-bar">
          <div class="trust-item">
            <div class="icon"><svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="#4f46e5"
                stroke-width="2.5">
                <path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z" />
              </svg></div>
            <div>
              <h6>ISO 27001</h6>
              <p>Sertifikalı altyapı</p>
            </div>
          </div>
          <div class="trust-item">
            <div class="icon"><svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="#06b6d4"
                stroke-width="2.5">
                <path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2" />
                <circle cx="9" cy="7" r="4" />
                <path d="M23 21v-2a4 4 0 0 0-3-3.87" />
                <path d="M16 3.13a4 4 0 0 1 0 7.75" />
              </svg></div>
            <div>
              <h6>100K+ Müşteri</h6>
              <p>Tüm Türkiye'de</p>
            </div>
          </div>
          <div class="trust-item">
            <div class="icon"><svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="#10b981"
                stroke-width="2.5">
                <polyline points="22 12 18 12 15 21 9 3 6 12 2 12" />
              </svg></div>
            <div>
              <h6>%99.9 SLA</h6>
              <p>Uptime Garantisi</p>
            </div>
          </div>
          <div class="trust-item">
            <div class="icon"><svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="#f59e0b"
                stroke-width="2.5">
                <path d="M3 18v-6a9 9 0 0 1 18 0v6" />
                <path
                  d="M21 19a2 2 0 0 1-2 2h-1a2 2 0 0 1-2-2v-3a2 2 0 0 1 2-2h3zM3 19a2 2 0 0 0 2 2h1a2 2 0 0 0 2-2v-3a2 2 0 0 0-2-2H3z" />
              </svg></div>
            <div>
              <h6>7/24 Destek</h6>
              <p>Türkçe ekip</p>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- ═══ FAQ ═══ -->
    <section class="section faq-section" id="sss">
      <div class="container">
        <div class="faq-shell">
          <div class="faq-intro">
            <span class="label-text">Sık Sorulanlar</span>
            <h2 class="section-title">Karar vermeden önce en çok sorulanlar</h2>
            <p class="section-desc">
              Altyapı, taşıma, destek ve güvenlik tarafında işletmelerin en çok merak ettiği başlıkları tek yerde
              topladık.
            </p>
            <a href="contact.php" class="btn btn-primary">Uzman ekiple görüş</a>
          </div>

          <div class="faq-list">
            <details class="faq-item" open>
              <summary>Taşıma işlemi sırasında kesinti yaşanır mı?</summary>
              <div class="faq-answer">
                <p>Doğru planlanan taşımalarda kesinti minimum seviyede tutulur. Çoğu web sitesi ve e-posta taşıması,
                  TTL yönetimi ve son senkron ile kullanıcı fark etmeyecek şekilde tamamlanır.</p>
              </div>
            </details>

            <details class="faq-item">
              <summary>Hangi projeler için cloud, hangi projeler için dedicated önerirsiniz?</summary>
              <div class="faq-answer">
                <p>Değişken trafik, hızlı ölçeklenme ve çevik yönetim gerekiyorsa cloud daha uygundur. Kaynağın tamamen
                  size ayrılması, yüksek I/O veya özel güvenlik gereksinimleri varsa dedicated sunucu daha doğru olur.</p>
              </div>
            </details>

            <details class="faq-item">
              <summary>Destek ekibine hangi saatlerde ulaşabilirim?</summary>
              <div class="faq-answer">
                <p>NOC ve destek operasyonumuz 7/24 çalışır. Kritik servis kesintileri, network problemleri ve erişim
                  sorunları için tüm gün müdahale sağlanır; ticari talepler ise mesai saatlerinde hızla yanıtlanır.</p>
              </div>
            </details>

            <details class="faq-item">
              <summary>Yedekleme hizmeti tüm paketlerde var mı?</summary>
              <div class="faq-answer">
                <p>Paket tipine göre periyot ve saklama süresi değişir. Kurumsal projelerde uzak lokasyon yedeği,
                  snapshot ve özel retention politikaları ayrıca tanımlanabilir.</p>
              </div>
            </details>

            <details class="faq-item">
              <summary>Sunucumu Türkiye lokasyonunda mı barındırıyorsunuz?</summary>
              <div class="faq-answer">
                <p>Evet, ana servislerimiz Türkiye lokasyonlu veri merkezlerinde çalışır. Gecikme hassasiyeti yüksek
                  uygulamalar için bu yapı özellikle finans, e-ticaret ve kurumsal ERP projelerinde avantaj sağlar.</p>
              </div>
            </details>

            <details class="faq-item">
              <summary>İlk kurulum ve güvenlik optimizasyonunda destek veriyor musunuz?</summary>
              <div class="faq-answer">
                <p>Evet. Hizmet tipine göre işletim sistemi kurulumu, temel güvenlik sıkılaştırması, firewall, panel
                  kurulumu ve performans önerileri konusunda başlangıç desteği sağlıyoruz.</p>
              </div>
            </details>
          </div>
        </div>
      </div>
    </section>

    <!-- ═══ CTA ═══ -->
    <section class="cta-section">
      <div class="cta-inner">
        <h2 class="cta-title">Projelerinizi icroHOST güvencesiyle taşıyın</h2>
        <p class="cta-desc">Uzman ekibimiz mevcut sitenizi veya sunucunuzu sıfır kesintiyle ücretsiz taşır. Bugün
          başlayın.</p>
        <div class="cta-btns">
          <a href="register.php" class="btn btn-white btn-lg">Hemen Başla →</a>
          <a href="contact.php" class="btn btn-outline-white btn-lg">Müşteri temsilcisine ulaş</a>
        </div>
      </div>
    </section>

  