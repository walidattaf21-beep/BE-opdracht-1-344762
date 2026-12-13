-- ******************************************************************************
-- Create-script stored procedures voor userstory 01: Overzicht Allergenen
-- ******************************************************************************
-- Version   Date         Author    Description
-- *******   **********   ******    ******************
-- 01        13-12-2026   Walid     New
-- 02        13-12-2026   Walid     Geen filter op Product.IsActief (Winegums is inactief sinds opdracht 2)
-- ******************************************************************************
-- Voer eerst database/createscript.sql uit, daarna dit script.
-- In phpMyAdmin: zet het scheidingsteken (Delimiter) op $$ of voer het script
-- uit via de MySQL console: mysql -u root jamin < database/storedprocedures.sql
-- ******************************************************************************

USE jamin;

DROP PROCEDURE IF EXISTS sp_GetAllAllergenen;
DROP PROCEDURE IF EXISTS sp_GetProductenMetAllergenen;
DROP PROCEDURE IF EXISTS sp_CountProductenMetAllergenen;
DROP PROCEDURE IF EXISTS sp_GetLeverancierByProductId;

DELIMITER $$

-- ******************************************************************************
-- Doel: Alle actieve allergenen ophalen voor de keuzelijst (A-Z op naam)
-- Aanroep: CALL sp_GetAllAllergenen();
-- ******************************************************************************
CREATE PROCEDURE sp_GetAllAllergenen()
BEGIN
    SELECT  ALLE.Id
           ,ALLE.Naam
           ,ALLE.Omschrijving
    FROM    Allergeen AS ALLE
    WHERE   ALLE.IsActief = 1
    ORDER BY ALLE.Naam ASC;
END$$

-- ******************************************************************************
-- Doel: Producten met allergenen ophalen, gesorteerd A-Z op naam product.
--       p_AllergeenId = NULL of 0 -> alle allergenen
--       p_Offset / p_Limit       -> pagination (max 4 records per pagina)
-- Aanroep: CALL sp_GetProductenMetAllergenen(4, 0, 4);
-- ******************************************************************************
CREATE PROCEDURE sp_GetProductenMetAllergenen
(
     IN p_AllergeenId   TINYINT UNSIGNED
    ,IN p_Offset        INT UNSIGNED
    ,IN p_Limit         INT UNSIGNED
)
BEGIN
    SELECT  PROD.Id                        AS ProductId
           ,PROD.Naam                      AS ProductNaam
           ,ALLE.Id                        AS AllergeenId
           ,ALLE.Naam                      AS AllergeenNaam
           ,ALLE.Omschrijving
           ,IFNULL(MAGA.AantalAanwezig, 0) AS AantalAanwezig
    FROM    ProductPerAllergeen AS PPAL
    INNER JOIN Product AS PROD
            ON PROD.Id = PPAL.ProductId
    INNER JOIN Allergeen AS ALLE
            ON ALLE.Id = PPAL.AllergeenId
    LEFT JOIN Magazijn AS MAGA
            ON MAGA.ProductId = PROD.Id
    WHERE   PPAL.IsActief = 1
      AND   (p_AllergeenId IS NULL OR p_AllergeenId = 0 OR PPAL.AllergeenId = p_AllergeenId)
    ORDER BY PROD.Naam ASC, ALLE.Naam ASC
    LIMIT p_Offset, p_Limit;
END$$

-- ******************************************************************************
-- Doel: Totaal aantal records tellen voor de pagination
-- Aanroep: CALL sp_CountProductenMetAllergenen(4);
-- ******************************************************************************
CREATE PROCEDURE sp_CountProductenMetAllergenen
(
     IN p_AllergeenId   TINYINT UNSIGNED
)
BEGIN
    SELECT  COUNT(*) AS Aantal
    FROM    ProductPerAllergeen AS PPAL
    INNER JOIN Product AS PROD
            ON PROD.Id = PPAL.ProductId
    WHERE   PPAL.IsActief = 1
      AND   (p_AllergeenId IS NULL OR p_AllergeenId = 0 OR PPAL.AllergeenId = p_AllergeenId);
END$$

-- ******************************************************************************
-- Doel: Leveranciergegevens (incl. adres uit Contact) van een product ophalen.
--       LEFT JOIN op Contact: een leverancier zonder ContactId geeft NULL
--       bij Stad, Straat en Huisnummer (scenario_03).
-- Aanroep: CALL sp_GetLeverancierByProductId(12);
-- ******************************************************************************
CREATE PROCEDURE sp_GetLeverancierByProductId
(
     IN p_ProductId     TINYINT UNSIGNED
)
BEGIN
    SELECT  DISTINCT
            PROD.Naam              AS ProductNaam
           ,LEVE.Id                AS LeverancierId
           ,LEVE.Naam              AS LeverancierNaam
           ,LEVE.ContactPersoon
           ,LEVE.Mobiel
           ,CONT.Stad
           ,CONT.Straat
           ,CONT.Huisnummer
    FROM    ProductPerLeverancier AS PPLE
    INNER JOIN Product AS PROD
            ON PROD.Id = PPLE.ProductId
    INNER JOIN Leverancier AS LEVE
            ON LEVE.Id = PPLE.LeverancierId
    LEFT JOIN Contact AS CONT
            ON CONT.Id = LEVE.ContactId
    WHERE   PPLE.ProductId = p_ProductId
    LIMIT 1;
END$$

DELIMITER ;
