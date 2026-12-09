# Desafio de qualidade de venda

Painel das duplas de lojas (pedido da Amanda), publicado no GitHub Pages.

- `index.html`: o painel. As duplas e os nomes das lojas ficam no começo do script (`LOJAS` e `DUPLAS`).
- `data/AAAA-MM.json`: venda e mix por loja e dia do mês (campos v, dl, br, pa, pr, be, ac, ad, s30).
- `data/base.json`: ponto de partida de cada loja (01/09 a 30/11/2026).
- `data/index.json`: meses disponíveis e hora da última atualização.
- `atualizar.sql`: consulta do Atlas que gera o JSON do mês.

Atualização: tarefa agendada do Claude todo dia às 10h05 (horário de Brasília). Ela roda `atualizar.sql` no Atlas,
grava `data/AAAA-MM.json` do mês de ontem, atualiza `data/index.json` e faz o commit na branch `main`.

Indicadores: torque = bruto ÷ pães; bebida, acompanhamento, adicional e 30 cm = itens a cada 100 lanches (principais).
Empate (torque com 2 casas, demais com 1 casa) não dá ponto.
