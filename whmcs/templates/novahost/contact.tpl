<section class="page-hero">
    <div class="container page-hero-inner">
        <span class="label-dark" style="margin-bottom:1.5rem;">İletişim</span>
        <h1 class="page-hero-title">Ekibimize Ulaşın</h1>
        <p class="page-hero-desc">Satış, teknik destek ve kurumsal teklif talepleriniz için doğru yerdesiniz. Ekibimiz en kısa sürede sizinle iletişime geçer.</p>
    </div>
</section>

<section class="section section-gray">
    <div class="container">
        <div class="contact-split">
            <div>
                <span class="label-text" style="margin-bottom:1.25rem;">Destek Kanalları</span>
                <h2 class="section-title" style="margin-bottom:1rem;">Bize ulaşmak çok kolay</h2>
                <p class="section-desc" style="margin-bottom:2rem;">Her türlü teknik destek ve satış sorusu için ekibimiz burada. Ortalama ilk yanıt süremiz 3 dakikadır.</p>

                <div class="contact-info">
                    <div class="c-info-item">
                        <div class="c-info-icon">
                            <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6 19.79 19.79 0 0 1-3.07-8.67A2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72 12.84 12.84 0 0 0 .7 2.81 2 2 0 0 1-.45 2.11L8.09 9.91a16 16 0 0 0 6 6l1.27-1.27a2 2 0 0 1 2.11-.45 12.84 12.84 0 0 0 2.81.7A2 2 0 0 1 22 16.92z" /></svg>
                        </div>
                        <div>
                            <div class="c-info-label">Telefon</div>
                            <div class="c-info-value">0850 123 45 67</div>
                        </div>
                    </div>

                    <div class="c-info-item">
                        <div class="c-info-icon">
                            <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z" /><polyline points="22,6 12,13 2,6" /></svg>
                        </div>
                        <div>
                            <div class="c-info-label">E-Posta</div>
                            <div class="c-info-value">destek@novahost.com.tr</div>
                        </div>
                    </div>

                    <div class="c-info-item">
                        <div class="c-info-icon">
                            <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z" /><circle cx="12" cy="10" r="3" /></svg>
                        </div>
                        <div>
                            <div class="c-info-label">Adres</div>
                            <div class="c-info-value">Bilişim Vadisi, Teknoloji Blv. No:1,<br>41400 Gebze / Kocaeli</div>
                        </div>
                    </div>
                </div>

                <div class="contact-points">
                    <div class="contact-point">
                        <h4>Satış Ekibi</h4>
                        <p>Paket seçimi, kurumsal teklif ve özel yapılandırmalar için bizimle iletişime geçin.</p>
                    </div>
                    <div class="contact-point">
                        <h4>Teknik Destek</h4>
                        <p>Sunucu, hosting ve e-posta altyapılarınız için uzman teknik ekip 7/24 yanınızda.</p>
                    </div>
                    <div class="contact-point">
                        <h4>Ofis Ziyareti</h4>
                        <p>Randevulu kurumsal görüşmeler için Gebze ofisimizde sizi ağırlayabiliriz.</p>
                    </div>
                </div>
            </div>

            <div class="contact-form-card">
                <div>
                    <span class="label-text" style="margin-bottom:0.875rem;">Hızlı Form</span>
                    <h3 style="font-size:1.625rem; letter-spacing:-0.03em; margin-bottom:0.5rem;">Mesaj bırakın</h3>
                    <p style="color:var(--gray-500); font-size:0.95rem;">İhtiyacınızı kısaca yazın, ekibimiz size en uygun çözümle geri dönsün.</p>
                </div>

                {if $sent}
                    {include file="$template/includes/alert.tpl" type="success" msg="{lang key='contactsent'}" textcenter=true}
                {/if}

                {if $errormessage}
                    {include file="$template/includes/alert.tpl" type="error" errorshtml=$errormessage}
                {/if}

                {if !$sent}
                    <form method="post" action="contact.php" role="form">
                        <input type="hidden" name="action" value="send" />

                        <div class="contact-form-grid">
                            <div class="form-group">
                                <label class="form-label" for="inputName">{lang key='supportticketsclientname'}</label>
                                <input type="text" name="name" value="{$name}" class="form-input" id="inputName" />
                            </div>
                            <div class="form-group">
                                <label class="form-label" for="inputEmail">{lang key='supportticketsclientemail'}</label>
                                <input type="email" name="email" value="{$email}" class="form-input" id="inputEmail" />
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="form-label" for="inputSubject">{lang key='supportticketsticketsubject'}</label>
                            <input type="text" name="subject" value="{$subject}" class="form-input" id="inputSubject" />
                        </div>

                        <div class="form-group">
                            <label class="form-label" for="inputMessage">{lang key='contactmessage'}</label>
                            <textarea name="message" rows="7" class="form-input" id="inputMessage">{$message}</textarea>
                        </div>

                        {if $captcha}
                            <div class="text-center margin-bottom">
                                {include file="$template/includes/captcha.tpl"}
                            </div>
                        {/if}

                        <button type="submit" class="btn btn-primary{$captcha->getButtonClass($captchaForm)}" style="justify-content:center; padding:1rem;">
                            {lang key='contactsend'} →
                        </button>
                    </form>
                {/if}
            </div>
        </div>
    </div>
</section>

<section class="cta-section">
    <div class="cta-inner">
        <h2 class="cta-title">Kurumsal çözüm mü arıyorsunuz?</h2>
        <p class="cta-desc">İhtiyacınıza uygun altyapıyı birlikte belirleyelim.</p>
        <div class="cta-btns">
            <a href="{$WEB_ROOT}/server.php" class="btn btn-white btn-lg">Sunucu Çözümleri</a>
            <a href="{$WEB_ROOT}/hosting.php" class="btn btn-outline-white btn-lg">Hosting Paketleri</a>
        </div>
    </div>
</section>
