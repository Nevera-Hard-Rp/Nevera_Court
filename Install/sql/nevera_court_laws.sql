-- ============================================================
--  Nevera Court — PENAL CODE (93 articles, EN + HR/DE/FR/ES)
--  Run ONCE on a new install, after nevera_court.sql.
--  ⚠ Running it again RESETS article texts, fines and prison
--  times to the defaults (your in-game Law Code edits are lost).
-- ============================================================

-- ############################################################
-- ##  02_seed_laws_english.sql
-- ############################################################

-- ============================================================
--  nevera_court | seed_laws_english.sql
--  Fill EMPTY doj_laws + doj_law_categories with English text.
--
--  Prerequisites:
--    - Tables exist (from nevera_court.sql)
--    - Prefer empty tables; ON DUPLICATE KEY UPDATE is safe
--
--  Do NOT use seed_laws_from_hr_dump.sql (removed — was HR titles).
-- ============================================================

SET NAMES utf8mb4;

-- ------------------------------------------------------------
-- Categories (9) — English
-- ------------------------------------------------------------
INSERT INTO `doj_law_categories` (`id`, `title`, `description`, `color`, `icon`) VALUES
(1, 'Traffic Offenses', 'Traffic and vehicle violations', '#3b82f6', 'car'),
(2, 'Assault & Violence', 'Physical attacks and threats', '#ef4444', 'alert-triangle'),
(3, 'Theft & Robbery', 'Property theft and robbery', '#f59e0b', 'shopping-bag'),
(4, 'Weapons & Explosives', 'Illegal weapons and explosives', '#dc2626', 'target'),
(5, 'Drug Offenses', 'Controlled substances', '#10b981', 'pill'),
(6, 'Public Order', 'Disturbing the peace', '#6366f1', 'users'),
(7, 'Property Crimes', 'Vandalism, fraud, arson', '#8b5cf6', 'home'),
(8, 'Official Misconduct', 'Contempt, resisting arrest, bribery', '#0ea5e9', 'shield'),
(9, 'Serious Felonies', 'Murder, kidnapping, extortion', '#be123c', 'skull')
ON DUPLICATE KEY UPDATE
  `title` = VALUES(`title`),
  `description` = VALUES(`description`),
  `color` = VALUES(`color`),
  `icon` = VALUES(`icon`);

-- ------------------------------------------------------------
-- Laws — English titles; same codes / fines / jail as NKZ dump
-- ------------------------------------------------------------
INSERT INTO `doj_laws`
  (`id`, `code`, `title`, `description`, `category_id`, `severity`,
   `min_fine`, `max_fine`, `min_jail`, `max_jail`, `points`, `active`)
VALUES
(1,  'NKZ-101', 'Speeding up to 10 mph over the limit', NULL, 1, 'infraction', 30, 60, 0, 0, 0, 1),
(2,  'NKZ-102', 'Speeding 10–20 mph over the limit', NULL, 1, 'infraction', 60, 130, 0, 0, 1, 1),
(3,  'NKZ-103', 'Speeding 20–30 mph over the limit', NULL, 1, 'infraction', 130, 390, 0, 0, 2, 1),
(4,  'NKZ-104', 'Speeding 30–50 mph over the limit', NULL, 1, 'infraction', 390, 920, 0, 0, 3, 1),
(5,  'NKZ-105', 'Speeding 50+ mph over the limit', NULL, 1, 'moderate', 1320, 2650, 0, 3, 5, 1),
(6,  'NKZ-111', 'DUI — BAC below 0.05%', NULL, 1, 'infraction', 90, 400, 0, 0, 2, 1),
(7,  'NKZ-112', 'DUI — BAC 0.05–0.10%', NULL, 1, 'infraction', 400, 660, 0, 0, 4, 1),
(8,  'NKZ-113', 'DUI — BAC 0.10–0.15%', NULL, 1, 'moderate', 660, 1320, 0, 1, 6, 1),
(9,  'NKZ-114', 'DUI — BAC above 0.15%', NULL, 1, 'moderate', 1320, 2650, 1, 6, 8, 1),
(10, 'NKZ-115', 'Refusal of breathalyzer', NULL, 1, 'moderate', 2650, 2650, 1, 6, 8, 1),
(11, 'NKZ-116', 'Driving under the influence of drugs', NULL, 1, 'moderate', 1320, 2650, 1, 6, 8, 1),
(12, 'NKZ-121', 'Failure to wear a seatbelt', NULL, 1, 'infraction', 130, 130, 0, 0, 1, 1),
(13, 'NKZ-122', 'Using a mobile phone while driving', NULL, 1, 'infraction', 130, 130, 0, 0, 1, 1),
(14, 'NKZ-123', 'Failure to wear a helmet', NULL, 1, 'infraction', 130, 130, 0, 0, 1, 1),
(15, 'NKZ-124', 'Improper child restraint in vehicle', NULL, 1, 'infraction', 260, 260, 0, 0, 2, 1),
(16, 'NKZ-131', 'Running a red light', NULL, 1, 'moderate', 390, 1320, 0, 0, 3, 1),
(17, 'NKZ-132', 'Running a red light — dangerous', NULL, 1, 'moderate', 1320, 2650, 0, 1, 5, 1),
(18, 'NKZ-133', 'Failure to stop at a stop sign', NULL, 1, 'infraction', 390, 390, 0, 0, 2, 1),
(19, 'NKZ-134', 'Failure to obey a traffic sign', NULL, 1, 'infraction', 260, 260, 0, 0, 1, 1),
(20, 'NKZ-135', 'Illegal parking', NULL, 1, 'infraction', 130, 130, 0, 0, 0, 1),
(21, 'NKZ-141', 'Wrong-way driving on freeway', NULL, 1, 'felony', 2650, 2650, 1, 12, 10, 1),
(22, 'NKZ-142', 'Driving the wrong direction', NULL, 1, 'moderate', 1320, 1320, 0, 3, 5, 1),
(23, 'NKZ-143', 'Stopping on the freeway', NULL, 1, 'infraction', 660, 660, 0, 0, 3, 1),
(24, 'NKZ-144', 'Improper passing on the freeway', NULL, 1, 'infraction', 390, 390, 0, 0, 2, 1),
(25, 'NKZ-151', 'Driving without a license', NULL, 1, 'moderate', 800, 800, 0, 0, 0, 1),
(26, 'NKZ-152', 'Driving with a suspended license', NULL, 1, 'moderate', 2650, 2650, 1, 6, 0, 1),
(27, 'NKZ-153', 'Improper passing', NULL, 1, 'infraction', 660, 660, 0, 0, 3, 1),
(28, 'NKZ-154', 'Reckless driving', NULL, 1, 'infraction', 390, 660, 0, 0, 3, 1),
(29, 'NKZ-155', 'Unregistered vehicle', NULL, 1, 'infraction', 260, 260, 0, 0, 0, 1),
(30, 'NKZ-156', 'Expired driver license', NULL, 1, 'infraction', 130, 130, 0, 0, 0, 1),
(31, 'NKZ-201', 'Threats', NULL, 2, 'moderate', 1500, 1500, 0, 12, 0, 1),
(32, 'NKZ-202', 'Battery / bodily injury', NULL, 2, 'moderate', 3000, 3000, 0, 12, 0, 1),
(33, 'NKZ-203', 'Aggravated battery', NULL, 2, 'felony', 6000, 10000, 6, 60, 0, 1),
(34, 'NKZ-204', 'Assault on a public official', NULL, 2, 'felony', 10000, 15000, 12, 60, 0, 1),
(35, 'NKZ-205', 'Assault on a public official with a weapon', NULL, 2, 'severe', 15000, 20000, 24, 120, 0, 1),
(36, 'NKZ-301', 'Petty theft (under $200)', NULL, 3, 'misdemeanor', 500, 500, 0, 6, 0, 1),
(37, 'NKZ-302', 'Theft ($200–$2000)', NULL, 3, 'moderate', 2000, 2000, 0, 12, 0, 1),
(38, 'NKZ-303', 'Grand theft', NULL, 3, 'moderate', 5000, 6000, 6, 36, 0, 1),
(39, 'NKZ-304', 'Vehicle theft', NULL, 3, 'moderate', 6000, 6000, 6, 36, 0, 1),
(40, 'NKZ-305', 'Store robbery', NULL, 3, 'felony', 10000, 10000, 12, 48, 0, 1),
(41, 'NKZ-306', 'Armed robbery', NULL, 3, 'felony', 18000, 18000, 24, 60, 0, 1),
(42, 'NKZ-307', 'Jewelry store robbery', NULL, 3, 'severe', 25000, 25000, 36, 84, 0, 1),
(43, 'NKZ-308', 'Bank robbery', NULL, 3, 'severe', 35000, 50000, 48, 120, 0, 1),
(44, 'NKZ-311', 'Trespassing', NULL, 3, 'misdemeanor', 3000, 3000, 0, 12, 0, 1),
(45, 'NKZ-312', 'Burglary', NULL, 3, 'moderate', 6000, 6000, 6, 36, 0, 1),
(46, 'NKZ-313', 'Residential burglary', NULL, 3, 'moderate', 10000, 10000, 12, 48, 0, 1),
(47, 'NKZ-314', 'Armed burglary', NULL, 3, 'felony', 15000, 15000, 24, 60, 0, 1),
(48, 'NKZ-401', 'Possession of a melee weapon', NULL, 4, 'moderate', 3000, 3000, 0, 12, 0, 1),
(49, 'NKZ-402', 'Possession of an illegal firearm', NULL, 4, 'felony', 7000, 12000, 6, 36, 0, 1),
(50, 'NKZ-403', 'Carrying an illegal firearm', NULL, 4, 'felony', 12000, 20000, 12, 60, 0, 1),
(51, 'NKZ-404', 'Possession of an automatic weapon', NULL, 4, 'severe', 20000, 30000, 24, 120, 0, 1),
(52, 'NKZ-405', 'Weapons trafficking', NULL, 4, 'severe', 30000, 50000, 36, 180, 0, 1),
(53, 'NKZ-406', 'Possession of explosives', NULL, 4, 'severe', 15000, 25000, 24, 120, 0, 1),
(54, 'NKZ-501', 'Possession of marijuana (under 5g)', NULL, 5, 'misdemeanor', 500, 500, 0, 0, 0, 1),
(55, 'NKZ-502', 'Drug possession — small amount', NULL, 5, 'moderate', 2000, 2000, 0, 12, 0, 1),
(56, 'NKZ-503', 'Drug possession — medium amount', NULL, 5, 'moderate', 5000, 5000, 0, 24, 0, 1),
(57, 'NKZ-504', 'Drug possession — large amount', NULL, 5, 'felony', 10000, 10000, 6, 36, 0, 1),
(58, 'NKZ-511', 'Marijuana cultivation', NULL, 5, 'felony', 12000, 12000, 12, 60, 0, 1),
(59, 'NKZ-512', 'Drug manufacturing', NULL, 5, 'severe', 18000, 18000, 24, 120, 0, 1),
(60, 'NKZ-513', 'Drug trafficking', NULL, 5, 'severe', 25000, 25000, 36, 180, 0, 1),
(61, 'NKZ-514', 'Organized drug trafficking', NULL, 5, 'severe', 40000, 60000, 60, 240, 0, 1),
(62, 'NKZ-601', 'Public swearing / disorderly language', NULL, 6, 'infraction', 200, 200, 0, 0, 0, 1),
(63, 'NKZ-602', 'Verbal assault', NULL, 6, 'infraction', 300, 300, 0, 0, 0, 1),
(64, 'NKZ-603', 'Disturbing the peace', NULL, 6, 'misdemeanor', 500, 500, 0, 3, 0, 1),
(65, 'NKZ-604', 'Public fight / affray', NULL, 6, 'moderate', 1000, 1000, 0, 12, 0, 1),
(66, 'NKZ-605', 'False report', NULL, 6, 'moderate', 2000, 2000, 0, 12, 0, 1),
(67, 'NKZ-701', 'Graffiti', NULL, 7, 'infraction', 500, 500, 0, 0, 0, 1),
(68, 'NKZ-702', 'Minor property damage', NULL, 7, 'misdemeanor', 1500, 1500, 0, 6, 0, 1),
(69, 'NKZ-703', 'Major property damage', NULL, 7, 'moderate', 4000, 4000, 0, 12, 0, 1),
(70, 'NKZ-704', 'Damage to public property', NULL, 7, 'moderate', 7000, 7000, 0, 24, 0, 1),
(71, 'NKZ-705', 'Arson', NULL, 7, 'felony', 12000, 20000, 12, 60, 0, 1),
(72, 'NKZ-711', 'Fraud', NULL, 7, 'moderate', 10000, 15000, 6, 48, 0, 1),
(73, 'NKZ-712', 'Forgery', NULL, 7, 'moderate', 7000, 7000, 6, 36, 0, 1),
(74, 'NKZ-801', 'Evading police in a vehicle', NULL, 8, 'felony', 5000, 5000, 6, 24, 0, 1),
(75, 'NKZ-802', 'Evading on foot', NULL, 8, 'moderate', 2000, 2000, 0, 6, 0, 1),
(76, 'NKZ-803', 'Failure to obey a lawful order', NULL, 8, 'misdemeanor', 500, 500, 0, 3, 0, 1),
(77, 'NKZ-804', 'Obstruction of justice', NULL, 8, 'misdemeanor', 300, 500, 0, 3, 0, 1),
(78, 'NKZ-805', 'Resisting arrest', NULL, 8, 'moderate', 3000, 3000, 0, 12, 0, 1),
(79, 'NKZ-811', 'Contempt of court — verbal', NULL, 8, 'misdemeanor', 500, 1000, 0, 3, 0, 1),
(80, 'NKZ-812', 'Disruption of court proceedings', NULL, 8, 'moderate', 1000, 2000, 0, 6, 0, 1),
(81, 'NKZ-813', 'Failure to appear in court', NULL, 8, 'moderate', 2000, 3000, 0, 6, 0, 1),
(82, 'NKZ-814', 'Contempt of court — aggravated', NULL, 8, 'felony', 3000, 5000, 0, 12, 0, 1),
(83, 'NKZ-815', 'Threat against a judge or attorney', NULL, 8, 'felony', 5000, 10000, 6, 36, 0, 1),
(84, 'NKZ-901', 'Attempted murder', NULL, 9, 'severe', 20000, 35000, 60, 180, 0, 1),
(85, 'NKZ-902', 'Murder (second degree)', NULL, 9, 'severe', 35000, 50000, 60, 240, 0, 1),
(86, 'NKZ-903', 'Murder (first degree)', NULL, 9, 'severe', 50000, 60000, 120, 480, 0, 1),
(87, 'NKZ-911', 'Extortion', NULL, 9, 'felony', 15000, 25000, 12, 60, 0, 1),
(88, 'NKZ-912', 'Kidnapping', NULL, 9, 'severe', 25000, 50000, 36, 180, 0, 1),
(89, 'NKZ-913', 'False imprisonment', NULL, 9, 'felony', 12000, 20000, 12, 60, 0, 1),
(90, 'NKZ-904', 'Attempted murder', 'Attempt to murder another person', 9, 'felony', 25000, 35000, 24, 48, 50, 1),
(101,'NKZ-806', 'Abuse of authority', 'Abuse of official position for personal gain', 8, 'felony', 25000, 40000, 12, 48, 35, 1),
(104,'NKZ-807', 'Bribery of a public official', 'Offering a bribe to a public official', 8, 'felony', 15000, 25000, 6, 24, 25, 1),
(105,'NKZ-808', 'Accepting a bribe', 'Acceptance of a bribe by a public official', 8, 'felony', 20000, 30000, 12, 36, 30, 1)
ON DUPLICATE KEY UPDATE
  `code` = VALUES(`code`),
  `title` = VALUES(`title`),
  `description` = VALUES(`description`),
  `category_id` = VALUES(`category_id`),
  `severity` = VALUES(`severity`),
  `min_fine` = VALUES(`min_fine`),
  `max_fine` = VALUES(`max_fine`),
  `min_jail` = VALUES(`min_jail`),
  `max_jail` = VALUES(`max_jail`),
  `points` = VALUES(`points`),
  `active` = VALUES(`active`);

-- Verify
SELECT COUNT(*) AS categories FROM doj_law_categories;
SELECT COUNT(*) AS laws FROM doj_laws;

-- ############################################################
-- ##  03_seed_laws_i18n.sql
-- ############################################################

-- ============================================================
--  nevera_court | 03_seed_laws_i18n.sql
--  Populate HR/DE/FR/ES titles + descriptions for law categories
--  and all NKZ laws from 02_seed_laws_english.sql.
--
--  Prerequisites (fresh install):
--    - 01_nevera_court.sql (tables + i18n columns already exist)
--    - 02_seed_laws_english.sql (English base data)
-- ============================================================

SET NAMES utf8mb4;

-- ------------------------------------------------------------
-- Categories (9) — HR / DE / FR / ES
-- ------------------------------------------------------------
UPDATE `doj_law_categories` SET
  `title_hr` = 'Prometni prekršaji',
  `title_de` = 'Verkehrsdelikte',
  `title_fr` = 'Infractions routières',
  `description_hr` = 'Prometni prekršaji i kršenja propisa o vozilima',
  `description_de` = 'Verkehrs- und Fahrzeugverstöße',
  `description_fr` = 'Infractions au code de la route et aux véhicules',
  `title_es` = 'Infracciones de tráfico',
  `description_es` = 'Infracciones de tráfico y violaciones de las normas de vehículos'
WHERE `id` = 1;

UPDATE `doj_law_categories` SET
  `title_hr` = 'Napad i nasilje',
  `title_de` = 'Körperverletzung und Gewalt',
  `title_fr` = 'Agression et violence',
  `description_hr` = 'Fizički napadi i prijetnje',
  `description_de` = 'Körperliche Angriffe und Drohungen',
  `description_fr` = 'Agressions physiques et menaces',
  `title_es` = 'Agresión y violencia',
  `description_es` = 'Agresiones físicas y amenazas'
WHERE `id` = 2;

UPDATE `doj_law_categories` SET
  `title_hr` = 'Krađa i pljačka',
  `title_de` = 'Diebstahl und Raub',
  `title_fr` = 'Vol et brigandage',
  `description_hr` = 'Krađa i pljačka tuđe imovine',
  `description_de` = 'Diebstahl und Raub von Eigentum',
  `description_fr` = 'Vol et brigandage de biens',
  `title_es` = 'Robo y atraco',
  `description_es` = 'Robo y atraco de bienes ajenos'
WHERE `id` = 3;

UPDATE `doj_law_categories` SET
  `title_hr` = 'Oružje i eksplozivi',
  `title_de` = 'Waffen und Sprengstoffe',
  `title_fr` = 'Armes et explosifs',
  `description_hr` = 'Nezakonito posjedovanje oružja i eksplozivnih sredstava',
  `description_de` = 'Illegale Waffen und Sprengstoffe',
  `description_fr` = 'Armes et explosifs illégaux',
  `title_es` = 'Armas y explosivos',
  `description_es` = 'Posesión ilegal de armas y explosivos'
WHERE `id` = 4;

UPDATE `doj_law_categories` SET
  `title_hr` = 'Prekršaji vezani uz droge',
  `title_de` = 'Drogendelikte',
  `title_fr` = 'Infractions liées aux stupéfiants',
  `description_hr` = 'Kontrolirane opojne tvari',
  `description_de` = 'Betäubungsmittel',
  `description_fr` = 'Substances contrôlées',
  `title_es` = 'Drogas',
  `description_es` = 'Sustancias controladas'
WHERE `id` = 5;

UPDATE `doj_law_categories` SET
  `title_hr` = 'Javni red i mir',
  `title_de` = 'Öffentliche Ordnung',
  `title_fr` = 'Ordre public',
  `description_hr` = 'Narušavanje javnog reda i mira',
  `description_de` = 'Störung der öffentlichen Ordnung',
  `description_fr` = 'Atteinte à l''ordre public',
  `title_es` = 'Orden público',
  `description_es` = 'Alteración del orden público'
WHERE `id` = 6;

UPDATE `doj_law_categories` SET
  `title_hr` = 'Imovinskopravni prekršaji',
  `title_de` = 'Eigentumsdelikte',
  `title_fr` = 'Atteintes aux biens',
  `description_hr` = 'Vandalizam, prijevara i podmetanje požara',
  `description_de` = 'Vandalismus, Betrug und Brandstiftung',
  `description_fr` = 'Vandalisme, fraude et incendie criminel',
  `title_es` = 'Delitos contra la propiedad',
  `description_es` = 'Vandalismo, fraude e incendio doloso'
WHERE `id` = 7;

UPDATE `doj_law_categories` SET
  `title_hr` = 'Službena zloporaba',
  `title_de` = 'Amtsmissbrauch',
  `title_fr` = 'Fautes fonctionnelles',
  `description_hr` = 'Nepoštovanje suda, otpor pri uhićenju i podmićivanje',
  `description_de` = 'Missachtung des Gerichts, Widerstand gegen die Festnahme und Bestechung',
  `description_fr` = 'Outrage, résistance à l''arrestation et corruption',
  `title_es` = 'Abuso de autoridad / faltas funcionales',
  `description_es` = 'Desacato, resistencia a la detención y soborno'
WHERE `id` = 8;

UPDATE `doj_law_categories` SET
  `title_hr` = 'Teška kaznena djela',
  `title_de` = 'Schwere Straftaten',
  `title_fr` = 'Crimes graves',
  `description_hr` = 'Ubojstvo, otmica i ucjena',
  `description_de` = 'Mord, Entführung und Erpressung',
  `description_fr` = 'Meurtre, enlèvement et extorsion',
  `title_es` = 'Delitos graves',
  `description_es` = 'Homicidio, secuestro y extorsión'
WHERE `id` = 9;

-- ------------------------------------------------------------
-- Laws (93) — HR / DE / FR / ES titles (+ descriptions where set)
-- ------------------------------------------------------------
UPDATE `doj_laws` SET `title_hr` = 'Prekoračenje brzine do 16 km/h iznad dopuštenog', `title_de` = 'Geschwindigkeitsüberschreitung bis zu 16 km/h über dem Limit', `title_fr` = 'Excès de vitesse jusqu''à 16 km/h au-dessus de la limite', `title_es` = 'Exceso de velocidad hasta 16 km/h por encima del límite' WHERE `code` = 'NKZ-101';
UPDATE `doj_laws` SET `title_hr` = 'Prekoračenje brzine 16–32 km/h iznad dopuštenog', `title_de` = 'Geschwindigkeitsüberschreitung 16–32 km/h über dem Limit', `title_fr` = 'Excès de vitesse de 16 à 32 km/h au-dessus de la limite', `title_es` = 'Exceso de velocidad de 16 a 32 km/h por encima del límite' WHERE `code` = 'NKZ-102';
UPDATE `doj_laws` SET `title_hr` = 'Prekoračenje brzine 32–48 km/h iznad dopuštenog', `title_de` = 'Geschwindigkeitsüberschreitung 32–48 km/h über dem Limit', `title_fr` = 'Excès de vitesse de 32 à 48 km/h au-dessus de la limite', `title_es` = 'Exceso de velocidad de 32 a 48 km/h por encima del límite' WHERE `code` = 'NKZ-103';
UPDATE `doj_laws` SET `title_hr` = 'Prekoračenje brzine 48–80 km/h iznad dopuštenog', `title_de` = 'Geschwindigkeitsüberschreitung 48–80 km/h über dem Limit', `title_fr` = 'Excès de vitesse de 48 à 80 km/h au-dessus de la limite', `title_es` = 'Exceso de velocidad de 48 a 80 km/h por encima del límite' WHERE `code` = 'NKZ-104';
UPDATE `doj_laws` SET `title_hr` = 'Prekoračenje brzine više od 80 km/h iznad dopuštenog', `title_de` = 'Geschwindigkeitsüberschreitung um mehr als 80 km/h über dem Limit', `title_fr` = 'Excès de vitesse de plus de 80 km/h au-dessus de la limite', `title_es` = 'Exceso de velocidad de más de 80 km/h por encima del límite' WHERE `code` = 'NKZ-105';
UPDATE `doj_laws` SET `title_hr` = 'Vožnja pod utjecajem alkohola — koncentracija ispod 0,05 %', `title_de` = 'Fahren unter Alkoholeinfluss — Blutalkohol unter 0,05 %', `title_fr` = 'Conduite sous l''empire d''alcool — taux d''alcoolémie inférieur à 0,05 %', `title_es` = 'Conducción bajo los efectos del alcohol — tasa inferior a 0,05 %' WHERE `code` = 'NKZ-111';
UPDATE `doj_laws` SET `title_hr` = 'Vožnja pod utjecajem alkohola — koncentracija 0,05–0,10 %', `title_de` = 'Fahren unter Alkoholeinfluss — Blutalkohol 0,05–0,10 %', `title_fr` = 'Conduite sous l''empire d''alcool — taux d''alcoolémie de 0,05 à 0,10 %', `title_es` = 'Conducción bajo los efectos del alcohol — tasa de 0,05 a 0,10 %' WHERE `code` = 'NKZ-112';
UPDATE `doj_laws` SET `title_hr` = 'Vožnja pod utjecajem alkohola — koncentracija 0,10–0,15 %', `title_de` = 'Fahren unter Alkoholeinfluss — Blutalkohol 0,10–0,15 %', `title_fr` = 'Conduite sous l''empire d''alcool — taux d''alcoolémie de 0,10 à 0,15 %', `title_es` = 'Conducción bajo los efectos del alcohol — tasa de 0,10 a 0,15 %' WHERE `code` = 'NKZ-113';
UPDATE `doj_laws` SET `title_hr` = 'Vožnja pod utjecajem alkohola — koncentracija iznad 0,15 %', `title_de` = 'Fahren unter Alkoholeinfluss — Blutalkohol über 0,15 %', `title_fr` = 'Conduite sous l''empire d''alcool — taux d''alcoolémie supérieur à 0,15 %', `title_es` = 'Conducción bajo los efectos del alcohol — tasa superior a 0,15 %' WHERE `code` = 'NKZ-114';
UPDATE `doj_laws` SET `title_hr` = 'Odbijanje alkotesta', `title_de` = 'Verweigerung des Alkoholtests', `title_fr` = 'Refus de souffler dans l''éthylomètre', `title_es` = 'Negativa a someterse a la prueba de alcoholemia' WHERE `code` = 'NKZ-115';
UPDATE `doj_laws` SET `title_hr` = 'Vožnja pod utjecajem opojnih droga', `title_de` = 'Fahren unter Drogeneinfluss', `title_fr` = 'Conduite sous l''empire de stupéfiants', `title_es` = 'Conducción bajo los efectos de estupefacientes' WHERE `code` = 'NKZ-116';
UPDATE `doj_laws` SET `title_hr` = 'Nevožnja sa sigurnosnim pojasom', `title_de` = 'Nichttragen des Sicherheitsgurts', `title_fr` = 'Non-port de la ceinture de sécurité', `title_es` = 'No uso del cinturón de seguridad' WHERE `code` = 'NKZ-121';
UPDATE `doj_laws` SET `title_hr` = 'Korištenje mobilnog telefona tijekom vožnje', `title_de` = 'Handybenutzung während der Fahrt', `title_fr` = 'Utilisation du téléphone mobile en conduisant', `title_es` = 'Uso del teléfono móvil durante la conducción' WHERE `code` = 'NKZ-122';
UPDATE `doj_laws` SET `title_hr` = 'Nevožnja sa zaštitnom kacigom', `title_de` = 'Nichttragen eines Schutzhelms', `title_fr` = 'Non-port du casque de protection', `title_es` = 'No uso del casco de protección' WHERE `code` = 'NKZ-123';
UPDATE `doj_laws` SET `title_hr` = 'Neispravno prilagodljivo sjedalo za dijete u vozilu', `title_de` = 'Unsachgemäße Kindersicherung im Fahrzeug', `title_fr` = 'Dispositif de retenue pour enfant non conforme dans le véhicule', `title_es` = 'Sistema de retención infantil no conforme en el vehículo' WHERE `code` = 'NKZ-124';
UPDATE `doj_laws` SET `title_hr` = 'Prolazak kroz crveno svjetlo', `title_de` = 'Überfahren einer roten Ampel', `title_fr` = 'Franchissement d''un feu rouge', `title_es` = 'Salto de semáforo en rojo' WHERE `code` = 'NKZ-131';
UPDATE `doj_laws` SET `title_hr` = 'Prolazak kroz crveno svjetlo — opasno', `title_de` = 'Überfahren einer roten Ampel — gefährlich', `title_fr` = 'Franchissement d''un feu rouge — circonstances dangereuses', `title_es` = 'Salto de semáforo en rojo — circunstancias peligrosas' WHERE `code` = 'NKZ-132';
UPDATE `doj_laws` SET `title_hr` = 'Nepridržavanje obveze zaustavljanja na znak stop', `title_de` = 'Missachtung des Stoppschilds', `title_fr` = 'Non-respect du panneau stop', `title_es` = 'Incumplimiento de la señal de stop' WHERE `code` = 'NKZ-133';
UPDATE `doj_laws` SET `title_hr` = 'Nepridržavanje prometnog znaka', `title_de` = 'Missachtung eines Verkehrszeichens', `title_fr` = 'Non-respect d''un panneau de signalisation', `title_es` = 'Incumplimiento de una señal de tráfico' WHERE `code` = 'NKZ-134';
UPDATE `doj_laws` SET `title_hr` = 'Nedopušteno parkiranje', `title_de` = 'Unzulässiges Parken', `title_fr` = 'Stationnement illicite', `title_es` = 'Estacionamiento indebido' WHERE `code` = 'NKZ-135';
UPDATE `doj_laws` SET `title_hr` = 'Vožnja u suprotnom smjeru na autocesti', `title_de` = 'Fahren in falscher Richtung auf der Autobahn', `title_fr` = 'Circulation en sens inverse sur autoroute', `title_es` = 'Circulación en sentido contrario en autopista' WHERE `code` = 'NKZ-141';
UPDATE `doj_laws` SET `title_hr` = 'Vožnja u suprotnom smjeru', `title_de` = 'Fahren in falscher Richtung', `title_fr` = 'Circulation en sens interdit', `title_es` = 'Circulación en sentido contrario' WHERE `code` = 'NKZ-142';
UPDATE `doj_laws` SET `title_hr` = 'Zaustavljanje na autocesti', `title_de` = 'Anhalten auf der Autobahn', `title_fr` = 'Arrêt sur autoroute', `title_es` = 'Detención en autopista' WHERE `code` = 'NKZ-143';
UPDATE `doj_laws` SET `title_hr` = 'Nepropisno pretjecanje na autocesti', `title_de` = 'Unzulässiges Überholen auf der Autobahn', `title_fr` = 'Dépassement irrégulier sur autoroute', `title_es` = 'Adelantamiento irregular en autopista' WHERE `code` = 'NKZ-144';
UPDATE `doj_laws` SET `title_hr` = 'Vožnja bez vozačke dozvole', `title_de` = 'Fahren ohne Führerschein', `title_fr` = 'Conduite sans permis de conduire', `title_es` = 'Conducción sin permiso de conducir' WHERE `code` = 'NKZ-151';
UPDATE `doj_laws` SET `title_hr` = 'Vožnja s privremeno oduzetom vozačkom dozvolom', `title_de` = 'Fahren mit entzogenem Führerschein', `title_fr` = 'Conduite avec permis suspendu', `title_es` = 'Conducción con permiso suspendido' WHERE `code` = 'NKZ-152';
UPDATE `doj_laws` SET `title_hr` = 'Nepropisno pretjecanje', `title_de` = 'Unzulässiges Überholen', `title_fr` = 'Dépassement irrégulier', `title_es` = 'Adelantamiento irregular' WHERE `code` = 'NKZ-153';
UPDATE `doj_laws` SET `title_hr` = 'Nepravilna i opasna vožnja', `title_de` = 'Rücksichtslose Fahrweise', `title_fr` = 'Conduite imprudente', `title_es` = 'Conducción imprudente y peligrosa' WHERE `code` = 'NKZ-154';
UPDATE `doj_laws` SET `title_hr` = 'Vožnja neregistriranog vozila', `title_de` = 'Fahren mit nicht zugelassenem Fahrzeug', `title_fr` = 'Conduite d''un véhicule non immatriculé', `title_es` = 'Conducción de un vehículo no matriculado' WHERE `code` = 'NKZ-155';
UPDATE `doj_laws` SET `title_hr` = 'Vožnja s isteklom vozačkom dozvolom', `title_de` = 'Fahren mit abgelaufenem Führerschein', `title_fr` = 'Conduite avec permis de conduire expiré', `title_es` = 'Conducción con permiso de conducir caducado' WHERE `code` = 'NKZ-156';
UPDATE `doj_laws` SET `title_hr` = 'Prijetnja', `title_de` = 'Bedrohung', `title_fr` = 'Menaces', `title_es` = 'Amenazas' WHERE `code` = 'NKZ-201';
UPDATE `doj_laws` SET `title_hr` = 'Tjelesna ozljeda', `title_de` = 'Körperverletzung', `title_fr` = 'Blessures corporelles', `title_es` = 'Lesiones corporales' WHERE `code` = 'NKZ-202';
UPDATE `doj_laws` SET `title_hr` = 'Teška tjelesna ozljeda', `title_de` = 'Schwere Körperverletzung', `title_fr` = 'Coups et blessures aggravés', `title_es` = 'Lesiones corporales graves' WHERE `code` = 'NKZ-203';
UPDATE `doj_laws` SET `title_hr` = 'Napad na službenu osobu', `title_de` = 'Angriff auf eine Amtsperson', `title_fr` = 'Agression sur agent public', `title_es` = 'Agresión a agente de la autoridad' WHERE `code` = 'NKZ-204';
UPDATE `doj_laws` SET `title_hr` = 'Napad na službenu osobu oružjem', `title_de` = 'Angriff auf eine Amtsperson mit Waffe', `title_fr` = 'Agression sur agent public avec arme', `title_es` = 'Agresión a agente de la autoridad con arma' WHERE `code` = 'NKZ-205';
UPDATE `doj_laws` SET `title_hr` = 'Sitna krađa (ispod 200 USD)', `title_de` = 'Diebstahl geringen Werts (unter 200 USD)', `title_fr` = 'Vol simple (moins de 200 USD)', `title_es` = 'Hurto menor (menos de 200 USD)' WHERE `code` = 'NKZ-301';
UPDATE `doj_laws` SET `title_hr` = 'Krađa (200–2000 USD)', `title_de` = 'Diebstahl (200–2000 USD)', `title_fr` = 'Vol (200 à 2000 USD)', `title_es` = 'Hurto (200–2000 USD)' WHERE `code` = 'NKZ-302';
UPDATE `doj_laws` SET `title_hr` = 'Teška krađa', `title_de` = 'Schwerer Diebstahl', `title_fr` = 'Vol qualifié', `title_es` = 'Hurto agravado' WHERE `code` = 'NKZ-303';
UPDATE `doj_laws` SET `title_hr` = 'Krađa vozila', `title_de` = 'Fahrzeugdiebstahl', `title_fr` = 'Vol de véhicule', `title_es` = 'Robo de vehículo' WHERE `code` = 'NKZ-304';
UPDATE `doj_laws` SET `title_hr` = 'Pljačka trgovine', `title_de` = 'Raubüberfall auf ein Geschäft', `title_fr` = 'Braquage de commerce', `title_es` = 'Atraco a un comercio' WHERE `code` = 'NKZ-305';
UPDATE `doj_laws` SET `title_hr` = 'Pljačka s oružjem', `title_de` = 'Bewaffneter Raubüberfall', `title_fr` = 'Braquage à main armée', `title_es` = 'Atraco a mano armada' WHERE `code` = 'NKZ-306';
UPDATE `doj_laws` SET `title_hr` = 'Pljačka zlatarnice', `title_de` = 'Raubüberfall auf Juweliergeschäft', `title_fr` = 'Braquage de bijouterie', `title_es` = 'Atraco a joyería' WHERE `code` = 'NKZ-307';
UPDATE `doj_laws` SET `title_hr` = 'Pljačka banke', `title_de` = 'Banküberfall', `title_fr` = 'Braquage de banque', `title_es` = 'Atraco a banco' WHERE `code` = 'NKZ-308';
UPDATE `doj_laws` SET `title_hr` = 'Neovlašteni ulaz na tuđi posjed', `title_de` = 'Unbefugtes Betreten fremden Besitzes', `title_fr` = 'Violation de domicile', `title_es` = 'Allanamiento de morada' WHERE `code` = 'NKZ-311';
UPDATE `doj_laws` SET `title_hr` = 'Provala', `title_de` = 'Einbruch', `title_fr` = 'Cambriolage', `title_es` = 'Robo con fuerza' WHERE `code` = 'NKZ-312';
UPDATE `doj_laws` SET `title_hr` = 'Provala u stambeni objekt', `title_de` = 'Wohnungseinbruch', `title_fr` = 'Cambriolage de domicile', `title_es` = 'Robo con fuerza en domicilio' WHERE `code` = 'NKZ-313';
UPDATE `doj_laws` SET `title_hr` = 'Provala s oružjem', `title_de` = 'Bewaffneter Einbruch', `title_fr` = 'Cambriolage avec arme', `title_es` = 'Robo con fuerza con arma' WHERE `code` = 'NKZ-314';
UPDATE `doj_laws` SET `title_hr` = 'Posjed hladnog oružja', `title_de` = 'Besitz einer Hieb- und Stichwaffe', `title_fr` = 'Détention d''une arme blanche', `title_es` = 'Posesión de arma blanca' WHERE `code` = 'NKZ-401';
UPDATE `doj_laws` SET `title_hr` = 'Posjed nedopuštene vatrene oružja', `title_de` = 'Besitz einer illegalen Schusswaffe', `title_fr` = 'Détention d''une arme à feu illégale', `title_es` = 'Posesión de arma de fuego ilegal' WHERE `code` = 'NKZ-402';
UPDATE `doj_laws` SET `title_hr` = 'Nošenje nedopuštene vatrene oružja', `title_de` = 'Führen einer illegalen Schusswaffe', `title_fr` = 'Port d''une arme à feu illégale', `title_es` = 'Porte de arma de fuego ilegal' WHERE `code` = 'NKZ-403';
UPDATE `doj_laws` SET `title_hr` = 'Posjed automatskog oružja', `title_de` = 'Besitz einer automatischen Waffe', `title_fr` = 'Détention d''une arme automatique', `title_es` = 'Posesión de arma automática' WHERE `code` = 'NKZ-404';
UPDATE `doj_laws` SET `title_hr` = 'Trgovina oružjem', `title_de` = 'Waffenhandel', `title_fr` = 'Trafic d''armes', `title_es` = 'Tráfico de armas' WHERE `code` = 'NKZ-405';
UPDATE `doj_laws` SET `title_hr` = 'Posjed eksplozivnih sredstava', `title_de` = 'Besitz von Sprengstoffen', `title_fr` = 'Détention d''explosifs', `title_es` = 'Posesión de explosivos' WHERE `code` = 'NKZ-406';
UPDATE `doj_laws` SET `title_hr` = 'Posjed marihuane (ispod 5 g)', `title_de` = 'Besitz von Marihuana (unter 5 g)', `title_fr` = 'Détention de marijuana (moins de 5 g)', `title_es` = 'Posesión de marihuana (menos de 5 g)' WHERE `code` = 'NKZ-501';
UPDATE `doj_laws` SET `title_hr` = 'Posjed droga — mala količina', `title_de` = 'Drogenbesitz — geringe Menge', `title_fr` = 'Détention de stupéfiants — petite quantité', `title_es` = 'Posesión de drogas — pequeña cantidad' WHERE `code` = 'NKZ-502';
UPDATE `doj_laws` SET `title_hr` = 'Posjed droga — srednja količina', `title_de` = 'Drogenbesitz — mittlere Menge', `title_fr` = 'Détention de stupéfiants — quantité moyenne', `title_es` = 'Posesión de drogas — cantidad media' WHERE `code` = 'NKZ-503';
UPDATE `doj_laws` SET `title_hr` = 'Posjed droga — velika količina', `title_de` = 'Drogenbesitz — große Menge', `title_fr` = 'Détention de stupéfiants — grande quantité', `title_es` = 'Posesión de drogas — gran cantidad' WHERE `code` = 'NKZ-504';
UPDATE `doj_laws` SET `title_hr` = 'Uzgoj marihuane', `title_de` = 'Marihuanazucht', `title_fr` = 'Culture de marijuana', `title_es` = 'Cultivo de marihuana' WHERE `code` = 'NKZ-511';
UPDATE `doj_laws` SET `title_hr` = 'Proizvodnja opojnih droga', `title_de` = 'Drogenherstellung', `title_fr` = 'Fabrication de stupéfiants', `title_es` = 'Fabricación de estupefacientes' WHERE `code` = 'NKZ-512';
UPDATE `doj_laws` SET `title_hr` = 'Promet opojnih droga', `title_de` = 'Drogenhandel', `title_fr` = 'Trafic de stupéfiants', `title_es` = 'Tráfico de estupefacientes' WHERE `code` = 'NKZ-513';
UPDATE `doj_laws` SET `title_hr` = 'Organizirani promet opojnih droga', `title_de` = 'Organisierter Drogenhandel', `title_fr` = 'Trafic organisé de stupéfiants', `title_es` = 'Tráfico organizado de estupefacientes' WHERE `code` = 'NKZ-514';
UPDATE `doj_laws` SET `title_hr` = 'Javno vrijeđanje / neprimjereni govor', `title_de` = 'Öffentliches Schimpfen / ungebührliche Äußerungen', `title_fr` = 'Injures publiques / propos injurieux', `title_es` = 'Injurias públicas / expresiones indecorosas' WHERE `code` = 'NKZ-601';
UPDATE `doj_laws` SET `title_hr` = 'Ustna napast', `title_de` = 'Verbale Beleidigung', `title_fr` = 'Outrage verbal', `title_es` = 'Insulto verbal' WHERE `code` = 'NKZ-602';
UPDATE `doj_laws` SET `title_hr` = 'Narušavanje javnog reda i mira', `title_de` = 'Störung der öffentlichen Ordnung', `title_fr` = 'Atteinte à l''ordre public', `title_es` = 'Alteración del orden público' WHERE `code` = 'NKZ-603';
UPDATE `doj_laws` SET `title_hr` = 'Javna tučnjava', `title_de` = 'Öffentliche Schlägerei', `title_fr` = 'Rixe en public', `title_es` = 'Reyerta en la vía pública' WHERE `code` = 'NKZ-604';
UPDATE `doj_laws` SET `title_hr` = 'Lažna prijava', `title_de` = 'Falsche Anzeige', `title_fr` = 'Dénonciation mensongère', `title_es` = 'Denuncia falsa' WHERE `code` = 'NKZ-605';
UPDATE `doj_laws` SET `title_hr` = 'Crtanje grafita', `title_de` = 'Graffiti / Sachbeschädigung durch Besprühen', `title_fr` = 'Graffiti', `title_es` = 'Grafiti' WHERE `code` = 'NKZ-701';
UPDATE `doj_laws` SET `title_hr` = 'Manja šteta na imovini', `title_de` = 'Geringfügige Sachbeschädigung', `title_fr` = 'Dégradation mineure de biens', `title_es` = 'Daños menores a la propiedad' WHERE `code` = 'NKZ-702';
UPDATE `doj_laws` SET `title_hr` = 'Veća šteta na imovini', `title_de` = 'Erhebliche Sachbeschädigung', `title_fr` = 'Dégradation importante de biens', `title_es` = 'Daños graves a la propiedad' WHERE `code` = 'NKZ-703';
UPDATE `doj_laws` SET `title_hr` = 'Oštećenje javne imovine', `title_de` = 'Beschädigung öffentlichen Eigentums', `title_fr` = 'Dégradation de biens publics', `title_es` = 'Daños a bienes públicos' WHERE `code` = 'NKZ-704';
UPDATE `doj_laws` SET `title_hr` = 'Podmetanje požara', `title_de` = 'Brandstiftung', `title_fr` = 'Incendie criminel', `title_es` = 'Incendio doloso' WHERE `code` = 'NKZ-705';
UPDATE `doj_laws` SET `title_hr` = 'Prijevara', `title_de` = 'Betrug', `title_fr` = 'Escroquerie', `title_es` = 'Estafa' WHERE `code` = 'NKZ-711';
UPDATE `doj_laws` SET `title_hr` = 'Krivotvorenje', `title_de` = 'Urkundenfälschung', `title_fr` = 'Falsification', `title_es` = 'Falsificación' WHERE `code` = 'NKZ-712';
UPDATE `doj_laws` SET `title_hr` = 'Bijeg policiji vozilom', `title_de` = 'Flucht vor der Polizei mit Fahrzeug', `title_fr` = 'Fuite devant la police en véhicule', `title_es` = 'Huida de la policía en vehículo' WHERE `code` = 'NKZ-801';
UPDATE `doj_laws` SET `title_hr` = 'Bijeg policiji pješice', `title_de` = 'Flucht vor der Polizei zu Fuß', `title_fr` = 'Fuite devant la police à pied', `title_es` = 'Huida de la policía a pie' WHERE `code` = 'NKZ-802';
UPDATE `doj_laws` SET `title_hr` = 'Nepridržavanje zakonite službene naredbe', `title_de` = 'Missachtung einer rechtmäßigen Anordnung', `title_fr` = 'Non-respect d''un ordre légitime', `title_es` = 'Incumplimiento de una orden legítima' WHERE `code` = 'NKZ-803';
UPDATE `doj_laws` SET `title_hr` = 'Sprječavanje provođenja pravde', `title_de` = 'Behinderung der Rechtspflege', `title_fr` = 'Entrave à l''action de la justice', `title_es` = 'Obstrucción a la justicia' WHERE `code` = 'NKZ-804';
UPDATE `doj_laws` SET `title_hr` = 'Otpor pri uhićenju', `title_de` = 'Widerstand gegen die Festnahme', `title_fr` = 'Résistance à l''arrestation', `title_es` = 'Resistencia a la detención' WHERE `code` = 'NKZ-805';
UPDATE `doj_laws` SET `title_hr` = 'Nepoštovanje suda — usmeno', `title_de` = 'Gerichtsbeleidigung — verbal', `title_fr` = 'Outrage à la cour — verbal', `title_es` = 'Desacato al tribunal — verbal' WHERE `code` = 'NKZ-811';
UPDATE `doj_laws` SET `title_hr` = 'Ometanje sudskog postupka', `title_de` = 'Störung der Gerichtsverhandlung', `title_fr` = 'Trouble à l''audience', `title_es` = 'Perturbación de la audiencia' WHERE `code` = 'NKZ-812';
UPDATE `doj_laws` SET `title_hr` = 'Nepojavljivanje na sudu', `title_de` = 'Versäumnis der Gerichtsvorladung', `title_fr` = 'Défaut de comparution', `title_es` = 'Incomparecencia ante el tribunal' WHERE `code` = 'NKZ-813';
UPDATE `doj_laws` SET `title_hr` = 'Nepoštovanje suda — teško', `title_de` = 'Schwere Gerichtsbeleidigung', `title_fr` = 'Outrage à la cour — aggravé', `title_es` = 'Desacato al tribunal — grave' WHERE `code` = 'NKZ-814';
UPDATE `doj_laws` SET `title_hr` = 'Prijetnja sucu ili odvjetniku', `title_de` = 'Bedrohung eines Richters oder Anwalts', `title_fr` = 'Menaces contre un juge ou un avocat', `title_es` = 'Amenazas a un juez o abogado' WHERE `code` = 'NKZ-815';
UPDATE `doj_laws` SET `title_hr` = 'Pokušaj ubojstva', `title_de` = 'Versuchter Mord', `title_fr` = 'Tentative de meurtre', `title_es` = 'Tentativa de homicidio' WHERE `code` = 'NKZ-901';
UPDATE `doj_laws` SET `title_hr` = 'Ubojstvo (drugi stupanj)', `title_de` = 'Mord (zweiten Grades)', `title_fr` = 'Meurtre (deuxième degré)', `title_es` = 'Homicidio (segundo grado)' WHERE `code` = 'NKZ-902';
UPDATE `doj_laws` SET `title_hr` = 'Ubojstvo (prvi stupanj)', `title_de` = 'Mord (ersten Grades)', `title_fr` = 'Meurtre (premier degré)', `title_es` = 'Homicidio (primer grado)' WHERE `code` = 'NKZ-903';
UPDATE `doj_laws` SET `title_hr` = 'Ucjena', `title_de` = 'Erpressung', `title_fr` = 'Extorsion', `title_es` = 'Extorsión' WHERE `code` = 'NKZ-911';
UPDATE `doj_laws` SET `title_hr` = 'Otmica', `title_de` = 'Entführung', `title_fr` = 'Enlèvement', `title_es` = 'Secuestro' WHERE `code` = 'NKZ-912';
UPDATE `doj_laws` SET `title_hr` = 'Nezakonito lišavanje slobode', `title_de` = 'Freiheitsberaubung', `title_fr` = 'Séquestration', `title_es` = 'Privación ilegal de libertad' WHERE `code` = 'NKZ-913';
UPDATE `doj_laws` SET `title_hr` = 'Pokušaj ubojstva', `title_de` = 'Versuchter Mord', `title_fr` = 'Tentative de meurtre', `description_hr` = 'Pokušaj usmrtiti drugu osobu', `description_de` = 'Versuch, eine andere Person zu töten', `description_fr` = 'Tentative de tuer une autre personne', `title_es` = 'Tentativa de homicidio', `description_es` = 'Tentativa de matar a otra persona' WHERE `code` = 'NKZ-904';
UPDATE `doj_laws` SET `title_hr` = 'Zloporaba službenog položaja', `title_de` = 'Amtsmissbrauch', `title_fr` = 'Abus d''autorité', `description_hr` = 'Zloporaba službenog položaja u osobnu korist', `description_de` = 'Missbrauch der Amtsstellung zum persönlichen Vorteil', `description_fr` = 'Abus de fonction pour gain personnel', `title_es` = 'Abuso de autoridad', `description_es` = 'Abuso del cargo oficial en beneficio propio' WHERE `code` = 'NKZ-806';
UPDATE `doj_laws` SET `title_hr` = 'Podmićivanje službene osobe', `title_de` = 'Bestechung einer Amtsperson', `title_fr` = 'Corruption d''un agent public', `description_hr` = 'Ponuda mita službenoj osobi', `description_de` = 'Anbieten eines Bestechungsgeldes an eine Amtsperson', `description_fr` = 'Offre de pot-de-vin à un agent public', `title_es` = 'Soborno a agente público', `description_es` = 'Oferta de soborno a un agente público' WHERE `code` = 'NKZ-807';
UPDATE `doj_laws` SET `title_hr` = 'Primanje mita', `title_de` = 'Annahme eines Bestechungsgeldes', `title_fr` = 'Acceptation de pot-de-vin', `description_hr` = 'Primanje mita od strane službene osobe', `description_de` = 'Annahme eines Bestechungsgeldes durch eine Amtsperson', `description_fr` = 'Acceptation d''un pot-de-vin par un agent public', `title_es` = 'Aceptación de soborno', `description_es` = 'Aceptación de soborno por un agente público' WHERE `code` = 'NKZ-808';


-- Verify
SELECT COUNT(*) AS categories_i18n FROM doj_law_categories WHERE title_hr IS NOT NULL AND title_es IS NOT NULL;
SELECT COUNT(*) AS laws_i18n FROM doj_laws WHERE title_hr IS NOT NULL AND title_es IS NOT NULL;
