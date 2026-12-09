-- Gera data/AAAA-MM.json do mês de ontem (Atlas do Grupo Fresh Food, tabela mix_dia).
-- Rodar com a ferramenta consultar_sql do Atlas; o resultado é uma linha com a coluna "j" (o JSON pronto).
with x as (
 select codigo_loja c, to_char(data,'YYYY-MM-DD') d,
  round(sum(valor)) v,
  round(sum(case when canal in ('ifood','app_99','outros_apps','entrega') then valor else 0 end)) dl,
  round(sum(bruto)) br, round(sum(paes)::numeric,1) pa, round(sum(principais)) pr,
  round(sum(bebidas)) be, round(sum(acompanhamentos)) ac, round(sum(adicionais)) ad, round(sum(sand30)) s30
 from mix_dia
 where data >= date_trunc('month', current_date - 1) and data < current_date
   and codigo_loja in ('6939','3925','4051','4114','9692','4201','8702','8063','9521','7950','7825','8490','9779','11283','10693','10895')
 group by 1,2)
select json_build_object('mes', to_char(current_date - 1,'YYYY-MM'), 'ate', max(d),
  'campos', json_build_array('v','dl','br','pa','pr','be','ac','ad','s30'),
  'dias', (select json_object_agg(d, lj) from (select d, json_object_agg(c, json_build_array(v,dl,br,pa,pr,be,ac,ad,s30)) lj from x group by d) t))::text as j
from x
