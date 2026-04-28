<?php

use WHMCS\ClientArea;

if (!defined('CLIENTAREA')) {
    define('CLIENTAREA', true);
}

require_once __DIR__ . '/../init.php';

function novahost_static_page_definitions(): array
{
    return [
        'brand-registration' => [
            'file' => 'brand-registration.html',
            'title' => 'Marka Tescil',
            'description' => 'Marka başvurusu, danışmanlık ve tescil süreçleri için icroHOST hizmet sayfası.',
        ],
        'corporate' => [
            'file' => 'corporate.html',
            'title' => 'Hakkımızda',
            'description' => 'icroHOST altyapısı, operasyon yaklaşımı ve kurumsal hizmet standartları.',
        ],
        'domain' => [
            'file' => 'domain.html',
            'title' => 'Domain Tescil',
            'description' => 'Alan adı sorgulama, tescil, transfer ve domain güvenliği çözümleri.',
        ],
        'email-services' => [
            'file' => 'email-services.html',
            'title' => 'E-Posta Hizmetleri',
            'description' => 'Kurumsal e-posta, spam koruması ve güvenli posta altyapısı.',
        ],
        'hosting' => [
            'file' => 'hosting.html',
            'title' => 'Hosting Paketleri',
            'description' => 'Linux, Windows, WordPress, reseller ve özel hosting çözümleri.',
        ],
        'hosting-eticaret' => [
            'file' => 'hosting-eticaret.html',
            'title' => 'E-Ticaret Hosting',
            'description' => 'WooCommerce, OpenCart ve Magento için optimize hosting altyapısı.',
        ],
        'hosting-kurumsal' => [
            'file' => 'hosting-kurumsal.html',
            'title' => 'Kurumsal Hosting',
            'description' => 'SLA odaklı, yüksek kaynaklı ve yönetilebilir kurumsal hosting.',
        ],
        'hosting-linux' => [
            'file' => 'hosting-linux.html',
            'title' => 'Linux Hosting',
            'description' => 'cPanel, LiteSpeed ve NVMe SSD destekli Linux hosting paketleri.',
        ],
        'hosting-oyun' => [
            'file' => 'hosting-oyun.html',
            'title' => 'Oyun Hosting',
            'description' => 'Düşük gecikmeli oyun sunucusu ve oyun topluluğu hosting çözümleri.',
        ],
        'hosting-radyo' => [
            'file' => 'hosting-radyo.html',
            'title' => 'Radyo Hosting',
            'description' => 'Shoutcast ve Icecast yayınları için kesintisiz radyo hosting.',
        ],
        'hosting-reseller' => [
            'file' => 'hosting-reseller.html',
            'title' => 'Reseller Hosting',
            'description' => 'WHM ve cPanel destekli white-label reseller hosting altyapısı.',
        ],
        'hosting-seo' => [
            'file' => 'hosting-seo.html',
            'title' => 'SEO Hosting',
            'description' => 'Farklı IP blokları ve lokasyon seçenekleriyle SEO odaklı hosting.',
        ],
        'hosting-windows' => [
            'file' => 'hosting-windows.html',
            'title' => 'Windows Hosting',
            'description' => 'ASP.NET, MSSQL ve Plesk destekli Windows hosting paketleri.',
        ],
        'hosting-wordpress' => [
            'file' => 'hosting-wordpress.html',
            'title' => 'WordPress Hosting',
            'description' => 'WordPress için optimize edilmiş güvenli ve hızlı hosting altyapısı.',
        ],
        'panel-cpanel' => [
            'file' => 'panel-cpanel.html',
            'title' => 'cPanel Lisansı',
            'description' => 'cPanel lisans paketleri ve kontrol paneli çözümleri.',
        ],
        'panel-directadmin' => [
            'file' => 'panel-directadmin.html',
            'title' => 'DirectAdmin Lisansı',
            'description' => 'DirectAdmin lisans paketleri ve yönetim paneli çözümleri.',
        ],
        'panel-plesk' => [
            'file' => 'panel-plesk.html',
            'title' => 'Plesk Lisansı',
            'description' => 'Plesk lisans paketleri ve Windows/Linux panel çözümleri.',
        ],
        'policies' => [
            'file' => 'policies.html',
            'title' => 'Yasal Sözleşmeler',
            'description' => 'Hizmet sözleşmesi, KVKK, gizlilik ve iade politikaları.',
        ],
        'server' => [
            'file' => 'server.html',
            'title' => 'Sunucu Çözümleri',
            'description' => 'VDS, VPS, cloud, dedicated, colocation ve yedekleme çözümleri.',
        ],
        'server-cloud' => [
            'file' => 'server-cloud.html',
            'title' => 'Cloud Sunucu',
            'description' => 'Ölçeklenebilir ve yüksek erişilebilir cloud sunucu paketleri.',
        ],
        'server-colocation' => [
            'file' => 'server-colocation.html',
            'title' => 'Colocation',
            'description' => 'Sunucularınızı icroHOST veri merkezinde güvenle barındırın.',
        ],
        'server-dedicated' => [
            'file' => 'server-dedicated.html',
            'title' => 'Dedicated Server',
            'description' => 'Size özel fiziksel donanım ve yüksek performanslı sunucu altyapısı.',
        ],
        'server-vds' => [
            'file' => 'server-vds.html',
            'title' => 'VDS Sunucu',
            'description' => 'Tam izolasyonlu, root erişimli VDS sunucu paketleri.',
        ],
        'server-vps' => [
            'file' => 'server-vps.html',
            'title' => 'VPS Paketleri',
            'description' => 'Uygun maliyetli sanal sunucu paketleri ve yönetim seçenekleri.',
        ],
        'server-yedekleme' => [
            'file' => 'server-yedekleme.html',
            'title' => 'Yedekleme Çözümleri',
            'description' => 'Otomatik yedekleme, saklama ve hızlı geri yükleme çözümleri.',
        ],
    ];
}

function novahost_static_link_map(): array
{
    return [
        'index.html' => 'index.php',
        'brand-registration.html' => 'brand-registration.php',
        'contact.html' => 'contact.php',
        'corporate.html' => 'corporate.php',
        'domain.html' => 'domain.php',
        'email-services.html' => 'email-services.php',
        'hosting.html' => 'hosting.php',
        'hosting-eticaret.html' => 'hosting-eticaret.php',
        'hosting-kurumsal.html' => 'hosting-kurumsal.php',
        'hosting-linux.html' => 'hosting-linux.php',
        'hosting-oyun.html' => 'hosting-oyun.php',
        'hosting-radyo.html' => 'hosting-radyo.php',
        'hosting-reseller.html' => 'hosting-reseller.php',
        'hosting-seo.html' => 'hosting-seo.php',
        'hosting-windows.html' => 'hosting-windows.php',
        'hosting-wordpress.html' => 'hosting-wordpress.php',
        'panel-cpanel.html' => 'panel-cpanel.php',
        'panel-directadmin.html' => 'panel-directadmin.php',
        'panel-plesk.html' => 'panel-plesk.php',
        'policies.html' => 'policies.php',
        'server.html' => 'server.php',
        'server-cloud.html' => 'server-cloud.php',
        'server-colocation.html' => 'server-colocation.php',
        'server-dedicated.html' => 'server-dedicated.php',
        'server-vds.html' => 'server-vds.php',
        'server-vps.html' => 'server-vps.php',
        'server-yedekleme.html' => 'server-yedekleme.php',
        'login.html' => 'login.php',
        'register.html' => 'register.php',
        'dashboard.html' => 'clientarea.php',
        'dashboard-services.html' => 'clientarea.php?action=services',
        'dashboard-domains.html' => 'clientarea.php?action=domains',
        'dashboard-invoices.html' => 'clientarea.php?action=invoices',
        'dashboard-tickets.html' => 'supporttickets.php',
        'dashboard-new-ticket.html' => 'submitticket.php',
        'dashboard-settings.html' => 'clientarea.php?action=details',
    ];
}

function novahost_extract_static_page(string $filePath): array
{
    if (!is_readable($filePath)) {
        return [
            'content' => '<section class="section"><div class="container"><div class="alert alert-warning">Sayfa içeriği bulunamadı.</div></div></section>',
            'scripts' => [],
        ];
    }

    $html = file_get_contents($filePath);
    preg_match_all('~<style\b[^>]*>(.*?)</style>~is', $html, $styleMatches);
    preg_match_all('~<script\b[^>]*src=["\'](?:js/)?([^"\']+)["\'][^>]*></script>~i', $html, $scriptMatches);

    $content = $html;
    if (preg_match('~<main\b[^>]*>(.*?)</main>~is', $html, $mainMatch)) {
        $content = $mainMatch[1];
    } elseif (preg_match('~<body\b[^>]*>(.*?)</body>~is', $html, $bodyMatch)) {
        $content = $bodyMatch[1];
    }

    $content = preg_replace('~<script\b[^>]*>.*?</script>~is', '', $content);

    $styles = '';
    foreach ($styleMatches[1] ?? [] as $style) {
        $styles .= "<style>\n" . $style . "\n</style>\n";
    }

    $scripts = [];
    foreach ($scriptMatches[1] ?? [] as $script) {
        $script = basename($script);
        if ($script === 'components.js') {
            continue;
        }
        $scripts[$script] = true;
    }

    return [
        'content' => $styles . $content,
        'scripts' => array_keys($scripts),
    ];
}

function novahost_rewrite_static_content(string $content): string
{
    foreach (novahost_static_link_map() as $from => $to) {
        $quoted = preg_quote($from, '~');
        $content = preg_replace('~(?<=["\'(=/])' . $quoted . '(?=([#?"\')]|$))~', $to, $content);
    }

    $content = str_replace(
        [
            'src="img/',
            "src='img/",
            'href="css/style.css"',
            "href='css/style.css'",
        ],
        [
            'src="templates/novahost/img/',
            "src='templates/novahost/img/",
            'href="templates/novahost/css/custom.css"',
            "href='templates/novahost/css/custom.css'",
        ],
        $content
    );

    $content = str_replace(
        [
            'src="vds_performance_feature_1776867900667.png"',
            'src="vds_root_feature_1776868008306.png"',
        ],
        [
            'src="https://images.unsplash.com/photo-1558494949-ef010cbdcc48?auto=format&fit=crop&w=800&q=80"',
            'src="https://images.unsplash.com/photo-1451187580459-43490279c0fa?auto=format&fit=crop&w=800&q=80"',
        ],
        $content
    );

    return $content;
}

function novahost_output_static_page(string $key): void
{
    $pages = novahost_static_page_definitions();
    $page = $pages[$key] ?? null;

    if (!$page) {
        header($_SERVER['SERVER_PROTOCOL'] . ' 404 Not Found');
        $page = [
            'file' => '',
            'title' => 'Sayfa Bulunamadı',
            'description' => 'İstenen icroHOST sayfası bulunamadı.',
        ];
    }

    $static = novahost_extract_static_page(__DIR__ . '/../static-pages/' . $page['file']);
    $content = novahost_rewrite_static_content($static['content']);

    $ca = new ClientArea();
    $ca->setPageTitle($page['title']);
    $ca->addToBreadCrumb('index.php', 'Anasayfa');
    $ca->addToBreadCrumb($key . '.php', $page['title']);
    $ca->initPage();
    $ca->assign('nhStaticPageKey', $key);
    $ca->assign('nhStaticPageTitle', $page['title']);
    $ca->assign('nhStaticPageDescription', $page['description']);
    $ca->assign('nhStaticPageContent', $content);
    $ca->assign('nhStaticPageScripts', $static['scripts']);
    $ca->setTemplate('staticpage');
    $ca->output();
}
