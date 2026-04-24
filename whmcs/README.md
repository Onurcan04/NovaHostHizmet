# NovaHost WHMCS Theme Package

Bu klasor, mevcut NovaHost statik site tasarimini WHMCS ile kullanmak icin hazirlanan tema paketini icerir.

## Icerik

- `templates/novahost`
  NovaHost markali WHMCS sistem temasi.
- `templates/orderforms/novahost_cart`
  `standard_cart` uzerine kurulu NovaHost siparis akisi temasi.

## Kurulum

1. `whmcs/templates/novahost` klasorunu WHMCS kurulumunuzdaki `templates/` klasorune kopyalayin.
2. `whmcs/templates/orderforms/novahost_cart` klasorunu WHMCS kurulumunuzdaki `templates/orderforms/` klasorune kopyalayin.
3. WHMCS yonetim panelinde:
   - `Configuration > System Settings > General Settings > General`
     alanindan `System Theme` olarak `NovaHost WHMCS` secin.
   - `Configuration > System Settings > General Settings > Ordering`
     alanindan `Default Order Form Template` olarak `novahost_cart` secin.

## Notlar

- Tema, WHMCS dokumantasyonunda onerilen child theme yaklasimi ile `twenty-one` temasini ebeveyn olarak kullanir.
- Siparis tarafi `standard_cart` child template olarak kuruldu; override edilmeyen adimlar varsayilan akistan miras alinir.
- Header ve footer linkleri mevcut statik NovaHost site yapisina gore `/index.html`, `/hosting.html`, `/server.html` gibi kok URL'lere yonlenir.
- Eger WHMCS'i alt dizinde (`/billing` gibi) kullaniyorsaniz bu yapi, ana site ile WHMCS client area'nin ayni domainde birlikte calistigi senaryoya uygundur.
