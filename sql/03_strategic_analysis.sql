-- =====================================================================
-- Chapter 3 - Strategic analysis and market gaps
-- =====================================================================

-- 3.1 Dispersion of ratings: average vs. max and min per drug.
-- Finding: widely used antidepressants (Sertraline 7.08, Escitalopram 7.41,
-- Bupropion 7.46, Venlafaxine 6.74, Duloxetine 6.31 ...) all have
-- max = 10 and min = 1 -> the average hides strong polarization.
select
    f.nome_farmaco,
    avg(r.voto) as voto_medio,
    max(r.voto) as voto_massimo,
    min(r.voto) as voto_minimo
from farmaci f
join recensioni r on f.id_farmaco = r.id_farmaco
group by f.id_farmaco, f.nome_farmaco;


-- 3.2 Highest-rated drugs (niche "excellence" products).
-- Result: Dexbrompheniramine / pseudoephedrine 9.94, Rabeprazole 9.75,
-- Prevacid 9.73, Elocon 9.67, Aciphex 9.60 - all with small review volumes.
select
    f.nome_farmaco,
    avg(r.voto) as voto_medio,
    count(r.id_recensione) as totale_valutazioni
from farmaci f
join recensioni r on f.id_farmaco = r.id_farmaco
group by f.id_farmaco, f.nome_farmaco
order by voto_medio desc;


-- 3.3a High- vs low-quality ratings per condition.
-- case when turns every review into 1/0 and sum() counts them:
-- rating >= 7 -> high quality, rating <= 6 -> low quality.
select
    p.nome_patologia,
    sum(case when r.voto >= 7 then 1 else 0 end) as farmaci_alta_qualita,
    sum(case when r.voto <= 6 then 1 else 0 end) as farmaci_bassa_qualita
from patologie p
join recensioni r on p.id_patologia = r.id_patologia
group by p.id_patologia, p.nome_patologia
having farmaci_alta_qualita > 0
order by farmaci_alta_qualita desc, farmaci_bassa_qualita desc;


-- 3.3b Market gaps: conditions where high-quality ratings are absent
-- or fewer than low-quality ones (having filters AFTER aggregation).
select
    p.nome_patologia,
    sum(case when r.voto >= 7 then 1 else 0 end) as farmaci_alta_qualita,
    sum(case when r.voto <= 6 then 1 else 0 end) as farmaci_bassa_qualita
from patologie p
join recensioni r on p.id_patologia = r.id_patologia
group by p.id_patologia, p.nome_patologia
having farmaci_alta_qualita = 0
    or farmaci_alta_qualita < farmaci_bassa_qualita
order by farmaci_bassa_qualita desc, p.nome_patologia asc;
