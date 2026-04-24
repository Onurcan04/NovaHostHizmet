document.addEventListener('DOMContentLoaded', function() {
    const vdsPlans = [
        { name: 'VDS Alpha', specs: { cpu: '2 vCore', ram: '4 GB', disk: '40 GB', speed: '1 Gbps', loc: 'Türkiye' }, price: '199', badge: 'EKONOMİK' },
        { name: 'VDS Beta', specs: { cpu: '4 vCore', ram: '8 GB', disk: '80 GB', speed: '1 Gbps', loc: 'Türkiye' }, price: '379', badge: 'POPÜLER', popular: true },
        { name: 'VDS Gamma', specs: { cpu: '8 vCore', ram: '16 GB', disk: '150 GB', speed: '1 Gbps', loc: 'Türkiye' }, price: '649', badge: 'PERFORMANS' },
        { name: 'VDS Delta', specs: { cpu: '16 vCore', ram: '32 GB', disk: '300 GB', speed: '10 Gbps', loc: 'Türkiye' }, price: '1.199', badge: 'PREMIUM' }
    ];

    const cloudPlans = [
        { name: 'Cloud Start', specs: { cpu: '2 vCore', ram: '4 GB', disk: '60 GB', speed: '3 TB/ay', loc: 'Saatlik' }, price: '199', badge: 'FLEX S' },
        { name: 'Cloud Pro', specs: { cpu: '8 vCore', ram: '16 GB', disk: '200 GB', speed: '10 TB/ay', loc: 'Saatlik' }, price: '499', badge: 'FLEX M', popular: true },
        { name: 'Cloud Enterprise', specs: { cpu: '16 vCore', ram: '32 GB', disk: '400 GB', speed: 'Sınırsız', loc: 'Saatlik' }, price: '999', badge: 'FLEX L' }
    ];

    const vpsPlans = [
        { name: 'VPS Start', specs: { cpu: '1 Core', ram: '1 GB', disk: '20 GB', speed: '500 Mbps', loc: 'Türkiye' }, price: '99', badge: 'GİRİŞ' },
        { name: 'VPS Standard', specs: { cpu: '2 Core', ram: '2 GB', disk: '40 GB', speed: '1 Gbps', loc: 'Türkiye' }, price: '169', badge: 'EKO', popular: true },
        { name: 'VPS Advanced', specs: { cpu: '4 Core', ram: '4 GB', disk: '80 GB', speed: '1 Gbps', loc: 'Türkiye' }, price: '299', badge: 'PRO' }
    ];

    const dedicatedPlans = [
        { name: 'Intel Xeon Entry', specs: { cpu: '14C/28T Xeon', ram: '64 GB ECC', disk: '1 TB NVMe', speed: '1 Gbps', loc: 'Türkiye' }, price: '1.499', badge: 'GOLD 1' },
        { name: 'Intel Xeon Pro', specs: { cpu: '16C/32T Xeon', ram: '128 GB ECC', disk: '2 TB NVMe', speed: '10 Gbps', loc: 'Türkiye' }, price: '2.499', badge: 'GOLD 2', popular: true },
        { name: 'AMD EPYC Power', specs: { cpu: '32C/64T EPYC', ram: '256 GB ECC', disk: '4 TB NVMe', speed: '10 Gbps', loc: 'Türkiye' }, price: '3.999', badge: 'EPYC' }
    ];

    const colocationPlans = [
        { name: 'Colocate S', specs: { cpu: '1U Rack', ram: '250W Power', disk: '100 Mbps', speed: 'Shared', loc: 'İstanbul' }, price: '799', badge: '1U' },
        { name: 'Colocate M', specs: { cpu: '2U Rack', ram: '500W Power', disk: '500 Mbps', speed: 'Dedicated', loc: 'İstanbul' }, price: '1.399', badge: '2U', popular: true },
        { name: 'Colocate L', specs: { cpu: '42U Full Rack', ram: '5 kW Power', disk: '1 Gbps', speed: 'Dedicated', loc: 'İstanbul' }, price: '4.999', badge: 'CABINET' }
    ];

    const backupPlans = [
        { name: 'Backup 100', specs: { cpu: '100 GB', ram: 'Günlük', disk: '7 Gün', speed: 'SFTP / FTP', loc: 'AES-256' }, price: '49', badge: 'S' },
        { name: 'Backup 500', specs: { cpu: '500 GB', ram: 'Saatlik', disk: '30 Gün', speed: 'SFTP / S3', loc: 'AES-256' }, price: '99', badge: 'M', popular: true },
        { name: 'Backup Unlimited', specs: { cpu: 'Limitsiz', ram: '15 Dakika', disk: '90 Gün', speed: 'SFTP / S3', loc: 'AES-256' }, price: '199', badge: 'L' }
    ];

    function getPlanConfig(containerId) {
        const isBackup = containerId === 'backup-plans';
        const isColocation = containerId === 'colocation-plans';

        return {
            isDedicated: containerId === 'dedicated-plans',
            labels: {
                cpu: isBackup ? 'Kapasite' : (isColocation ? 'Alan' : 'İşlemci'),
                ram: isBackup ? 'Frekans' : (isColocation ? 'Güç' : 'Bellek'),
                disk: isBackup ? 'Saklama' : (isColocation ? 'Bant Genişliği' : 'Disk'),
                speed: isBackup ? 'Protokol' : 'Hız'
            },
            features: isBackup
                ? ['AES-256 Şifreleme', 'Otomatik Politika', 'Anında Geri Yükleme', 'Coğrafi Yedekleme']
                : (isColocation
                    ? ['Tier III Veri Merkezi', 'Yedekli Enerji', '7/24 Network İzleme', 'Fiziksel Erişim Desteği']
                    : ['Anında Kurulum', 'DDoS Koruması', 'Yedekli NVMe Altyapı', '7/24 Teknik Destek'])
        };
    }

    function renderHorizontalPlan(plan, labels) {
        return `
            <div class="server-card-hz ${plan.popular ? 'popular' : ''}">
                <div class="sc-hz-top">
                    <div class="sc-hz-info">
                        <div class="sc-hz-title">${plan.name}</div>
                        <div class="sc-hz-badge">${plan.badge}</div>
                    </div>
                    <div class="sc-hz-specs">
                        <div class="sc-hz-spec">
                            <div class="sc-hz-spec-icon">
                                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><rect x="2" y="2" width="20" height="8" rx="2"/><rect x="2" y="14" width="20" height="8" rx="2"/></svg>
                            </div>
                            <div class="sc-hz-spec-text">
                                <span class="sc-hz-spec-val">${plan.specs.cpu}</span>
                                <span class="sc-hz-spec-lbl">${labels.cpu}</span>
                            </div>
                        </div>
                        <div class="sc-hz-spec">
                            <div class="sc-hz-spec-icon">
                                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M2 2h20v20H2z"/><path d="M7 2v20M17 2v20M2 7h20M2 17h20"/></svg>
                            </div>
                            <div class="sc-hz-spec-text">
                                <span class="sc-hz-spec-val">${plan.specs.ram}</span>
                                <span class="sc-hz-spec-lbl">${labels.ram}</span>
                            </div>
                        </div>
                        <div class="sc-hz-spec">
                            <div class="sc-hz-spec-icon">
                                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><ellipse cx="12" cy="5" rx="9" ry="3"/><path d="M21 12c0 1.66-4 3-9 3s-9-1.34-9-3"/><path d="M3 5v14c0 1.66 4 3 9 3s9-1.34 9-3V5"/></svg>
                            </div>
                            <div class="sc-hz-spec-text">
                                <span class="sc-hz-spec-val">${plan.specs.disk}</span>
                                <span class="sc-hz-spec-lbl">${labels.disk}</span>
                            </div>
                        </div>
                        <div class="sc-hz-spec">
                            <div class="sc-hz-spec-icon">
                                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M5 12l5 5L20 7"/></svg>
                            </div>
                            <div class="sc-hz-spec-text">
                                <span class="sc-hz-spec-val">${plan.specs.speed}</span>
                                <span class="sc-hz-spec-lbl">${labels.speed}</span>
                            </div>
                        </div>
                    </div>
                    <div class="sc-hz-action">
                        <div class="sc-hz-price">₺${plan.price}<span>/ay</span></div>
                        <a href="register.html" class="btn btn-primary">Sipariş Ver</a>
                    </div>
                </div>
                <div class="sc-hz-bottom">
                    <div class="sc-hz-features">
                        <div class="sc-hz-feature"><div class="sc-hz-feature-icon"><svg width="10" height="10" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3"><polyline points="20 6 9 17 4 12"/></svg></div>%100 Güvenli Altyapı</div>
                        <div class="sc-hz-feature"><div class="sc-hz-feature-icon"><svg width="10" height="10" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3"><polyline points="20 6 9 17 4 12"/></svg></div>AES-256 Şifreleme</div>
                        <div class="sc-hz-feature"><div class="sc-hz-feature-icon"><svg width="10" height="10" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3"><polyline points="20 6 9 17 4 12"/></svg></div>Anında Geri Yükleme</div>
                        <div class="sc-hz-feature"><div class="sc-hz-feature-icon"><svg width="10" height="10" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3"><polyline points="20 6 9 17 4 12"/></svg></div>7/24 İzleme</div>
                    </div>
                    <div class="sc-hz-promo">
                        <div class="sc-hz-promo-lbl">Yıllık Ödemede</div>
                        <div class="sc-hz-promo-val">%20 İndirim</div>
                    </div>
                </div>
            </div>
        `;
    }

    function renderVerticalPlan(plan, labels, features) {
        return `
            <div class="server-card ${plan.popular ? 'popular' : ''}">
                <div class="sc-tag">${plan.popular ? `Popüler • ${plan.badge}` : plan.badge}</div>
                <div class="sc-name">${plan.name}</div>
                <div class="sc-price">₺${plan.price}<span>/ay</span></div>
                <div class="sc-specs">
                    <div class="sc-spec">
                        <span class="sc-spec-label">${labels.cpu}</span>
                        <span class="sc-spec-value">${plan.specs.cpu}</span>
                    </div>
                    <div class="sc-spec">
                        <span class="sc-spec-label">${labels.ram}</span>
                        <span class="sc-spec-value">${plan.specs.ram}</span>
                    </div>
                    <div class="sc-spec">
                        <span class="sc-spec-label">${labels.disk}</span>
                        <span class="sc-spec-value">${plan.specs.disk}</span>
                    </div>
                    <div class="sc-spec">
                        <span class="sc-spec-label">${labels.speed}</span>
                        <span class="sc-spec-value">${plan.specs.speed}</span>
                    </div>
                </div>
                <div class="sc-feature-list">
                    ${features.map(feature => `
                        <div class="sc-feature-item">
                            <div class="sc-feature-dot">
                                <svg width="10" height="10" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3"><polyline points="20 6 9 17 4 12"/></svg>
                            </div>
                            <span>${feature}</span>
                        </div>
                    `).join('')}
                </div>
                <div class="server-card-cta">
                    <div class="sc-note">Yıllık ödemede %20 indirim avantajı</div>
                    <a href="register.html" class="btn btn-primary sc-btn">Sipariş Ver</a>
                </div>
            </div>
        `;
    }

    function renderPlans(plans, containerId) {
        const container = document.getElementById(containerId);
        if (!container) return;

        const config = getPlanConfig(containerId);

        container.classList.toggle('server-list-vertical', !config.isDedicated);

        container.innerHTML = plans.map(plan =>
            config.isDedicated
                ? renderHorizontalPlan(plan, config.labels)
                : renderVerticalPlan(plan, config.labels, config.features)
        ).join('');
    }

    renderPlans(vdsPlans, 'vds-plans');
    renderPlans(cloudPlans, 'cloud-plans');
    renderPlans(vpsPlans, 'vps-plans');
    renderPlans(dedicatedPlans, 'dedicated-plans');
    renderPlans(colocationPlans, 'colocation-plans');
    renderPlans(backupPlans, 'backup-plans');
});
