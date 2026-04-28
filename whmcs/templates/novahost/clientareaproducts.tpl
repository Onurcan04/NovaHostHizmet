{assign var=nhActiveTab value='services'}
<div class="dash-page">
    {include file="$template/includes/clientarea-nav.tpl"}
    <div class="dash-content">
        <div class="dash-page-title">
            <h1>Hizmetlerim</h1>
            <p>Aktif ürünlerinizi, yenileme tarihlerini ve yönetim bağlantılarını bu ekrandan takip edin.</p>
        </div>
        <div class="dash-table-wrap">
            {include file="$parentTemplate/clientareaproducts.tpl"}
        </div>
    </div>
</div>
