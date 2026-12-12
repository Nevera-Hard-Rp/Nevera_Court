-- nevera_court | 05_seed_laws_es.sql
-- Populate title_es (+ description_es where needed) for categories and NKZ laws
-- Prerequisites: 01 (with title_es columns OR migrate_law_es.sql), 02, preferably 03
SET NAMES utf8mb4;

-- ------------------------------------------------------------
-- Categories (9) — ES
-- ------------------------------------------------------------
UPDATE `doj_law_categories` SET `title_es` = 'Infracciones de tráfico', `description_es` = 'Infracciones de tráfico y violaciones de las normas de vehículos' WHERE `id` = 1;
UPDATE `doj_law_categories` SET `title_es` = 'Agresión y violencia', `description_es` = 'Agresiones físicas y amenazas' WHERE `id` = 2;
UPDATE `doj_law_categories` SET `title_es` = 'Robo y atraco', `description_es` = 'Robo y atraco de bienes ajenos' WHERE `id` = 3;
UPDATE `doj_law_categories` SET `title_es` = 'Armas y explosivos', `description_es` = 'Posesión ilegal de armas y explosivos' WHERE `id` = 4;
UPDATE `doj_law_categories` SET `title_es` = 'Drogas', `description_es` = 'Sustancias controladas' WHERE `id` = 5;
UPDATE `doj_law_categories` SET `title_es` = 'Orden público', `description_es` = 'Alteración del orden público' WHERE `id` = 6;
UPDATE `doj_law_categories` SET `title_es` = 'Delitos contra la propiedad', `description_es` = 'Vandalismo, fraude e incendio doloso' WHERE `id` = 7;
UPDATE `doj_law_categories` SET `title_es` = 'Abuso de autoridad / faltas funcionales', `description_es` = 'Desacato, resistencia a la detención y soborno' WHERE `id` = 8;
UPDATE `doj_law_categories` SET `title_es` = 'Delitos graves', `description_es` = 'Homicidio, secuestro y extorsión' WHERE `id` = 9;

-- ------------------------------------------------------------
-- Laws (93) — ES titles (+ descriptions where set in 03)
-- ------------------------------------------------------------
UPDATE `doj_laws` SET `title_es` = 'Exceso de velocidad hasta 16 km/h por encima del límite' WHERE `code` = 'NKZ-101';
UPDATE `doj_laws` SET `title_es` = 'Exceso de velocidad de 16 a 32 km/h por encima del límite' WHERE `code` = 'NKZ-102';
UPDATE `doj_laws` SET `title_es` = 'Exceso de velocidad de 32 a 48 km/h por encima del límite' WHERE `code` = 'NKZ-103';
UPDATE `doj_laws` SET `title_es` = 'Exceso de velocidad de 48 a 80 km/h por encima del límite' WHERE `code` = 'NKZ-104';
UPDATE `doj_laws` SET `title_es` = 'Exceso de velocidad de más de 80 km/h por encima del límite' WHERE `code` = 'NKZ-105';
UPDATE `doj_laws` SET `title_es` = 'Conducción bajo los efectos del alcohol — tasa inferior a 0,05 %' WHERE `code` = 'NKZ-111';
UPDATE `doj_laws` SET `title_es` = 'Conducción bajo los efectos del alcohol — tasa de 0,05 a 0,10 %' WHERE `code` = 'NKZ-112';
UPDATE `doj_laws` SET `title_es` = 'Conducción bajo los efectos del alcohol — tasa de 0,10 a 0,15 %' WHERE `code` = 'NKZ-113';
UPDATE `doj_laws` SET `title_es` = 'Conducción bajo los efectos del alcohol — tasa superior a 0,15 %' WHERE `code` = 'NKZ-114';
UPDATE `doj_laws` SET `title_es` = 'Negativa a someterse a la prueba de alcoholemia' WHERE `code` = 'NKZ-115';
UPDATE `doj_laws` SET `title_es` = 'Conducción bajo los efectos de estupefacientes' WHERE `code` = 'NKZ-116';
UPDATE `doj_laws` SET `title_es` = 'No uso del cinturón de seguridad' WHERE `code` = 'NKZ-121';
UPDATE `doj_laws` SET `title_es` = 'Uso del teléfono móvil durante la conducción' WHERE `code` = 'NKZ-122';
UPDATE `doj_laws` SET `title_es` = 'No uso del casco de protección' WHERE `code` = 'NKZ-123';
UPDATE `doj_laws` SET `title_es` = 'Sistema de retención infantil no conforme en el vehículo' WHERE `code` = 'NKZ-124';
UPDATE `doj_laws` SET `title_es` = 'Salto de semáforo en rojo' WHERE `code` = 'NKZ-131';
UPDATE `doj_laws` SET `title_es` = 'Salto de semáforo en rojo — circunstancias peligrosas' WHERE `code` = 'NKZ-132';
UPDATE `doj_laws` SET `title_es` = 'Incumplimiento de la señal de stop' WHERE `code` = 'NKZ-133';
UPDATE `doj_laws` SET `title_es` = 'Incumplimiento de una señal de tráfico' WHERE `code` = 'NKZ-134';
UPDATE `doj_laws` SET `title_es` = 'Estacionamiento indebido' WHERE `code` = 'NKZ-135';
UPDATE `doj_laws` SET `title_es` = 'Circulación en sentido contrario en autopista' WHERE `code` = 'NKZ-141';
UPDATE `doj_laws` SET `title_es` = 'Circulación en sentido contrario' WHERE `code` = 'NKZ-142';
UPDATE `doj_laws` SET `title_es` = 'Detención en autopista' WHERE `code` = 'NKZ-143';
UPDATE `doj_laws` SET `title_es` = 'Adelantamiento irregular en autopista' WHERE `code` = 'NKZ-144';
UPDATE `doj_laws` SET `title_es` = 'Conducción sin permiso de conducir' WHERE `code` = 'NKZ-151';
UPDATE `doj_laws` SET `title_es` = 'Conducción con permiso suspendido' WHERE `code` = 'NKZ-152';
UPDATE `doj_laws` SET `title_es` = 'Adelantamiento irregular' WHERE `code` = 'NKZ-153';
UPDATE `doj_laws` SET `title_es` = 'Conducción imprudente y peligrosa' WHERE `code` = 'NKZ-154';
UPDATE `doj_laws` SET `title_es` = 'Conducción de un vehículo no matriculado' WHERE `code` = 'NKZ-155';
UPDATE `doj_laws` SET `title_es` = 'Conducción con permiso de conducir caducado' WHERE `code` = 'NKZ-156';
UPDATE `doj_laws` SET `title_es` = 'Amenazas' WHERE `code` = 'NKZ-201';
UPDATE `doj_laws` SET `title_es` = 'Lesiones corporales' WHERE `code` = 'NKZ-202';
UPDATE `doj_laws` SET `title_es` = 'Lesiones corporales graves' WHERE `code` = 'NKZ-203';
UPDATE `doj_laws` SET `title_es` = 'Agresión a agente de la autoridad' WHERE `code` = 'NKZ-204';
UPDATE `doj_laws` SET `title_es` = 'Agresión a agente de la autoridad con arma' WHERE `code` = 'NKZ-205';
UPDATE `doj_laws` SET `title_es` = 'Hurto menor (menos de 200 USD)' WHERE `code` = 'NKZ-301';
UPDATE `doj_laws` SET `title_es` = 'Hurto (200–2000 USD)' WHERE `code` = 'NKZ-302';
UPDATE `doj_laws` SET `title_es` = 'Hurto agravado' WHERE `code` = 'NKZ-303';
UPDATE `doj_laws` SET `title_es` = 'Robo de vehículo' WHERE `code` = 'NKZ-304';
UPDATE `doj_laws` SET `title_es` = 'Atraco a un comercio' WHERE `code` = 'NKZ-305';
UPDATE `doj_laws` SET `title_es` = 'Atraco a mano armada' WHERE `code` = 'NKZ-306';
UPDATE `doj_laws` SET `title_es` = 'Atraco a joyería' WHERE `code` = 'NKZ-307';
UPDATE `doj_laws` SET `title_es` = 'Atraco a banco' WHERE `code` = 'NKZ-308';
UPDATE `doj_laws` SET `title_es` = 'Allanamiento de morada' WHERE `code` = 'NKZ-311';
UPDATE `doj_laws` SET `title_es` = 'Robo con fuerza' WHERE `code` = 'NKZ-312';
UPDATE `doj_laws` SET `title_es` = 'Robo con fuerza en domicilio' WHERE `code` = 'NKZ-313';
UPDATE `doj_laws` SET `title_es` = 'Robo con fuerza con arma' WHERE `code` = 'NKZ-314';
UPDATE `doj_laws` SET `title_es` = 'Posesión de arma blanca' WHERE `code` = 'NKZ-401';
UPDATE `doj_laws` SET `title_es` = 'Posesión de arma de fuego ilegal' WHERE `code` = 'NKZ-402';
UPDATE `doj_laws` SET `title_es` = 'Porte de arma de fuego ilegal' WHERE `code` = 'NKZ-403';
UPDATE `doj_laws` SET `title_es` = 'Posesión de arma automática' WHERE `code` = 'NKZ-404';
UPDATE `doj_laws` SET `title_es` = 'Tráfico de armas' WHERE `code` = 'NKZ-405';
UPDATE `doj_laws` SET `title_es` = 'Posesión de explosivos' WHERE `code` = 'NKZ-406';
UPDATE `doj_laws` SET `title_es` = 'Posesión de marihuana (menos de 5 g)' WHERE `code` = 'NKZ-501';
UPDATE `doj_laws` SET `title_es` = 'Posesión de drogas — pequeña cantidad' WHERE `code` = 'NKZ-502';
UPDATE `doj_laws` SET `title_es` = 'Posesión de drogas — cantidad media' WHERE `code` = 'NKZ-503';
UPDATE `doj_laws` SET `title_es` = 'Posesión de drogas — gran cantidad' WHERE `code` = 'NKZ-504';
UPDATE `doj_laws` SET `title_es` = 'Cultivo de marihuana' WHERE `code` = 'NKZ-511';
UPDATE `doj_laws` SET `title_es` = 'Fabricación de estupefacientes' WHERE `code` = 'NKZ-512';
UPDATE `doj_laws` SET `title_es` = 'Tráfico de estupefacientes' WHERE `code` = 'NKZ-513';
UPDATE `doj_laws` SET `title_es` = 'Tráfico organizado de estupefacientes' WHERE `code` = 'NKZ-514';
UPDATE `doj_laws` SET `title_es` = 'Injurias públicas / expresiones indecorosas' WHERE `code` = 'NKZ-601';
UPDATE `doj_laws` SET `title_es` = 'Insulto verbal' WHERE `code` = 'NKZ-602';
UPDATE `doj_laws` SET `title_es` = 'Alteración del orden público' WHERE `code` = 'NKZ-603';
UPDATE `doj_laws` SET `title_es` = 'Reyerta en la vía pública' WHERE `code` = 'NKZ-604';
UPDATE `doj_laws` SET `title_es` = 'Denuncia falsa' WHERE `code` = 'NKZ-605';
UPDATE `doj_laws` SET `title_es` = 'Grafiti' WHERE `code` = 'NKZ-701';
UPDATE `doj_laws` SET `title_es` = 'Daños menores a la propiedad' WHERE `code` = 'NKZ-702';
UPDATE `doj_laws` SET `title_es` = 'Daños graves a la propiedad' WHERE `code` = 'NKZ-703';
UPDATE `doj_laws` SET `title_es` = 'Daños a bienes públicos' WHERE `code` = 'NKZ-704';
UPDATE `doj_laws` SET `title_es` = 'Incendio doloso' WHERE `code` = 'NKZ-705';
UPDATE `doj_laws` SET `title_es` = 'Estafa' WHERE `code` = 'NKZ-711';
UPDATE `doj_laws` SET `title_es` = 'Falsificación' WHERE `code` = 'NKZ-712';
UPDATE `doj_laws` SET `title_es` = 'Huida de la policía en vehículo' WHERE `code` = 'NKZ-801';
UPDATE `doj_laws` SET `title_es` = 'Huida de la policía a pie' WHERE `code` = 'NKZ-802';
UPDATE `doj_laws` SET `title_es` = 'Incumplimiento de una orden legítima' WHERE `code` = 'NKZ-803';
UPDATE `doj_laws` SET `title_es` = 'Obstrucción a la justicia' WHERE `code` = 'NKZ-804';
UPDATE `doj_laws` SET `title_es` = 'Resistencia a la detención' WHERE `code` = 'NKZ-805';
UPDATE `doj_laws` SET `title_es` = 'Desacato al tribunal — verbal' WHERE `code` = 'NKZ-811';
UPDATE `doj_laws` SET `title_es` = 'Perturbación de la audiencia' WHERE `code` = 'NKZ-812';
UPDATE `doj_laws` SET `title_es` = 'Incomparecencia ante el tribunal' WHERE `code` = 'NKZ-813';
UPDATE `doj_laws` SET `title_es` = 'Desacato al tribunal — grave' WHERE `code` = 'NKZ-814';
UPDATE `doj_laws` SET `title_es` = 'Amenazas a un juez o abogado' WHERE `code` = 'NKZ-815';
UPDATE `doj_laws` SET `title_es` = 'Tentativa de homicidio' WHERE `code` = 'NKZ-901';
UPDATE `doj_laws` SET `title_es` = 'Homicidio (segundo grado)' WHERE `code` = 'NKZ-902';
UPDATE `doj_laws` SET `title_es` = 'Homicidio (primer grado)' WHERE `code` = 'NKZ-903';
UPDATE `doj_laws` SET `title_es` = 'Extorsión' WHERE `code` = 'NKZ-911';
UPDATE `doj_laws` SET `title_es` = 'Secuestro' WHERE `code` = 'NKZ-912';
UPDATE `doj_laws` SET `title_es` = 'Privación ilegal de libertad' WHERE `code` = 'NKZ-913';
UPDATE `doj_laws` SET `title_es` = 'Tentativa de homicidio', `description_es` = 'Tentativa de matar a otra persona' WHERE `code` = 'NKZ-904';
UPDATE `doj_laws` SET `title_es` = 'Abuso de autoridad', `description_es` = 'Abuso del cargo oficial en beneficio propio' WHERE `code` = 'NKZ-806';
UPDATE `doj_laws` SET `title_es` = 'Soborno a agente público', `description_es` = 'Oferta de soborno a un agente público' WHERE `code` = 'NKZ-807';
UPDATE `doj_laws` SET `title_es` = 'Aceptación de soborno', `description_es` = 'Aceptación de soborno por un agente público' WHERE `code` = 'NKZ-808';

-- Verify
SELECT COUNT(*) AS categories_es FROM doj_law_categories WHERE title_es IS NOT NULL;
SELECT COUNT(*) AS laws_es FROM doj_laws WHERE title_es IS NOT NULL;
