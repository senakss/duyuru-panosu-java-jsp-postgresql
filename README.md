# Duyuru ve Mesaj Panosu (Java JSP & PostgreSQL)

Eclipse IDE ve Apache Tomcat üzerinde çalışan, ekstra servlet dosyası gerektirmeden doğrudan PostgreSQL (pgAdmin) veritabanına kayıt ekleyen ve mesajları listeleyen web uygulamasıdır.

## Özellikler
- `PreparedStatement` ile güvenli veri ekleme
- `try-with-resources` ile otomatik veritabanı bağlantı kapatma
- Yeni eklenen mesajları en üstte gösteren zaman damgalı listeleme

## Kullanılan Teknolojiler
- Java (JSP / JDBC)
- Apache Tomcat
- PostgreSQL (pgAdmin 4)
- HTML5 & CSS3

## Kurulum
1. pgAdmin üzerinden `duyuru_db` veritabanını oluşturun ve `sql/schema.sql` sorgusunu çalıştırın.
2. PostgreSQL JDBC `.jar` sürücüsünü projenizin `WEB-INF/lib` klasörüne ekleyin.
3. `webapp/index.jsp` içindeki `user` ve `password` bilgilerini güncelleyip Tomcat üzerinde çalıştırın.
