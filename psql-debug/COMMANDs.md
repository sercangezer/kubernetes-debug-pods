# 🐘 PostgreSQL (psql) Komutları

* **Veritabanına Bağlanma**
  `psql -h <host> -U <user> -d <dbname>`

* **Şifre ile Tek Satırda Bağlanma**
  `PGPASSWORD='sifre' psql -h <host> -U <user> -d <dbname>`

* **Tablo Listeleme**
  `\dt`

* **Tablo Detaylarını Görme**
  `\d <tablo_adi>`

* **Tüm Veritabanlarını Listeleme**
  `\l`

* **Sorgu Sonuçlarını Geniş Format Görme (x-mode)**
  `\x`

* **SQL Dosyası Çalıştırma**
  `psql -h <host> -U <user> -d <dbname> -f <dosya_yolu.sql>`

* **Bağlantıdan Çıkış**
  `\q`