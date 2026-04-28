            </div>
            {if $nhHasSidebar && $secondarySidebar->hasChildren()}
                <div class="col-12 d-lg-none">
                    <div class="whmcs-sidebar">
                        {include file="$template/includes/sidebar.tpl" sidebar=$secondarySidebar}
                    </div>
                </div>
            {/if}
            {if $nhHasSidebar}
                </div>
            {/if}
        </div>
    </section>

    <footer class="site-footer">
        <div class="footer-trust">
            <div class="container">
                <div class="footer-trust-grid">
                    <div class="ft-item">
                        <div class="ft-icon">
                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/></svg>
                        </div>
                        <div>
                            <div class="ft-value">ISO 27001</div>
                            <div class="ft-label">Sertifikalı altyapı</div>
                        </div>
                    </div>
                    <div class="ft-item">
                        <div class="ft-icon">
                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg>
                        </div>
                        <div>
                            <div class="ft-value">100K+ Müşteri</div>
                            <div class="ft-label">Tüm Türkiye'de</div>
                        </div>
                    </div>
                    <div class="ft-item">
                        <div class="ft-icon">
                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><polyline points="22 12 18 12 15 21 9 3 6 12 2 12"/></svg>
                        </div>
                        <div>
                            <div class="ft-value">%99.9 Uptime</div>
                            <div class="ft-label">SLA garantisi</div>
                        </div>
                    </div>
                    <div class="ft-item">
                        <div class="ft-icon">
                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M3 18v-6a9 9 0 0 1 18 0v6"/><path d="M21 19a2 2 0 0 1-2 2h-1a2 2 0 0 1-2-2v-3a2 2 0 0 1 2-2h3zM3 19a2 2 0 0 0 2 2h1a2 2 0 0 0 2-2v-3a2 2 0 0 0-2-2H3z"/></svg>
                        </div>
                        <div>
                            <div class="ft-value">7/24 Destek</div>
                            <div class="ft-label">Türkçe teknik ekip</div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="footer-main">
            <div class="container">
                <div class="footer-grid">
                    <div class="footer-brand">
                        <a href="{$WEB_ROOT}/index.php" class="logo" style="display:block; overflow:hidden; height:80px; color:#f1f5f9;">
                            <img src="{$WEB_ROOT}/templates/{$template}/img/logo.png" alt="icroHOST Logo" style="height:240px; width:auto; display:block; margin:-77px 0 -93px 0; max-width:none;">
                        </a>
                        <p class="footer-brand-desc">
                            icroHOST, kurumsal hosting ve sunucu hizmetlerini WHMCS client area deneyimi ile aynı marka dili altında birleştirir.
                        </p>
                        <div class="footer-contacts">
                            <div class="footer-contact-line">
                                <span>0850 123 45 67</span>
                            </div>
                            <div class="footer-contact-line">
                                <span>destek@novahost.com.tr</span>
                            </div>
                            <div class="footer-contact-line">
                                <span>Bilişim Vadisi, Gebze / Kocaeli</span>
                            </div>
                        </div>
                    </div>

                    <div class="footer-col">
                        <h5>Platform</h5>
                        <div class="footer-links">
                            <a href="{$WEB_ROOT}/hosting.php" class="footer-link">Hosting</a>
                            <a href="{$WEB_ROOT}/server.php" class="footer-link">Sunucu</a>
                            <a href="{$WEB_ROOT}/domain.php" class="footer-link">Domain</a>
                            <a href="{$WEB_ROOT}/email-services.php" class="footer-link">Kurumsal E-Posta</a>
                            <a href="{$WEB_ROOT}/cart.php" class="footer-link">Sipariş Ver</a>
                        </div>
                    </div>

                    <div class="footer-col">
                        <h5>Müşteri Alanı</h5>
                        <div class="footer-links">
                            <a href="{$WEB_ROOT}/clientarea.php" class="footer-link">Müşteri Paneli</a>
                            <a href="{$WEB_ROOT}/submitticket.php" class="footer-link">Destek Talebi</a>
                            <a href="{$WEB_ROOT}/serverstatus.php" class="footer-link">Ağ Durumu</a>
                            <a href="{$WEB_ROOT}/knowledgebase.php" class="footer-link">Bilgi Bankası</a>
                            <a href="{$WEB_ROOT}/contact.php" class="footer-link">İletişim</a>
                        </div>
                    </div>

                    <div class="footer-col">
                        <h5>Yasal</h5>
                        <div class="footer-links">
                            <a href="{$WEB_ROOT}/corporate.php" class="footer-link">Hakkımızda</a>
                            <a href="{$WEB_ROOT}/policies.php" class="footer-link">Hizmet Sözleşmesi</a>
                            <a href="{$WEB_ROOT}/policies.php#kvkk" class="footer-link">KVKK</a>
                            <a href="{$WEB_ROOT}/policies.php#iade" class="footer-link">İade Politikası</a>
                            <a href="{$WEB_ROOT}/contact.php" class="footer-link">Teklif Al</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="container">
            <div class="footer-bottom">
                <p class="footer-copy">© {$date_year} {$companyname}. Tüm hakları saklıdır.</p>
                <div class="footer-legal">
                    <a href="{$WEB_ROOT}/policies.php" class="footer-link">Gizlilik</a>
                    <a href="{$WEB_ROOT}/policies.php#kvkk" class="footer-link">KVKK</a>
                    <a href="{$WEB_ROOT}/policies.php#iade" class="footer-link">İade</a>
                    <span style="color:var(--dark-border);">|</span>
                    <span style="font-size:0.75rem; font-weight:600; letter-spacing:0.04em; color:var(--text-dark-muted);">VISA · MASTERCARD · AMEX</span>
                </div>
            </div>
        </div>
    </footer>

    <div id="fullpage-overlay" class="w-hidden">
        <div class="outer-wrapper">
            <div class="inner-wrapper">
                <img src="{$WEB_ROOT}/assets/img/overlay-spinner.svg" alt="">
                <br>
                <span class="msg"></span>
            </div>
        </div>
    </div>

    <div class="modal system-modal fade" id="modalAjax" tabindex="-1" role="dialog" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title"></h5>
                    <button type="button" class="close" data-dismiss="modal">
                        <span aria-hidden="true">&times;</span>
                        <span class="sr-only">{lang key='close'}</span>
                    </button>
                </div>
                <div class="modal-body">
                    {lang key='loading'}
                </div>
                <div class="modal-footer">
                    <div class="float-left loader">
                        <i class="fas fa-circle-notch fa-spin"></i>
                        {lang key='loading'}
                    </div>
                    <button type="button" class="btn btn-default" data-dismiss="modal">
                        {lang key='close'}
                    </button>
                    <button type="button" class="btn btn-primary modal-submit">
                        {lang key='submit'}
                    </button>
                </div>
            </div>
        </div>
    </div>

    <form method="get" action="{$currentpagelinkback}">
        <div class="modal modal-localisation" id="modalChooseLanguage" tabindex="-1" role="dialog">
            <div class="modal-dialog modal-lg" role="document">
                <div class="modal-content">
                    <div class="modal-body">
                        <button type="button" class="close text-light" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>

                        {if $languagechangeenabled && count($locales) > 1}
                            <h5 class="h5 pt-5 pb-3">{lang key='chooselanguage'}</h5>
                            <div class="row item-selector">
                                <input type="hidden" name="language" data-current="{$language}" value="{$language}" />
                                {foreach $locales as $locale}
                                    <div class="col-4">
                                        <a href="#" class="item{if $language == $locale.language} active{/if}" data-value="{$locale.language}">
                                            {$locale.localisedName}
                                        </a>
                                    </div>
                                {/foreach}
                            </div>
                        {/if}
                        {if !$loggedin && $currencies}
                            <p class="h5 pt-5 pb-3">{lang key='choosecurrency'}</p>
                            <div class="row item-selector">
                                <input type="hidden" name="currency" data-current="{$activeCurrency.id}" value="">
                                {foreach $currencies as $selectCurrency}
                                    <div class="col-4">
                                        <a href="#" class="item{if $activeCurrency.id == $selectCurrency.id} active{/if}" data-value="{$selectCurrency.id}">
                                            {$selectCurrency.prefix} {$selectCurrency.code}
                                        </a>
                                    </div>
                                {/foreach}
                            </div>
                        {/if}
                    </div>
                    <div class="modal-footer">
                        <button type="submit" class="btn btn-default">{lang key='apply'}</button>
                    </div>
                </div>
            </div>
        </div>
    </form>

    {if !$loggedin && $adminLoggedIn}
        <a href="{$WEB_ROOT}/logout.php?returntoadmin=1" class="btn btn-return-to-admin" data-toggle="tooltip" data-placement="bottom" title="{if $adminMasqueradingAsClient}{lang key='adminmasqueradingasclient'} {lang key='logoutandreturntoadminarea'}{else}{lang key='adminloggedin'} {lang key='returntoadminarea'}{/if}">
            <i class="fas fa-redo-alt"></i>
            <span class="d-none d-md-inline-block">{lang key="admin.returnToAdmin"}</span>
        </a>
    {/if}

    {include file="$template/includes/generate-password.tpl"}
    <script src="{assetPath file='js/novahost.js'}?v={$versionHash}"></script>
    {if $nhStaticPageScripts}
        {foreach $nhStaticPageScripts as $nhStaticPageScript}
            <script src="{$WEB_ROOT}/templates/{$template}/js/{$nhStaticPageScript}?v={$versionHash}"></script>
        {/foreach}
    {/if}
    {$footeroutput}

</body>
</html>
