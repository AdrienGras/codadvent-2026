-- Jour 5 — Un classement sous influence
-- Pour chaque atelier, les 3 meilleurs elfes par total_score décroissant.
-- Colonnes attendues, dans cet ordre :
--   workshop, elf_name, total_score, last_production_date
--
-- Schéma : elves, productions, production_dates, toy_types (voir `make schema`).

-- 1. Agréger d'abord, par elfe : 1 938 productions → 150 lignes.
--    production_dates est jointe par sa clé primaire (recherche directe).
WITH scores AS (
    SELECT
        p.elf_id,
        SUM(p.quantity * p.quality_score) AS total_score,
        MAX(pd.produced_at)               AS last_production_date
    FROM productions p
    JOIN production_dates pd ON pd.production_id = p.id
    GROUP BY p.elf_id
),
-- 2. Joindre elves seulement sur les 150 lignes agrégées, puis classer
--    les elfes de chaque atelier.
ranked AS (
    SELECT
        e.workshop,
        e.name AS elf_name,
        s.total_score,
        s.last_production_date,
        ROW_NUMBER() OVER (PARTITION BY e.workshop ORDER BY s.total_score DESC) AS rang
    FROM scores s
    JOIN elves e ON e.id = s.elf_id
)
-- 3. Garder le podium ; trier sur le rang déjà calculé.
SELECT workshop, elf_name, total_score, last_production_date
FROM ranked
WHERE rang <= 3
ORDER BY workshop, rang;
