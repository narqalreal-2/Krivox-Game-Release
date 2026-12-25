# KRIVOX 2018M — Oyuncu İstemci Paketi (Release)

Bu paket yalnızca **Krivox 2018M sunucusuna bağlanmak isteyen oyuncular** için hazırlanmış, sunucu kaynak kodu ve gizli veri içermeyen sade istemci dağıtımıdır.

## Bu Pakette Neler Var?

- `RFD.exe` — 2018M (v347) Player istemcisini çalıştıran istemci motoru.
- `Krivox-Oyna.bat` — Hızlı tek tık Windows başlatıcı.
- `KrivoxLauncher.exe` *(derlendikten sonra eklenecek)* — Grafik arayüzlü tek dosya Windows başlatıcı.

> **Güvenlik Notu:** Bu pakette ve `.gitignore` kuralları gereği hiçbir `.py`, `.json`, `.toml`, `server.py`, `web_data.json`, `sessions`, `GameConfig_*.toml`, harita (`.rbxl`/`.rbxlx`) veya sunucu `RCCService` dosyası bulunmaz.

---

## Oyuncular İçin Kurulum & Bağlantı (3 Adım)

1. İndirdiğin arşivi Türkçe karakter içermeyen bir klasöre çıkar (örneğin `C:\Krivox\`).
2. **`KrivoxLauncher.exe`** (veya **`Krivox-Oyna.bat`**) dosyasını çalıştır.
3. Kullanıcı adını ve sunucu sahibinin paylaştığı sunucu adresini/portunu (varsayılan port: `2005`) girip **Oyna** butonuna bas.

> **İlk Açılış Notu:** `RFD.exe` ilk kez çalıştırıldığında 2018M (`v347`) **Player** dosyalarını otomatik olarak bu klasörün altındaki `Roblox\v347\Player\` dizinine indirir.

### Komut Satırından Doğrudan Bağlanma

```powershell
.\RFD.exe player --web_host SUNUCU_IP --web_port 2005 --rcc_host SUNUCU_IP --rcc_port 2005 --user_code "KullaniciAdin"
```

---

## Sunucu Sahibi İçin Paketleme Notları

### 1. Tek Dosya `KrivoxLauncher.exe` Derleme (PyInstaller)

Başlatıcı kaynak kodu bu klasörün **dışında** yer alan yerel `C:\Users\kaz_miller\Desktop\Krivox-Launcher-Builder\` klasöründe tutulur (GitHub'a kesinlikle yüklenmez).

Varsayılan sunucu adresini `krivox_launcher.py` içindeki `DEFAULT_HOST` / `DEFAULT_PORT` satırından ayarladıktan sonra tek tıkla derlemek için:

```powershell
cd C:\Users\kaz_miller\Desktop\Krivox-Launcher-Builder
.\build_launcher.ps1
```

Veya doğrudan PyInstaller komutu:

```powershell
pip install pyinstaller
python -m PyInstaller --onefile --noconsole --name KrivoxLauncher --distpath "C:\Users\kaz_miller\Desktop\Krivox-Game-Release" krivox_launcher.py
```

Derleme bittiğinde yalnızca tek dosya **`KrivoxLauncher.exe`** bu klasöre kopyalanır; kaynak kod (`.py`) dışarıda kalır.

### 2. GitHub Releases İçin ZIP Hazırlama

Oyunculara dağıtacağın `Krivox-Player-v1.5.zip` arşivine yalnızca şunları ekle:

- `RFD.exe`
- `KrivoxLauncher.exe` (ve/veya `Krivox-Oyna.bat`)
- `README.md`
- *(İsteğe bağlı çevrimdışı paket için)* yalnızca `Roblox\v347\Player\` klasörü — **`Roblox\v347\Server\` klasörünü KESİNLİKLE ekleme!**

GitHub Releases'a yükledikten sonra `Krivox-Netlify\config.js` içindeki `GITHUB_RELEASE_URL` adresini yeni release linkinle güncelle.
