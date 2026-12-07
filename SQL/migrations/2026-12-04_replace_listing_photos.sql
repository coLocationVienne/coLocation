START TRANSACTION;

CREATE TEMPORARY TABLE listing_photo_migration (
    id_annonce INT PRIMARY KEY,
    url VARCHAR(250) COLLATE utf8mb4_general_ci NOT NULL
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;

INSERT INTO listing_photo_migration (id_annonce, url) VALUES
    (1, 'photos/listings/annonce-1.jpg'),
    (2, 'photos/listings/annonce-2.jpg'),
    (3, 'photos/listings/annonce-3.jpg'),
    (4, 'photos/listings/annonce-4.jpg'),
    (5, 'photos/listings/annonce-5.jpg'),
    (6, 'photos/listings/annonce-6.jpg'),
    (7, 'photos/listings/annonce-7.jpg'),
    (8, 'photos/listings/annonce-8.jpg'),
    (9, 'photos/listings/annonce-9.jpg'),
    (11, 'photos/listings/annonce-11.jpg'),
    (12, 'photos/listings/annonce-12.jpg'),
    (14, 'photos/listings/annonce-14.jpg'),
    (15, 'photos/listings/annonce-15.jpg');

INSERT INTO photo (url)
SELECT migration.url
FROM listing_photo_migration migration
LEFT JOIN photo existing ON existing.url = migration.url
WHERE existing.id_photo IS NULL;

DELETE annonce_photo
FROM annonce_photo
INNER JOIN listing_photo_migration
    ON listing_photo_migration.id_annonce = annonce_photo.id_annonce;

INSERT INTO annonce_photo (id_annonce, id_photo)
SELECT migration.id_annonce, MIN(photo.id_photo)
FROM listing_photo_migration migration
INNER JOIN annonce ON annonce.id_annonce = migration.id_annonce
INNER JOIN photo ON photo.url = migration.url
GROUP BY migration.id_annonce;

DROP TEMPORARY TABLE listing_photo_migration;

COMMIT;
