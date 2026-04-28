{assign var=nhClientFirstName value=$client.firstname|default:$clientsdetails.firstname|default:$clientfirstname|default:'Müşteri'}
{assign var=nhClientLastName value=$client.lastname|default:$clientsdetails.lastname|default:$clientlastname|default:''}
{assign var=nhClientEmail value=$client.email|default:$clientsdetails.email|default:$clientemail|default:''}
{assign var=nhClientFullName value=$client.fullName|default:$clientsdetails.fullname|default:''}
{assign var=nhClientDomainCount value=$clientsstats.numactivedomains|default:$clientsstats.numdomains|default:0}
{if !$nhClientFullName}
    {assign var=nhClientFullName value=$nhClientFirstName|cat:' '|cat:$nhClientLastName}
{/if}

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
            <a href="{$WEB_ROOT}/clientarea.php" class="dash-nav-link {if $nhActiveTab eq 'home'}active{/if}">
                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><rect x="3" y="3" width="7" height="7"/><rect x="14" y="3" width="7" height="7"/><rect x="14" y="14" width="7" height="7"/><rect x="3" y="14" width="7" height="7"/></svg>Özet
            </a>
            <a href="{$WEB_ROOT}/clientarea.php?action=services" class="dash-nav-link {if $nhActiveTab eq 'services'}active{/if}">
                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><rect x="2" y="2" width="20" height="8" rx="2"/><rect x="2" y="14" width="20" height="8" rx="2"/></svg>Hizmetlerim
            </a>
            <a href="{$WEB_ROOT}/clientarea.php?action=domains" class="dash-nav-link {if $nhActiveTab eq 'domains'}active{/if}">
                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><circle cx="12" cy="12" r="10"/><line x1="2" y1="12" x2="22" y2="12"/><path d="M12 2a15.3 15.3 0 0 1 4 10 15.3 15.3 0 0 1-4 10 15.3 15.3 0 0 1-4-10 15.3 15.3 0 0 1 4-10z"/></svg>Domainlerim
            </a>
            <a href="{$WEB_ROOT}/clientarea.php?action=invoices" class="dash-nav-link {if $nhActiveTab eq 'invoices'}active{/if}">
                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><rect x="1" y="4" width="22" height="16" rx="2"/><line x1="1" y1="10" x2="23" y2="10"/></svg>Faturalar
            </a>
            <a href="{$WEB_ROOT}/supporttickets.php" class="dash-nav-link {if $nhActiveTab eq 'tickets'}active{/if}">
                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"/></svg>Destek
            </a>
            <a href="{$WEB_ROOT}/clientarea.php?action=details" class="dash-nav-link {if $nhActiveTab eq 'details'}active{/if}">
                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><circle cx="12" cy="12" r="3"/><path d="M19.4 15a1.65 1.65 0 0 0 .33 1.82l.06.06a2 2 0 0 1-2.83 2.83l-.06-.06a1.65 1.65 0 0 0-1.82-.33 1.65 1.65 0 0 0-1 1.51V21a2 2 0 0 1-4 0v-.09A1.65 1.65 0 0 0 9 19.4a1.65 1.65 0 0 0-1.82.33l-.06.06a2 2 0 0 1-2.83-2.83l.06-.06A1.65 1.65 0 0 0 4.68 15a1.65 1.65 0 0 0-1.51-1H3a2 2 0 0 1 0-4h.09A1.65 1.65 0 0 0 4.6 9a1.65 1.65 0 0 0-.33-1.82l-.06-.06a2 2 0 0 1 2.83-2.83l.06.06A1.65 1.65 0 0 0 9 4.68a1.65 1.65 0 0 0 1-1.51V3a2 2 0 0 1 4 0v.09a1.65 1.65 0 0 0 1 1.51 1.65 1.65 0 0 0 1.82-.33l.06-.06a2 2 0 0 1 2.83 2.83l-.06.06A1.65 1.65 0 0 0 19.4 9a1.65 1.65 0 0 0 1.51 1H21a2 2 0 0 1 0 4h-.09a1.65 1.65 0 0 0-1.51 1z"/></svg>Hesap
            </a>
        </nav>

        <div class="dash-topbar-actions">
            <a href="{$WEB_ROOT}/cart.php" class="btn btn-primary btn-sm">+ Yeni Servis</a>
            <a href="{$WEB_ROOT}/logout.php" class="dash-logout-link">Çıkış</a>
        </div>
    </div>
</div>
