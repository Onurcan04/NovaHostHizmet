{assign var=nhActiveTab value='domains'}
<div class="dash-page">
    {include file="$template/includes/clientarea-nav.tpl"}
    <div class="dash-content">
        <div class="dash-page-title">
            <h1>Domainlerim</h1>
            <p>Domain durumlarını, bitiş tarihlerini ve DNS işlemlerini tek yerden yönetin.</p>
        </div>
        <div class="dash-table-wrap">
            {include file="$parentTemplate/clientareadomains.tpl"}
        </div>
    </div>
</div>
