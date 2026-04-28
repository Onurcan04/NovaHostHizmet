{assign var=nhActiveTab value='invoices'}
<div class="dash-page">
    {include file="$template/includes/clientarea-nav.tpl"}
    <div class="dash-content">
        <div class="dash-page-title">
            <h1>Faturalarım</h1>
            <p>Ödenmiş ve bekleyen tüm faturalarınızı, ödeme bağlantılarıyla birlikte görüntüleyin.</p>
        </div>
        <div class="dash-table-wrap">
            {include file="$parentTemplate/clientareainvoices.tpl"}
        </div>
    </div>
</div>
