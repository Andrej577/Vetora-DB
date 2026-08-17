UPDATE vrste_ljubimaca
SET slika = REPLACE(slika, '/assets/images/vrste-zivotinja/', '/assets/images/vrste_zivotinja/')
WHERE slika LIKE '/assets/images/vrste-zivotinja/%';
