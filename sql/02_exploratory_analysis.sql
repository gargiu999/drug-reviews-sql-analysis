-- =====================================================================
-- Chapter 2 - Exploratory analysis
-- =====================================================================

-- 2.1 Number of reviews per medical condition (most to least reviewed)
-- Result: Birth Control 9,648 reviews, Depression 3,095, Pain 2,100 ...
select
    p.nome_patologia,
    count(r.id_recensione) as totale_recensioni
from patologie p
join recensioni r on p.id_patologia = r.id_patologia
group by p.id_patologia, p.nome_patologia
order by totale_recensioni desc;


-- 2.3 Relevance threshold: keep only drugs with more than 50 reviews,
-- so that averages are not distorted by a handful of ratings.
select
    f.nome_farmaco,
    count(r.id_recensione) as numero_recensioni,
    avg(r.voto) as media_voti
from farmaci f
join recensioni r on f.id_farmaco = r.id_farmaco
group by f.id_farmaco, f.nome_farmaco
having count(r.id_recensione) > 50
order by numero_recensioni desc;
