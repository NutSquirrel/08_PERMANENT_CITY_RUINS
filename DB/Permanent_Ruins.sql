CREATE TABLE IF NOT EXISTS Sapiens_DBUpdates (Name TEXT PRIMARY KEY, Value INTEGER DEFAULT 0);
INSERT OR IGNORE INTO Sapiens_DBUpdates (Name) VALUES ('Permanent_Ruins');
--====================================================================================================================
UPDATE Improvements SET Permanent = 1 WHERE Type = 'IMPROVEMENT_CITY_RUINS';
CREATE TABLE IF NOT EXISTS Sapiens_ModOptions (Name TEXT PRIMARY KEY, Value INTEGER DEFAULT 0);
REPLACE INTO Sapiens_ModOptions (Name, Value) VALUES ('NO_ANTIQUITY_SITES_ON_CITY_RUINS', 1);

INSERT INTO Improvement_Yields (ImprovementType, YieldType, Yield) VALUES
	('IMPROVEMENT_CITY_RUINS', 'YIELD_GOLD', 2),
	('IMPROVEMENT_CITY_RUINS', 'YIELD_CULTURE', 2);

INSERT INTO Improvement_TechYieldChanges (ImprovementType, TechType, YieldType, Yield) VALUES
	('IMPROVEMENT_CITY_RUINS', 'TECH_ARCHAEOLOGY', 'YIELD_TOURISM', 2),
	('IMPROVEMENT_CITY_RUINS', 'TECH_FLIGHT', 'YIELD_TOURISM', 2);

--====================================================================================================================
UPDATE Sapiens_DBUpdates SET Value = 1 WHERE Name = 'Permanent_Ruins';
