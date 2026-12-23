<p align="center">
  <img src="assets/banner.svg" alt="EMYDPI · Discord, Roblox ve Wattpad için yerel proxy" width="100%">
</p>

<p align="center">
  <a href="https://github.com/yigitislamoglu/EMYDPI/releases/latest"><img src="https://img.shields.io/github/v/release/yigitislamoglu/EMYDPI?style=for-the-badge&color=111111&label=S%C3%BCr%C3%BCm" alt="Son Sürüm"></a>
  <a href="https://github.com/yigitislamoglu/EMYDPI/releases"><img src="https://img.shields.io/github/downloads/yigitislamoglu/EMYDPI/total?style=for-the-badge&color=111111&label=%C4%B0ndirme" alt="Toplam İndirme"></a>
  <a href="https://github.com/yigitislamoglu/EMYDPI/stargazers"><img src="https://img.shields.io/github/stars/yigitislamoglu/EMYDPI?style=for-the-badge&color=111111&label=Y%C4%B1ld%C4%B1z" alt="Yıldız"></a>
  <img src="https://img.shields.io/badge/Platform-Windows%20%7C%20Linux%20%7C%20macOS-111111?style=for-the-badge" alt="Platformlar">
</p>

**EMYDPI**, Discord, Roblox ve Wattpad için yerel bir bağlantı aracıdır. Seçtiğin servislerin alan adlarını bilgisayarında çalışan bir proxy’ye yönlendirir. Kullanılabilir bağlantı yöntemleri internet sağlayıcısına ve ağ koşullarına göre değişir.

## İndir

| Platform | Resmî paket | Kurulum |
| --- | --- | --- |
| Windows 10 / 11 | [**EMYDPI.zip**](https://github.com/yigitislamoglu/EMYDPI/releases/latest/download/EMYDPI.zip) · 2.4.1 | [Windows](#windows) |
| Linux · systemd | [**EMYDPI-Linux.tar.gz**](https://github.com/yigitislamoglu/EMYDPI/releases/latest/download/EMYDPI-Linux.tar.gz) · 2.4.1 | [Linux](linux/README.md) |
| macOS 13+ · M serisi | [**Apple Silicon DMG**](https://github.com/yigitislamoglu/EMYDPI/releases/download/macos-2.4.0-beta.1/EMYDPI-macOS-arm64.dmg) · Beta 1 | [macOS](macos/README.md) |
| macOS 13+ · Intel | [**Intel DMG**](https://github.com/yigitislamoglu/EMYDPI/releases/download/macos-2.4.0-beta.1/EMYDPI-macOS-x86_64.dmg) · Beta 1 | [macOS](macos/README.md) |

> macOS indirmeleri 2.4.0 beta sürümündedir. 2.4.1 paketleri Windows ve Linux içindir.

[Son sürüm ve SHA-256 dosyası](https://github.com/yigitislamoglu/EMYDPI/releases/latest) · [Değişiklik günlüğü](CHANGELOG.md) · [Nasıl çalışır?](NASIL-CALISIR.md) · [Sorun bildir](https://github.com/yigitislamoglu/EMYDPI/issues/new/choose)

> [!WARNING]
> Yalnızca bu deponun **Releases** sayfasındaki dosyaları indir. Yorumlarda veya özel mesajlarda gönderilen PowerShell komutlarını çalıştırma. Mac betasının Apple Developer ID imzası ve noter onayı yoktur. Gatekeeper açılışı engelleyebilir.

## Windows

1. ZIP’i kalıcı bir klasöre çıkar. Uygulamayı arşivin içinden çalıştırma.
2. **EMYDPI.bat** dosyasını aç. Kurulum, seçilen servislerin `hosts` kayıtları, DNS kuralları ve zamanlanmış görev için yönetici izni ister.
3. **Discord**, **Roblox** ve **Wattpad** seçeneklerinden istediklerini aç. Yöntemi **Otomatik** bırakıp **Kur**’a bas.
4. **Çalışıyor** göründüğünde ilgili uygulamayı veya tarayıcıyı yeniden aç.

**Güncelleme** için eski sürümü durdurup kapat. Yeni paketi ayrı klasöre çıkar, oradan **Kur** veya **Onar** seçeneğini kullan. Önceki sürümde sistem DNS’ini EMYDPI ile değiştirdiysen geri almak için önce eski klasördeki **Ayarlar** bölümünü kullan. 2.4.0 kurulumda mevcut sistem DNS ayarını korur.

**Kaldırma** için **Ayarlar → EMYDPI’yi kaldır** seçeneğini kullan. Kaldırma tamamlanınca klasörü silebilirsin.

<details>
<summary>Windows arayüzünü göster</summary>

![Windows durum ekranı](assets/gui.png)

</details>

## Bağlantı sorunları

| Belirti | Kontrol |
| --- | --- |
| Discord tarayıcıda açılıyor, masaüstünde güncellemede kalıyor | **Bağlantı testi → Discord tanısı** ile son beş dakikanın özetini al. Ardından **Testi başlat** ve **Discord masaüstü güncellemesi** bölümüne bak. |
| Yerel proxy başlamıyor | Günlükte 443 portu veya çakışan uygulama uyarısı olup olmadığını kontrol et. |
| Ağ değişince diğer siteler de açılmıyor | EMYDPI’yi durdurup genel bağlantıyı kontrol et. Daha önce manuel ayarladığın DNS adreslerini değiştirmeden önce kaydet. |

HTTPS testinin geçmesi Discord’un açıldığını garanti etmez. Vodafone ve Linyit üzerinde son sürümün gerçek istemci sonuçlarını bekliyoruz. [Sorun bildirirken](https://github.com/yigitislamoglu/EMYDPI/issues/new/choose) sürüm, işletim sistemi, sağlayıcı ve takıldığın adımı belirt. Raporu paylaşmadan önce incele. Ham günlük, hesap bilgisi veya modem etiketi paylaşma.

## Ek site ekleme

Hazır servislerin dışında bir alan adını da aynı yoldan geçirebilirsin. Liste EMYDPI klasöründeki `emydpi-sites.txt` dosyasında tutulur (satır başına bir alan adı) ve yalnızca senin eklediğin adları içerir.

| Platform | Ekle | Sil | Listele |
| --- | --- | --- | --- |
| Windows | `EMYDPI.bat konsol` → **[S] Ek siteler** → **Site ekle** | aynı menü → **Site sil** | aynı menü |
| Linux | `sudo ./emydpi.sh sites add ornek.com` | `sudo ./emydpi.sh sites remove ornek.com` | `./emydpi.sh sites` |
| macOS | `~/Library/Application Support/EMYDPI/emydpi-sites.txt` dosyasını düzenle, bağlantıyı durdurup yeniden başlat | | |

- Windows’ta alt alan adları (`cdn.ornek.com`) DNS kuralıyla kendiliğinden dahil olur. Linux ve macOS’ta `hosts` joker desteklemediği için yalnızca `ornek.com` ve `www.ornek.com` yönlendirilir; diğer alt alan adlarını ayrı satır olarak ekle.
- Yöntem yalnızca alan adına bakan engellerde işe yarar. IP adresinden engellenen siteler açılmaz.
- Ek siteler, seçili servisler için öğrenilen bağlantı yöntemini değiştirmez.

## Bildirim alanı simgesi (Windows, isteğe bağlı)

Durumu görev çubuğunun sağ alt köşesinden izlemek için EMYDPI klasöründe şunu bir kez çalıştır:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\emydpi-tray-setup.ps1
```

Simge çalışırken yeşil, proxy durduğunda kırmızı olur ve oturum açılışında kendiliğinden başlar. Sağ tık menüsünden proxy’yi başlatıp durdurabilir, bağlantıyı test edebilir, ek siteleri düzenleyebilir ve günlüğü açabilirsin. Başlat ve durdur yönetici izni istemez; site listesini uygulamak ister. Kaldırmak için aynı komuta `-Remove` ekle.

## Bağlantı ve gizlilik

- Windows motoru yerel olarak `127.0.0.1:443` üzerinde çalışır. Otomatik mod 19 genel yöntem arasından seçim yapar ve Discord güncelleme adresleri için ek bağlantı seçenekleri kullanır.
- Windows ve Linux DNS sorgularında HTTPS üzerinden DNS’i (DoH) önceliklendirir. Yedek Quad9 sorguları şifresiz UDP kullanabilir. Windows’ta genel Cloudflare DNS ayarı isteğe bağlıdır.
- Windows sürüm kontrolü GitHub’a bağlanır. Günlükler yerel olarak tutulur. Ayrıntılar için [teknik rehbere](NASIL-CALISIR.md) bakabilirsin.
- Windows paketini doğrulamak için PowerShell’de `Get-FileHash .\EMYDPI.zip -Algorithm SHA256` çalıştır ve sonucu sürümdeki `SHA256SUMS.txt` ile karşılaştır.

## Geliştirme

Windows kaynakları depo kökünde, [Linux motoru](linux/) ve [macOS uygulaması](macos/) kendi klasörlerindedir. [Testler](tests/) yerel TLS kontrollerini ve isteğe bağlı gerçek Discord güncelleme testini içerir.

### Codex ve Vercel Skills

Proje kapsamındaki Codex becerileri `.agents/skills` altında bulunur.

| Beceri | Kullanım |
| --- | --- |
| [find-skills](.agents/skills/find-skills/) | Yeni becerileri bulma |
| [systematic-debugging](.agents/skills/systematic-debugging/) | Hataların kök nedenini araştırma |
| [verification-before-completion](.agents/skills/verification-before-completion/) | Sonuçları test çıktılarıyla doğrulama |
| [test-driven-development](.agents/skills/test-driven-development/) | Test odaklı geliştirme |
| [github-actions-hardening](.agents/skills/github-actions-hardening/) | GitHub Actions güvenlik incelemesi |
| [differential-review](.agents/skills/differential-review/) | Değişikliklerin güvenlik incelemesi |
| [write-swift](.agents/skills/write-swift/) | macOS Swift geliştirme |
| [emydpi-network-diagnostics](.agents/skills/emydpi-network-diagnostics/) | Projeye özel bağlantı tanısı |
| [emydpi-cross-platform-tests](.agents/skills/emydpi-cross-platform-tests/) | Platformlara göre test seçimi |
| [emydpi-release](.agents/skills/emydpi-release/) | Paket ve sürüm doğrulama |

Üç `emydpi-` becerisi yerel olarak yazıldı. Dış kaynaklı becerilerin sürümleri `skills-lock.json` dosyasında kayıtlıdır. `differential-review` için dizinde Snyk uyarısı bulunuyor. Kullanımda proje kuralları için [AGENTS.md](AGENTS.md) dosyasına bak. Üçüncü taraf lisansları [burada](THIRD_PARTY_SKILLS.md) bulunur.

Geliştirme araçlarını kurmak için proje klasöründe Node.js ve npm ile `npm ci` çalıştır. Codex için `find-skills` becerisi `.agents/skills` altında bulunur. Sürümler `package-lock.json` ve `skills-lock.json` ile sabitlenir.

- Kurulu becerileri listelemek için `npm run skills -- list --agent codex`
- Proje becerilerinin güncellemelerini kontrol etmek için `npm run skills -- check -p`
- Kilit dosyasından geri yüklemek için `npm run skills -- install --frozen-lockfile --agent codex`

Skills CLI anonim kullanım verileri gönderebilir. Bunu kapatmak için komutlara `--no-telemetry` ekleyebilirsin. Bu araçlar geliştirme içindir. EMYDPI’nin kullanıcı kurulumuna gerekmez.

Proje Discord, Roblox veya Wattpad ile bağlantılı değildir. [MIT lisansı](LICENSE) © Yiğit Can İslamoğlu
