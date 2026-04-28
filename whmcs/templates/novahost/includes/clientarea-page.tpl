{if !$nhActiveTab}{assign var=nhActiveTab value='home'}{/if}
{if !$nhPageTitle}{assign var=nhPageTitle value=$pagetitle}{/if}
{if !$nhPageDescription}{assign var=nhPageDescription value='Müşteri işlemlerinizi icroHOST paneli üzerinden güvenle yönetin.'}{/if}

<div class="dash-page">
    {include file="$template/includes/clientarea-nav.tpl"}
    <div class="dash-content">
        <div class="dash-page-title">
            <div>
                <h1>{$nhPageTitle}</h1>
                <p>{$nhPageDescription}</p>
            </div>
            {if $nhPageActionUrl && $nhPageActionLabel}
                <a href="{$nhPageActionUrl}" class="btn btn-primary btn-sm">{$nhPageActionLabel}</a>
            {/if}
        </div>
        <div class="dash-table-wrap">
            {include file="$parentTemplate/$nhParentTemplate"}
        </div>
    </div>
</div>
