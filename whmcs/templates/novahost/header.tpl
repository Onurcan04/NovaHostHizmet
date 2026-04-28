<!doctype html>
<html lang="tr">
<head>
    <meta charset="{$charset}" />
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <title>{if $kbarticle.title}{$kbarticle.title} - {/if}{$pagetitle} - {$companyname}</title>
    {include file="$template/includes/head.tpl"}
    {$headoutput}
</head>
{assign var=nhIsDashboardTemplate value=(
    $templatefile eq 'clientareahome' ||
    $templatefile eq 'clientareaproducts' ||
    $templatefile eq 'clientareaproductdetails' ||
    $templatefile eq 'clientareaproductaddons' ||
    $templatefile eq 'clientareacancelrequest' ||
    $templatefile eq 'upgrade' ||
    $templatefile eq 'upgradesummary' ||
    $templatefile eq 'clientareadomains' ||
    $templatefile eq 'clientareadomaindetails' ||
    $templatefile eq 'clientareadomainaddons' ||
    $templatefile eq 'clientareadomaindns' ||
    $templatefile eq 'clientareadomainemailforwarding' ||
    $templatefile eq 'clientareadomaingetepp' ||
    $templatefile eq 'clientareadomaincontactinfo' ||
    $templatefile eq 'clientareadomainregisterns' ||
    $templatefile eq 'clientareainvoices' ||
    $templatefile eq 'viewinvoice' ||
    $templatefile eq 'clientareaaddfunds' ||
    $templatefile eq 'clientareamasspay' ||
    $templatefile eq 'creditcard' ||
    $templatefile eq 'clientareaquotes' ||
    $templatefile eq 'viewquote' ||
    $templatefile eq 'supportticketslist' ||
    $templatefile eq 'submitticket' ||
    $templatefile eq 'supportticketsubmit-steptwo' ||
    $templatefile eq 'viewticket' ||
    $templatefile eq 'clientareadetails' ||
    $templatefile eq 'clientareachangepw' ||
    $templatefile eq 'clientareasecurity' ||
    $templatefile eq 'clientareaemails' ||
    $templatefile eq 'viewemail' ||
    $templatefile eq 'clientareacontacts' ||
    $templatefile eq 'clientareacreditcard' ||
    $templatefile eq 'clientareapaymentmethods' ||
    $templatefile eq 'clientareapaymentmethod' ||
    $templatefile eq 'affiliates'
)}
{assign var=nhIsStaticTemplate value=($templatefile eq 'staticpage')}
{assign var=nhHasSidebar value=(!$inShoppingCart && !$nhIsDashboardTemplate && !$nhIsStaticTemplate && ($primarySidebar->hasChildren() || $secondarySidebar->hasChildren()))}
{assign var=nhSkipContainer value=($templatefile eq 'homepage' || $nhIsDashboardTemplate || $nhIsStaticTemplate || $templatefile eq 'contact' || $skipMainBodyContainer)}
{assign var=nhRenderPageHero value=(!$inShoppingCart && $templatefile ne 'homepage' && !$nhIsDashboardTemplate && !$nhIsStaticTemplate && $templatefile ne 'contact')}
<body class="novahost-whmcs template-{$templatefile}{if $loggedin} is-loggedin{/if}" data-phone-cc-input="{$phoneNumberInputStyle}">
    {if $captcha}{$captcha->getMarkup()}{/if}
    {$headeroutput}

    <header id="site-header" class="site-header">
        <div class="container header-inner">
            <a href="{$WEB_ROOT}/index.php" class="logo" style="display:flex; align-items:center; overflow:visible;">
                <img src="{$WEB_ROOT}/templates/{$template}/img/logo.png" alt="icroHOST Logo" style="height:200px; width:auto; display:block; margin:-62px 0 -78px 0; max-width:none;">
            </a>

            <nav class="nav-center" aria-label="icroHOST Navigasyon">
                <div class="nav-item"><a href="{$WEB_ROOT}/index.php" class="nav-link">Anasayfa</a></div>
                <div class="nav-item"><a href="{$WEB_ROOT}/hosting.php" class="nav-link">Hosting</a></div>
                <div class="nav-item"><a href="{$WEB_ROOT}/server.php" class="nav-link">Sunucu</a></div>
                <div class="nav-item"><a href="{$WEB_ROOT}/domain.php" class="nav-link">Domain</a></div>
                <div class="nav-item"><a href="{$WEB_ROOT}/email-services.php" class="nav-link">E-Posta</a></div>
                <div class="nav-item"><a href="{$WEB_ROOT}/contact.php" class="nav-link">İletişim</a></div>
            </nav>

            <div class="nav-actions">
                <a href="{$WEB_ROOT}/cart.php?a=view" class="nav-action-link">
                    Sepet
                    {if $cartitemcount > 0}
                        <span class="nav-pill nav-pill-blue">{$cartitemcount}</span>
                    {/if}
                </a>
                {if $loggedin}
                    <a href="{$WEB_ROOT}/clientarea.php" class="btn btn-primary btn-sm">Kullanıcı Paneli</a>
                    <a href="{$WEB_ROOT}/logout.php" class="nav-action-link" style="color:var(--rose);">Çıkış</a>
                {else}
                    <a href="{$WEB_ROOT}/login.php" class="nav-action-link">Giriş Yap</a>
                    <a href="{$WEB_ROOT}/register.php" class="btn btn-primary btn-sm">Hemen Başla</a>
                {/if}
            </div>
        </div>
    </header>

    {include file="$template/includes/network-issues-notifications.tpl"}
    {include file="$template/includes/validateuser.tpl"}
    {include file="$template/includes/verifyemail.tpl"}

    {if $nhRenderPageHero}
        <section class="page-hero">
            <div class="container page-hero-inner">
                <span class="label-dark" style="margin-bottom:1.25rem;">icroHOST Client Area</span>
                <h1 class="page-hero-title">{$pagetitle}</h1>
                <p class="page-hero-desc">Sipariş, destek ve müşteri işlemlerinizi icroHOST arayüzü üzerinden güvenle yönetin.</p>
                {if $breadcrumb}
                    <div class="nh-breadcrumb">
                        {include file="$template/includes/breadcrumb.tpl"}
                    </div>
                {/if}
            </div>
        </section>
    {/if}

    <section id="main-body" class="{if $templatefile eq 'homepage' || $templatefile eq 'contact' || $nhIsDashboardTemplate || $nhIsStaticTemplate}novahost-main-home{else}novahost-main-inner{/if}">
        <div class="{if $nhSkipContainer}nh-fluid{else}container{/if}">
            {if $nhHasSidebar}
                <div class="row whmcs-layout">
                    <div class="col-lg-4 col-xl-3 whmcs-sidebar-col">
                        <div class="whmcs-sidebar">
                            {include file="$template/includes/sidebar.tpl" sidebar=$primarySidebar}
                        </div>
                        {if $secondarySidebar->hasChildren()}
                            <div class="whmcs-sidebar d-none d-lg-block">
                                {include file="$template/includes/sidebar.tpl" sidebar=$secondarySidebar}
                            </div>
                        {/if}
                    </div>
            {/if}
            <div class="{if $nhHasSidebar}col-lg-8 col-xl-9 {/if}whmcs-primary-content{if !$nhHasSidebar} whmcs-primary-content--full{/if}">
