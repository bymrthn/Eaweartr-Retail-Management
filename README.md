# Eawear: Mağaza ve Stok Yönetim Sistemi

Eawear, giyim perakende sektöründeki işletmeler için geliştirilmiş, kapsamlı bir Masaüstü ERP (Kurumsal Kaynak Planlama) çözümüdür. Stok takibinden satış işlemlerine, gider yönetiminden finansal raporlamaya kadar tüm mağaza operasyonlarını yönetir.

## 🌟 Temel Modüller
- **Stok Yönetimi:** Ürün kategorileri, stok miktarları ve fiyatlandırmanın gerçek zamanlı takibi.
- **Satış Motoru:** Veritabanı entegreli otomatik satış işleme ve faturalandırma altyapısı.
- **Gider Takibi:** İşletme içi operasyonel maliyetlerin ve harcamaların kaydedilmesi.
- **Raporlama Sistemi:** Satış performansı ve gelir analizleri için dinamik raporlama modülü.

## 🛠 Teknik Altyapı
- **Dil:** Java (OOP - Nesne Yönelimli Mimari)
- **Veritabanı:** MySQL (İlişkisel Veritabanı Tasarımı)
- **Arayüz:** Java Swing
- **Tasarım Deseni:** DAO (Data Access Object) 
- **Kütüphaneler:** JDBC (MySQL Bağlantısı), JCalendar (Tarih Yönetimi)

## 📊 Veritabanı Mimarisi
Sistem, `eaweartr.sql` üzerinden aşağıdaki tablolarla ilişkisel bir yapıda çalışır:
- `urunler`: Ürün detayları ve mevcut stok.
- `satislar`: İşlem geçmişi ve satış detayları.
- `giderler`: Mağaza harcama kayıtları.
- `raporlar`: İşletme analizi için birleştirilmiş veriler.