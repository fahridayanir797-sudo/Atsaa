# 🛡️ ATSAA - Anlık Tehdit ve Süreç Analiz Aracı

Windows işletim sistemi üzerinde, herhangi bir harici program kurulumu gerektirmeden,
tamamen **native CMD komutları** kullanılarak geliştirilmiş hafif bir sistem izleme ve
tehdit analiz aracıdır.

> ⚠️ **Not:** Bu araç eğitim ve kişisel sistem analizi amacıyla geliştirilmiştir.
> Profesyonel bir antivirüs veya EDR (Endpoint Detection & Response) çözümünün
> yerini tutmaz; isim ve konum tabanlı basit sezgisel (heuristic) kontroller yapar.

## 🚀 Özellikler

- **Şüpheli Süreç Taraması:** Bilinen zararlı yazılım anahtar kelimeleriyle (keylogger,
  rat, netcat, mimikatz vb.) eşleşen süreçleri ve `AppData`/`Temp` gibi geçici
  klasörlerden çalışan uygulamaları tespit eder.
- **Ağ Bağlantısı İzleme:** `netstat` kullanarak aktif dış bağlantıları (ESTABLISHED),
  ilgili IP adreslerini ve PID bilgilerini listeler.
- **Süreç Tablosu:** Sistemde çalışan tüm uygulamaları PID numaralarıyla birlikte
  düzenli bir tabloda gösterir.
- **Süreç Sonlandırma:** Kullanıcının seçtiği PID numarasına göre `taskkill` ile
  şüpheli süreci zorla sonlandırmasını sağlar.
- **Türkçe Karakter Desteği:** `chcp 65001` ile UTF-8 desteği sağlanmıştır.
- **Tema:** Siber güvenlik temasına uygun terminal görünümü (siyah arka plan, yeşil yazı).

## 🧰 Kullanılan Teknolojiler

- Windows Batch Scripting (`.bat`)
- `tasklist`, `netstat`, `taskkill`, `wmic`, `findstr` komutları

## 📦 Kurulum ve Kullanım

1. Bu repoyu klonlayın veya `atsaa.bat` dosyasını indirin.
2. Dosyaya sağ tıklayıp **"Yönetici olarak çalıştır"** seçeneğini seçin.
   > Yönetici yetkisi, bazı sistem süreçlerinin ve ağ bağlantılarının eksiksiz
   > görüntülenebilmesi için önerilir.
3. Açılan menüden ilgili numarayı seçerek aracı kullanmaya başlayın.

```bash
git clone https://github.com/kullanici-adi/atsaa.git
cd atsaa
atsaa.bat
```

## 📋 Menü Önizlemesi

```
============================================================
          ANLIK TEHDIT VE SUREC ANALIZ ARACI (ATSAA)
============================================================

  [1] Supheli / Potansiyel Zararli Surecleri Tara
  [2] Aktif Dis Baglantilari Listele (ESTABLISHED)
  [3] Tum Calisan Uygulamalari (PID ile) Goster
  [4] PID Numarasi ile Surec Sonlandir (taskkill)
  [5] Cikis

============================================================
```

## 🧪 Yol Haritası (Geliştirme Fikirleri)

- [ ] Şüpheli süreç listesini harici bir `.txt`/`.json` dosyasından okuma
- [ ] Taramaları bir log dosyasına (`.log`) kaydetme
- [ ] Belirli aralıklarla otomatik tekrar tarama (watch modu)
- [ ] PowerShell sürümüyle daha gelişmiş tespit mantığı (hash karşılaştırma vb.)

## ⚖️ Lisans

Bu proje [MIT Lisansı](LICENSE) ile lisanslanmıştır.

## 🙋‍♂️ Katkıda Bulunma

Pull request'ler ve öneriler memnuniyetle karşılanır. Büyük değişiklikler için
lütfen önce bir issue açarak tartışalım.

---

**Geliştirici Notu:** Bu proje, siber güvenlik alanında temel sistem izleme ve
Windows internals bilgisini pratik bir araçla göstermek amacıyla hazırlanmıştır.
