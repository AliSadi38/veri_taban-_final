# Kütüphane Veritabanı Yönetim Sistemi 📚

Bu proje, Veritabanı Yönetim Sistemleri dersi final ödevi kapsamında geliştirilmiş temel bir kütüphane veritabanı simülasyonudur. Sistem; kitaplar, yazarlar, yayınevleri, kategoriler ve kitapları ödünç alan kişilerin kayıtlarını ilişkisel bir veritabanı modelinde tutmayı ve yönetmeyi sağlar.

## 👨‍💻 Geliştirici
**Ali Sadi Akkuş** Bartın Üniversitesi - Robotik ve Yapay Zeka Bölümü

## 🗂️ Veritabanı Yapısı (Tablolar)
Proje ilişkisel veritabanı mimarisine uygun olarak tasarlanmış olup aşağıdaki tablolardan oluşmaktadır:
* **kitaplar:** Kütüphanedeki kitapların detaylarını (sayfa sayısı, yazar ID, kategori ID, yayınevi ID) tutar.
* **yazarlar:** Kitap yazarlarının bilgilerini barındırır.
* **kategoriler:** Kitap türlerini (Roman, Bilim Kurgu, Tarih, Felsefe vb.) sınıflandırır.
* **yayinevleri:** Kitapların basımını yapan yayınevlerinin bilgilerini içerir.
* **oduncalanlar:** Hangi kitabın, kim tarafından ve hangi tarihte ödünç alındığını takip eder.

## 🚀 Öne Çıkan SQL Sorguları
Proje içeriğinde veritabanı oluşturma (`CREATE`) ve veri ekleme (`INSERT`) işlemlerinin yanı sıra aşağıdaki gelişmiş veri çekme (`SELECT`) sorguları bulunmaktadır:
* **Filtreleme & Birleştirme:** `JOIN` kullanılarak belirli bir kategoriye (örn. Roman) ait kitapların listelenmesi.
* **Gruplama & Koşul:** `GROUP BY` ve `HAVING` kullanılarak kütüphanede birden fazla kitabı bulunan yazarların tespit edilmesi.
* **Çoklu Koşul:** Belirli bir yayınevine ait ve belirli bir sayfa sayısının (örn. 300 sayfa) üzerindeki kitapların filtrelenmesi.
* **İstatistik:** Her kategoride kaç adet kitap bulunduğunun `COUNT()` fonksiyonu ile hesaplanması.

## 🛠️ Kurulum ve Kullanım
Projeyi kendi yerel ortamınızda çalıştırmak için aşağıdaki adımları izleyebilirsiniz:

1. Bilgisayarınızda XAMPP, WAMP veya benzeri bir yerel sunucu ortamını (MySQL/MariaDB) başlatın.
2. phpMyAdmin veya tercih ettiğiniz bir SQL istemcisi (MySQL Workbench, DBeaver vb.) üzerinden `kutuphane` adında boş bir veritabanı oluşturun.
3. Bu repoda bulunan `.sql` uzantılı veritabanı yedeğini (dump) içe aktarın (Import).
4. Tablolar, ilişkiler ve örnek veriler (Yazarlar, Kitaplar vb.) otomatik olarak yüklenecektir. Dilerseniz repo içerisindeki `.docx` dosyasında yer alan sorguları doğrudan çalıştırarak test edebilirsiniz.

## 💻 Teknolojiler
* SQL (MySQL / MariaDB)
* DDL & DML Komutları
* İlişkisel Veritabanı Tasarımı
