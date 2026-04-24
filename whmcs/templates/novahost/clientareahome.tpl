{include file="$template/includes/flashmessage.tpl"}

{assign var=nhClientFirstName value=$client.firstname|default:$clientsdetails.firstname|default:$clientfirstname|default:'Müşteri'}
{assign var=nhClientLastName value=$client.lastname|default:$clientsdetails.lastname|default:$clientlastname|default:''}
{assign var=nhClientEmail value=$client.email|default:$clientsdetails.email|default:$clientemail|default:''}
{assign var=nhClientFullName value=$client.fullName|default:$clientsdetails.fullname|default:''}
{assign var=nhClientDomainCount value=$clientsstats.numactivedomains|default:$clientsstats.numdomains|default:0}
{if !$nhClientFullName}
    {assign var=nhClientFullName value=$nhClientFirstName|cat:' '|cat:$nhClientLastName}
{/if}

<div class="dash-page">
    <div class="dash-topbar">
        <div class="dash-topbar-inner">
            <div class="dash-user-info">
                <div class="dash-avatar" style="background:var(--indigo);">
                    {$nhClientFirstName|substr:0:1|upper}
                </div>
                <div>
                    <div class="dash-user-name">{$nhClientFullName|trim}</div>
                    <div class="dash-user-email">{$nhClientEmail}</div>
                </div>
            </div>
            <nav class="dash-nav">
                <a href="{$WEB_ROOT}/clientarea.php" class="dash-nav-link active">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><rect x="3" y="3" width="7" height="7"/><rect x="14" y="3" width="7" height="7"/><rect x="14" y="14" width="7" height="7"/><rect x="3" y="14" width="7" height="7"/></svg>Özet
                </a>
                <a href="{$WEB_ROOT}/clientarea.php?action=services" class="dash-nav-link">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><rect x="2" y="2" width="20" height="8" rx="2"/><rect x="2" y="14" width="20" height="8" rx="2"/></svg>Hizmetlerim
                </a>
                {if $registerdomainenabled || $transferdomainenabled || $nhClientDomainCount}
                    <a href="{$WEB_ROOT}/clientarea.php?action=domains" class="dash-nav-link">
                        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><circle cx="12" cy="12" r="10"/><line x1="2" y1="12" x2="22" y2="12"/><path d="M12 2a15.3 15.3 0 0 1 4 10 15.3 15.3 0 0 1-4 10 15.3 15.3 0 0 1-4-10 15.3 15.3 0 0 1 4-10z"/></svg>Domainlerim
                    </a>
                {/if}
                <a href="{$WEB_ROOT}/clientarea.php?action=invoices" class="dash-nav-link">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><rect x="1" y="4" width="22" height="16" rx="2"/><line x1="1" y1="10" x2="23" y2="10"/></svg>Faturalar
                </a>
                <a href="{$WEB_ROOT}/supporttickets.php" class="dash-nav-link">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"/></svg>Destek
                </a>
                <a href="{$WEB_ROOT}/clientarea.php?action=details" class="dash-nav-link">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><circle cx="12" cy="12" r="3"/><path d="M19.4 15a1.65 1.65 0 0 0 .33 1.82l.06.06a2 2 0 0 1-2.83 2.83l-.06-.06a1.65 1.65 0 0 0-1.82-.33 1.65 1.65 0 0 0-1 1.51V21a2 2 0 0 1-4 0v-.09A1.65 1.65 0 0 0 9 19.4a1.65 1.65 0 0 0-1.82.33l-.06.06a2 2 0 0 1-2.83-2.83l.06-.06A1.65 1.65 0 0 0 4.68 15a1.65 1.65 0 0 0-1.51-1H3a2 2 0 0 1 0-4h.09A1.65 1.65 0 0 0 4.6 9a1.65 1.65 0 0 0-.33-1.82l-.06-.06a2 2 0 0 1 2.83-2.83l.06.06A1.65 1.65 0 0 0 9 4.68a1.65 1.65 0 0 0 1-1.51V3a2 2 0 0 1 4 0v.09a1.65 1.65 0 0 0 1 1.51 1.65 1.65 0 0 0 1.82-.33l.06-.06a2 2 0 0 1 2.83 2.83l-.06.06A1.65 1.65 0 0 0 19.4 9a1.65 1.65 0 0 0 1.51 1H21a2 2 0 0 1 0 4h-.09a1.65 1.65 0 0 0-1.51 1z"/></svg>Hesap
                </a>
            </nav>
            <div class="dash-topbar-actions">
                <a href="{$WEB_ROOT}/cart.php" class="btn btn-primary btn-sm">+ Yeni Servis</a>
                <a href="{$WEB_ROOT}/logout.php" class="dash-logout-link">Çıkış</a>
            </div>
        </div>
    </div>

    <div class="dash-content">
        <div class="dash-welcome">
            <div class="dash-welcome-text">
                <h1>Merhaba, {$nhClientFirstName}! 👋</h1>
                <p>NovaHost müşteri paneline hoş geldiniz. Hizmetleriniz, faturalarınız ve destek talepleriniz tek yerden yönetilebilir.</p>
            </div>
            <div class="dash-welcome-meta">
                <span class="dash-welcome-date">
                    <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><circle cx="12" cy="12" r="10"/><polyline points="12 6 12 12 16 14"/></svg>
                    WHMCS client area özeti
                </span>
            </div>
        </div>

        <div class="dash-quick-actions">
            <a href="{$WEB_ROOT}/clientarea.php?action=services" class="dash-quick-btn">
                <div class="dash-quick-icon" style="background: linear-gradient(135deg, #3b82f6, #2563eb);">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><rect x="2" y="2" width="20" height="8" rx="2"/><rect x="2" y="14" width="20" height="8" rx="2"/></svg>
                </div>
                <span>Hizmetlerim</span>
            </a>
            <a href="{$WEB_ROOT}/clientarea.php?action=domains" class="dash-quick-btn">
                <div class="dash-quick-icon" style="background: linear-gradient(135deg, #8b5cf6, #7c3aed);">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><circle cx="12" cy="12" r="10"/><line x1="2" y1="12" x2="22" y2="12"/><path d="M12 2a15.3 15.3 0 0 1 4 10 15.3 15.3 0 0 1-4 10 15.3 15.3 0 0 1-4-10 15.3 15.3 0 0 1 4-10z"/></svg>
                </div>
                <span>Domainler</span>
            </a>
            <a href="{$WEB_ROOT}/clientarea.php?action=invoices" class="dash-quick-btn">
                <div class="dash-quick-icon" style="background: linear-gradient(135deg, #10b981, #059669);">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><rect x="1" y="4" width="22" height="16" rx="2"/><line x1="1" y1="10" x2="23" y2="10"/></svg>
                </div>
                <span>Faturalar</span>
            </a>
            <a href="{$WEB_ROOT}/supporttickets.php" class="dash-quick-btn">
                <div class="dash-quick-icon" style="background: linear-gradient(135deg, #ec4899, #db2777);">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"/></svg>
                </div>
                <span>Destek Talepleri</span>
            </a>
            <a href="{$WEB_ROOT}/submitticket.php" class="dash-quick-btn">
                <div class="dash-quick-icon" style="background: linear-gradient(135deg, #f97316, #ea580c);">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><line x1="12" y1="5" x2="12" y2="19"/><line x1="5" y1="12" x2="19" y2="12"/></svg>
                </div>
                <span>Yeni Talep</span>
            </a>
            <a href="{$WEB_ROOT}/clientarea.php?action=details" class="dash-quick-btn">
                <div class="dash-quick-icon" style="background: linear-gradient(135deg, #6366f1, #4f46e5);">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><circle cx="12" cy="12" r="3"/><path d="M19.4 15a1.65 1.65 0 0 0 .33 1.82l.06.06a2 2 0 0 1-2.83 2.83l-.06-.06a1.65 1.65 0 0 0-1.82-.33 1.65 1.65 0 0 0-1 1.51V21a2 2 0 0 1-4 0v-.09A1.65 1.65 0 0 0 9 19.4a1.65 1.65 0 0 0-1.82.33l-.06.06a2 2 0 0 1-2.83-2.83l.06-.06A1.65 1.65 0 0 0 4.68 15a1.65 1.65 0 0 0-1.51-1H3a2 2 0 0 1 0-4h.09A1.65 1.65 0 0 0 4.6 9a1.65 1.65 0 0 0-.33-1.82l-.06-.06a2 2 0 0 1 2.83-2.83l.06.06A1.65 1.65 0 0 0 9 4.68a1.65 1.65 0 0 0 1-1.51V3a2 2 0 0 1 4 0v.09a1.65 1.65 0 0 0 1 1.51 1.65 1.65 0 0 0 1.82-.33l.06-.06a2 2 0 0 1 2.83 2.83l-.06.06A1.65 1.65 0 0 0 19.4 9a1.65 1.65 0 0 0 1.51 1H21a2 2 0 0 1 0 4h-.09a1.65 1.65 0 0 0-1.51 1z"/></svg>
                </div>
                <span>Hesap Ayarları</span>
            </a>
        </div>

        <div class="dash-stats">
            <div class="dash-stat-card">
                <div class="dash-stat-icon" style="background:var(--indigo);">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><rect x="2" y="2" width="20" height="8" rx="2"/><rect x="2" y="14" width="20" height="8" rx="2"/></svg>
                </div>
                <div class="dash-stat-info">
                    <div class="dash-stat-label">Aktif Hizmet</div>
                    <div class="dash-stat-value">{$clientsstats.productsnumactive}</div>
                </div>
            </div>
            <div class="dash-stat-card">
                <div class="dash-stat-icon" style="background:var(--cyan);">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><circle cx="12" cy="12" r="10"/><line x1="2" y1="12" x2="22" y2="12"/></svg>
                </div>
                <div class="dash-stat-info">
                    <div class="dash-stat-label">Aktif Domain</div>
                    <div class="dash-stat-value">{$nhClientDomainCount}</div>
                </div>
            </div>
            <div class="dash-stat-card">
                <div class="dash-stat-icon" style="background:var(--green);">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><rect x="1" y="4" width="22" height="16" rx="2"/><line x1="1" y1="10" x2="23" y2="10"/></svg>
                </div>
                <div class="dash-stat-info">
                    <div class="dash-stat-label">Ödenmemiş Fatura</div>
                    <div class="dash-stat-value">{$clientsstats.numunpaidinvoices}</div>
                </div>
            </div>
            <div class="dash-stat-card">
                <div class="dash-stat-icon" style="background:var(--amber);">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"/></svg>
                </div>
                <div class="dash-stat-info">
                    <div class="dash-stat-label">Aktif Destek Talebi</div>
                    <div class="dash-stat-value">{$clientsstats.numactivetickets}</div>
                </div>
            </div>
        </div>

        {foreach $addons_html as $addon_html}
            <div>{$addon_html}</div>
        {/foreach}

        {if $captchaError}
            <div class="alert alert-danger">{$captchaError}</div>
        {/if}

        {function name=renderNovaPanel}
            <div class="nh-home-panel" menuItemName="{$item->getName()}">
                <div class="nh-home-panel-head">
                    <h3>
                        {if $item->hasIcon()}<i class="{$item->getIcon()}"></i>&nbsp;{/if}
                        {$item->getLabel()}
                    </h3>
                    {if $item->hasBadge()}<span class="badge">{$item->getBadge()}</span>{/if}
                </div>
                {if $item->hasBodyHtml()}
                    <div class="nh-home-panel-body">
                        {$item->getBodyHtml()}
                    </div>
                {/if}
                {if $item->hasChildren()}
                    <div class="nh-home-panel-links">
                        {foreach $item->getChildren() as $childItem}
                            {if $childItem->getUri()}
                                <a class="nh-home-panel-link" href="{$childItem->getUri()}">
                                    <span>{$childItem->getLabel()}</span>
                                    <span>→</span>
                                </a>
                            {/if}
                        {/foreach}
                    </div>
                {/if}
                {if $item->hasFooterHtml()}
                    <div class="nh-home-panel-foot">
                        {$item->getFooterHtml()}
                    </div>
                {/if}
            </div>
        {/function}

        {if $panels}
            <div class="nh-home-panels">
                {foreach $panels as $item}
                    {renderNovaPanel item=$item}
                {/foreach}
            </div>
        {/if}
    </div>
</div>
