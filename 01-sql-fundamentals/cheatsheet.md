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

