\# SQL Cheatsheet (kendi notlarım)



\## Sorgu yazım sırası

SELECT ... FROM ... WHERE ... GROUP BY ... HAVING ... ORDER BY ...



\## Çalışma sırası

FROM -> WHERE -> GROUP BY -> HAVING -> SELECT -> ORDER BY



\## Takıldığım noktalar

\- WHERE satırları, HAVING grupları filtreler. WHERE içinde COUNT kullanılamaz.

\- COUNT(\*) NULL dahil tüm satırları sayar, COUNT(sütun) NULL'ları saymaz.

\- GROUP BY, NULL değerleri ayrı bir grup yapar.

\- ORDER BY içinde AS takma adı çalışır, HAVING içinde çalışmaz.

\- HAVING içinde sadece GROUP BY sütunu veya aggregate kullanılır.



\## NULL notları

\- NULL "bilinmiyor" demektir. NULL ile karşılaştırma UNKNOWN verir, WHERE sadece TRUE satırları getirir.

\- NULL kontrolü için = NULL değil, IS NULL / IS NOT NULL kullanılır.

\- city <> 'Ankara' NULL satırları getirmez. Dahil etmek için: ... OR city IS NULL

\- COALESCE(a, b): a NULL ise b'yi gösterir. Tablodaki veriyi değiştirmez.

\- SELECT içindeki COALESCE sadece etiketler, GROUP BY içindeki gruplamayı değiştirir.

\- NULLIF(a, b): a ile b eşitse NULL döndürür (boş metni NULL yapmak için).

\- COALESCE(NULLIF(city, ''), 'Belirtilmemis'): hem NULL'ı hem boş metni yakalar.





\## Metin fonksiyonları

\- UPPER, LOWER, LENGTH, TRIM, SUBSTRING, SPLIT\_PART

\- || ile birleştirirken NULL varsa sonuç NULL. CONCAT NULL'ı atlar.

\- Büyük/küçük harf duyarsız arama: LOWER(sütun) = 'ahmet' veya ILIKE

\- İç içe fonksiyonlar içten dışa çalışır. Etiket (COALESCE) kesilmesin diyorsan en dışa koy.

\- Hatasız çalışıp boş dönen sorgu: önce sütun adını kontrol et.





\## Tarih fonksiyonları

\- EXTRACT(YEAR FROM x): yıl/ay/gün çeker. DATE\_TRUNC('month', x): tarihi aya yuvarlar.

\- AGE(x): bugüne kadar geçen süre. EXTRACT(YEAR FROM AGE(x)) ile yaş bulunur.

\- DATE + INTERVAL '7 days' ile tarih aritmetiği. İki DATE farkı gün sayısı verir.

\- NULL tarih üzerinde yapılan her fonksiyon NULL döner. WHERE koşulu UNKNOWN olur, satır elenir.

\- GROUP BY içinde dönüşümü (EXTRACT) tekrar yaz.





\## Kısıtlamalar ve veri tipleri

\- CHECK koşul sağlanmazsa INSERT/UPDATE reddedilir. Sonucu NULL olan değeri kabul eder, zorunlu için NOT NULL gerekir.

\- Kısıtlamaya isim ver: ADD CONSTRAINT chk\_tablo\_sutun CHECK (...)

\- Para için NUMERIC(10,2), FLOAT değil (0.1 + 0.2 = 0.3 false çıkar).

\- ADD COLUMN eski satırlara NULL yazar. DROP COLUMN geri alınamaz.

\- IDENTITY sayacı geri alınmaz, reddedilen INSERT bile ID tüketir.

\- DELETE'ten önce aynı WHERE ile SELECT çalıştır.





\## UPDATE, DELETE, CASE

\- Güvenli yazma: önce aynı WHERE ile SELECT, sonra UPDATE/DELETE, sonra tekrar SELECT ile doğrula.

\- WHERE yazmazsan UPDATE/DELETE tüm tabloyu etkiler.

\- RETURNING: değişen/silinen satırı anında gösterir (PostgreSQL'e özgü).

\- UPDATE de CHECK kısıtlamasından geçer. UPDATE yeni ID üretmez, sadece INSERT üretir.

\- Satırı tek tanımlamak için UNIQUE/PK sütunu (email, id) kullan, isim değil.

\- CASE WHEN üstten aşağı bakar, ilk TRUE olanı seçer. NULL'ı en üstte IS NULL ile yakala, yoksa sessizce ELSE'e düşer.

\- COALESCE NULL'ı değere çevirir, CASE ise karar üretir. Sahte değer (0) kötü etiket doğurabilir.





\## İlişkiler ve FK

\- PK satırı tanımlar, FK başka tablonun PK'sına işaret eder. Referans bütünlüğünü veritabanı korur (SQLSTATE 23503).

\- 1-N: "çok" tarafına FK koyulur (orders.customer\_id).

\- ON DELETE: RESTRICT/NO ACTION (reddet), CASCADE (çocukları sil), SET NULL (FK'yı boşalt).

\- Finansal kayıtlarda CASCADE kullanma. Müşteri silmek yerine is\_active = FALSE (soft delete).







\## JOIN

\- INNER JOIN: sadece iki tarafta da eşleşenleri getirir.

\- LEFT JOIN: soldaki tablonun tüm satırlarını korur, eşleşmeyenlerde sağ sütunlar NULL.

\- Siparişi olmayanlar (anti-join): LEFT JOIN + WHERE sağ\_tablo.pk IS NULL

\- LEFT JOIN'de COUNT(sağ.sütun) kullan, COUNT(\*) siparişsizi 1 sayar.

\- SUM eşleşme yoksa NULL döner, COALESCE(SUM(...), 0) kullan.

\- Sağ tablo filtresi WHERE'e yazılırsa LEFT JOIN bozulur, ON'a yaz.

\- LEFT JOIN eşleşmeyen sağ satırı atar, eşleşmeyen sol satırı NULL'la korur.





\## RIGHT, FULL, Self Join

\- RIGHT JOIN = LEFT JOIN'in aynası. Genelde tabloları çevirip LEFT yazılır.

\- FULL JOIN iki tarafı da korur, uyuşmazlık bulmak için kullanılır.

\- Self Join: aynı tablo iki farklı takma adla (e, m) birleştirilir.

\- Üstü olmayan satır için LEFT JOIN gerekir (INNER JOIN eler).







\## Çoka-çok ilişki

\- N-N ilişki ara tabloyla kurulur (order\_items): iki tane 1-N FK.

\- Bileşik PK: PRIMARY KEY (order\_id, product\_id) aynı çifti tekrar eklemeyi engeller.

\- Geçmiş fiyat için unit\_price kalem satırında saklanır, products.price değişse de sipariş tutarı sabit kalır.

\- Kalem, siparişin parçası: ON DELETE CASCADE. Satılmış ürün silinemez: RESTRICT.

\- 3+ tablo JOIN'i zincir gibi eklenir, her JOIN kendi ON koşuluyla.

\- SUM(quantity \* unit\_price): önce satır satır çarp, sonra topla. Toplam ile kalem toplamı karşılaştırılarak tutarsızlık yakalanır.







