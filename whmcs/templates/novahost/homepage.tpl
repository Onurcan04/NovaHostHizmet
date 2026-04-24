<section class="hero">
    <div class="container">
        <div class="hero-grid">
            <div class="hero-content">
                <div class="hero-badge">
                    <div class="hero-badge-dot"></div>
                    WHMCS ile entegre kurumsal hosting deneyimi
                </div>

                <h1 class="hero-title">
                    Kurumsal altyapı.<br>
                    <span class="grad">Tek panelde</span> tam kontrol.
                </h1>

                <p class="hero-desc">
                    NovaHost’un pazarlama sitesi, sipariş akışı ve müşteri alanı artık tek marka dili altında.
                    Hosting, sunucu, domain ve destek süreçlerini WHMCS üzerinden güvenle yönetin.
                </p>

                <div class="hero-cta">
                    <a href="{$WEB_ROOT}/cart.php" class="btn btn-primary btn-lg">
                        Paketleri İncele
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5">
                            <line x1="5" y1="12" x2="19" y2="12" />
                            <polyline points="12 5 19 12 12 19" />
                        </svg>
                    </a>
                    <a href="/corporate.html#altyapi" class="btn btn-ghost-dark btn-lg">Altyapımız</a>
                </div>

                <div class="hero-features">
                    <div class="hero-feat-item"><div class="dot" style="background:#f97316;"></div>⚡ %99.9 Uptime</div>
                    <div class="hero-feat-item"><div class="dot" style="background:#10b981;"></div>🛡 DDoS Koruması</div>
                    <div class="hero-feat-item"><div class="dot" style="background:#06b6d4;"></div>🚀 NVMe SSD</div>
                    <div class="hero-feat-item"><div class="dot" style="background:#ef4444;"></div>📍 TR Lokasyon</div>
                </div>
            </div>

            <div class="hero-card fade-in fade-in-delay-2">
                <div class="hero-card-label">
                    <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3">
                        <circle cx="12" cy="12" r="10" />
                        <line x1="2" y1="12" x2="22" y2="12" />
                        <path d="M12 2a15.3 15.3 0 0 1 4 10 15.3 15.3 0 0 1-4 10 15.3 15.3 0 0 1-4-10 15.3 15.3 0 0 1 4-10z" />
                    </svg>
                    Hızlı Domain Sorgulama
                </div>
                <h2 class="hero-card-title">İşletmenizin adını güvene alın</h2>

                <form method="post" action="domainchecker.php">
                    <div class="search-box">
                        <input type="text" name="domain" placeholder="sirketinizin-adi" autocapitalize="none">
                        <button type="submit" class="{$captcha->getButtonClass($captchaForm)}">Sorgula</button>
                    </div>
                </form>

                <div class="tld-grid">
                    <div class="tld-item">
                        <div class="tld-ext">.com.tr</div>
                        <div class="tld-price">Kurumsal tescil</div>
                    </div>
                    <div class="tld-item">
                        <div class="tld-ext">.com</div>
                        <div class="tld-price">Global görünürlük</div>
                    </div>
                    <div class="tld-item">
                        <div class="tld-ext">.net</div>
                        <div class="tld-price">Teknik projeler</div>
                    </div>
                    <div class="tld-item">
                        <div class="tld-ext">.org</div>
                        <div class="tld-price">Kurumsal itibar</div>
                    </div>
                </div>

                <div class="hero-cta" style="margin-top:1.25rem;">
                    {if $registerdomainenabled}
                        <a href="{$WEB_ROOT}/cart.php?a=add&domain=register" class="btn btn-primary">Domain Kaydet</a>
                    {/if}
                    {if $transferdomainenabled}
                        <a href="{$WEB_ROOT}/cart.php?a=add&domain=transfer" class="btn btn-outline">Transfer Et</a>
                    {/if}
                </div>
            </div>
        </div>
    </div>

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
</section>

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

<section class="section" id="hizmetler">
    <div class="container">
        <div class="services-header">
            <span class="label-text">Hizmetlerimiz</span>
            <h2 class="section-title">WHMCS ile sunulan ana servis grupları</h2>
            <p class="section-desc">Siparişe açtığınız ürün grupları burada tek tasarım diliyle sergilenir. Böylece pazarlama ile sipariş akışı arasında kopukluk kalmaz.</p>
        </div>

        <div class="services-grid">
            {foreach $productGroups as $productGroup}
                {assign var=serviceClass value='sc-indigo'}
                {assign var=iconClass value='ib-indigo'}
                {if $productGroup@iteration % 6 == 2}
                    {assign var=serviceClass value='sc-cyan'}
                    {assign var=iconClass value='ib-cyan'}
                {elseif $productGroup@iteration % 6 == 3}
                    {assign var=serviceClass value='sc-purple'}
                    {assign var=iconClass value='ib-purple'}
                {elseif $productGroup@iteration % 6 == 4}
                    {assign var=serviceClass value='sc-green'}
                    {assign var=iconClass value='ib-green'}
                {elseif $productGroup@iteration % 6 == 5}
                    {assign var=serviceClass value='sc-rose'}
                    {assign var=iconClass value='ib-rose'}
                {elseif $productGroup@iteration % 6 == 0}
                    {assign var=serviceClass value='sc-orange'}
                    {assign var=iconClass value='ib-orange'}
                {/if}
                <div class="service-card {$serviceClass}">
                    <div class="service-card-header">
                        <div class="icon-box icon-box-md {$iconClass}">
                            <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5">
                                <rect x="2" y="2" width="20" height="8" rx="2" />
                                <rect x="2" y="14" width="20" height="8" rx="2" />
                            </svg>
                        </div>
                        <div class="service-card-price">ürün grubu <strong>WHMCS</strong></div>
                    </div>
                    <h3>{$productGroup->name}</h3>
                    <p>{if $productGroup->tagline}{$productGroup->tagline}{else}Kurumsal standartlarda siparişe açılmış NovaHost hizmet grubu.{/if}</p>
                    <a href="{$productGroup->getRoutePath()}" class="service-card-link">
                        İncele
                        <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3">
                            <line x1="5" y1="12" x2="19" y2="12" />
                            <polyline points="12 5 19 12 12 19" />
                        </svg>
                    </a>
                </div>
            {/foreach}

            {if $registerdomainenabled}
                <div class="service-card sc-green">
                    <div class="service-card-header">
                        <div class="icon-box icon-box-md ib-green">
                            <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5">
                                <circle cx="12" cy="12" r="10" />
                                <line x1="2" y1="12" x2="22" y2="12" />
                                <path d="M12 2a15.3 15.3 0 0 1 4 10 15.3 15.3 0 0 1-4 10 15.3 15.3 0 0 1-4-10 15.3 15.3 0 0 1 4-10z" />
                            </svg>
                        </div>
                        <div class="service-card-price">ek hizmet <strong>Domain</strong></div>
                    </div>
                    <h3>Domain Tescil</h3>
                    <p>WHMCS domain akışına entegre arama, kayıt ve transfer ekranlarını tek marka diliyle yönetin.</p>
                    <a href="{$WEB_ROOT}/cart.php?a=add&domain=register" class="service-card-link">
                        İncele
                        <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3">
                            <line x1="5" y1="12" x2="19" y2="12" />
                            <polyline points="12 5 19 12 12 19" />
                        </svg>
                    </a>
                </div>
            {/if}
        </div>
    </div>
</section>

<section class="infra-section" id="altyapi">
    <div class="container">
        <div class="infra-grid">
            <div class="infra-img-wrap">
                <img src="https://sunucucozumleri.com/blog/wp-content/uploads/2024/09/Bulut-Sunucu-mu-Fiziksel-Sunucu-mu-Hangisini-Tercih-Etmelisiniz.jpg" alt="Tier III Veri Merkezi" loading="lazy">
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

            <div class="infra-content">
                <span class="label-text">Altyapımız</span>
                <h2 class="section-title" style="max-width:480px;">Tier III standartlarında veri merkezi mimarisi</h2>
                <p class="section-desc">
                    Tüm donanımlarımız Türkiye'nin en güvenli veri merkezlerinde, N+1 yedekli enerji ve iklimlendirme sistemleri ile barındırılır.
                </p>

                <div class="check-grid">
                    <div class="check-item"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3"><polyline points="20 6 9 17 4 12" /></svg>Tam yedekli %99.9 Uptime garantili network altyapısı</div>
                    <div class="check-item"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3"><polyline points="20 6 9 17 4 12" /></svg>7/24 Proaktif sunucu ve network izleme (NOC)</div>
                    <div class="check-item"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3"><polyline points="20 6 9 17 4 12" /></svg>Donanımsal DDoS koruması (40 Gbps+ filtreleme)</div>
                    <div class="check-item"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3"><polyline points="20 6 9 17 4 12" /></svg>Felaket kurtarma ve otomatik uzak yedekleme</div>
                    <div class="check-item"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3"><polyline points="20 6 9 17 4 12" /></svg>Tier III standartlarında veri merkezi mimarisi</div>
                    <div class="check-item"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3"><polyline points="20 6 9 17 4 12" /></svg>ISO 27001 sertifikalı bilgi güvenliği yönetimi</div>
                </div>

                <a href="/corporate.html#altyapi" class="btn btn-primary">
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

<section class="onboarding-section">
    <div class="container">
        <div class="onboarding-head">
            <span class="label-text">Geçiş Süreci</span>
            <h2 class="section-title">NovaHost'a geçiş 4 net adımda tamamlanır</h2>
            <p class="section-desc">
                Hosting, sunucu veya e-posta taşıma süreçlerini teknik ekibimiz planlar, uygular ve yayına aldıktan sonra birlikte doğrular.
            </p>
        </div>

        <div class="onboarding-grid">
            <div class="onboarding-card">
                <div class="onboarding-step">01 · Analiz</div>
                <h3>Mevcut yapıyı çıkarıyoruz</h3>
                <p>Alan adı, DNS, e-posta, veritabanı ve uygulama bağımlılıklarını tek tek inceleyip <strong>riskli noktaları önceden</strong> tespit ediyoruz.</p>
                <div class="onboarding-metric">Ortalama ön analiz süresi: 30-60 dakika</div>
            </div>
            <div class="onboarding-card">
                <div class="onboarding-step">02 · Planlama</div>
                <h3>Kesintisiz geçiş takvimi hazırlıyoruz</h3>
                <p>Düşük trafik saatine göre taşıma penceresi oluşturuyor, TTL ayarlarını düzenliyor ve ihtiyaç varsa <strong>geçici paralel yayın</strong> senaryosu kuruyoruz.</p>
                <div class="onboarding-metric">İş yüküne göre özel geçiş planı</div>
            </div>
            <div class="onboarding-card">
                <div class="onboarding-step">03 · Taşıma</div>
                <h3>Verileri güvenli şekilde aktarıyoruz</h3>
                <p>Dosyalar, veritabanları, SSL sertifikaları ve e-postalar kontrollü biçimde yeni altyapıya taşınıyor; son senkron ile farklar kapatılıyor.</p>
                <div class="onboarding-metric">Ücretsiz taşıma desteği dahil</div>
            </div>
            <div class="onboarding-card">
                <div class="onboarding-step">04 · İzleme</div>
                <h3>Yayına aldıktan sonra takip ediyoruz</h3>
                <p>Geçiş sonrası servisler, loglar ve kaynak kullanımı NOC ekibimiz tarafından izleniyor. İlk saatlerde <strong>aktif doğrulama</strong> yaparak süreci kapatıyoruz.</p>
                <div class="onboarding-metric">7/24 operasyon takibi ve hızlı müdahale</div>
            </div>
        </div>

        <div class="onboarding-note">
            <div class="onboarding-note-item">cPanel, Plesk, VPS ve Dedicated yapılar için ücretsiz taşıma desteği</div>
            <div class="onboarding-note-item">DNS, SSL ve e-posta yönlendirmeleri aynı ekip tarafından koordine edilir</div>
            <div class="onboarding-note-item">Kurulum sonrası performans ve güvenlik önerileri ayrıca paylaşılır</div>
        </div>
    </div>
</section>

<section class="section faq-section" id="sss">
    <div class="container">
        <div class="faq-shell">
            <div class="faq-intro">
                <span class="label-text">Sık Sorulanlar</span>
                <h2 class="section-title">Karar vermeden önce en çok sorulanlar</h2>
                <p class="section-desc">
                    Altyapı, taşıma, destek ve güvenlik tarafında işletmelerin en çok merak ettiği başlıkları tek yerde topladık.
                </p>
                <a href="{$WEB_ROOT}/contact.php" class="btn btn-primary">Uzman ekiple görüş</a>
            </div>

            <div class="faq-list">
                <details class="faq-item" open>
                    <summary>Taşıma işlemi sırasında kesinti yaşanır mı?</summary>
                    <div class="faq-answer"><p>Doğru planlanan taşımalarda kesinti minimum seviyede tutulur. Çoğu web sitesi ve e-posta taşıması, TTL yönetimi ve son senkron ile kullanıcı fark etmeyecek şekilde tamamlanır.</p></div>
                </details>
                <details class="faq-item">
                    <summary>Hangi projeler için cloud, hangi projeler için dedicated önerirsiniz?</summary>
                    <div class="faq-answer"><p>Değişken trafik ve hızlı ölçeklenme gerekiyorsa cloud daha uygundur. Kaynağın tamamen size ayrılması ve yüksek I/O gerekiyorsa dedicated sunucu daha doğru olur.</p></div>
                </details>
                <details class="faq-item">
                    <summary>Destek ekibine hangi saatlerde ulaşabilirim?</summary>
                    <div class="faq-answer"><p>NOC ve destek operasyonumuz 7/24 çalışır. Kritik servis kesintileri ve erişim sorunları için tüm gün müdahale sağlanır.</p></div>
                </details>
                <details class="faq-item">
                    <summary>Yedekleme hizmeti tüm paketlerde var mı?</summary>
                    <div class="faq-answer"><p>Paket tipine göre periyot ve saklama süresi değişir. Kurumsal projelerde uzak lokasyon yedeği ve özel retention politikaları ayrıca tanımlanabilir.</p></div>
                </details>
                <details class="faq-item">
                    <summary>Sunucumu Türkiye lokasyonunda mı barındırıyorsunuz?</summary>
                    <div class="faq-answer"><p>Evet, ana servislerimiz Türkiye lokasyonlu veri merkezlerinde çalışır. Gecikme hassasiyeti yüksek uygulamalarda önemli avantaj sağlar.</p></div>
                </details>
                <details class="faq-item">
                    <summary>İlk kurulum ve güvenlik optimizasyonunda destek veriyor musunuz?</summary>
                    <div class="faq-answer"><p>Evet. Hizmet tipine göre işletim sistemi kurulumu, temel güvenlik sıkılaştırması, firewall ve panel kurulumunda başlangıç desteği sağlıyoruz.</p></div>
                </details>
            </div>
        </div>
    </div>
</section>

<section class="cta-section">
    <div class="cta-inner">
        <h2 class="cta-title">Projelerinizi NovaHost güvencesiyle taşıyın</h2>
        <p class="cta-desc">Uzman ekibimiz mevcut sitenizi veya sunucunuzu sıfır kesintiyle ücretsiz taşır. Bugün başlayın.</p>
        <div class="cta-btns">
            <a href="{$WEB_ROOT}/register.php" class="btn btn-white btn-lg">Hemen Başla →</a>
            <a href="{$WEB_ROOT}/contact.php" class="btn btn-outline-white btn-lg">Müşteri temsilcisine ulaş</a>
        </div>
    </div>
</section>
