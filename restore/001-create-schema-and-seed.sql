CREATE DATABASE IF NOT EXISTS `lernjournalapp`;
USE `lernjournalapp`;
SET NAMES utf8mb4;

CREATE TABLE IF NOT EXISTS `Users` (
    `Id` INT NOT NULL AUTO_INCREMENT,
    `Username` VARCHAR(255) NOT NULL,
    `Email` VARCHAR(255) NOT NULL,
    `Name` VARCHAR(255) NULL,
    `Role` INT NOT NULL,
    `FachpersonId` INT NULL,
    `DateCreated` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`Id`),
    UNIQUE KEY `uq_users_username` (`Username`),
    UNIQUE KEY `uq_users_email` (`Email`),
    KEY `fk_users_fachperson` (`FachpersonId`),
    CONSTRAINT `fk_users_fachperson`
        FOREIGN KEY (`FachpersonId`) REFERENCES `Users` (`Id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `Journal` (
    `Id` INT NOT NULL AUTO_INCREMENT,
    `OwnerID` INT NOT NULL,
    `DateCreated` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`Id`),
    KEY `fk_journal_owner` (`OwnerID`),
    CONSTRAINT `fk_journal_owner`
        FOREIGN KEY (`OwnerID`) REFERENCES `Users` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `JournalEntries` (
    `Id` INT NOT NULL AUTO_INCREMENT,
    `JournalId` INT NOT NULL,
    `Title` VARCHAR(255) NOT NULL,
    `Entry` MEDIUMTEXT NOT NULL,
    `DateCreated` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`Id`),
    KEY `IX_JournalEntries_JournalId` (`JournalId`),
    CONSTRAINT `FK_JournalEntries_Journal_JournalId`
        FOREIGN KEY (`JournalId`) REFERENCES `Journal` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

INSERT INTO `Users` (`Username`, `Email`, `Name`, `Role`)
VALUES ('Default User', 'default@lernjournalapp.invalid', 'Default User', 0)
ON DUPLICATE KEY UPDATE
    `Email` = VALUES(`Email`),
    `Name` = VALUES(`Name`),
    `Role` = VALUES(`Role`);

INSERT INTO `Journal` (`OwnerID`)
SELECT `Users`.`Id`
FROM `Users`
WHERE `Users`.`Username` = 'Default User'
  AND NOT EXISTS (
      SELECT 1 FROM `Journal` WHERE `Journal`.`OwnerID` = `Users`.`Id`
  );

INSERT INTO `JournalEntries` (`JournalId`, `Title`, `Entry`, `DateCreated`)
SELECT `Journal`.`Id`, samples.`Title`, samples.`Entry`, samples.`DateCreated`
FROM `Users`
JOIN `Journal` ON `Journal`.`OwnerID` = `Users`.`Id`
CROSS JOIN (
    SELECT
        'Lernstrategien' AS `Title`,
        CONCAT(
            'Heute habe ich verschiedene Lernstrategien ausprobiert und darauf geachtet, welche mir beim Verstehen neuer Inhalte am meisten helfen. Besonders hilfreich war es, den Stoff in kleinere Abschnitte aufzuteilen.',
            CHAR(10), CHAR(10),
            'Danach habe ich die wichtigsten Ideen in eigenen Worten zusammengefasst. So konnte ich die Zusammenhänge besser erkennen und offene Fragen gezielt notieren.'
        ) AS `Entry`,
        CAST('2026-09-12 00:00:00' AS DATETIME) AS `DateCreated`
    UNION ALL SELECT
        'Projektplanung',
        CONCAT(
            'Ich habe die nächsten Schritte für das Projekt gesammelt und nach Priorität geordnet. Mit einer klaren Reihenfolge fällt es leichter, den Überblick zu behalten.',
            CHAR(10), CHAR(10),
            'Für die kommende Woche nehme ich mir vor, zuerst die Recherche abzuschliessen und danach einen ersten Entwurf zu erstellen.'
        ),
        CAST('2026-09-10 00:00:00' AS DATETIME)
    UNION ALL SELECT
        'Mathematik',
        CONCAT(
            'Heute habe ich Aufgaben zu linearen Funktionen bearbeitet. Die Beispiele aus dem Unterricht wurden verständlicher, nachdem ich die Rechenschritte selbst aufgeschrieben habe.',
            CHAR(10), CHAR(10),
            'Bei Textaufgaben möchte ich künftig zuerst die gegebenen Informationen markieren, bevor ich mit dem Rechnen beginne.'
        ),
        CAST('2026-09-08 00:00:00' AS DATETIME)
    UNION ALL SELECT
        'Wissenschaftliches Arbeiten',
        CONCAT(
            'Ich habe mich mit der Bewertung von Quellen beschäftigt. Veröffentlichungsdatum, Autorenschaft und Belege geben wichtige Hinweise auf die Qualität.',
            CHAR(10), CHAR(10),
            'Beim nächsten Mal prüfe ich Quellen direkt beim Lesen und halte die bibliografischen Angaben fest.'
        ),
        CAST('2026-09-05 00:00:00' AS DATETIME)
    UNION ALL SELECT
        'Englisch',
        CONCAT(
            'Neue Vokabeln bleiben besser hängen, wenn ich sie in eigenen Beispielsätzen verwende. Heute habe ich dafür eine kurze Zusammenfassung geschrieben.',
            CHAR(10), CHAR(10),
            'Ich möchte die Wörter in den nächsten Tagen nochmals wiederholen, damit sie langfristig im Gedächtnis bleiben.'
        ),
        CAST('2026-09-02 00:00:00' AS DATETIME)
    UNION ALL SELECT
        'Präsentation',
        CONCAT(
            'Für die Präsentation habe ich die Hauptaussagen auf wenige Punkte reduziert. Eine klare Gliederung hilft dem Publikum, dem Thema zu folgen.',
            CHAR(10), CHAR(10),
            'Beim Üben merke ich, dass kurze Pausen die Übergänge zwischen den Themen natürlicher machen.'
        ),
        CAST('2026-08-29 00:00:00' AS DATETIME)
    UNION ALL SELECT
        'Geschichte',
        CONCAT(
            'Eine Zeitleiste hat mir geholfen, die Ereignisse in den richtigen Zusammenhang zu bringen. Einzelne Daten sind leichter einzuordnen, wenn die Entwicklungen dazwischen sichtbar sind.',
            CHAR(10), CHAR(10),
            'Als Nächstes vergleiche ich die unterschiedlichen Perspektiven auf das Thema.'
        ),
        CAST('2026-08-26 00:00:00' AS DATETIME)
    UNION ALL SELECT
        'Konzentration',
        CONCAT(
            'Kurze, geplante Pausen haben heute gut funktioniert. Ich konnte mich dadurch länger auf eine Aufgabe konzentrieren.',
            CHAR(10), CHAR(10),
            'Am hilfreichsten war es, das Mobiltelefon während der Arbeitsphase ausser Reichweite zu legen.'
        ),
        CAST('2026-08-23 00:00:00' AS DATETIME)
    UNION ALL SELECT
        'Reflexion',
        CONCAT(
            'Diese Woche habe ich regelmässiger gelernt als zuvor. Das Aufteilen grosser Aufgaben in kleine Schritte hat den Einstieg erleichtert.',
            CHAR(10), CHAR(10),
            'Für die nächste Woche setze ich mir wieder konkrete Tagesziele und lasse genug Zeit für Wiederholungen.'
        ),
        CAST('2026-08-20 00:00:00' AS DATETIME)
    UNION ALL SELECT
        'Erste Notizen',
        CONCAT(
            'Heute habe ich begonnen, meine Lernfortschritte festzuhalten. Schon wenige Notizen helfen dabei, Erfolge und offene Fragen später wiederzufinden.',
            CHAR(10), CHAR(10),
            'Ich möchte dieses Journal nutzen, um meine Lerngewohnheiten besser kennenzulernen.'
        ),
        CAST('2026-08-17 00:00:00' AS DATETIME)
) AS samples
WHERE `Users`.`Username` = 'Default User'
  AND NOT EXISTS (
      SELECT 1
      FROM `JournalEntries` AS existing_entry
      WHERE existing_entry.`JournalId` = `Journal`.`Id`
        AND existing_entry.`Title` = samples.`Title`
        AND existing_entry.`DateCreated` = samples.`DateCreated`
  );