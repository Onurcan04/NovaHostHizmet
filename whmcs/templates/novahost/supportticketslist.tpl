{assign var=nhActiveTab value='tickets'}
<div class="dash-page">
    {include file="$template/includes/clientarea-nav.tpl"}
    <div class="dash-content">
        <div class="dash-page-title">
            <h1>Destek Taleplerim</h1>
            <p>Açık ve kapalı tüm taleplerinizi görüntüleyin, yeni destek kaydı oluşturun.</p>
        </div>
        <div class="dash-table-wrap">
            {include file="$parentTemplate/supportticketslist.tpl"}
        </div>
    </div>
</div>
