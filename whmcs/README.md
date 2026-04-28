# icroHOST WHMCS Theme Package

Bu klasor, mevcut icroHOST statik site tasarimini WHMCS ile kullanmak icin hazirlanan tema paketini icerir.

## Icerik

- `templates/novahost`
  icroHOST markali WHMCS sistem temasi.
- `templates/orderforms/novahost_cart`
  `standard_cart` uzerine kurulu icroHOST siparis akisi temasi.
- `static-pages`
  Kök dizindeki güncel `.html` dosyalarının WHMCS içinde render edilebilir kopyaları.
- `includes/novahost-static-pages.php`
  Statik HTML sayfalarından `<main>` içeriğini alıp WHMCS tema kabuğu içinde gösteren ortak PHP helper.
- `*.php`
  Hosting, sunucu, domain, e-posta, panel, kurumsal ve yasal sayfalar için WHMCS client area giriş dosyaları.
- `.htaccess`
  Eski `.html` URL'lerini yeni WHMCS `.php` veya core client area rotalarına yönlendiren rewrite kuralları.
- `templates/novahost/includes/clientarea-nav.tpl`
  Müşteri paneli alt sayfaları için ortak üst menü/kimlik bloğu bileşeni.
- `templates/novahost/includes/clientarea-page.tpl`
  Müşteri panelindeki detay ve işlem sayfaları için ortak icroHOST panel kabuğu.
- `templates/novahost/includes/page-panel.tpl`
  Login, kayıt, bilgi bankası, duyuru, indirme ve sistem durumu gibi genel WHMCS sayfaları için ortak içerik kabuğu.
- `templates/novahost/clientareaproducts.tpl`, `clientareadomains.tpl`, `clientareainvoices.tpl`,
  `supportticketslist.tpl`, `submitticket.tpl`, `clientareadetails.tpl`
  Ana müşteri işlemleri için icroHOST panel kabuğuna alınmış ek sayfa şablonları.
- Hizmet detayı, domain detay/ek işlem ekranları, fatura görüntüleme, ödeme yöntemleri,
  destek talebi detayı, güvenlik, şifre, kişiler, e-posta geçmişi, satış ortaklığı,
  bilgi bankası, duyurular, indirmeler, ağ/sunucu durumu, giriş, kayıt, şifre sıfırlama,
  teklifler, e-posta görüntüleme, ödeme yöntemi varyantları, iki aşamalı doğrulama,
  abonelikten çıkış ve hata ekranları için parent `twenty-one` iş mantığını koruyan
  icroHOST override şablonları.

## Kurulum

1. `whmcs/templates/novahost` klasorunu WHMCS kurulumunuzdaki `templates/` klasorune kopyalayin.
2. `whmcs/templates/orderforms/novahost_cart` klasorunu WHMCS kurulumunuzdaki `templates/orderforms/` klasorune kopyalayin.
3. `whmcs/includes/novahost-static-pages.php`, `whmcs/static-pages/` ve `whmcs/*.php` dosyalarini WHMCS ana dizinine kopyalayin.
4. WHMCS ana dizininde mevcut `.htaccess` varsa `whmcs/.htaccess` icindeki icroHOST redirect kurallarini mevcut dosyaniza ekleyin. Mevcut dosya yoksa bu `.htaccess` dosyasini dogrudan kullanabilirsiniz.
5. WHMCS yonetim panelinde:
   - `Configuration > System Settings > General Settings > General`
     alanindan `System Theme` olarak `icroHOST WHMCS` secin.
   - `Configuration > System Settings > General Settings > Ordering`
     alanindan `Default Order Form Template` olarak `novahost_cart` secin.

## Notlar

- Tema, WHMCS dokumantasyonunda onerilen child theme yaklasimi ile `twenty-one` temasini ebeveyn olarak kullanir.
- Siparis tarafi `standard_cart` child template olarak kuruldu; override edilmeyen adimlar varsayilan akistan miras alinir.
- Header ve footer linkleri WHMCS uyumlu `index.php`, `hosting.php`, `server.php`, `domain.php` gibi rotalara yonlenir.
- Eski `dashboard*.html` demo panel URL'leri WHMCS `clientarea.php`, `supporttickets.php` ve `submitticket.php` rotalarina yonlendirilir.
- Eger WHMCS'i alt dizinde (`/billing` gibi) kullaniyorsaniz bu yapi, ana site ile WHMCS client area'nin ayni domainde birlikte calistigi senaryoya uygundur.
