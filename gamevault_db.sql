-- BÖLÜM 1: TABLO OLUŞTURMA (DDL)

-- 1. Geliştiriciler Tablosunu Oluşturma
CREATE TABLE DEVELOPERS(
    ID SERIAL NOT NULL,
    COMPANY_NAME VARCHAR(150) NOT NULL,
    COUNTRY VARCHAR(60) NOT NULL,
    FOUNDED_YEAR INTEGER NOT NULL
);
ALTER TABLE
    DEVELOPERS ADD PRIMARY KEY(ID);


-- 2. Oyunlar Tablosunu Oluşturma
CREATE TABLE GAMES(
    ID SERIAL NOT NULL,
    TITLE VARCHAR(150) NOT NULL,
    PRICE DECIMAL(10, 2) NOT NULL,
    RELEASE_DATE DATE NOT NULL,
    RATING DECIMAL(3, 1) NOT NULL,
    DEVELOPER_ID INTEGER NOT NULL
);
ALTER TABLE
    GAMES ADD PRIMARY KEY(ID);


-- 3. Türler Tablosunu Oluşturma
CREATE TABLE GENRES(
    ID SERIAL NOT NULL,
    GENRE_NAME VARCHAR(50) NOT NULL,
    DESCRIPTION TEXT NOT NULL
);
ALTER TABLE
    GENRES ADD PRIMARY KEY(ID);


-- 4. Oyun-Tür İlişki Tablosu
CREATE TABLE GAMES_GENRES(
    ID SERIAL NOT NULL,
    GAME_ID INTEGER NOT NULL,
    GENRE_ID INTEGER NOT NULL
);
ALTER TABLE
    GAMES_GENRES ADD PRIMARY KEY(ID);

-- Foreign Key İlişkilerini Tanımlama
ALTER TABLE
    GAMES ADD CONSTRAINT games_developer_id_foreign FOREIGN KEY(DEVELOPER_ID) REFERENCES DEVELOPERS(ID);
ALTER TABLE
    GAMES_GENRES ADD CONSTRAINT games_genres_genre_id_foreign FOREIGN KEY(GENRE_ID) REFERENCES GENRES(ID);
ALTER TABLE
    GAMES_GENRES ADD CONSTRAINT games_genres_game_id_foreign FOREIGN KEY(GAME_ID) REFERENCES GAMES(ID);



-- BÖLÜM 2: VERİ EKLEME (DML - INSERT)

-- Geliştiricileri Ekleme
INSERT INTO DEVELOPERS (COMPANY_NAME, COUNTRY, FOUNDED_YEAR) VALUES
	('CD Projekt Red', 'Polonya', 1994),
	('Rockstar Games', 'ABD', 1998),
	('Bethesda Game Studios', 'ABD', 2001),
	('Ubisoft Montreal', 'Kanada', 1997),
	('FromSoftware', 'Japonya', 1986);

	
-- Türleri Ekleme
INSERT INTO GENRES (GENRE_NAME, DESCRIPTION) VALUES
	('RPG', 'Rol yapma oyunları, karakterinizi geliştirip hikaye odaklı deneyim yaşadığınız oyunlardır.'),
	('Açık Dünya', 'Geniş haritada özgürce gezinebildiğiniz, keşif odaklı oyunlardır.'),
	('Aksiyon', 'Hızlı tempolu, refleks ve strateji gerektiren savaş ve macera oyunlarıdır.'),
	('FPS', 'Birinci şahıs bakış açısıyla oynanan nişancı oyunlarıdır.'),
	('Strateji', 'Taktik düşünme ve planlama becerisi gerektiren, karar verme odaklı oyunlardır.');


-- Oyunları Ekleme
INSERT INTO GAMES (TITLE, PRICE, RELEASE_DATE, RATING, DEVELOPER_ID) VALUES
	('The Witcher 3: Wild Hunt', 169.09, '2015-05-19', 9.3, 1),
	('Cyberpunk 2077', 319.67, '2020-12-10', 8.1, 1),
	('Red Dead Redemption 2', 574.75, '2018-10-26', 9.7, 2),
	('Grand Theft Auto V', 439.99, '2013-09-17', 9.5, 2),
	('The Elder Scrolls V: Skyrim', 594.95, '2011-11-11', 9.2, 3),
	('Fallout 4', 449.49, '2015-11-10', 8.5, 3),
	('Assassin''s Creed Valhalla', 249.90, '2020-11-10', 8.0, 4),
	('Far Cry 6', 259.83, '2021-10-07', 7.8, 4),
	('Elden Ring', 1349.65, '2022-02-25', 9.6, 5),
	('God of War Ragnarök', 1004.33, '2022-11-09', 9.4, 2);


-- Oyun ve Tür Eşleştirmeleri
INSERT INTO GAMES_GENRES (GAME_ID, GENRE_ID) VALUES
	(1, 1), (1, 2), (1, 3),
	(2, 1), (2, 2), (2, 4),	
	(3, 2), (3, 3),
	(4, 2), (4, 3),
	(5, 1), (5, 2),
	(6, 1), (6, 2), (6, 4),
	(7, 1), (7, 2), (7, 3),
	(8, 2), (8, 3), (8, 4),
	(9, 1), (9, 2), (9, 3),
	(10, 3), (10, 1);



-- BÖLÜM 3: GÜNCELLEME VE SİLME

-- 1. Tüm oyunların fiyatını %10 düşürme
UPDATE GAMES SET PRICE = PRICE * 0.90;


-- 2. Bir oyun puanını güncelleme
UPDATE GAMES SET RATING = 8.8
WHERE TITLE = 'Cyberpunk 2077';


-- 3. Bir oyunu silme (Far Cry 6)
DELETE FROM GAMES_GENRES WHERE GAME_ID = 8;
DELETE FROM GAMES WHERE ID = 8;



-- BÖLÜM 4: RAPORLAMA (SELECT & JOIN)

-- 1. Tüm Oyunlar Listesi (Oyun adı, Fiyat, Geliştirici firma)
SELECT 
	GAMES.TITLE AS "Oyun Adı",
	GAMES.PRICE AS "Fiyat (TL)",
	DEVELOPERS.COMPANY_NAME AS "Geliştirici Firma"
FROM GAMES
INNER JOIN DEVELOPERS ON GAMES.DEVELOPER_ID = DEVELOPERS.ID


-- 2. Kategori Filtresi - Sadece RPG türündeki oyunlar
SELECT DISTINCT
	GAMES.TITLE AS "Oyun Adı",
	GAMES.RATING AS "Puan",
	GENRES.GENRE_NAME AS "Oyun Türü"
FROM GAMES
INNER JOIN GAMES_GENRES ON GAMES.ID = GAMES_GENRES.GAME_ID
INNER JOIN GENRES ON GAMES_GENRES.GENRE_ID = GENRES.ID
WHERE GENRES.GENRE_NAME = 'RPG';


-- 3. Fiyat Analizi - 500 TL üzeri oyunlar (pahalıdan ucuza)
SELECT
	GAMES.TITLE AS "Oyun Adı",
	GAMES.PRICE AS "Fiyat",
	GAMES.RATING AS "Puan",
	GAMES.RELEASE_DATE AS "Çıkış Tarihi",
	DEVELOPERS.COMPANY_NAME AS "Geliştirici Firma"
FROM GAMES
	INNER JOIN DEVELOPERS ON GAMES.DEVELOPER_ID = DEVELOPERS.ID
	WHERE PRICE > 500
	ORDER BY PRICE DESC;


-- 4. Arama - İçinde "War" geçen oyunlar
SELECT 
    TITLE AS "Oyun Adı",
    PRICE AS "Fiyat (TL)",
    RELEASE_DATE AS "Çıkış Tarihi"
FROM GAMES
WHERE TITLE ILIKE '%war%'
ORDER BY TITLE
