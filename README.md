# veritaban-proje-devi

# Sosyal Medya Duygu Analizi ve Yorum Takip Sistemi

Trabzon Üniversitesi Yapay Zeka Mühendisliği, Veritabanı Uygulamaları dersi dönem projesi.

Sosyal medya platformlarındaki (Twitter, Instagram, YouTube) yorumları, yazarlarını ve konularını saklayan; her yorum için duygu skorunu tutup duygu etiketini (Pozitif / Negatif / Notr) otomatik hesaplayan bir MySQL veritabanı projesidir. Python (Tkinter) ile yazılmış basit bir arayüzle yorumlar listelenebilir.

## Kullanılan Teknolojiler

- MySQL 8.0
- Python 3 ve Tkinter
- mysql-connector-python

## Veritabanı Yapısı

| Tablo | Açıklama |
|---|---|
| Platform | Sosyal medya platformları |
| Yazar | Platforma bağlı kullanıcılar ve takipçi sayıları |
| Konu | Yorumların ait olduğu konular |
| Etiket | Yorumlara eklenebilen etiketler |
| Yorum | Yorum metni, tarihi ve beğeni sayısı |
| YorumEtiket | Yorum ve etiket arasındaki çoka-çok ilişki |
| DuyguAnalizi | Her yorumun duygu skoru (-1 ile 1 arası) ve duygu etiketi |
| SkorGecmisi | Skor değişikliklerinin kaydı (log) |

## Dosyalar ve Çalıştırma Sırası

SQL dosyaları **aşağıdaki sırayla** çalıştırılmalıdır. Örnek veri dosyası, duygu etiketini trigger ile hesapladığı için `02` dosyasından sonra çalışmalıdır.

| Sıra | Dosya | İçerik |
|---|---|---|
| 1 | `01_tablolar.sql` | Veritabanı, tablolar, PK, FK, CHECK, UNIQUE |
| 2 | `02_function_trigger.sql` | 2 function, 4 trigger |
| 3 | `03_procedure.sql` | 5 stored procedure, transaction |
| 4 | `04_view.sql` | 3 view (JOIN, GROUP BY, HAVING) |
| 5 | `05_ornek_veri.sql` | Örnek veriler |

### Function'lar

- `duygu_etiketi(skor)`: Skoru Pozitif, Negatif veya Notr etiketine çevirir.
- `yazar_ortalama_skor(yazar_id)`: Bir yazarın yorumlarının ortalama duygu skorunu verir.

### Trigger'lar

- `trg_yorum_kontrol`: Boş yorum eklenmesini engeller.
- `trg_analiz_duygu_ekle`: Analiz eklenirken duygu etiketini otomatik hesaplar.
- `trg_analiz_duygu_guncelle`: Skor güncellenince etiketi yeniden hesaplar.
- `trg_skor_gecmisi`: Skor değişince eski ve yeni skoru `SkorGecmisi` tablosuna yazar.

### Stored Procedure'ler

- `yorum_ekle`: Yeni yorum ekler.
- `analiz_ekle`: Yoruma duygu skoru ekler.
- `konu_donemsel_dagilim`: Bir konunun belirli dönemdeki duygu dağılımını verir.
- `etiket_donemsel_dagilim`: Bir etiketin belirli dönemdeki duygu dağılımını verir.
- `yazar_sil`: Yazarı ve yorumlarını tek transaction içinde siler.

### View'lar

- `v_yorum_detay`: Yorum, yazar, platform, konu ve analiz bilgisini birleştirir.
- `v_platform_duygu_ozeti`: Platform bazında duygu dağılımı.
- `v_konu_ozeti`: Konu bazında özet (en az 2 analizli yorumu olanlar).

## Kurulum

1. MySQL'de SQL dosyalarını yukarıdaki sırayla çalıştırın (MySQL Workbench veya VS Code SQLTools ile).
2. Python kütüphanesini kurun:
   ```
   pip install mysql-connector-python
   ```
3. Veritabanı şifresini ortam değişkeni olarak tanımlayın (Windows):
   ```
   setx DB_SIFRE "mysql_sifreniz"
   ```
   Komuttan sonra terminali ve VS Code'u kapatıp yeniden açın.
4. Arayüzü başlatın:
   ```
   python arayuz.py
   ```

Bağlantıyı hızlıca denemek için `python test.py` komutunu kullanabilirsiniz.

## Python Dosyaları

- `baglanti.py`: MySQL bağlantısını kurar.
- `arayuz.py`: Yorumları tablo halinde gösteren Tkinter arayüzü.
- `test.py`: Bağlantı ve view testi.

## Görev Dağılımı

| Kişi | Dosyalar |
|---|---|
| hüda| `01_tablolar.sql`, `03_procedure.sql`, `05_ornek_veri.sql` |
| oya| `02_function_trigger.sql`, `04_view.sql` |