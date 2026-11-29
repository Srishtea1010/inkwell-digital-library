USE inkwell;

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Attack on Titan', 'Hajime Isayama', 'Manga', 'Explore Attack on Titan, a featured title in Inkwell’s Manga collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Attack on Titan')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Attack on Titan')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Attack on Titan - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Attack on Titan - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'One Piece', 'Eiichiro Oda', 'Manga', 'Explore One Piece, a featured title in Inkwell’s Manga collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('One Piece')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('One Piece')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'One Piece - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'One Piece - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Naruto', 'Masashi Kishimoto', 'Manga', 'Explore Naruto, a featured title in Inkwell’s Manga collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Naruto')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Naruto')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Naruto - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Naruto - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Bleach', 'Tite Kubo', 'Manga', 'Explore Bleach, a featured title in Inkwell’s Manga collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Bleach')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Bleach')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Bleach - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Bleach - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Jujutsu Kaisen', 'Gege Akutami', 'Manga', 'Explore Jujutsu Kaisen, a featured title in Inkwell’s Manga collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Jujutsu Kaisen')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Jujutsu Kaisen')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Jujutsu Kaisen - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Jujutsu Kaisen - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Demon Slayer: Kimetsu no Yaiba', 'Koyoharu Gotouge', 'Manga', 'Explore Demon Slayer: Kimetsu no Yaiba, a featured title in Inkwell’s Manga collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Demon Slayer: Kimetsu no Yaiba')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Demon Slayer: Kimetsu no Yaiba')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Demon Slayer: Kimetsu no Yaiba - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Demon Slayer: Kimetsu no Yaiba - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Hunter x Hunter', 'Yoshihiro Togashi', 'Manga', 'Explore Hunter x Hunter, a featured title in Inkwell’s Manga collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Hunter x Hunter')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Hunter x Hunter')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Hunter x Hunter - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Hunter x Hunter - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Black Clover', 'Yuki Tabata', 'Manga', 'Explore Black Clover, a featured title in Inkwell’s Manga collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Black Clover')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Black Clover')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Black Clover - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Black Clover - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'My Hero Academia', 'Kohei Horikoshi', 'Manga', 'Explore My Hero Academia, a featured title in Inkwell’s Manga collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('My Hero Academia')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('My Hero Academia')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'My Hero Academia - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'My Hero Academia - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Chainsaw Man', 'Tatsuki Fujimoto', 'Manga', 'Explore Chainsaw Man, a featured title in Inkwell’s Manga collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Chainsaw Man')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Chainsaw Man')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Chainsaw Man - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Chainsaw Man - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Dragon Ball', 'Akira Toriyama', 'Manga', 'Explore Dragon Ball, a featured title in Inkwell’s Manga collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Dragon Ball')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Dragon Ball')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Dragon Ball - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Dragon Ball - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Fullmetal Alchemist', 'Hiromu Arakawa', 'Manga', 'Explore Fullmetal Alchemist, a featured title in Inkwell’s Manga collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Fullmetal Alchemist')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Fullmetal Alchemist')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Fullmetal Alchemist - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Fullmetal Alchemist - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'JoJo’s Bizarre Adventure', 'Hirohiko Araki', 'Manga', 'Explore JoJo’s Bizarre Adventure, a featured title in Inkwell’s Manga collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('JoJo’s Bizarre Adventure')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('JoJo’s Bizarre Adventure')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'JoJo’s Bizarre Adventure - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'JoJo’s Bizarre Adventure - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Yu Yu Hakusho', 'Yoshihiro Togashi', 'Manga', 'Explore Yu Yu Hakusho, a featured title in Inkwell’s Manga collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Yu Yu Hakusho')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Yu Yu Hakusho')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Yu Yu Hakusho - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Yu Yu Hakusho - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Fire Force', 'Atsushi Ohkubo', 'Manga', 'Explore Fire Force, a featured title in Inkwell’s Manga collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Fire Force')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Fire Force')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Fire Force - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Fire Force - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Berserk', 'Kentaro Miura', 'Manga', 'Explore Berserk, a featured title in Inkwell’s Manga collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Berserk')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Berserk')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Berserk - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Berserk - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Tokyo Ghoul', 'Sui Ishida', 'Manga', 'Explore Tokyo Ghoul, a featured title in Inkwell’s Manga collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Tokyo Ghoul')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Tokyo Ghoul')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Tokyo Ghoul - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Tokyo Ghoul - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Tokyo Ghoul:re', 'Sui Ishida', 'Manga', 'Explore Tokyo Ghoul:re, a featured title in Inkwell’s Manga collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Tokyo Ghoul:re')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Tokyo Ghoul:re')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Tokyo Ghoul:re - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Tokyo Ghoul:re - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Death Note', 'Tsugumi Ohba', 'Manga', 'Explore Death Note, a featured title in Inkwell’s Manga collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Death Note')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Death Note')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Death Note - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Death Note - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Monster', 'Naoki Urasawa', 'Manga', 'Explore Monster, a featured title in Inkwell’s Manga collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Monster')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Monster')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Monster - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Monster - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT '20th Century Boys', 'Naoki Urasawa', 'Manga', 'Explore 20th Century Boys, a featured title in Inkwell’s Manga collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('20th Century Boys')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('20th Century Boys')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, '20th Century Boys - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, '20th Century Boys - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Parasyte', 'Hitoshi Iwaaki', 'Manga', 'Explore Parasyte, a featured title in Inkwell’s Manga collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Parasyte')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Parasyte')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Parasyte - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Parasyte - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'The Promised Neverland', 'Kaiu Shirai', 'Manga', 'Explore The Promised Neverland, a featured title in Inkwell’s Manga collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('The Promised Neverland')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('The Promised Neverland')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'The Promised Neverland - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'The Promised Neverland - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Homunculus', 'Hideo Yamamoto', 'Manga', 'Explore Homunculus, a featured title in Inkwell’s Manga collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Homunculus')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Homunculus')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Homunculus - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Homunculus - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Hell’s Paradise: Jigokuraku', 'Yuji Kaku', 'Manga', 'Explore Hell’s Paradise: Jigokuraku, a featured title in Inkwell’s Manga collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Hell’s Paradise: Jigokuraku')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Hell’s Paradise: Jigokuraku')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Hell’s Paradise: Jigokuraku - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Hell’s Paradise: Jigokuraku - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Ajin: Demi-Human', 'Gamon Sakurai', 'Manga', 'Explore Ajin: Demi-Human, a featured title in Inkwell’s Manga collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Ajin: Demi-Human')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Ajin: Demi-Human')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Ajin: Demi-Human - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Ajin: Demi-Human - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Another', 'Yukito Ayatsuji', 'Manga', 'Explore Another, a featured title in Inkwell’s Manga collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Another')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Another')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Another - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Another - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Goodnight Punpun', 'Inio Asano', 'Manga', 'Explore Goodnight Punpun, a featured title in Inkwell’s Manga collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Goodnight Punpun')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Goodnight Punpun')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Goodnight Punpun - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Goodnight Punpun - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Hellsing', 'Kouta Hirano', 'Manga', 'Explore Hellsing, a featured title in Inkwell’s Manga collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Hellsing')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Hellsing')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Hellsing - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Hellsing - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Claymore', 'Norihiro Yagi', 'Manga', 'Explore Claymore, a featured title in Inkwell’s Manga collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Claymore')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Claymore')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Claymore - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Claymore - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Fruits Basket', 'Natsuki Takaya', 'Manga', 'Explore Fruits Basket, a featured title in Inkwell’s Manga collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Fruits Basket')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Fruits Basket')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Fruits Basket - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Fruits Basket - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Horimiya', 'HERO and Daisuke Hagiwara', 'Manga', 'Explore Horimiya, a featured title in Inkwell’s Manga collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Horimiya')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Horimiya')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Horimiya - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Horimiya - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Ao Haru Ride', 'Io Sakisaka', 'Manga', 'Explore Ao Haru Ride, a featured title in Inkwell’s Manga collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Ao Haru Ride')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Ao Haru Ride')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Ao Haru Ride - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Ao Haru Ride - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Kimi ni Todoke', 'Karuho Shiina', 'Manga', 'Explore Kimi ni Todoke, a featured title in Inkwell’s Manga collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Kimi ni Todoke')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Kimi ni Todoke')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Kimi ni Todoke - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Kimi ni Todoke - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Your Lie in April', 'Naoshi Arakawa', 'Manga', 'Explore Your Lie in April, a featured title in Inkwell’s Manga collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Your Lie in April')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Your Lie in April')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Your Lie in April - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Your Lie in April - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'A Silent Voice', 'Yoshitoki Oima', 'Manga', 'Explore A Silent Voice, a featured title in Inkwell’s Manga collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('A Silent Voice')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('A Silent Voice')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'A Silent Voice - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'A Silent Voice - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Nana', 'Ai Yazawa', 'Manga', 'Explore Nana, a featured title in Inkwell’s Manga collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Nana')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Nana')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Nana - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Nana - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Orange', 'Ichigo Takano', 'Manga', 'Explore Orange, a featured title in Inkwell’s Manga collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Orange')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Orange')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Orange - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Orange - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Wotakoi: Love Is Hard for Otaku', 'Fujita', 'Manga', 'Explore Wotakoi: Love Is Hard for Otaku, a featured title in Inkwell’s Manga collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Wotakoi: Love Is Hard for Otaku')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Wotakoi: Love Is Hard for Otaku')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Wotakoi: Love Is Hard for Otaku - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Wotakoi: Love Is Hard for Otaku - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Frieren: Beyond Journey’s End', 'Kanehito Yamada and Tsukasa Abe', 'Manga', 'Explore Frieren: Beyond Journey’s End, a featured title in Inkwell’s Manga collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Frieren: Beyond Journey’s End')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Frieren: Beyond Journey’s End')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Frieren: Beyond Journey’s End - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Frieren: Beyond Journey’s End - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Solo Leveling', 'Chugong; DUBU', 'Manhwa', 'Explore Solo Leveling, a featured title in Inkwell’s Manhwa collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Solo Leveling')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Solo Leveling')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Solo Leveling - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Solo Leveling - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Omniscient Reader’s Viewpoint', 'singNsong; Sleepy-C', 'Manhwa', 'Explore Omniscient Reader’s Viewpoint, a featured title in Inkwell’s Manhwa collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Omniscient Reader’s Viewpoint')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Omniscient Reader’s Viewpoint')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Omniscient Reader’s Viewpoint - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Omniscient Reader’s Viewpoint - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'The Beginning After the End', 'TurtleMe', 'Manhwa', 'Explore The Beginning After the End, a featured title in Inkwell’s Manhwa collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('The Beginning After the End')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('The Beginning After the End')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'The Beginning After the End - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'The Beginning After the End - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Tower of God', 'SIU', 'Manhwa', 'Explore Tower of God, a featured title in Inkwell’s Manhwa collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Tower of God')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Tower of God')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Tower of God - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Tower of God - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'The God of High School', 'Yongje Park', 'Manhwa', 'Explore The God of High School, a featured title in Inkwell’s Manhwa collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('The God of High School')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('The God of High School')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'The God of High School - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'The God of High School - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Eleceed', 'Jeho Son and Zhena', 'Manhwa', 'Explore Eleceed, a featured title in Inkwell’s Manhwa collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Eleceed')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Eleceed')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Eleceed - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Eleceed - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Lookism', 'Taejun Pak', 'Manhwa', 'Explore Lookism, a featured title in Inkwell’s Manhwa collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Lookism')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Lookism')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Lookism - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Lookism - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'SSS-Class Revival Hunter', 'Bill K; Shin Noah', 'Manhwa', 'Explore SSS-Class Revival Hunter, a featured title in Inkwell’s Manhwa collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('SSS-Class Revival Hunter')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('SSS-Class Revival Hunter')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'SSS-Class Revival Hunter - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'SSS-Class Revival Hunter - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Return of the Mount Hua Sect', 'Biga; LICO', 'Manhwa', 'Explore Return of the Mount Hua Sect, a featured title in Inkwell’s Manhwa collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Return of the Mount Hua Sect')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Return of the Mount Hua Sect')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Return of the Mount Hua Sect - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Return of the Mount Hua Sect - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Nano Machine', 'Han Jung-Wol; Jeong Geuk-Jin', 'Manhwa', 'Explore Nano Machine, a featured title in Inkwell’s Manhwa collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Nano Machine')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Nano Machine')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Nano Machine - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Nano Machine - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Legend of the Northern Blade', 'Woo-Gak; Hae-Min', 'Manhwa', 'Explore Legend of the Northern Blade, a featured title in Inkwell’s Manhwa collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Legend of the Northern Blade')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Legend of the Northern Blade')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Legend of the Northern Blade - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Legend of the Northern Blade - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Doom Breaker', 'Blue-Deep', 'Manhwa', 'Explore Doom Breaker, a featured title in Inkwell’s Manhwa collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Doom Breaker')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Doom Breaker')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Doom Breaker - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Doom Breaker - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Murim Login', 'Tae-Kyung; Zero-Big', 'Manhwa', 'Explore Murim Login, a featured title in Inkwell’s Manhwa collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Murim Login')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Murim Login')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Murim Login - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Murim Login - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Mercenary Enrollment', 'YC; Rakyeon', 'Manhwa', 'Explore Mercenary Enrollment, a featured title in Inkwell’s Manhwa collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Mercenary Enrollment')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Mercenary Enrollment')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Mercenary Enrollment - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Mercenary Enrollment - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'The World After the Fall', 'singNsong; Undead', 'Manhwa', 'Explore The World After the Fall, a featured title in Inkwell’s Manhwa collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('The World After the Fall')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('The World After the Fall')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'The World After the Fall - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'The World After the Fall - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'True Beauty', 'Yaongyi', 'Manhwa', 'Explore True Beauty, a featured title in Inkwell’s Manhwa collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('True Beauty')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('True Beauty')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'True Beauty - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'True Beauty - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Marry My Husband', 'Sung Sojak; Studio Lico', 'Manhwa', 'Explore Marry My Husband, a featured title in Inkwell’s Manhwa collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Marry My Husband')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Marry My Husband')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Marry My Husband - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Marry My Husband - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'A Business Proposal', 'Haehwa; Narak', 'Manhwa', 'Explore A Business Proposal, a featured title in Inkwell’s Manhwa collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('A Business Proposal')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('A Business Proposal')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'A Business Proposal - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'A Business Proposal - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'What’s Wrong with Secretary Kim?', 'Kim Myeong-mi', 'Manhwa', 'Explore What’s Wrong with Secretary Kim?, a featured title in Inkwell’s Manhwa collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('What’s Wrong with Secretary Kim?')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('What’s Wrong with Secretary Kim?')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'What’s Wrong with Secretary Kim? - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'What’s Wrong with Secretary Kim? - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'See You in My 19th Life', 'Lee Hey', 'Manhwa', 'Explore See You in My 19th Life, a featured title in Inkwell’s Manhwa collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('See You in My 19th Life')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('See You in My 19th Life')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'See You in My 19th Life - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'See You in My 19th Life - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Seasons of Blossom', 'Hongduck; Nemone', 'Manhwa', 'Explore Seasons of Blossom, a featured title in Inkwell’s Manhwa collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Seasons of Blossom')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Seasons of Blossom')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Seasons of Blossom - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Seasons of Blossom - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Cheese in the Trap', 'Soonkki', 'Manhwa', 'Explore Cheese in the Trap, a featured title in Inkwell’s Manhwa collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Cheese in the Trap')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Cheese in the Trap')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Cheese in the Trap - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Cheese in the Trap - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Nevertheless', 'Jung Seo', 'Manhwa', 'Explore Nevertheless, a featured title in Inkwell’s Manhwa collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Nevertheless')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Nevertheless')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Nevertheless - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Nevertheless - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'The Remarried Empress', 'Alphatart; Sumpul', 'Manhwa', 'Explore The Remarried Empress, a featured title in Inkwell’s Manhwa collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('The Remarried Empress')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('The Remarried Empress')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'The Remarried Empress - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'The Remarried Empress - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Who Made Me a Princess?', 'Plutus; Spoon', 'Manhwa', 'Explore Who Made Me a Princess?, a featured title in Inkwell’s Manhwa collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Who Made Me a Princess?')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Who Made Me a Princess?')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Who Made Me a Princess? - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Who Made Me a Princess? - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'The King’s Avatar', 'Butterfly Blue', 'Manhua', 'Explore The King’s Avatar, a featured title in Inkwell’s Manhua collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('The King’s Avatar')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('The King’s Avatar')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'The King’s Avatar - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'The King’s Avatar - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Tales of Demons and Gods', 'Mad Snail; Ruohong Culture', 'Manhua', 'Explore Tales of Demons and Gods, a featured title in Inkwell’s Manhua collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Tales of Demons and Gods')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Tales of Demons and Gods')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Tales of Demons and Gods - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Tales of Demons and Gods - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Soul Land', 'Tang Jia San Shao; Mu Fengchun', 'Manhua', 'Explore Soul Land, a featured title in Inkwell’s Manhua collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Soul Land')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Soul Land')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Soul Land - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Soul Land - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Soul Land II: The Unrivaled Tang Sect', 'Tang Jia San Shao', 'Manhua', 'Explore Soul Land II: The Unrivaled Tang Sect, a featured title in Inkwell’s Manhua collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Soul Land II: The Unrivaled Tang Sect')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Soul Land II: The Unrivaled Tang Sect')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Soul Land II: The Unrivaled Tang Sect - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Soul Land II: The Unrivaled Tang Sect - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Battle Through the Heavens', '天蚕土豆; Dr. Cheese', 'Manhua', 'Explore Battle Through the Heavens, a featured title in Inkwell’s Manhua collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Battle Through the Heavens')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Battle Through the Heavens')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Battle Through the Heavens - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Battle Through the Heavens - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Martial Peak', 'Momo; Pikapi', 'Manhua', 'Explore Martial Peak, a featured title in Inkwell’s Manhua collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Martial Peak')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Martial Peak')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Martial Peak - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Martial Peak - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Apotheosis', 'Ranzai Studio', 'Manhua', 'Explore Apotheosis, a featured title in Inkwell’s Manhua collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Apotheosis')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Apotheosis')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Apotheosis - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Apotheosis - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Magic Emperor', 'Wuer Manhua', 'Manhua', 'Explore Magic Emperor, a featured title in Inkwell’s Manhua collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Magic Emperor')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Magic Emperor')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Magic Emperor - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Magic Emperor - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'I’m an Evil God', 'Shidai Man Wang', 'Manhua', 'Explore I’m an Evil God, a featured title in Inkwell’s Manhua collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('I’m an Evil God')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('I’m an Evil God')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'I’m an Evil God - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'I’m an Evil God - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'A Record of a Mortal’s Journey to Immortality', 'Wang Yu', 'Manhua', 'Explore A Record of a Mortal’s Journey to Immortality, a featured title in Inkwell’s Manhua collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('A Record of a Mortal’s Journey to Immortality')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('A Record of a Mortal’s Journey to Immortality')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'A Record of a Mortal’s Journey to Immortality - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'A Record of a Mortal’s Journey to Immortality - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Yuan Zun', '天蚕土豆', 'Manhua', 'Explore Yuan Zun, a featured title in Inkwell’s Manhua collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Yuan Zun')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Yuan Zun')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Yuan Zun - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Yuan Zun - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'The Great Ruler', '天蚕土豆', 'Manhua', 'Explore The Great Ruler, a featured title in Inkwell’s Manhua collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('The Great Ruler')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('The Great Ruler')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'The Great Ruler - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'The Great Ruler - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Versatile Mage', 'Chaos', 'Manhua', 'Explore Versatile Mage, a featured title in Inkwell’s Manhua collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Versatile Mage')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Versatile Mage')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Versatile Mage - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Versatile Mage - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Feng Shen Ji', 'Zheng Jian He', 'Manhua', 'Explore Feng Shen Ji, a featured title in Inkwell’s Manhua collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Feng Shen Ji')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Feng Shen Ji')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Feng Shen Ji - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Feng Shen Ji - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'The Ravages of Time', 'Chan Mou', 'Manhua', 'Explore The Ravages of Time, a featured title in Inkwell’s Manhua collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('The Ravages of Time')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('The Ravages of Time')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'The Ravages of Time - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'The Ravages of Time - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Batman: Year One', 'Frank Miller; David Mazzucchelli', 'Western Comics', 'Explore Batman: Year One, a featured title in Inkwell’s Western Comics collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Batman: Year One')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Batman: Year One')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Batman: Year One - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Batman: Year One - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'The Dark Knight Returns', 'Frank Miller', 'Western Comics', 'Explore The Dark Knight Returns, a featured title in Inkwell’s Western Comics collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('The Dark Knight Returns')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('The Dark Knight Returns')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'The Dark Knight Returns - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'The Dark Knight Returns - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Batman: Hush', 'Jeph Loeb; Jim Lee', 'Western Comics', 'Explore Batman: Hush, a featured title in Inkwell’s Western Comics collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Batman: Hush')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Batman: Hush')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Batman: Hush - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Batman: Hush - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Batman: The Killing Joke', 'Alan Moore; Brian Bolland', 'Western Comics', 'Explore Batman: The Killing Joke, a featured title in Inkwell’s Western Comics collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Batman: The Killing Joke')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Batman: The Killing Joke')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Batman: The Killing Joke - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Batman: The Killing Joke - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Batman: Court of Owls', 'Scott Snyder; Greg Capullo', 'Western Comics', 'Explore Batman: Court of Owls, a featured title in Inkwell’s Western Comics collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Batman: Court of Owls')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Batman: Court of Owls')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Batman: Court of Owls - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Batman: Court of Owls - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Watchmen', 'Alan Moore; Dave Gibbons', 'Western Comics', 'Explore Watchmen, a featured title in Inkwell’s Western Comics collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Watchmen')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Watchmen')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Watchmen - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Watchmen - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Superman: Red Son', 'Mark Millar', 'Western Comics', 'Explore Superman: Red Son, a featured title in Inkwell’s Western Comics collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Superman: Red Son')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Superman: Red Son')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Superman: Red Son - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Superman: Red Son - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Wonder Woman: Year One', 'Greg Rucka; Nicola Scott', 'Western Comics', 'Explore Wonder Woman: Year One, a featured title in Inkwell’s Western Comics collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Wonder Woman: Year One')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Wonder Woman: Year One')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Wonder Woman: Year One - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Wonder Woman: Year One - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'V for Vendetta', 'Alan Moore; David Lloyd', 'Western Comics', 'Explore V for Vendetta, a featured title in Inkwell’s Western Comics collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('V for Vendetta')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('V for Vendetta')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'V for Vendetta - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'V for Vendetta - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'The Sandman', 'Neil Gaiman', 'Western Comics', 'Explore The Sandman, a featured title in Inkwell’s Western Comics collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('The Sandman')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('The Sandman')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'The Sandman - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'The Sandman - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Spider-Man: Blue', 'Jeph Loeb; Tim Sale', 'Western Comics', 'Explore Spider-Man: Blue, a featured title in Inkwell’s Western Comics collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Spider-Man: Blue')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Spider-Man: Blue')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Spider-Man: Blue - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Spider-Man: Blue - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Ultimate Spider-Man', 'Brian Michael Bendis', 'Western Comics', 'Explore Ultimate Spider-Man, a featured title in Inkwell’s Western Comics collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Ultimate Spider-Man')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Ultimate Spider-Man')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Ultimate Spider-Man - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Ultimate Spider-Man - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Civil War', 'Mark Millar', 'Western Comics', 'Explore Civil War, a featured title in Inkwell’s Western Comics collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Civil War')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Civil War')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Civil War - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Civil War - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Infinity Gauntlet', 'Jim Starlin', 'Western Comics', 'Explore Infinity Gauntlet, a featured title in Inkwell’s Western Comics collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Infinity Gauntlet')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Infinity Gauntlet')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Infinity Gauntlet - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Infinity Gauntlet - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Old Man Logan', 'Mark Millar; Steve McNiven', 'Western Comics', 'Explore Old Man Logan, a featured title in Inkwell’s Western Comics collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Old Man Logan')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Old Man Logan')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Old Man Logan - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Old Man Logan - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Daredevil: Born Again', 'Frank Miller; David Mazzucchelli', 'Western Comics', 'Explore Daredevil: Born Again, a featured title in Inkwell’s Western Comics collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Daredevil: Born Again')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Daredevil: Born Again')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Daredevil: Born Again - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Daredevil: Born Again - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Deadpool', 'Various creators', 'Western Comics', 'Explore Deadpool, a featured title in Inkwell’s Western Comics collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Deadpool')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Deadpool')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Deadpool - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Deadpool - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'X-Men: Days of Future Past', 'Chris Claremont; John Byrne', 'Western Comics', 'Explore X-Men: Days of Future Past, a featured title in Inkwell’s Western Comics collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('X-Men: Days of Future Past')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('X-Men: Days of Future Past')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'X-Men: Days of Future Past - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'X-Men: Days of Future Past - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Venom', 'Various creators', 'Western Comics', 'Explore Venom, a featured title in Inkwell’s Western Comics collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Venom')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Venom')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Venom - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Venom - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Secret Wars', 'Jim Shooter; Mike Zeck', 'Western Comics', 'Explore Secret Wars, a featured title in Inkwell’s Western Comics collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Secret Wars')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Secret Wars')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Secret Wars - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Secret Wars - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Lore Olympus', 'Rachel Smythe', 'Webtoons', 'Explore Lore Olympus, a featured title in Inkwell’s Webtoons collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Lore Olympus')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Lore Olympus')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Lore Olympus - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Lore Olympus - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Sweet Home', 'Kim Carnby; Hwang Youngchan', 'Webtoons', 'Explore Sweet Home, a featured title in Inkwell’s Webtoons collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Sweet Home')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Sweet Home')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Sweet Home - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Sweet Home - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'The Makeup Remover', 'Lee Yeon', 'Webtoons', 'Explore The Makeup Remover, a featured title in Inkwell’s Webtoons collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('The Makeup Remover')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('The Makeup Remover')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'The Makeup Remover - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'The Makeup Remover - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'The Boxer', 'JH', 'Webtoons', 'Explore The Boxer, a featured title in Inkwell’s Webtoons collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('The Boxer')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('The Boxer')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'The Boxer - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'The Boxer - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Purple Hyacinth', 'Ephemerys; Sophism', 'Webtoons', 'Explore Purple Hyacinth, a featured title in Inkwell’s Webtoons collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Purple Hyacinth')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Purple Hyacinth')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Purple Hyacinth - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Purple Hyacinth - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Wind Breaker', 'Jo Yongseok', 'Webtoons', 'Explore Wind Breaker, a featured title in Inkwell’s Webtoons collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Wind Breaker')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Wind Breaker')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Wind Breaker - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Wind Breaker - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Unordinary', 'uru-chan', 'Webtoons', 'Explore Unordinary, a featured title in Inkwell’s Webtoons collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Unordinary')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Unordinary')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Unordinary - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Unordinary - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'The Sound of Magic: Annarasumanara', 'Ha Ilkwon', 'Webtoons', 'Explore The Sound of Magic: Annarasumanara, a featured title in Inkwell’s Webtoons collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('The Sound of Magic: Annarasumanara')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('The Sound of Magic: Annarasumanara')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'The Sound of Magic: Annarasumanara - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'The Sound of Magic: Annarasumanara - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'I Love Yoo', 'Quimchee', 'Webtoons', 'Explore I Love Yoo, a featured title in Inkwell’s Webtoons collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('I Love Yoo')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('I Love Yoo')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'I Love Yoo - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'I Love Yoo - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Cursed Princess Club', 'LambCat', 'Webtoons', 'Explore Cursed Princess Club, a featured title in Inkwell’s Webtoons collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Cursed Princess Club')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Cursed Princess Club')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Cursed Princess Club - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Cursed Princess Club - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'The Witch and the Bull', 'Mola', 'Webtoons', 'Explore The Witch and the Bull, a featured title in Inkwell’s Webtoons collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('The Witch and the Bull')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('The Witch and the Bull')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'The Witch and the Bull - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'The Witch and the Bull - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Space Boy', 'Stephen McCranie', 'Webtoons', 'Explore Space Boy, a featured title in Inkwell’s Webtoons collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Space Boy')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Space Boy')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Space Boy - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Space Boy - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Canvas: The Croaking', 'M.E. and D.C.', 'Webtoons', 'Explore Canvas: The Croaking, a featured title in Inkwell’s Webtoons collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Canvas: The Croaking')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Canvas: The Croaking')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Canvas: The Croaking - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Canvas: The Croaking - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'The Advanced Player of the Tutorial Tower', 'Bangguseok; Omniscient', 'Webtoons', 'Explore The Advanced Player of the Tutorial Tower, a featured title in Inkwell’s Webtoons collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('The Advanced Player of the Tutorial Tower')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('The Advanced Player of the Tutorial Tower')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'The Advanced Player of the Tutorial Tower - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'The Advanced Player of the Tutorial Tower - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'My Deepest Secret', 'Hanza Art', 'Webtoons', 'Explore My Deepest Secret, a featured title in Inkwell’s Webtoons collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('My Deepest Secret')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('My Deepest Secret')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'My Deepest Secret - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'My Deepest Secret - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Age Matters', 'Enjelicious', 'Webtoons', 'Explore Age Matters, a featured title in Inkwell’s Webtoons collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Age Matters')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Age Matters')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Age Matters - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Age Matters - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Midnight Poppy Land', 'Lilydusk', 'Webtoons', 'Explore Midnight Poppy Land, a featured title in Inkwell’s Webtoons collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Midnight Poppy Land')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Midnight Poppy Land')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Midnight Poppy Land - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Midnight Poppy Land - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'The First Night with the Duke', 'Hwang', 'Webtoons', 'Explore The First Night with the Duke, a featured title in Inkwell’s Webtoons collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('The First Night with the Duke')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('The First Night with the Duke')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'The First Night with the Duke - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'The First Night with the Duke - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'The Kiss Bet', 'Ingrid Ochoa', 'Webtoons', 'Explore The Kiss Bet, a featured title in Inkwell’s Webtoons collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('The Kiss Bet')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('The Kiss Bet')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'The Kiss Bet - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'The Kiss Bet - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'The Girl Downstairs', 'Songah Min', 'Webtoons', 'Explore The Girl Downstairs, a featured title in Inkwell’s Webtoons collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('The Girl Downstairs')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('The Girl Downstairs')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'The Girl Downstairs - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'The Girl Downstairs - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Maus', 'Art Spiegelman', 'Graphic Novels', 'Explore Maus, a featured title in Inkwell’s Graphic Novels collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Maus')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Maus')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Maus - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Maus - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Persepolis', 'Marjane Satrapi', 'Graphic Novels', 'Explore Persepolis, a featured title in Inkwell’s Graphic Novels collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Persepolis')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Persepolis')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Persepolis - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Persepolis - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Heartstopper', 'Alice Oseman', 'Graphic Novels', 'Explore Heartstopper, a featured title in Inkwell’s Graphic Novels collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Heartstopper')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Heartstopper')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Heartstopper - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Heartstopper - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Saga', 'Brian K. Vaughan; Fiona Staples', 'Graphic Novels', 'Explore Saga, a featured title in Inkwell’s Graphic Novels collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Saga')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Saga')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Saga - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Saga - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Scott Pilgrim', 'Bryan Lee O’Malley', 'Graphic Novels', 'Explore Scott Pilgrim, a featured title in Inkwell’s Graphic Novels collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Scott Pilgrim')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Scott Pilgrim')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Scott Pilgrim - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Scott Pilgrim - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'The Walking Dead', 'Robert Kirkman', 'Graphic Novels', 'Explore The Walking Dead, a featured title in Inkwell’s Graphic Novels collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('The Walking Dead')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('The Walking Dead')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'The Walking Dead - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'The Walking Dead - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Hellboy', 'Mike Mignola', 'Graphic Novels', 'Explore Hellboy, a featured title in Inkwell’s Graphic Novels collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Hellboy')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Hellboy')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Hellboy - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Hellboy - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Sin City', 'Frank Miller', 'Graphic Novels', 'Explore Sin City, a featured title in Inkwell’s Graphic Novels collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Sin City')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Sin City')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Sin City - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Sin City - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Locke & Key', 'Joe Hill; Gabriel Rodriguez', 'Graphic Novels', 'Explore Locke & Key, a featured title in Inkwell’s Graphic Novels collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Locke & Key')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Locke & Key')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Locke & Key - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Locke & Key - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Blankets', 'Craig Thompson', 'Graphic Novels', 'Explore Blankets, a featured title in Inkwell’s Graphic Novels collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Blankets')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Blankets')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Blankets - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Blankets - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Fun Home', 'Alison Bechdel', 'Graphic Novels', 'Explore Fun Home, a featured title in Inkwell’s Graphic Novels collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Fun Home')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Fun Home')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Fun Home - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Fun Home - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'American Born Chinese', 'Gene Luen Yang', 'Graphic Novels', 'Explore American Born Chinese, a featured title in Inkwell’s Graphic Novels collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('American Born Chinese')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('American Born Chinese')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'American Born Chinese - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'American Born Chinese - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Bone', 'Jeff Smith', 'Graphic Novels', 'Explore Bone, a featured title in Inkwell’s Graphic Novels collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Bone')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Bone')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Bone - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Bone - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Nimona', 'ND Stevenson', 'Graphic Novels', 'Explore Nimona, a featured title in Inkwell’s Graphic Novels collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Nimona')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Nimona')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Nimona - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Nimona - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'The Arrival', 'Shaun Tan', 'Graphic Novels', 'Explore The Arrival, a featured title in Inkwell’s Graphic Novels collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('The Arrival')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('The Arrival')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'The Arrival - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'The Arrival - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Daytripper', 'Fábio Moon; Gabriel Bá', 'Graphic Novels', 'Explore Daytripper, a featured title in Inkwell’s Graphic Novels collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Daytripper')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Daytripper')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Daytripper - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Daytripper - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'The Incal', 'Alejandro Jodorowsky; Moebius', 'Graphic Novels', 'Explore The Incal, a featured title in Inkwell’s Graphic Novels collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('The Incal')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('The Incal')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'The Incal - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'The Incal - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'The Complete Persepolis', 'Marjane Satrapi', 'Graphic Novels', 'Explore The Complete Persepolis, a featured title in Inkwell’s Graphic Novels collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('The Complete Persepolis')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('The Complete Persepolis')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'The Complete Persepolis - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'The Complete Persepolis - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'Asterios Polyp', 'David Mazzucchelli', 'Graphic Novels', 'Explore Asterios Polyp, a featured title in Inkwell’s Graphic Novels collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Asterios Polyp')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('Asterios Polyp')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'Asterios Polyp - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'Asterios Polyp - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

INSERT INTO manga_series (title, author, genre, description, cover_image)
SELECT 'The Sculptor', 'Scott McCloud', 'Graphic Novels', 'Explore The Sculptor, a featured title in Inkwell’s Graphic Novels collection. Sample catalog entry for demonstration browsing.', NULL
WHERE NOT EXISTS (SELECT 1 FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('The Sculptor')));
SET @series_id = (SELECT id FROM manga_series WHERE LOWER(TRIM(title)) = LOWER(TRIM('The Sculptor')) LIMIT 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 1, 'The Sculptor - Volume 1', 249.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 1);
INSERT INTO manga_volumes (series_id, volume_number, title, price)
SELECT @series_id, 2, 'The Sculptor - Volume 2', 299.00
WHERE NOT EXISTS (SELECT 1 FROM manga_volumes WHERE series_id = @series_id AND volume_number = 2);

-- Chapter rows are intentionally omitted for the demo catalog.
