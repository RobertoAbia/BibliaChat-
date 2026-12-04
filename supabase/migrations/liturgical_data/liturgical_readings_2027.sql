-- Calendario litúrgico católico 2027
-- Fuente: https://github.com/cpbjr/catholic-readings-api
-- Generado: 2026-12-04T17:48:07.223Z
-- Total: 365 lecturas

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-01-01', 'Christmas', 'Numbers 6:22-27', 'Psalm 67:2-3, 5, 6, 8', 'Galatians 4:4-7', 'Luke 2:16-21')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-01-02', 'Christmas', '1 John 2:22-28', 'Psalm 98:1, 2-3ab, 3cd-4', NULL, 'John 1:19-28')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-01-03', 'Christmas', 'Isaiah 60:1-6', 'Psalm 72:1-2, 7-8, 10-11, 12-13.', 'Ephesians 3:2-3a, 5-6', 'Matthew 2:1-12')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-01-04', 'Christmas', '1 John 3:22–4:6', 'Psalm 2:7bc-8, 10-12a', NULL, 'Matthew 4:12-17, 23-25')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-01-05', 'Christmas', '1 John 4:7-10', 'Psalm 72:1-2, 3-4, 7-8', NULL, 'Mark 6:34-44')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-01-06', 'Christmas', '1 John 4:11-18', 'Psalm 72:1-2, 10, 12-13', NULL, 'Mark 6:45-52')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-01-07', 'Christmas', '1 John 4:19–5:4', 'Psalm 72:1-2, 14 and 15bc, 17', NULL, 'Luke 4:14-22')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-01-08', 'Christmas', '1 John 5:5-13', 'Psalm 147:12-13, 14-15, 19-20', NULL, 'Luke 5:12-16')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-01-09', 'Christmas', '1 John 5:14-21', 'Psalm 149:1-2, 3-4, 5-6a and 9b', NULL, 'John 3:22-30')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-01-10', 'Christmas', 'Isaiah 42:1-4, 6-7', 'Psalm 29:1-2, 3-4, 3, 9-10', 'Acts 10:34-38', 'Mark 1:7-11')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-01-11', 'Ordinary Time', 'Hebrews 1:1-6', 'Psalm 97:1 and 2b, 6 and 7c, 9', NULL, 'Mark 1:14-20')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-01-12', 'Ordinary Time', 'Hebrews 2:5-12', 'Psalm 8:2ab and 5, 6-7, 8-9', NULL, 'Mark 1:21-28')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-01-13', 'Ordinary Time', 'Hebrews 2:14-18', 'Psalm 105:1-2, 3-4, 6-7, 8-9', NULL, 'Mark 1:29-39')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-01-14', 'Ordinary Time', 'Hebrews 3:7-14', 'Psalm 95:6-7c, 8-9, 10-11', NULL, 'Mark 1:40-45')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-01-15', 'Ordinary Time', 'Hebrews 4:1-5, 11', 'Psalm 78:3 & 4bc, 6c-7, 8', NULL, 'Mark 2:1-12')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-01-16', 'Ordinary Time', 'Hebrews 4:12-16', 'Psalm 19:8, 9, 10, 15', NULL, 'Mark 2:13-17')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-01-17', 'Ordinary Time', '1 Samuel 3:3b-10, 19', 'Psalm 40:2, 4, 7-8, 8-9, 10', '1 Corinthians 6:13c-15a, 17-20', 'John 1:35-42')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-01-18', 'Ordinary Time', 'Hebrews 5:1-10', 'Psalm 110:1, 2, 3, 4', NULL, 'Mark 2:18-22')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-01-19', 'Ordinary Time', 'Hebrews 6:10-20', 'Psalm 111:1-2, 4-5, 9, 10c', NULL, 'Mark 2:23-28')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-01-20', 'Ordinary Time', 'Hebrews 7:1-3, 15-17', 'Psalm 110:1, 2, 3, 4', NULL, 'Mark 3:1-6')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-01-21', 'Ordinary Time', 'Hebrews 7:25—8:6', 'Psalm 40:7-8a, 8b-9, 10, 17', NULL, 'Mark 3:7-12')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-01-22', 'Ordinary Time', 'Hebrews 8:6-13', 'Psalm 85:8 and 10, 11-12, 13-14', NULL, 'Mark 3:13-19')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-01-23', 'Ordinary Time', 'Hebrews 9:2-3, 11-14', 'Psalm 47:2-3, 6-7, 8-9', NULL, 'Mark 3:20-21')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-01-24', 'Ordinary Time', 'Jonah 3:1-5, 10', 'Psalm 25:4-5, 6-7, 8-9', '1 Corinthians 7:29-31', 'Mark 1:14-20')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-01-25', 'Ordinary Time', 'Acts 22:3-16', 'Psalm 117:1bc, 2', NULL, 'Mark 16:15-18')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-01-26', 'Ordinary Time', '2 Timothy 1:1-8', 'Psalm 96:1-2a, 2b-3, 7-8a, 10', NULL, 'Mark 3:31-35')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-01-27', 'Ordinary Time', 'Hebrews 10:11-18', 'Psalm 110:1, 2, 3, 4', NULL, 'Mark 4:1-20')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-01-28', 'Ordinary Time', 'Hebrews 10:19-25', 'Psalm 24:1-2, 3-4ab, 5-6', NULL, 'Mark 4:21-25')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-01-29', 'Ordinary Time', 'Hebrews 10:32-39', 'Psalm 37:3-4, 5-6, 23-24, 39-40', NULL, 'Mark 4:26-34')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-01-30', 'Ordinary Time', 'Hebrews 11:1-2, 8-19', 'Luke 1:69-70, 71-72, 73-75', NULL, 'Mark 4:35-41')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-01-31', 'Ordinary Time', 'Deuteronomy 18:15-20', 'Psalm 95:1-2, 6-7, 7-9', '1 Corinthians 7:32-35', 'Mark 1:21-28')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-02-01', 'Ordinary Time', 'Hebrews 11:32-40', NULL, NULL, 'Mark 5:1-20')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-02-02', 'Ordinary Time', 'Malachi 3:1-4', 'Psalm 24:7, 8, 9, 10', 'Hebrews 2:14-18', 'Luke 2:22-40 or 2:22-32')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-02-03', 'Ordinary Time', 'Hebrews 12:4-7, 11-15', 'Psalm 103:1-2, 13-14, 17-18a', NULL, 'Mark 6:1-6')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-02-04', 'Ordinary Time', 'Hebrews 12:18-19, 21-24', 'Psalm 48:2-3ab, 3cd-4, 9, 10-11', NULL, 'Mark 6:7-13')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-02-05', 'Ordinary Time', 'Hebrews 13:1-8', 'Psalm 27:1, 3, 5, 8b-9abc', NULL, 'Mark 6:14-29')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-02-06', 'Ordinary Time', 'Hebrews 13:15-17, 20-21', 'Psalm 23:1-3a, 3b-4, 5, 6', NULL, 'Mark 6:30-34')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-02-07', 'Ordinary Time', 'Job 7:1-4, 6-7', 'Psalm 147:1-2, 3-4, 5-6', '1 Corinthians 9:16-19, 22-23', 'Mark 1:29-39')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-02-08', 'Ordinary Time', 'Genesis 1:1-19', 'Psalm 104:1-2a, 5-6, 10, 12, 24, 35c', NULL, 'Mark 6:53-56')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-02-09', 'Ordinary Time', 'Genesis 1:20—2:4a', 'Psalm 8:4-5, 6-7, 8-9', NULL, 'Mark 7:1-13')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-02-10', 'Lent', 'Joel 2:12-18', 'Psalm 51:3-4, 5-6ab, 12-13, 14 and 17', '2 Corinthians 5:20—6:2', 'Matthew 6:1-6, 16-18')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-02-11', 'Lent', 'Deuteronomy 30:15-20', 'Psalm 1:1-2, 3, 4 and 6', NULL, 'Luke 9:22-25')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-02-12', 'Lent', 'Isaiah 58:1-9a', 'Psalm 51:3-4, 5-6ab, 18-19', NULL, 'Matthew 9:14-15')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-02-13', 'Lent', 'Isaiah 58:9b-14', 'Psalm 86:1-2, 3-4, 5-6', NULL, 'Luke 5:27-32')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-02-14', 'Lent', 'Genesis 9:8-15', 'Psalm 25:4-5, 6-7, 8-9.', '1 Peter 3:18-22', 'Mark 1:12-15')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-02-15', 'Lent', 'Leviticus 19:1-2, 11-18', 'Psalm 19:8, 9, 10, 15', NULL, 'Matthew 25:31-46')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-02-16', 'Lent', 'Isaiah 55:10-11', 'Psalm 34:4-5, 6-7, 16-17, 18-19', NULL, 'Matthew 6:7-15')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-02-17', 'Lent', 'Jonah 3:1-10', 'Psalm 51:3-4, 12-13, 18-19', NULL, 'Luke 11:29-32')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-02-18', 'Lent', 'Esther C:12, 14-16, 23-25', 'Psalm 138:1-2ab, 2cde-3, 7c-8', NULL, 'Matthew 7:7-12')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-02-19', 'Lent', 'Ezekiel 18:21-28', 'Psalm 130:1-2, 3-4, 5-7a, 7bc-8', NULL, 'Matthew 5:20-26')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-02-20', 'Lent', 'Deuteronomy 26:16-19', 'Psalm 119:1-2, 4-5, 7-8', NULL, 'Matthew 5:43-48')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-02-21', 'Lent', 'Genesis 22:1-2, 9a, 10-13, 15-18', 'Psalm 116:10, 15, 16-17, 18-19', 'Romans 8:31b-34', 'Mark 9:2-10')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-02-22', 'Lent', '1 Peter 5:1-4', 'Psalm 23:1-3a, 4, 5, 6', NULL, 'Matthew 16:13-19')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-02-23', 'Lent', 'Isaiah 1:10, 16-20', 'Psalm 50:8-9, 16bc-17, 21 and 23', NULL, 'Matthew 23:1-12')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-02-24', 'Lent', 'Jeremiah 18:18-20', 'Psalm 31:5-6, 14, 15-16', NULL, 'Matthew 20:17-28')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-02-25', 'Lent', 'Jeremiah 17:5-10', 'Psalm 1:1-2, 3, 4 and 6', NULL, 'Luke 16:19-31')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-02-26', 'Lent', 'Genesis 37:3-4, 12-13a, 17b-28a', 'Psalm 105:16-17, 18-19, 20-21', NULL, 'Matthew 21:33-43, 45-46')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-02-27', 'Lent', 'Micah 7:14-15, 18-20', 'Psalm 103:1-2, 3-4, 9-10, 11-12', NULL, 'Luke 15:1-3, 11-32')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-02-28', 'Lent', 'Exodus 20:1-17', 'Psalm 19:8, 9, 10, 11', '1 Corinthians 1:22-25', 'John 2:13-25')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-03-01', 'Lent', '2 Kings 5:1-15ab', 'Psalm 42:2, 3; 43:3, 4', NULL, 'Luke 4:24-30')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-03-02', 'Lent', 'Daniel 3:25, 34-43', 'Psalm 25:4-5ab, 6 and 7bc, 8-9', NULL, 'Matthew 18:21-35')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-03-03', 'Lent', 'Deuteronomy 4:1, 5-9', 'Psalm 147:12-13, 15-16, 19-20', NULL, 'Matthew 5:17-19')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-03-04', 'Lent', 'Jeremiah 7:23-28', 'Psalm 95:1-2, 6-7, 8-9', NULL, 'Luke 11:14-23')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-03-05', 'Lent', 'Hosea 14:2-10', 'Psalm 81:6c-8a, 8bc-9, 10-11ab, 14 and 17', NULL, 'Mark 12:28-34')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-03-06', 'Lent', 'Hosea 6:1-6', 'Psalm 51:3-4, 18-19, 20-21ab', NULL, 'Luke 18:9-14')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-03-07', 'Lent', '2 Chronicles 36:14-16, 19-23', 'Psalm 137:1-2, 3, 4-5, 6', 'Ephesians 2:4-10', 'John 3:14-21')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-03-08', 'Lent', 'Isaiah 65:17-21', 'Psalm 30:2 and 4, 5-6, 11-12a and 13b', NULL, 'John 4:43-54')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-03-09', 'Lent', 'Ezekiel 47:1-9, 12', 'Psalm 46:2-3, 5-6, 8-9', NULL, 'John 5:1-16')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-03-10', 'Lent', 'Isaiah 49:8-15', 'Psalm 145:8-9, 13cd-14, 17-18', NULL, 'John 5:17-30')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-03-11', 'Lent', 'Exodus 32:7-14', 'Psalm 106:19-20, 21-22, 23', NULL, 'John 5:31-47')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-03-12', 'Lent', 'Wisdom 2:1a, 12-22', 'Psalm 34:17-18, 19-20, 21 and 23', NULL, 'John 7:1-2, 10, 25-30')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-03-13', 'Lent', 'Jeremiah 11:18-20', 'Psalm 7:2-3, 9bc-10, 11-12', NULL, 'John 7:40-53')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-03-14', 'Lent', 'Jeremiah 31:31-34', 'Psalm 51:3-4, 12-13, 14-15', 'Hebrews 5:7-9', 'John 12:20-33')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-03-15', 'Lent', 'Daniel 13:1-9, 15-17, 19-30, 33-62 or 13:41c-62', 'Psalm 23:1-3a, 3b-4, 5, 6', NULL, 'John 8:1-11')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-03-16', 'Lent', 'Numbers 21:4-9', 'Psalm 102:2-3, 16-18, 19-21', NULL, 'John 8:21-30')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-03-17', 'Lent', 'Daniel 3:14-20, 91-92, 95', 'Daniel 3:52, 53, 54, 55, 56', NULL, 'John 8:31-42')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-03-18', 'Lent', 'Genesis 17:3-9', 'Psalm 105:4-5, 6-7, 8-9', NULL, 'John 8:51-59')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-03-19', 'Lent', '2 Samuel 7:4-5a, 12-14a, 16', 'Psalm 89:2-3, 4-5, 27 and 29', 'Romans 4:13, 16-18, 22', 'Matthew 1:16, 18-21, 24a')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-03-20', 'Lent', 'Ezekiel 37:21-28', 'Jeremiah 31:10, 11-12abcd, 13', NULL, 'John 11:45-56')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-03-21', 'Holy Week', 'Isaiah 50:4-7', 'Psalm 22:8-9, 17-18, 19-20, 23-24', 'Philippians 2:6-11', 'Mark 14:1-15:47')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-03-22', 'Holy Week', 'Isaiah 42:1-7', 'Psalm 27:1, 2, 3, 13-14', NULL, 'John 12:1-11')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-03-23', 'Holy Week', 'Isaiah 49:1-6', 'Psalm 71:1-2, 3-4a, 5ab-6ab, 15 and 17', NULL, 'John 13:21-33, 36-38')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-03-24', 'Holy Week', 'Isaiah 50:4-9a', 'Psalm 69:8-10, 21-22, 31 and 33-34', NULL, 'Matthew 26:14-25')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-03-25', 'Holy Week', 'Exodus 12:1-8, 11-14', 'Psalm 116:12-13, 15-16bc, 17-18.', '1 Corinthians 11:23-26', 'John 13:1-15')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-03-26', 'Holy Week', 'Isaiah 52:13—53:12', 'Psalm 31:2, 6, 12-13, 15-16, 17, 25', 'Hebrews 4:14-16; 5:7-9', 'John 18:1—19:42')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-03-27', 'Holy Week', 'Genesis 1:1—2:2', 'Psalm 118:1-2, 16-17, 22-23', 'Genesis 22:1-18', 'Mark 16:1-7')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-03-28', 'Eastertide', 'Acts 10:34a, 37-43', 'Psalm 118:1-2, 16-17, 22-23', 'Colossians 3:1-4', 'John 20:1-9')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-03-29', 'Eastertide', 'Acts 2:14, 22-33', 'Psalm 16:1-2a and 5, 7-8, 9-10, 11', NULL, 'Matthew 28:8-15')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-03-30', 'Eastertide', 'Acts 2:36-41', 'Psalm 33:4-5, 18-19, 20 and 22', NULL, 'John 20:11-18')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-03-31', 'Eastertide', 'Acts 3:1-10', 'Psalm 105:1-2, 3-4, 6-7, 8-9', NULL, 'Luke 24:13-35')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-04-01', 'Eastertide', 'Acts 3:11-26', 'Psalm 8:2ab and 5, 6-7, 8-9', NULL, 'Luke 24:35-48')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-04-02', 'Eastertide', 'Acts 4:1-12', 'Psalm 118:1-2 and 4, 22-24, 25-27a', NULL, 'John 21:1-14')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-04-03', 'Eastertide', 'Acts 4:13-21', 'Psalm 118:1 and 14-15ab, 16-18, 19-21', NULL, 'Mark 16:9-15')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-04-04', 'Eastertide', 'Acts 4:32-35', 'Psalm 118:2-4, 13-15, 22-24', '1 John 5:1-6', 'John 20:19-31')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-04-05', 'Eastertide', 'Isaiah 7:10-14; 8:10', 'Psalm 40:7-8a, 8b-9, 10, 11', 'Hebrews 10:4-10', 'Luke 1:26-38')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-04-06', 'Eastertide', 'Acts 4:32-37', 'Psalm 93:1ab, 1cd-2, 5', NULL, 'John 3:7b-15')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-04-07', 'Eastertide', 'Acts 5:17-26', 'Psalm 34:2-3, 4-5, 6-7, 8-9', NULL, 'John 3:16-21')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-04-08', 'Eastertide', 'Acts 5:27-33', 'Psalm 34:2 and 9, 17-18, 19-20', NULL, 'John 3:31-36')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-04-09', 'Eastertide', 'Acts 5:34-42', 'Psalm 27:1, 4, 13-14', NULL, 'John 6:1-15')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-04-10', 'Eastertide', 'Acts 6:1-7', 'Psalm 33:1-2, 4-5, 18-19', NULL, 'John 6:16-21')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-04-11', 'Eastertide', 'Acts 3:13-15, 17-19', 'Psalm 4:2, 4, 7-8, 9', '1 John 2:1-5a', 'Luke 24:35-48')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-04-12', 'Eastertide', 'Acts 6:8-15', 'Psalm 119:23-24, 26-27, 29-30', NULL, 'John 6:22-29')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-04-13', 'Eastertide', 'Acts 7:51—8:1a', 'Psalm 31:3cd-4, 6 and 7b and 8a, 17 and 21ab', NULL, 'John 6:30-35')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-04-14', 'Eastertide', 'Acts 8:1b-8', 'Psalm 66:1-3a, 4-5, 6-7a', NULL, 'John 6:35-40')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-04-15', 'Eastertide', 'Acts 8:26-40', 'Psalm 66:8-9, 16-17, 20', NULL, 'John 6:44-51')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-04-16', 'Eastertide', 'Acts 9:1-20', 'Psalm 117:1bc, 2', NULL, 'John 6:52-59')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-04-17', 'Eastertide', 'Acts 9:31-42', 'Psalm 116:12-13, 14-15, 16-17', NULL, 'John 6:60-69')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-04-18', 'Eastertide', 'Acts 4:8-12', 'Psalm 118:1, 8-9, 21-23, 26, 28, 29', '1 John 3:1-2', 'John 10:11-18')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-04-19', 'Eastertide', 'Acts 11:1-18', 'Psalm 42:2-3; 43:3, 4', NULL, 'John 10:1-10')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-04-20', 'Eastertide', 'Acts 11:19-26', 'Psalm 87:1b-3, 4-5, 6-7', NULL, 'John 10:22-30')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-04-21', 'Eastertide', 'Acts 12:24—13:5a', 'Psalm 67:2-3, 5, 6 and 8', NULL, 'John 12:44-50')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-04-22', 'Eastertide', 'Acts 13:13-25', 'Psalm 89:2-3, 21-22, 25 and 27', NULL, 'John 13:16-20')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-04-23', 'Eastertide', 'Acts 13:26-33', 'Psalm 2:6-7, 8-9, 10-11ab', NULL, 'John 14:1-6')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-04-24', 'Eastertide', 'Acts 13:44-52', 'Psalm 98:1, 2-3ab, 3cd-4', NULL, 'John 14:7-14')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-04-25', 'Eastertide', 'Acts 9:26-31', 'Psalm 22:26-27, 28, 30, 31-32', '1 John 3:18-24', 'John 15:1-8')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-04-26', 'Eastertide', 'Acts 14:5-18', 'Psalm 115:1-2, 3-4, 15-16', NULL, 'John 14:21-26')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-04-27', 'Eastertide', 'Acts 14:19-28', 'Psalm 145:10-11, 12-13ab, 21', NULL, 'John 14:27-31a')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-04-28', 'Eastertide', 'Acts 15:1-6', 'Psalm 122:1-2, 3-4ab, 4cd-5', NULL, 'John 15:1-8')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-04-29', 'Eastertide', 'Acts 15:7-21', 'Psalm 96:1-2a, 2b-3, 10', NULL, 'John 15:9-11')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-04-30', 'Eastertide', 'Acts 15:22-31', 'Psalm 57:8-9, 10 and 12', NULL, 'John 15:12-17')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-05-01', 'Eastertide', 'Acts 16:1-10', 'Psalm 100:1b-2, 3, 5', NULL, 'John 15:18-21')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-05-02', 'Eastertide', 'Acts 10:25-26, 34-35, 44-48', 'Psalm 98:1, 2-3, 3-4', '1 John 4:7-10', 'John 15:9-17')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-05-03', 'Eastertide', '1 Corinthians 15:1-8', 'Psalm 19:2-3, 4-5', NULL, 'John 14:6-14')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-05-04', 'Eastertide', 'Acts 16:22-34', 'Psalm 138:1-2ab, 2cde-3, 7c-8', NULL, 'John 16:5-11')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-05-05', 'Eastertide', 'Acts 17:15, 22—18:1', 'Psalm 148:1-2, 11-12, 13, 14', NULL, 'John 16:12-15')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-05-06', 'Eastertide', 'Acts 1:1-11', 'Psalm 47:2-3, 6-7, 8-9', 'Ephesians 1:17-23', 'Mark 16:15-20')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-05-07', 'Eastertide', 'Acts 18:9-18', 'Psalm 47:2-3, 4-5, 6-7', NULL, 'John 16:20-23')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-05-08', 'Eastertide', 'Acts 18:23-28', 'Psalm 47:2-3, 8-9, 10', NULL, 'John 16:23b-28')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-05-09', 'Eastertide', 'Acts 1:1-11', 'Psalm 47:2-3, 6-7, 8-9', 'Ephesians 1:17-23', 'Mark 16:15-20')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-05-10', 'Eastertide', 'Acts 19:1-8', 'Psalm 68:2-3ab, 4-5acd, 6-7ab', NULL, 'John 16:29-33')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-05-11', 'Eastertide', 'Acts 20:17-27', 'Psalm 68:10-11, 20-21', NULL, 'John 17:1-11a')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-05-12', 'Eastertide', 'Acts 20:28-38', 'Psalm 68:29-30, 33-35a, 35bc-36ab', NULL, 'John 17:11b-19')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-05-13', 'Eastertide', 'Acts 22:30; 23:6-11', 'Psalm 16:1-2a and 5, 7-8, 9-10, 11', NULL, 'John 17:20-26')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-05-14', 'Eastertide', 'Acts 1:15-17, 20-26', 'Psalm 113:1-2, 3-4, 5-6, 7-8', NULL, 'John 15:9-17')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-05-15', 'Eastertide', 'Acts 28:16-20, 30-31', 'Psalm 11:4, 5 and 7', NULL, 'John 21:20-25')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-05-16', 'Eastertide', 'Acts 2:1-11', 'Psalm 104:1, 24, 29-30, 31, 34', '1 Corinthians 12:3b-7, 12-13', 'John 20:19-23')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-05-17', 'Ordinary Time', 'Genesis 3:9-15, 20', 'Psalm 87:1-2, 3 and 5, 6-7', NULL, 'John 19:25-34')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-05-18', 'Ordinary Time', 'Sirach 2:1-11', 'Psalm 37:3-4, 18-19, 27-28, 39-40', NULL, 'Mark 9:30-37')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-05-19', 'Ordinary Time', 'Sirach 4:11-19', 'Psalm 119:165, 168, 171, 172, 174, 175', NULL, 'Mark 9:38-40')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-05-20', 'Ordinary Time', 'Sirach 5:1-8', 'Psalm 1:1-4, 6', NULL, 'Mark 9:41-50')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-05-21', 'Ordinary Time', 'Sirach 6:5-17', 'Psalm 119:12, 16, 18, 27, 34, 35', NULL, 'Mark 10:1-12')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-05-22', 'Ordinary Time', 'Sirach 17:1-15', 'Psalm 103:13-14, 15-16, 17-18', NULL, 'Mark 10:13-16')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-05-23', 'Ordinary Time', 'Deuteronomy 4:32-34, 39-40', 'Psalm 33:4-5, 6, 9, 18-19, 20, 22', 'Romans 8:14-17', 'Matthew 28:16-20')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-05-24', 'Ordinary Time', 'Sirach 17:20-24', 'Psalm 32:1-2, 5, 6, 7', NULL, 'Mark 10:17-27')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-05-25', 'Ordinary Time', 'Sirach 35:1-12', 'Psalm 50:5-6, 7-8, 14, 23', NULL, 'Mark 10:28-31')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-05-26', 'Ordinary Time', 'Sirach 36:1, 4-5a, 10-17', 'Psalm 79:8, 9, 11 and 13', NULL, 'Mark 10:32-45')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-05-27', 'Ordinary Time', 'Sirach 42:15-25', 'Psalm 33:2-3, 4-5, 6-7, 8-9', NULL, 'Mark 10:46-52')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-05-28', 'Ordinary Time', 'Sirach 44:1, 9-13', 'Psalm 149:1b-2, 3-4, 5-6a and 9b', NULL, 'Mark 11:11-26')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-05-29', 'Ordinary Time', 'Sirach 51:12 cd-20', 'Psalm 19:8, 9, 10, 11', NULL, 'Mark 11:27-33')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-05-30', 'Ordinary Time', 'Exodus 24:3-8', 'Psalm 116:12-13, 15-16, 17-18', 'Hebrews 9:11-15', 'Mark 14:12-16, 22-26')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-05-31', 'Ordinary Time', 'Zephaniah 3:14-18a', 'Isaiah 12:2-3, 4bcd, 5-6', NULL, 'Luke 1:39-56')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-06-01', 'Ordinary Time', 'Tobit 2:9-14', 'Psalm 112:1-2, 7-8, 9', NULL, 'Mark 12:13-17')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-06-02', 'Ordinary Time', 'Tobit 3:1-11a, 16-17a', 'Psalm 25:2-3, 4-5ab, 6 and 7bc, 8-9', NULL, 'Mark 12:18-27')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-06-03', 'Ordinary Time', 'Tobit 6:10-11; 7:1bcde, 9-17; 8:4-9a', 'Psalm 128:1-2, 3, 4-5', NULL, 'Mark 12:28-34')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-06-04', 'Ordinary Time', 'Hosea 11:1, 3-4, 8c-9', 'Isaiah 12:2-3, 4, 5-6.', 'Ephesians 3:8-12, 14-19', 'John 19:31-37')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-06-05', 'Ordinary Time', 'Tobit 12:1, 5-15, 20', 'Tobit 13:2, 6efgh, 7, 8', NULL, 'Mark 12:38-44')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-06-06', 'Ordinary Time', 'Genesis 3:9-15', 'Psalm 130:1-2, 3-4, 5-6, 7-8', '2 Corinthians 4:13—5:1', 'Mark 3:20-35')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-06-07', 'Ordinary Time', '2 Corinthians 1:1-7', 'Psalm 34:2-3, 4-5, 6-7, 8-9', NULL, 'Matthew 5:1-12')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-06-08', 'Ordinary Time', '2 Corinthians 1:18-22', 'Psalm 119:129, 130, 131, 132, 133, 135', NULL, 'Matthew 5:13-16')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-06-09', 'Ordinary Time', '2 Corinthians 3:4-11', 'Psalm 99:5, 6, 7, 8, 9', NULL, 'Matthew 5:17-19')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-06-10', 'Ordinary Time', '2 Corinthians 3:15 - 4:1, 3-6', 'Psalm 85:9ab and 10, 11-12, 13-14', NULL, 'Matthew 5:20-26')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-06-11', 'Ordinary Time', 'Acts 11:21b-26; 13:1-3', 'Psalm 98:1, 2-3ab, 3cd-4, 5-6', NULL, 'Matthew 5:27-32')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-06-12', 'Ordinary Time', '2 Corinthians 5:14-21', 'Psalm 103:1-2, 3-4, 9-10, 11-12', NULL, 'Matthew 5:33-37')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-06-13', 'Ordinary Time', 'Ezekiel 17:22-24', 'Psalm 92:2-3, 13-14, 15-16', '2 Corinthians 5:6-10', 'Mark 4:26-34')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-06-14', 'Ordinary Time', '2 Corinthians 6:1-10', 'Psalm 98:1, 2b, 3ab, 3cd-4', NULL, 'Matthew 5:38-42')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-06-15', 'Ordinary Time', '2 Corinthians 8:1-9', 'Psalm 146:2, 5-6ab, 6c- 7, 8-9a', NULL, 'Matthew 5:43-48')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-06-16', 'Ordinary Time', '2 Corinthians 9:6-11', 'Psalm 112:1bc-2, 3-4, 9', NULL, 'Matthew 6:1-6, 16-18')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-06-17', 'Ordinary Time', '2 Corinthians 11:1-11', 'Psalm 111:1b-2, 3-4, 7-8', NULL, 'Matthew 6:7-15')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-06-18', 'Ordinary Time', '2 Corinthians 11:18, 21-30', 'Psalm 34:2-3, 4-5, 6-7', NULL, 'Matthew 6:19-23')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-06-19', 'Ordinary Time', '2 Corinthians 12:1-10', 'Psalm 34:8-9, 10-11, 12-13', NULL, 'Matthew 6:24-34')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-06-20', 'Ordinary Time', 'Job 38:1, 8-11', 'Psalm 107:23-24, 25-26, 28-29, 30-31', '2 Corinthians 5:14-17', 'Mark 4:35-41')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-06-21', 'Ordinary Time', 'Genesis 12:1-9', 'Psalm 33:12-13, 18-19, 20 and 22', NULL, 'Matthew 7:1-5')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-06-22', 'Ordinary Time', 'Genesis 13:2, 5-18', 'Psalm 15:2-3a, 3bc-4ab, 5', NULL, 'Matthew 7:6, 12-14')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-06-23', 'Ordinary Time', 'Genesis 15:1-12, 17-18', 'Psalm 105:1-2, 3-4, 6-7, 8-9', NULL, 'Matthew 7:15-20')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-06-24', 'Ordinary Time', 'Isaiah 49:1-6', 'Psalm 139:1b-3, 13-14ab, 14c-15', 'Acts 13:22-26', 'Luke 1:57-66, 80')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-06-25', 'Ordinary Time', 'Genesis 17:1, 9-10, 15-22', 'Psalm 128:1-2, 3, 4-5', NULL, 'Matthew 8:1-4')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-06-26', 'Ordinary Time', 'Genesis 18:1-15', 'Luke 1:46-47, 48-49, 50 and 53, 54-55', NULL, 'Matthew 8:5-17')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-06-27', 'Ordinary Time', 'Wisdom 1:13-15; 2:23-24', 'Psalm 30:2, 4, 5-6, 11, 12, 13', '2 Corinthians 8:7, 9, 13-15', 'Mark 5:21-43 or 5:21-24, 35b-43')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-06-28', 'Ordinary Time', 'Genesis 18:16-33', 'Psalm 103:1b-2, 3-4, 8-9, 10-11', NULL, 'Matthew 8:18-22')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-06-29', 'Ordinary Time', 'Acts 12:1-11', 'Psalm 34:2-3, 4-5, 6-7, 8-9', '2 Timothy 4:6-8, 17-18', 'Matthew 16:13-19')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-06-30', 'Ordinary Time', 'Genesis 21:5, 8-20a', 'Psalm 34:7-8, 10-11, 12-13', NULL, 'Matthew 8:28-34')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-07-01', 'Ordinary Time', 'Genesis 22:1b-19', 'Psalm 115:1-2, 3-4, 5-6, 8-9', NULL, 'Matthew 9:1-8')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-07-02', 'Ordinary Time', 'Genesis 23:1-4, 19; 24:1-8, 62-67', 'Psalm 106:1b-2, 3-4a, 4b-5', NULL, 'Matthew 9:9-13')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-07-03', 'Ordinary Time', 'Ephesians 2:19-22', 'Psalm 117:1bc, 2', NULL, 'John 20:24-29')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-07-04', 'Ordinary Time', 'Ezekiel 2:2-5', 'Psalm 123:1-2, 2, 3-4', '2 Corinthians 12:7-10', 'Mark 6:1-6')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-07-05', 'Ordinary Time', 'Genesis 28:10-22a', 'Psalm 91:1-2, 3-4, 14-15ab', NULL, 'Matthew 9:18-26')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-07-06', 'Ordinary Time', 'Genesis 32:23-33', 'Psalm 17:1b, 2-3, 6-7ab, 8b and 15', NULL, 'Matthew 9:32-38')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-07-07', 'Ordinary Time', 'Genesis 41:55-57; 42:5-7a, 17-24a', 'Psalm 33:2-3, 10-11, 18-19', NULL, 'Matthew 10:1-7')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-07-08', 'Ordinary Time', 'Genesis 44:18-21, 23b-29; 45:1-5', 'Psalm 105:16-17, 18-19, 20-21', NULL, 'Matthew 10:7-15')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-07-09', 'Ordinary Time', 'Genesis 46:1-7, 28-30', 'Psalm 37:3-4, 18-19, 27-28, 39-40', NULL, 'Matthew 10:16-23')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-07-10', 'Ordinary Time', 'Genesis 49:29-32; 50:15-26a', 'Psalm 105:1-2, 3-4, 6-7', NULL, 'Matthew 10:24-33')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-07-11', 'Ordinary Time', 'Amos 7:12-15', 'Psalm 85:9-10, 11-12, 13-14', 'Ephesians 1:3-14 or 1:3-10', 'Mark 6:7-13')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-07-12', 'Ordinary Time', 'Exodus 1:8-14, 22', 'Psalm 124:1b-3, 4-6, 7-8', NULL, 'Matthew 10:34—11:1')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-07-13', 'Ordinary Time', 'Exodus 2:1-15a', 'Psalm 69:3, 14, 30-31, 33-34', NULL, 'Matthew 11:20-24')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-07-14', 'Ordinary Time', 'Exodus 3:1-6, 9-12', 'Psalm 103:1b-2, 3-4, 6-7', NULL, 'Matthew 11:25-27')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-07-15', 'Ordinary Time', 'Exodus 3:13-20', 'Psalm 105:1 and 5, 8-9, 24-25, 26-27', NULL, 'Matthew 11:28-30')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-07-16', 'Ordinary Time', 'Exodus 11:10—12:14', 'Psalm 116:12-13, 15 and 16bc, 17-18', NULL, 'Matthew 12:1-8')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-07-17', 'Ordinary Time', 'Exodus 12:37-42', 'Psalm 136:1 and 23-24, 10-12, 13-15', NULL, 'Matthew 12:14-21')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-07-18', 'Ordinary Time', 'Jeremiah 23:1-6', 'Psalm 23:1-3, 3-4, 5, 6', 'Ephesians 2:13-18', 'Mark 6:30-34')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-07-19', 'Ordinary Time', 'Exodus 14:5-18', 'Exodus 15:1bc-2, 3-4, 5-6', NULL, 'Matthew 12:38-42')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-07-20', 'Ordinary Time', 'Exodus 14:21—15:1', 'Exodus 15:8-9, 10 and 12, 17', NULL, 'Matthew 12:46-50')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-07-21', 'Ordinary Time', 'Exodus 16:1-5, 9-15', 'Psalm 78:18-19, 23-24, 25-26, 27-28', NULL, 'Matthew 13:1-9')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-07-22', 'Ordinary Time', 'Song of Songs 3:1-4b', 'Psalm 63:2, 3-4, 5-6, 8-9', NULL, 'John 20:1-2, 11-18')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-07-23', 'Ordinary Time', 'Exodus 20:1-17', 'Psalm 19:8, 9, 10, 11', NULL, 'Matthew 13:18-23')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-07-24', 'Ordinary Time', 'Exodus 24:3-8', 'Psalm 50:1b-2, 5-6, 14-15', NULL, 'Matthew 13:24-30')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-07-25', 'Ordinary Time', '2 Kings 4:42-44', 'Psalm 145:10-11, 15-16, 17-18', 'Ephesians 4:1-6', 'John 6:1-15')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-07-26', 'Ordinary Time', 'Exodus 32:15-24, 30-34', 'Psalm 106:19-20, 21-22, 23', NULL, 'Matthew 13:31-35')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-07-27', 'Ordinary Time', 'Exodus 33:7-11; 34:5b-9, 28', 'Psalm 103:6-7, 8-9, 10-11, 12-13', NULL, 'Matthew 13:36-43')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-07-28', 'Ordinary Time', 'Exodus 34:29-35', 'Psalm 99:5, 6, 7, 9', NULL, 'Matthew 13:44-46')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-07-29', 'Ordinary Time', 'Exodus 40:16-21, 34-38', 'Psalm 84:3, 4, 5-6a and 8a, 11', NULL, 'John 11:19-27')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-07-30', 'Ordinary Time', 'Leviticus 23:1, 4-11, 15-16, 27, 34b-37', 'Psalm 81:3-4, 5-6, 10-11ab', NULL, 'Matthew 13:54-58')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-07-31', 'Ordinary Time', 'Leviticus 25:1, 8-17', 'Psalm 67:2-3, 5, 7-8', NULL, 'Matthew 14:1-12')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-08-01', 'Ordinary Time', 'Exodus 16:2-4, 12-15', 'Psalm 78:3-4, 23-24, 25, 54', 'Ephesians 4:17, 20-24', 'John 6:24-35')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-08-02', 'Ordinary Time', 'Numbers 11:4b-15', 'Psalm 81:12-13, 14-15, 16-17', NULL, 'Matthew 14:13-21')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-08-03', 'Ordinary Time', 'Numbers 12:1-13', 'Psalm 51:3-4, 5-6ab, 6cd-7, 12-13', NULL, 'Matthew 14:22-36')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-08-04', 'Ordinary Time', 'Numbers 13:1-2, 25–14:1, 26a-29a, 34-35', 'Psalm 106:6-7ab, 13-14, 21-22, 23', NULL, 'Matthew 15: 21-28')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-08-05', 'Ordinary Time', 'Numbers 20:1-13', 'Psalm 95:1-2, 6-7, 8-9', NULL, 'Matthew 16:13-23')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-08-06', 'Ordinary Time', 'Daniel 7:9-10, 13-14', 'Psalm 97:1-2, 5-6, 9', '2 Peter 1:16-19', 'Mark 9:2-10')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-08-07', 'Ordinary Time', 'Deuteronomy 6:4-13', 'Psalm 18:2-3a, 3bc-4, 47 and 51', NULL, 'Matthew 17:14-20')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-08-08', 'Ordinary Time', '1 Kings 19:4-8', 'Psalm 34:2-3, 4-5, 6-7, 8-9', 'Ephesians 4:30—5:2', 'John 6:41-51')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-08-09', 'Ordinary Time', 'Deuteronomy 10:12-22', 'Psalm 147:12-13, 14-15, 19-20', NULL, 'Matthew 17:22-27')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-08-10', 'Ordinary Time', '2 Corinthians 9:6-10', 'Psalm 112:1-2, 5-6, 7-8, 9', NULL, 'John 12:24-26')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-08-11', 'Ordinary Time', 'Deuteronomy 34:1-12', 'Psalm 66:1-3a, 5 and 8, 16-17', NULL, 'Matthew 18:15-20')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-08-12', 'Ordinary Time', 'Joshua 3:7-10a, 11, 13-17', 'Psalm 114:1-2, 3-4, 5-6', NULL, 'Matthew 18:21–19:1')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-08-13', 'Ordinary Time', 'Joshua 24:1-13', 'Psalm 136:1-3, 16-18, 21-22 and 24', NULL, 'Matthew 19:3-12')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-08-14', 'Ordinary Time', 'Joshua 24:14-29', 'Psalm 16:1-2a and 5, 7-8, 11', NULL, 'Matthew 19:13-15')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-08-15', 'Ordinary Time', 'Revelation 11:19A; 12:1-6A, 10AB', 'Psalm 45:10, 11, 12, 16', '1 Corinthians 15:20-27', 'Luke 1:39-56')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-08-16', 'Ordinary Time', 'Judges 2:11-19', 'Psalm 106:34-35, 36-37, 39-40, 43ab and 44', NULL, 'Matthew 19:16-22')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-08-17', 'Ordinary Time', 'Judges 6:11-24a', 'Psalm 85:9, 11-12, 13-14', NULL, 'Matthew 19:23-30')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-08-18', 'Ordinary Time', 'Judges 9:6-15', 'Psalm 21:2-3, 4-5, 6-7', NULL, 'Matthew 20:1-16')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-08-19', 'Ordinary Time', 'Judges 11:29-39a', 'Psalm 40:5, 7-8a, 8b-9, 10', NULL, 'Matthew 22:1-14')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-08-20', 'Ordinary Time', 'Ruth 1:1, 3-6, 14b-16, 22', 'Psalm 146:5-6ab, 6c-7, 8-9a, 9bc-10', NULL, 'Matthew 22:34-40')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-08-21', 'Ordinary Time', 'Ruth 2:1-3, 8-11; 4:13-17', 'Psalm 128:1b-2, 3, 4, 5', NULL, 'Matthew 23:1-12')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-08-22', 'Ordinary Time', 'Joshua 24:1-2a, 15-17, 18b', 'Psalm 34:2-3, 16-17, 18-19, 20-21', 'Ephesians 5:21-32 or 5:2a, 25-32', 'John 6:60-69')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-08-23', 'Ordinary Time', '1 Thessalonians 1:1-5, 8b-10', 'Psalm 149:1b-2, 3-4, 5-6a and 9b', NULL, 'Matthew 23:13-22')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-08-24', 'Ordinary Time', 'Revelation 21:9b-14', 'Psalm 145:10-11, 12-13, 17-18', NULL, 'John 1:45-51')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-08-25', 'Ordinary Time', '1 Thessalonians 2:9-13', 'Psalm 139:7-8, 9-10, 11-12ab', NULL, 'Matthew 23:27-32')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-08-26', 'Ordinary Time', '1 Thessalonians 3:7-13', 'Psalm 90:3-5a, 12-13, 14 and 17', NULL, 'Matthew 24:42-51')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-08-27', 'Ordinary Time', '1 Thessalonians 4:1-8', 'Psalm 97:1 and 2b, 5-6, 10, 11-12', NULL, 'Matthew 25:1-13')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-08-28', 'Ordinary Time', '1 Thessalonians 4:9-11', 'Psalm 98:1, 7-8, 9', NULL, 'Matthew 25:14-30')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-08-29', 'Ordinary Time', 'Deuteronomy 4:1-2, 6-8', 'Psalm 15:2-3, 3-4, 4-5', 'James 1:17-18, 21b-22, 27', 'Mark 7:1-8, 14-15, 21-23')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-08-30', 'Ordinary Time', '1 Thessalonians 4:13-18', 'Psalm 96:1 and 3, 4-5, 11-12, 13', NULL, 'Luke 4:16-30')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-08-31', 'Ordinary Time', '1 Thessalonians 5:1-6, 9-11', 'Psalm 27:1, 4, 13-14', NULL, 'Luke 4:31-37')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-09-01', 'Ordinary Time', 'Colossians 1:1-8', 'Psalm 52:10, 11', NULL, 'Luke 4:38-44')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-09-02', 'Ordinary Time', 'Colossians 1:9-14', 'Psalm 98:2-3ab, 3cd-4, 5-6', NULL, 'Luke 5:1-11')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-09-03', 'Ordinary Time', 'Colossians 1:15-20', 'Psalm 100:1b-2, 3, 4, 5', NULL, 'Luke 5:33-39')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-09-04', 'Ordinary Time', 'Colossians 1:21-23', 'Psalm 54:3-4, 6 and 8', NULL, 'Luke 6:1-5')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-09-05', 'Ordinary Time', 'Isaiah 35:4-7a', 'Psalm 146:6-7, 8-9, 9-10', 'James 2:1-5', 'Mark 7:31-37')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-09-06', 'Ordinary Time', 'Colossians 1:24–2:3', 'Psalm 62:6-7, 9', NULL, 'Luke 6:6-11')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-09-07', 'Ordinary Time', 'Colossians 2:6-15', 'Psalm 145:1b-2, 8-9, 10-11', NULL, 'Luke 6:12-19')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-09-08', 'Ordinary Time', 'Micah 5:1-4a', 'Psalm 13:6ab, 6c', NULL, 'Matthew 1:1-16, 18-23')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-09-09', 'Ordinary Time', 'Colossians 3:12-17', 'Psalm 150:1b-2, 3-4, 5-6', NULL, 'Luke 6:27-38')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-09-10', 'Ordinary Time', '1 Timothy 1:1-2, 12-14', 'Psalm 16:1b-2a and 5, 7-8, 11', NULL, 'Luke 6:39-42')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-09-11', 'Ordinary Time', '1 Timothy 1:15-17', 'Psalm 113:1b-2, 3-4, 5 and 6-7', NULL, 'Luke 6:43-49')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-09-12', 'Ordinary Time', 'Isaiah 50:5-9a', 'Psalm 116:1-2, 3-4, 5-6, 8-9', 'James 2:14-18', 'Mark 8:27-35')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-09-13', 'Ordinary Time', '1 Timothy 2:1-8', 'Psalm 28:2, 7, 8-9', NULL, 'Luke 7:1-10')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-09-14', 'Ordinary Time', 'Numbers 21:4b-9', 'Psalm 78:1bc-2, 34-35, 36-37, 38', 'Philippians 2:6-11', 'John 3:13-17')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-09-15', 'Ordinary Time', '1 Timothy 3:14-16', 'Psalm 111:1-2, 3-4, 5-6', NULL, 'John 19:25-27')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-09-16', 'Ordinary Time', '1 Timothy 4:12-16', 'Psalm 111:7-8, 9, 10', NULL, 'Luke 7:36-50')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-09-17', 'Ordinary Time', '1 Timothy 6:2c-12', 'Psalm 49:6-7, 8-10, 17-18, 19-20', NULL, 'Luke 8:1-3')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-09-18', 'Ordinary Time', '1 Timothy 6:13-16', 'Psalm 100:1b-2, 3, 4, 5', NULL, 'Luke 8:4-15')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-09-19', 'Ordinary Time', 'Wisdom 2:12, 17-20', 'Psalm 54:3-4, 5, 6 and 8', 'James 3:16—4:3', 'Mark 9:30-37')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-09-20', 'Ordinary Time', 'Ezra 1:1-6', 'Psalm 126:1b-2ab, 2cd-3, 4-5, 6', NULL, 'Luke 8:16-18')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-09-21', 'Ordinary Time', 'Ephesians 4:1-7, 11-13', 'Psalm 19:2-3, 4-5', NULL, 'Matthew 9:9-13')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-09-22', 'Ordinary Time', 'Ezra 9:5-9', 'Tobit 13:2, 3-4a, 4befghn, 7-8', NULL, 'Luke 9:1-6')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-09-23', 'Ordinary Time', 'Haggai 1:1-8', 'Psalm 149:1b-2, 3-4, 5-6a and 9b', NULL, 'Luke 9:7-9')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-09-24', 'Ordinary Time', 'Haggai 2:1-9', 'Psalm 43:1, 2, 3, 4', NULL, 'Luke 9:18-22')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-09-25', 'Ordinary Time', 'Zechariah 2:5-9, 14-15a', 'Jeremiah 31:10, 11-12ab, 13', NULL, 'Luke 9:43b-45')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-09-26', 'Ordinary Time', 'Numbers 11:25-29', 'Psalm 19:8, 10, 12-13, 14', 'James 5:1-6', 'Mark 9:38-43, 45, 47-48')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-09-27', 'Ordinary Time', 'Zechariah 8:1-8', 'Psalm 102:16-18, 19-21, 29 and 22-23', NULL, 'Luke 9:46-50')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-09-28', 'Ordinary Time', 'Zechariah 8:20-23', 'Psalm 87:1b-3, 4-5, 6-7', NULL, 'Luke 9:51-56')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-09-29', 'Ordinary Time', 'Daniel 7:9-10, 13-14', 'Psalm 138:1-2ab, 2cde-3, 4-5', NULL, 'John 1:47-51')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-09-30', 'Ordinary Time', 'Nehemiah 8:1-4a, 5-6, 7b-12', 'Psalm 19:8, 9, 10, 11', NULL, 'Luke 10:1-12')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-10-01', 'Ordinary Time', 'Baruch 1:15-22', 'Psalm 79:1b-2, 3-5, 8, 9', NULL, 'Luke 10:13-16')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-10-02', 'Ordinary Time', 'Baruch 4:5-12, 27-29', 'Psalm 69:33-35, 36-37', NULL, 'Matthew 18:1-5, 10')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-10-03', 'Ordinary Time', 'Genesis 2:18-24', 'Psalm 128:1-2, 3, 4-5, 6', 'Hebrews 2:9-11', 'Mark 10:2-16 or 10:2-12')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-10-04', 'Ordinary Time', 'Jonah 1:1–2:1-2, 11', 'Jonah 2:3, 4, 5, 8', NULL, 'Luke 10:25-37')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-10-05', 'Ordinary Time', 'Jonah 3:1-10', 'Psalm 130:1b-2, 3-4ab, 7-8', NULL, 'Luke 10:38-42')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-10-06', 'Ordinary Time', 'Jonah 4:1-11', 'Psalm 86:3-4, 5-6, 9-10', NULL, 'Luke 11:1-4')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-10-07', 'Ordinary Time', 'Malachi 3:13-20b', 'Psalm 1:1-2, 3, 4 and 6', NULL, 'Luke 11:5-13')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-10-08', 'Ordinary Time', 'Joel 1:13-15; 2:1-2', 'Psalm 9:2-3, 6 and 16, 8-9', NULL, 'Luke 11:15-26')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-10-09', 'Ordinary Time', 'Joel 4:12-21', 'Psalm 97:1-2, 5-6, 11-12', NULL, 'Luke 11:27-28')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-10-10', 'Ordinary Time', 'Wisdom 7:7-11', 'Psalm 90:12-13, 14-15, 16-17', 'Hebrews 4:12-13', 'Mark 10:17-30 or 10:17-27')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-10-11', 'Ordinary Time', 'Romans 1:1-7', 'Psalm 98:1bcde, 2-3ab, 3cd-4', NULL, 'Luke 11:29-32')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-10-12', 'Ordinary Time', 'Romans 1:16-25', 'Psalm 19:2-3, 4-5', NULL, 'Luke 11:37-41')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-10-13', 'Ordinary Time', 'Romans 2:1-11', 'Psalm 62:2-3, 6-7, 9', NULL, 'Luke 11:42-46')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-10-14', 'Ordinary Time', 'Romans 3:21-30', 'Psalm 130:1b-2, 3-4, 5-6ab', NULL, 'Luke 11:47-54')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-10-15', 'Ordinary Time', 'Romans 4:1-8', 'Psalm 32:1b-2, 5, 11', NULL, 'Luke 12:1-7')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-10-16', 'Ordinary Time', 'Romans 4:13, 16-18', 'Psalm 105:6-7, 8-9, 42-43', NULL, 'Luke 12:8-12')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-10-17', 'Ordinary Time', 'Isaiah 53:10-11', 'Psalm 33:4-5, 18-19, 20, 22', 'Hebrews 4:14-16', 'Mark 10:35-45 or 10:42-45')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-10-18', 'Ordinary Time', '2 Timothy 4:10-17b', 'Psalm 145:10-11, 12-13, 17-18', NULL, 'Luke 10:1-9')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-10-19', 'Ordinary Time', 'Romans 5:12, 15b, 17-19, 20b-21', 'Psalm 40:7-8a, 8b-9, 10, 17', NULL, 'Luke 12:35-38')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-10-20', 'Ordinary Time', 'Romans 6:12-18', 'Psalm 124:1b-3, 4-6, 7-8', NULL, 'Luke 12:39-48')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-10-21', 'Ordinary Time', 'Romans 6:19-23', 'Psalm 1:1-2, 3, 4 and 6', NULL, 'Luke 12:49-53')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-10-22', 'Ordinary Time', 'Romans 7:18-25a', 'Psalm 119:66, 68, 76, 77, 93, 94', NULL, 'Luke 12:54-59')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-10-23', 'Ordinary Time', 'Romans 8:1-11', 'Psalm 24:1b-2, 3-4ab, 5-6', NULL, 'Luke 13:1-9')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-10-24', 'Ordinary Time', 'Jeremiah 31:7-9', 'Psalm 126:1-2, 2-3, 4-5, 6', 'Hebrews 5:1-6', 'Mark 10:46-52')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-10-25', 'Ordinary Time', 'Romans 8:12-17', 'Psalm 68:2 and 4, 6-7ab, 20-21', NULL, 'Luke 13:10-17')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-10-26', 'Ordinary Time', 'Romans 8:18-25', 'Psalm 126:1b-2ab, 2cd-3, 4-5, 6', NULL, 'Luke 13:18-21')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-10-27', 'Ordinary Time', 'Romans 8:26-30', 'Psalm 13:4-5, 6', NULL, 'Luke 13:22-30')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-10-28', 'Ordinary Time', 'Ephesians 2:19-22', 'Psalm 19:2-3, 4-5', NULL, 'Luke 6:12-16')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-10-29', 'Ordinary Time', 'Romans 9:1-5', 'Psalm 147:12-13, 14-15, 19-20', NULL, 'Luke 14:1-6')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-10-30', 'Ordinary Time', 'Romans 11:1-2a, 11-12, 25-29', 'Psalm 94:12-13a, 14-15, 17-18', NULL, 'Luke 14:1, 7-11')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-10-31', 'Ordinary Time', 'Deuteronomy 6:2-6', 'Psalm 18:2-3, 3-4, 47, 51', 'Hebrews 7:23-28', 'Mark 12:28b-34')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-11-01', 'Ordinary Time', 'Revelation 7:2-4, 9-14', 'Psalm 24:1bc-2, 3-4ab, 5-6', '1 John 3:1-3', 'Matthew 5:1-12a')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-11-02', 'Ordinary Time', 'Wisdom 3:1-9', 'Psalm 23:1-3a, 3b-4, 5, 6', 'Romans 5:5-11', 'John 6:37-40')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-11-03', 'Ordinary Time', 'Romans 13:8-10', 'Psalm 112:1b-2, 4-5, 9', NULL, 'Luke 14:25-33')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-11-04', 'Ordinary Time', 'Romans 14:7-12', 'Psalm 27:1bcde, 4, 13-14', NULL, 'Luke 15:1-10')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-11-05', 'Ordinary Time', 'Romans 15:14-21', 'Psalm 98:1, 2-3ab, 3cd-4', NULL, 'Luke 16:1-8')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-11-06', 'Ordinary Time', 'Romans 16:3-9, 16, 22-27', 'Psalm 145:2-3, 4-5, 10-11', NULL, 'Luke 16:9-15')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-11-07', 'Ordinary Time', '1 Kings 17:10-16', 'Psalm 146:7, 8-9, 9-10', 'Hebrews 9:24-28', 'Mark 12:38-44 or 12:41-44')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-11-08', 'Ordinary Time', 'Wisdom 1:1-7', 'Psalm 139:1b-3, 4-6, 7-8, 9-10', NULL, 'Luke 17:1-6')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-11-09', 'Ordinary Time', 'Ezekiel 47:1-2, 8-9, 12', 'Psalm 46:2-3, 5-6, 8-9', '1 Corinthians 3:9c-11, 16-17', 'John 2:13-22')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-11-10', 'Ordinary Time', 'Wisdom 6:1-11', 'Psalm 82:3-4, 6-7', NULL, 'Luke 17:11-19')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-11-11', 'Ordinary Time', 'Wisdom 7:22b–8:1', 'Psalm 119:89, 90, 91, 130, 135, 175', NULL, 'Luke 17:20-25')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-11-12', 'Ordinary Time', 'Wisdom 13:1-9', 'Psalm 19:2-3, 4-5ab', NULL, 'Luke 17:26-37')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-11-13', 'Ordinary Time', 'Wisdom 18:14-16; 19:6-9', 'Psalm 105:2-3, 36-37, 42-43', NULL, 'Luke 18:1-8')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-11-14', 'Ordinary Time', 'Daniel 12:1-3', 'Psalm 16:5, 8, 9-10, 11', 'Hebrews 10:11-14, 18', 'Mark 13:24-32')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-11-15', 'Ordinary Time', '1 Maccabees 1:10-15, 41-43, 54-57, 62-63', 'Psalm 119:53, 61, 134, 150, 155, 158', NULL, 'Luke 18:35-43')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-11-16', 'Ordinary Time', '2 Maccabees 6:18-31', 'Psalm 3:2-3, 4-5, 6-7', NULL, 'Luke 19:1-10')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-11-17', 'Ordinary Time', '2 Maccabees 7:1, 20-31', 'Psalm 17:1bcd, 5-6, 8b and 15', NULL, 'Luke 19:11-28')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-11-18', 'Ordinary Time', '1 Maccabees 2:15-29', 'Psalm 50:1b-2, 5-6, 14-15', NULL, 'Luke 19:41-44')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-11-19', 'Ordinary Time', '1 Maccabees 4:36-37, 52-59', '1 Chronicles 29:10bcd, 11abc, 11d-12a, 12bcd', NULL, 'Luke 19:45-48')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-11-20', 'Ordinary Time', '1 Maccabees 6:1-13', 'Psalm 9:2-3, 4 and 6, 16 and 19', NULL, 'Luke 20:27-40')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-11-21', 'Ordinary Time', 'Daniel 7:13-14', 'Psalm 93:1, 1-2, 5', 'Revelation 1:5-8', 'John 18:33b-37')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-11-22', 'Ordinary Time', 'Daniel 1:1-6, 8-20', 'Daniel 3:52, 53, 54, 55, 56', NULL, 'Luke 21:1-4')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-11-23', 'Ordinary Time', 'Daniel 2:31-45', 'Daniel 3:57, 58, 59, 60, 61', NULL, 'Luke 21:5-11')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-11-24', 'Ordinary Time', 'Daniel 5:1-6, 13-14, 16-17, 23-28', 'Daniel 3:62, 63, 64, 65, 66, 67', NULL, 'Luke 21:12-19')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-11-25', 'Ordinary Time', 'Sirach 50:22-24', 'Psalm 145:2-3, 4-5, 6-7, 8-9, 10-11', '1 Corinthians 1:3-9', 'Luke 17:11-19')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-11-26', 'Ordinary Time', 'Daniel 7:2-14', 'Daniel 3:75, 76, 77, 78, 79, 80, 81', NULL, 'Luke 21:29-33')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-11-27', 'Ordinary Time', 'Daniel 7:15-27', 'Daniel 3:82, 83, 84, 85, 86, 87', NULL, 'Luke 21:34-36')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-11-28', 'Advent', 'Jeremiah 33:14-16', 'Psalm 25:4-5, 8-9, 10, 14', '1 Thessalonians 3:12—4:2', 'Luke 21:25-28, 34-36')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-11-29', 'Advent', 'Isaiah 4:2-6', 'Psalm 122:1-2, 3-4b, 4cd-5, 6-7, 8-9', NULL, 'Matthew 8:5-11')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-11-30', 'Advent', 'Romans 10:9-18', 'Psalm 19:8, 9, 10, 11', NULL, 'Matthew 4:18-22')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-12-01', 'Advent', 'Isaiah 25:6-10a', 'Psalm 23:1-3a, 3b-4, 5, 6', NULL, 'Matthew 15:29-37')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-12-02', 'Advent', 'Isaiah 26:1-6', 'Psalm 118:1 and 8-9, 19-21, 25-27a', NULL, 'Matthew 7:21, 24-27')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-12-03', 'Advent', 'Isaiah 29:17-24', 'Psalm 27:1, 4, 13-14', NULL, 'Matthew 9:27-31')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-12-04', 'Advent', 'Isaiah 30:19-21, 23-26', 'Psalm 147:1-2, 3-4, 5-6', NULL, 'Matthew 9:35–10:1, 5a, 6-8')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-12-05', 'Advent', 'Baruch 5:1-9', 'Psalm 126:1-2, 2-3, 4-5, 6.', 'Philippians 1:4-6, 8-11', 'Luke 3:1-6')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-12-06', 'Advent', 'Isaiah 35:1-10', 'Psalm 85:9ab and 10, 11-12, 13-14', NULL, 'Luke 5:17-26')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-12-07', 'Advent', 'Isaiah 40:1-11', 'Psalm 96:1-2, 3 and 10ac, 11-12, 13', NULL, 'Matthew 18:12-14')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-12-08', 'Advent', 'Genesis 3:9-15, 20', 'Psalm 98:1, 2-3ab, 3cd-4', 'Ephesians 1:3-6, 11-12', 'Luke 1:26-38')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-12-09', 'Advent', 'Isaiah 41:13-20', 'Psalm 145:1 and 9, 10-11, 12-13ab', NULL, 'Matthew 11:11-15')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-12-10', 'Advent', 'Isaiah 48:17-19', 'Psalm 1:1-2, 3, 4 and 6', NULL, 'Matthew 11:16-19')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-12-11', 'Advent', 'Sirach 48:1-4, 9-11', 'Psalm 80:2ac and 3b, 15-16, 18-19', NULL, 'Matthew 17:9a, 10-13')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-12-12', 'Advent', 'Zephaniah 3:14-18a', 'Isaiah 12:2-3, 4, 5-6.', 'Philippians 4:4-7', 'Luke 3:10-18')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-12-13', 'Advent', 'Numbers 24:2-7, 15-17a', 'Psalm 25:4-5ab, 6 and 7bc, 8-9', NULL, 'Matthew 21:23-27')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-12-14', 'Advent', 'Zephaniah 3:1-2, 9-13', 'Psalm 34:2-3, 6-7, 17-18, 19 and 23', NULL, 'Matthew 21:28-32')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-12-15', 'Advent', 'Isaiah 45:6c-8, 18, 21c-25', 'Psalm 85:9ab, 10, 11-12, 13-14', NULL, 'Luke 7:18b-23')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-12-16', 'Advent', 'Isaiah 54:1-10', 'Psalm 30:2 and 4, 5-6, 11-12a and 13b', NULL, 'Luke 7:24-30')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-12-17', 'Advent', 'Genesis 49:2, 8-10', 'Psalm 72:1-2, 3-4ab, 7-8, 17', NULL, 'Matthew 1:1-17')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-12-18', 'Advent', 'Jeremiah 23:5-8', 'Psalm 72:1-2, 12-13, 18-19', NULL, 'Matthew 1:18-25')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-12-19', 'Advent', 'Micah 5:1-4a', 'Psalm 80:2-3, 15-16, 18-19', 'Hebrews 10:5-10', 'Luke 1:39-45')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-12-20', 'Advent', 'Isaiah 7:10-14', 'Psalm 24:1-2, 3-4ab, 5-6', NULL, 'Luke 1:26-38')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-12-21', 'Advent', 'Song of Songs 2:8-14', 'Psalm 33:2-3, 11-12, 20-21', NULL, 'Luke 1:39-45')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-12-22', 'Advent', '1 Samuel 1:24-28', '1 Samuel 2:1, 4-5, 6-7, 8abcd', NULL, 'Luke 1:46-56')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-12-23', 'Advent', 'Malachi 3:1-4, 23-24', 'Psalm 25:4-5ab, 8-9, 10 and 14', NULL, 'Luke 1:57-66')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-12-24', 'Advent', '2 Samuel 7:1-5, 8b-12, 14a, 16', 'Psalm 89:2-3, 4-5, 27 and 29', NULL, 'Luke 1:67-79')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-12-25', 'Christmas', 'Isaiah 52:7-10', 'Psalm 98:1, 2-3, 3-4, 5-6.', 'Hebrews 1:1-6', 'John 1:1-18')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-12-26', 'Christmas', 'Sirach 3:2-6, 12-14', 'Psalm 128:1-2, 3, 4-5.', 'Colossians 3:12-21 or 3:12-17', 'Luke 2:41-52')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-12-27', 'Christmas', '1 John 1:1-4', 'Psalm 97:1-2, 5-6, 11-12', NULL, 'John 20:1a and 2-8')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-12-28', 'Christmas', '1 John 1:5—2:2', 'Psalm 124:2-3, 4-5, 7cd-8', NULL, 'Matthew 2:13-18')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-12-29', 'Christmas', '1 John 2:3-11', 'Psalm 96:1-2a, 2b-3, 5b-6', NULL, 'Luke 2:22-35')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-12-30', 'Christmas', '1 John 2:12-17', 'Psalm 96:7-8a, 8b-9, 10', NULL, 'Luke 2:36-40')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;

INSERT INTO liturgical_readings (reading_date, season, first_reading, psalm, second_reading, gospel)
VALUES ('2027-12-31', 'Christmas', '1 John 2:18-21', 'Psalm 96:1-2, 11-12, 13', NULL, 'John 1:1-18')
ON CONFLICT (reading_date) DO UPDATE SET
  season = EXCLUDED.season,
  first_reading = EXCLUDED.first_reading,
  psalm = EXCLUDED.psalm,
  second_reading = EXCLUDED.second_reading,
  gospel = EXCLUDED.gospel;
