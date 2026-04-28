{assign var=nhActiveTab value='tickets'}
<div class="dash-page">
    {include file="$template/includes/clientarea-nav.tpl"}
    <div class="dash-content">
        <div class="dash-page-title">
            <h1>Yeni Destek Talebi</h1>
            <p>Teknik ekibimize detaylı bir talep bırakın. Öncelik ve departmanı doğru seçmek çözüm süresini kısaltır.</p>
        </div>
        <div class="dash-table-wrap">
            {include file="$parentTemplate/submitticket.tpl"}
        </div>
    </div>
</div>
