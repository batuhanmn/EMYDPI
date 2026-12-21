<p align="center">
  <img src="assets/banner.svg" alt="EMYDPI: Türkiye'de Discord ve Roblox'a tek tıkla erişim" width="100%">
</p>

<p align="center">
  <a href="https://github.com/yigitislamoglu/EMYDPI/releases/latest"><img src="https://img.shields.io/github/v/release/yigitislamoglu/EMYDPI?style=for-the-badge&color=5865F2&label=s%C3%BCr%C3%BCm" alt="Sürüm"></a>
  <a href="https://github.com/yigitislamoglu/EMYDPI/releases"><img src="https://img.shields.io/github/downloads/yigitislamoglu/EMYDPI/total?style=for-the-badge&color=3BA55D&label=indirme" alt="İndirme"></a>
  <img src="https://img.shields.io/badge/Windows-10%20%7C%2011-0078D4?style=for-the-badge&logo=windows&logoColor=white" alt="Windows 10 | 11">
  <a href="macos/README.md"><img src="https://img.shields.io/badge/macOS%2013%2B-Beta-24292F?style=for-the-badge&logo=apple&logoColor=white" alt="macOS 13+ Beta"></a>
  <a href="linux/README.md"><img src="https://img.shields.io/badge/Fedora%20%7C%20Linux-Python%203-51A2DA?style=for-the-badge&logo=fedora&logoColor=white" alt="Fedora | Linux"></a>
  <a href="#guvenlik"><img src="https://img.shields.io/badge/VirusTotal-Do%C4%9Frulanabilir-3BA55D?style=for-the-badge&logo=virustotal&logoColor=white" alt="VirusTotal"></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/yigitislamoglu/EMYDPI?style=for-the-badge&color=8B95FF&label=lisans" alt="Lisans"></a>
  <a href="https://github.com/yigitislamoglu/EMYDPI/stargazers"><img src="https://img.shields.io/github/stars/yigitislamoglu/EMYDPI?style=for-the-badge&color=FEE75C&label=y%C4%B1ld%C4%B1z" alt="Yıldız"></a>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Discord-%E2%9C%93-5865F2?style=flat-square&logo=discord&logoColor=white" alt="Discord">
  <img src="https://img.shields.io/badge/Roblox-%E2%9C%93-000000?style=flat-square&logo=roblox&logoColor=white" alt="Roblox">
  <img src="https://img.shields.io/badge/Cloudflare%20DoH-%E2%9C%93-F38020?style=flat-square&logo=cloudflare&logoColor=white" alt="Cloudflare DoH">
  <img src="https://img.shields.io/badge/19%20DPI%20Y%C3%B6ntemi-Otomatik-2F8F57?style=flat-square" alt="19 DPI Yöntemi">
</p>

## İndir

| Sistem | Paket | Kurulum |
| --- | --- | --- |
| Windows 10 / 11 | [**EMYDPI.zip**](https://github.com/yigitislamoglu/EMYDPI/releases/latest/download/EMYDPI.zip) · v2.3.4 | [Windows rehberi](#windows-kurulum) |
| macOS 13+ · Apple Silicon (M serisi) | [**Apple Silicon DMG**](https://github.com/yigitislamoglu/EMYDPI/releases/download/macos-2.4.0-beta.1/EMYDPI-macOS-arm64.dmg) · 2.4.0 Beta 1 | [Mac rehberi](macos/README.md) |
| macOS 13+ · Intel | [**Intel DMG**](https://github.com/yigitislamoglu/EMYDPI/releases/download/macos-2.4.0-beta.1/EMYDPI-macOS-x86_64.dmg) · 2.4.0 Beta 1 | [Mac rehberi](macos/README.md) |
| Fedora / Linux | [**EMYDPI.zip**](https://github.com/yigitislamoglu/EMYDPI/releases/latest/download/EMYDPI.zip) · linux/ klasörü | [Linux rehberi](linux/README.md) |

**Mac kullanıcıları** işlemci modelini Apple menüsü → Bu Mac Hakkında ekranında görebilir. [Mac betasında](https://github.com/yigitislamoglu/EMYDPI/releases/tag/macos-2.4.0-beta.1) Apple Developer ID imzası ve noter onayı bulunmuyor. Gatekeeper açılışı engelleyebilir.

## Windows özellikleri

| | |
|---|---|
| 🎮 **Discord + Roblox** | İkisi birden ya da sadece biri. İstediğin zaman arayüzden açıp kapatabilirsin. |
| 📡 **Otomatik yöntem seçimi** | Türk Telekom, Superonline, Vodafone Net, Vodafone Mobil, TurkNet, Kablonet… **19 farklı DPI yöntemini** paralel olarak dener, hattında çalışan en hızlı yöntemi **~2,5 saniyede** bulup kaydeder. |
| ☁️ **Otomatik Cloudflare DNS (1.1.1.1 + DoH)** | Kurulumda aktif ağ bağdaştırıcısını Cloudflare (`1.1.1.1` / `1.0.0.1` + Windows 11 şifreli DoH) ayarına geçirir; operatör engellerse internet kopmasın diye otomatik geri alır. **Ayarlar**'dan tek tıkla açıp kapatabilir, **Kaldır** ile eski haline döndürebilirsin. |
| 🩺 **Tek tuşla Bağlantı testi** | Tüm DNS sunucularını, 19 yöntemi ve Discord/Roblox bağlantılarını tek ekranda test eder, en iyi yöntemi kaydeder. |
| 🧩 **Harici dosya ve sürücü yok** | `.exe`, `.dll` veya WinDivert sürücüsü içermez. Sadece Windows'un yerleşik PowerShell + .NET bileşenleri; her satır okunabilir. |
| 🔒 **VPN değil, ping artmaz** | Trafik başka bir sunucuya gitmez; doğrudan Discord ve Roblox'a bağlanırsın. |
| ⚡ **Kur ve unut** | Bilgisayar açıldığında arka planda, pencere açmadan kendiliğinden başlar. |

<a id="windows-kurulum"></a>

## 🚀 Windows kurulumu

> [!CAUTION]
> **Önce diğer DPI araçlarını tamamen kaldır!** GoodbyeDPI, zapret, SplitWire, DPIscord, SpoofDPI, ByeDPI, GreenTunnel,
> PowerTunnel ve benzerleri EMYDPI ile **aynı anda çalışamaz**. İkisi birden trafiği değiştirmeye çalışır ve
> bağlantı bozulur. Ayrıca Discord için açık bir **VPN** veya **proxy** varsa kapat.
>
> - **GoodbyeDPI:** klasöründeki `service_remove.cmd`'yi yönetici olarak çalıştır, sonra klasörü sil.
> - **zapret:** `service.bat` → *Remove Services*, sonra klasörü sil.
> - **Diğerleri:** kendi kaldırma adımlarıyla kaldır, otomatik başlatmadan çıkar.
>
> Unutursan sorun değil: EMYDPI bunları **otomatik tespit eder**, seni uyarır ve onay verirsen durdurur.
> Başka araçların `hosts` dosyasına eklediği eski Discord/Roblox satırlarını da kendisi temizler.

1. **[EMYDPI.zip](https://github.com/yigitislamoglu/EMYDPI/releases/latest/download/EMYDPI.zip)** dosyasını indir ve bir klasöre çıkar (örneğin `Belgeler\EMYDPI`).
2. `EMYDPI.bat` dosyasına çift tıkla, yönetici iznine **Evet** de. EMYDPI arayüzü açılır.
3. **Durum** sayfasından Discord ve/veya Roblox'u aç, **`Kur`** butonuna bas.

Hepsi bu. Discord kendiliğinden yeniden açılır; Roblox'u da normal şekilde açabilirsin. Durum kartı yeşil
**"Çalışıyor"** olduğunda pencereyi kapatabilirsin; EMYDPI arka planda çalışmaya devam eder. 🎉

### 🐧 Fedora / Linux Kurulumu

`EMYDPI.zip` içindeki `linux/` klasöründen ek paket kurmadan (yalnızca Python 3 standart kütüphanesi ile) kurulur:

```bash
cd linux
chmod +x emydpi.sh emydpi.py
sudo ./emydpi.sh install
```

Ayrıntılar ve komutlar için: [linux/README.md](linux/README.md).

<p align="center">
  <img src="assets/gui.png" alt="EMYDPI v2.0.0 Durum ekranı" width="760">
</p>

> [!IMPORTANT]
> Klasörü kurulumdan sonra **taşıma veya silme**; otomatik başlatma bu klasördeki dosyaları kullanır.
> Taşıman gerekirse yeni yerinden `EMYDPI.bat` → **`Onar`**'a bir kez basman yeterli.

> [!WARNING]
> **Kaspersky vb. antivirüs kullanıyorsan:** kurulum Windows'un `hosts` dosyasına birkaç satır ekler. Bazı antivirüsler
> bu dosyayı korur. v2.0.0 ile EMYDPI önce Windows DNS kuralını (NRPT) kurduğu için çoğu bilgisayarda `hosts` engellense
> bile kurulum tamamlanır; yine de uyarı alırsan antivirüsü birkaç dakikalığına duraklatıp kurulumu tekrar dene.

### Eski sürümden (v1.x) güncelliyorsan

Yeni ZIP'i **aynı klasöre** çıkarıp dosyaların üzerine yaz, ardından `EMYDPI.bat` → **`Onar`**'a bas.
Önceki kurulumunu kaldırmana gerek yok.

### Sistem gereksinimleri

| | |
|---|---|
| ✅ **Windows 10** (1809 ve sonrası) / **Windows 11** | Home, Pro, Education. Ek program kurmaya gerek yok. |
| ✅ **Yönetici izni** | Sadece kurulum ve kaldırmada (`hosts`, DNS kuralı ve otomatik başlatma için). Proxy normal kullanıcı olarak çalışır. |
| ❌ **Windows 7 / 8 / 8.1** | Desteklenmez. Kurulum bunu kontrol eder ve uyarır. |
| ⚠️ **İş / okul bilgisayarı** | PowerShell yönetici tarafından kısıtlanmışsa çalışmaz. |
| ⚠️ **443 portu boş olmalı** | XAMPP/Apache, IIS, VMware gibi 443'ü kullanan bir program açıksa kurulum seni uyarır. |

## 🖥️ Arayüz (v2.0.0)

Sol menülü 5 sayfa ile tüm işlemler ve tanılama tek pencerede:

| Sayfa | Ne yapar |
|---|---|
| **Durum** | Canlı durum kartı (yeşil çalışıyor / turuncu durduruldu / gri kurulu değil), Discord & Roblox aç/kapa anahtarları, `Kur` / `Onar`, `Başlat` / `Durdur`, aktif yöntem, DNS durumu ve son olay. |
| **Bağlantı testi** | DNS, 19 yöntem ve servis erişimini kontrol eder. Discord seçiliyse güncelleme listesini de ister. **Discord tanısı** son 5 dakikadaki olayları yerel saatle özetler. IP adresi içermeyen raporu tek tıkla kopyalayabilir veya **Sorunu bize bildir** ile gönderebilirsin. |
| **Günlük** | Canlı bağlantı kayıtları, toplam başarılı/sorunlu bağlantı özeti, **Sadece sorunları göster** filtresi ve tek tıkla kopyalama. |
| **Ayarlar** | Otomatik mod yerine belirli bir yöntemi sabitleme (sadece sorun giderme için), klasörü açma ve **EMYDPI'yi kaldır**. |
| **Yardım** | En sık karşılaşılan durumlar (Vodafone, antivirüs, tarayıcı, çakışan araçlar) için kısa çözümler ve GitHub destek bağlantıları. |

<table>
  <tr>
    <td width="50%"><img src="assets/gui-test.png" alt="EMYDPI Bağlantı testi ekranı"></td>
    <td width="50%"><img src="assets/gui-log.png" alt="EMYDPI Günlük ekranı"></td>
  </tr>
  <tr>
    <td align="center"><sub><b>Bağlantı testi:</b> DNS + 19 yöntem + Discord/Roblox doğrulaması</sub></td>
    <td align="center"><sub><b>Günlük:</b> Temiz, filtrelenebilir canlı bağlantı kayıtları</sub></td>
  </tr>
</table>

<details>
<summary>Yazı menüsünü (konsol) tercih edenler için</summary>

Eski numaralı menü hâlâ duruyor. Komut isteminde EMYDPI klasöründeyken:

```bat
EMYDPI.bat konsol
```
</details>

## 🔍 Nasıl çalışıyor?

<p align="center">
  <img src="assets/flow.svg" alt="EMYDPI çalışma şeması" width="100%">
</p>

Türkiye'deki engeller **DPI / SNI** ve **DNS** tabanlıdır. HTTPS bağlantısı başlarken gidilmek istenen alan adı (SNI)
şifrelenmemiş gönderilir; operatörün DPI cihazı içinde `discord.com` veya `roblox.com` görünce bağlantıyı keser.
Bu yüzden sadece DNS değiştirmek **yetmez**.

EMYDPI bunu iki katmanda çözer:

1. **Cloudflare öncelikli şifreli DNS (NRPT + DoH):** Sadece Discord ve Roblox alan adları için Windows'a özel bir
   DNS kuralı (NRPT) ve `hosts` yönlendirmesi eklenir. Proxy gerçek IP'yi **9 şifreli DNS (DoH)** sunucusu üzerinden
   (önce Cloudflare `1.1.1.1`, `1.0.0.1`, `162.159.36.1`, `162.159.46.1`; engellenirse Google, AdGuard ve Quad9 `port 9953`)
   bulur. Bilgisayarın genel DNS ayarına dokunulmaz.
2. **11 yöntemli otomatik DPI atlatma:** Yerel proxy (`127.0.0.1:443`) TLS **ClientHello** paketini operatörün DPI
   cihazının okuyamayacağı şekilde iletir. Otomatik mod tüm yöntemleri **paralel** dener, sertifikası doğrulanmış
   gerçek yanıt alabilen en hızlı yöntemi (~2,5 sn) seçip kaydeder.
3. **Kesintiye dayanıklılık:** İnternet gidip geldiğinde bunu DPI engeli sanmaz, yöntemi bozmaz. Wi-Fi veya operatör
   değiştiğinde ağı algılayıp en uygun yöntemi yeniden seçer.

| Yöntem | Ne yapar | Nerede öne çıkar |
|---|---|---|
| `oob2` | Kaydın 1. baytından sonra 1 bayt TCP **acil veri (URG)** gönderir | **Varsayılan**, en hızlı; Superonline / Türk Telekom / Kaspersky ile uyumlu |
| `oob` | Acil baytı alan adının 1. harfinden sonra gönderir | Alternatif hızlı OOB |
| `disorder` | Paketin ilk baytlarını düşük TTL ile düşürüp ters sırayla ulaştırır | **Vodafone Mobil** vb. hatlar |
| `fake` | Önce düşük TTL'li (TTL=5) sahte bir ClientHello gönderir, ardından gerçeğini yollar | **Vodafone Net** vb. hatlar |
| `fake8` / `fake3` | `fake` ile aynı, operatör cihazı daha uzak (TTL=8) veya daha yakınsa (TTL=3) | Farklı ağ topolojileri |
| `mix` | `fake` + `disorder` + `tlsrec` bir arada | Birden fazla katman uygulayan DPI'lar |
| `tlsrec` | ClientHello'yu alan adının 1. harfinden iki TLS kaydına böler | Klasik DPI cihazları |
| `recfrag` | `tlsrec` + alan adı bölümünü 1 baytlık TCP parçalarıyla gönderir | Orta |
| `multi` | Alan adını 3'er harflik çok sayıda TLS kaydına böler | Orta |
| `frag` | Alan adı bitene kadar 1 baytlık TCP parçalarıyla gönderir | Yavaş, son çare |

Şifreli trafik **çözülmez veya değiştirilmez**; proxy sadece ilk paketi işler, gerisini olduğu gibi aktarır.
Bu yüzden sertifika kurulumu gerekmez.

> [!NOTE]
> **Roblox oyun sunucuları** (oyun içi bağlantı) UDP ile doğrudan IP'ye bağlanır ve şu an engelli değildir; proxy'den
> geçmez. EMYDPI Roblox'un giriş, site, API ve oyuna katılma bağlantılarını açar.

📖 **Ayrıntılı teknik açıklama:** [NASIL-CALISIR.md](NASIL-CALISIR.md)

<details>
<summary><b>Dosyalar ve sisteme yapılan değişiklikler</b></summary>

| Dosya | Görev |
|---|---|
| [`EMYDPI.bat`](EMYDPI.bat) | Başlatıcı: yönetici izni ister, arayüzü açar (`konsol` ile yazı menüsü) |
| [`emydpi-gui.ps1`](emydpi-gui.ps1) | 5 sayfalı WPF arayüzü (Windows'un kendi bileşeni) |
| [`emydpi.ps1`](emydpi.ps1) | Kurulum/kaldırma, NRPT DNS kuralı, hosts ve zamanlanmış görev yönetimi |
| [`emydpi-proxy.cs`](emydpi-proxy.cs) | Yerel SNI proxy + şifreli DNS + bağlantı testi (C#, bellekte derlenir) |
| [`emydpi-proxy.ps1`](emydpi-proxy.ps1) | Proxy'yi derleyip başlatır |

**Sisteme yapılan değişiklikler:**

- `C:\Windows\System32\drivers\etc\hosts` dosyasına `# >>> EMYDPI` bloğu eklenir (önce `hosts.emydpi.bak` yedeği alınır).
- Windows DNS istemcisine sadece seçilen servis alan adları için `EMYDPI` adlı **NRPT kuralı** (`127.53.53.53`) eklenir.
- Görev Zamanlayıcı'ya **EMYDPI** adlı, oturum açılışında normal kullanıcı yetkisiyle ve pencere açmadan çalışan görev eklenir.
- EMYDPI klasörüne `emydpi.log`, `emydpi-strategy.txt`, `emydpi-dns.txt` ve (test çalıştırılırsa) `emydpi-rapor.txt` yazılır.

**EMYDPI'yi kaldır** bunların hepsini temizler.

</details>

<a id="performans"></a>
## ⚡ Performans: bilgisayarı yormaz

EMYDPI arka planda sürekli çalışır ama **hissedilmez**. Aşağıdaki değerler gerçek ölçümlerdir:

| Durum | CPU kullanımı | Bellek |
|---|---|---|
| 💤 Boşta | **%0** | ~7 MB |
| 💬 1 saat normal Discord kullanımı | toplam **2,7 saniye** (ortalama %0,0025) | ~7 MB |
| 📥 102 MB dosya indirme, tam hız | işlemcinin **%0,28**'i | ~85 MB |
| 🔀 100 eşzamanlı bağlantı | 0,5 saniye, hepsi başarılı | ~85 MB |

- **Hız kaybı yok:** Aynı 102 MB'lık dosya doğrudan bağlantıda 8,0 MB/sn, EMYDPI üzerinden 9,7 MB/sn indi.
- **Ping artmaz:** Proxy senin bilgisayarında çalışır; trafik VPN gibi başka bir ülkeye gitmez.
- **Oyunları etkilemez:** Roblox oyun trafiği (UDP), Discord sesli/görüntülü sohbet ve diğer tüm programlar proxy'den hiç geçmez.

<a id="guvenlik"></a>
## 🛡️ Güvenlik, Şeffaflık ve VirusTotal

EMYDPI'de **derlenmiş tek bir dosya bile yoktur**: `.exe`, `.dll` veya sürücü bulunmaz. Sadece **5 açık kaynaklı metin
dosyasından** oluşur ve her satırı GitHub üzerinden doğrudan okunabilir. İnternetten dosya indirmez, telemetri veya
kişisel veri toplamaz.

> [!NOTE]
> **Neden bazı antivirüsler uyarı verebilir?**
> EMYDPI kurulum sırasında Windows'un `hosts` dosyasına satır ekler ve zamanlanmış görev oluşturur. Bazı güvenlik
> yazılımları `hosts` dosyasını değiştiren her betiği otomatik olarak "şüpheli" işaretler. Kodu kendin inceleyebilir,
> aşağıdaki **SHA256** özetlerini karşılaştırabilir ve her dosyayı **VirusTotal** üzerinden doğrulayabilirsin.

**İndirdiğin dosyanın değiştirilmediğini doğrula:**

```powershell
Get-FileHash .\EMYDPI.zip -Algorithm SHA256
```

<!-- SHA256_TABLE_START -->
| Dosya (v2.3.4) | SHA256 | VirusTotal |
|---|---|---|
| `EMYDPI.bat` | `9b97eb4e10b7f8b2e13635870ef44e2940acd3456f5a06130ba79c7aa526c6de` | [Doğrula](https://www.virustotal.com/gui/file/9b97eb4e10b7f8b2e13635870ef44e2940acd3456f5a06130ba79c7aa526c6de) |
| `emydpi.ps1` | `d092a99fe6e97175dfdce867ac1fbfb13164bdf983aa3b9d9957a6f7c495bcbf` | [Doğrula](https://www.virustotal.com/gui/file/d092a99fe6e97175dfdce867ac1fbfb13164bdf983aa3b9d9957a6f7c495bcbf) |
| `emydpi-gui.ps1` | `76ff4eef877192f36b3734418f22976fb80eede0a053576848dad3a973408204` | [Doğrula](https://www.virustotal.com/gui/file/76ff4eef877192f36b3734418f22976fb80eede0a053576848dad3a973408204) |
| `emydpi-proxy.ps1` | `3d87bfc0eac82070d0c4a324d39ff7851a17da9468b73c668db0136fcd959344` | [Doğrula](https://www.virustotal.com/gui/file/3d87bfc0eac82070d0c4a324d39ff7851a17da9468b73c668db0136fcd959344) |
| `emydpi-proxy.cs` | `9cd305e28c7ab35f09f5b36c2753f72107322e2af4f5e93fd34b1f1206bc932d` | [Doğrula](https://www.virustotal.com/gui/file/9cd305e28c7ab35f09f5b36c2753f72107322e2af4f5e93fd34b1f1206bc932d) |
| `linux/emydpi.py` | `23ab39eab0b5f6eadd93d01298741dbfe1859ad2c7eee6d967366821e6745587` | [Doğrula](https://www.virustotal.com/gui/file/23ab39eab0b5f6eadd93d01298741dbfe1859ad2c7eee6d967366821e6745587) |
| `linux/emydpi.sh` | `da10283469c433c7cbb77cb156c7878ae34539651a95ce031cb0b5f334baac13` | [Doğrula](https://www.virustotal.com/gui/file/da10283469c433c7cbb77cb156c7878ae34539651a95ce031cb0b5f334baac13) |
<!-- SHA256_TABLE_END -->

> [!TIP]
> EMYDPI'yi **yalnızca bu resmi GitHub deposundan** (`github.com/yigitislamoglu/EMYDPI`) indir. Başka sitelerde veya
> Discord sunucularında paylaşılan kopyalar değiştirilmiş olabilir.

Ayrıntılı güvenlik listesi için: [NASIL-CALISIR.md → Güvenlik](NASIL-CALISIR.md#7-güvenlik-ne-yapar-ne-yapmaz).

## 🛠️ Sorun giderme

<details>
<summary><b>Vodafone (Vodafone Net / Vodafone Mobil) kullanıyorum, bağlanmıyor</b></summary>

1. **Ayarlar** sayfasında yöntemin **Otomatik (önerilen)** olduğundan emin ol.
2. **Bağlantı testi** sayfasına geçip **Testi başlat**'a bas. EMYDPI, Vodafone için eklenen `fake`, `fake8`, `fake3`, `disorder` ve `mix` dahil 11 yöntemi ve 9 şifreli DNS sunucusunu hattında dener, çalışanı otomatik kaydeder.
3. Hâlâ sorun yaşıyorsan **Sorunu bize bildir** butonuna basıp raporu gönder; hattında hangi yöntemin geçtiğini rapordan görüp hızlıca çözüm ekleyelim.
</details>

<details>
<summary><b>Discord "Checking for updates…" ekranında kalıyor</b></summary>

1. **Durum** sayfası yeşil mi bak. Değilse **Başlat**'a bas.
2. Çakışan program uyarısı varsa (GoodbyeDPI, zapret, SplitWire vb.) o programı kaldırıp **Onar**'a bas.
3. **Bağlantı testi**'ni çalıştır, ardından Discord'u görev yöneticisinden tamamen kapatıp yeniden aç.
</details>

<details>
<summary><b>Roblox açılmıyor veya oyuna girmiyor</b></summary>

1. **Durum** sayfasında Roblox anahtarının açık olduğundan emin ol.
2. Roblox'u görev yöneticisinden tamamen kapatıp yeniden aç.
3. Kaspersky vb. antivirüs kullanıyorsan ve sertifika hatası (`TlsVerificationFail`) alıyorsan yöntemin **Otomatik (`oob2`)** olduğundan emin ol.
4. **Günlük** ekranında **Sadece sorunları göster**'e basıp hata varsa **Bağlantı testi** raporuyla [Issue](https://github.com/yigitislamoglu/EMYDPI/issues/new?template=baglanti-sorunu.yml) aç.
</details>

<details>
<summary><b>"443 portunu başka bir program kullanıyor"</b></summary>

Bilgisayarında 443 portunu dinleyen bir program var (XAMPP/Apache, IIS, VMware, bazı VPN'ler vb.).
O programı kapatıp **Başlat** veya **Onar**'a bas.
</details>

<details>
<summary><b>Tarayıcıdan discord.com / roblox.com açılmıyor</b></summary>

Tarayıcının ayarlarından **"Güvenli DNS" (DoH)** seçeneğini kapatıp tarayıcıyı yeniden başlat. Bazı tarayıcılar bu
ayar açıkken Windows'un `hosts` ve NRPT kurallarını atlayabilir.
</details>

<details>
<summary><b>Kaldırmak istiyorum</b></summary>

`EMYDPI.bat` → **Ayarlar** → **EMYDPI'yi kaldır**. Proxy, otomatik başlatma, DNS kuralı ve `hosts` kayıtları tamamen silinir. Ardından klasörü silebilirsin.
</details>

## ❓ Sık sorulan sorular

**Güvenli mi?** Tüm kod açık ve 5 metin dosyasından oluşur. Derlenmiş ikili dosya (`.exe`/`.dll`) veya sürücü yoktur.
Tek dış bağlantısı: gerçek IP'leri öğrenmek için şifreli DNS (Cloudflare/Google/AdGuard/Quad9) sorguları ve arayüz
açıldığında sadece son sürüm numarasını kontrol eden GitHub API isteğidir.

**Bilgisayarımı yavaşlatır mı?** Hayır. Boşta %0 CPU ve ~7 MB RAM kullanır.

**Oyunlarda ping'imi artırır mı?** Hayır. VPN değildir; seçilen servisler dışındaki trafiğe dokunmaz. Roblox oyun
trafiği (UDP) zaten proxy'den geçmez.

**Roblox hesabım banlanır mı?** EMYDPI Roblox istemcisine veya oyun dosyalarına hiçbir şekilde dokunmaz; sadece
bağlantının operatör tarafından kesilmesini önler.

**GoodbyeDPI / zapret / SplitWire'dan farkı ne?** Onlar WinDivert sürücüsüyle sistemin tüm trafiğini işler. EMYDPI
sürücü kurmaz, sadece seçilen servislerin bağlantılarına müdahale eder. **İkisini birlikte kullanma**; EMYDPI'yi
kurmadan önce diğerini kaldır.

## 🤝 Katkı

Hata bildirmek, operatör raporu paylaşmak veya geliştirmeye katkıda bulunmak için
[Issue](https://github.com/yigitislamoglu/EMYDPI/issues/new/choose) veya Pull Request açabilirsin.
Projeyi faydalı bulduysan ⭐ vermeyi unutma!

## ⚖️ Sorumluluk reddi

Bu proje eğitim amaçlıdır ve kişisel kullanım içindir. Kullanımından doğabilecek her türlü sorumluluk kullanıcıya
aittir. Proje Discord Inc. veya Roblox Corporation ile hiçbir şekilde bağlantılı değildir.

## 📄 Lisans

[MIT](LICENSE) © Yiğit Can İslamoğlu
