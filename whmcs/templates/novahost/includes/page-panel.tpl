{if !$nhPageTitle}{assign var=nhPageTitle value=$pagetitle}{/if}
{if !$nhPageDescription}{assign var=nhPageDescription value='icroHOST hesabınız ve servisleriniz için gerekli işlemleri buradan tamamlayabilirsiniz.'}{/if}

<div class="nh-page-panel">
    <div class="nh-page-panel-head">
        <h2>{$nhPageTitle}</h2>
        <p>{$nhPageDescription}</p>
    </div>
    <div class="nh-page-panel-body">
        {include file="$parentTemplate/$nhParentTemplate"}
    </div>
</div>
