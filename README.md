# VVS GeoData

[GeoSite](https://github.com/iknowthatcashonme/vvs-geodata/releases/latest/download/geosite.dat) и [GeoIP](https://github.com/iknowthatcashonme/vvs-geodata/releases/latest/download/geoip.dat) выпускаются в 01:17 UTC и при изменении списков или сборки в main. В описании релиза указаны коммит списка доменов и SHA-256 исходной GeoIP и результатов.

[Сборщики](.github/workflows/release.yml) закреплены по коммитам. [V2Fly DLC](https://github.com/v2fly/domain-list-community) даёт категории private, category-ru, youtube и tiktok по [лицензии MIT](LICENSE-DLC). [V2Fly GeoIP](https://github.com/v2fly/geoip) отбирает private и ru из [XTLS geoip-full.dat](https://github.com/XTLS/Xray-rules-dat/releases). При распространении учитывайте лицензии исходных данных.

Исключения основаны на [снимке Masquerade](https://assets.contentdelivery.app/routing/xray/). В vvs-proxy входят 0x0, прежние домены YouTube, два отдельных домена и сети CC. В vvs-direct входят прежние российские исключения и адреса TOR. Убраны ошибочный include и двойные префиксы full, без принудительного маршрута для www.gstatic.com и www.google.com. В vvs-block входят девять доменов из правил блокировки.

Для локальной сборки поместите каталог data из DLC и geoip-full.dat под именем xtls.dat в корень проекта. Добавьте собранные dlc и geoip в PATH и выполните `bash build.sh`. Результат появится в dist.
