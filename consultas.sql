/*CONSULTA DE PRAZOS DA VISTORIA*/

SELECT credenciado_vistoria,
		round(avg(DATEDIFF(retorno_vistoria, pedido_vistoria)), 1) AS prazo_media,
        count(datediff(retorno_vistoria, pedido_vistoria)) as prazo_cont from clientes
        group by credenciado_vistoria
        order by prazo_media desc;


/*CONSULTA DE TIPOS DE PROGRAMA, VALOR POR AGENCIA*/


SELECT count(*) qtde, sum(valor_financiamento) as total_financiado, programa, agencia from clientes
GROUP BY programa, agencia
order by qtde desc, total_financiado desc;


/*CLIENTES COM VALOR DE FINANCIAMENTO ACIMA DA MEDIA*/

SELECT nome, programa, valor_financiamento from clientes
WHERE valor_financiamento > (SELECT avg(valor_financiamento) from clientes)
order by valor_financiamento DESC;


/*CRIANDO UM VIEW*/

CREATE OR REPLACE VIEW vw_fin_por_faixa AS
SELECT CASE when valor_financiamento is null then 'Sem valor' WHEN valor_financiamento <= 200000 then '1 - Até 200mil' when valor_financiamento <= 400000 then '2 - Até 400mil'
when valor_financiamento > 400000 then '3 - Acima 400mil' else 'Sem Valor' END as faixa,
count(*) as contagem,
sum(valor_financiamento) as somatoria
from clientes
group by faixa;



/*FUNÇÕES DE JANELA*/

SELECT nome, programa, valor_financiamento,
	ROUND( AVG(valor_financiamento) OVER (PARTITION BY programa), 2) AS media_programa,
    RANK() OVER (PARTITION BY programa ORDER BY valor_financiamento DESC) AS posicao
FROM clientes
ORDER BY programa, posicao;




/*OBTENDO OS 3 MAIORES FINANCIAMENTOS POR PROGRAMA*/

/*OBS: A FUNÇÃO ROW_NUMBER() RETORNA UM NÚMERO SEQUENCIAL PARA CADA LINHA DENTRO DE UMA PARTIÇÃO DE RESULTADOS, COMEÇANDO EM 1 PARA A PRIMEIRA LINHA DE CADA PARTIÇÃO.*/

WITH maior_financiamento AS (
	SELECT nome, programa, valor_financiamento,
    ROW_NUMBER() OVER (PARTITION BY programa ORDER BY valor_financiamento DESC) AS posicao
    FROM clientes
)

SELECT nome, programa, valor_financiamento, posicao FROM maior_financiamento 
WHERE posicao <=3
ORDER BY programa, posicao;