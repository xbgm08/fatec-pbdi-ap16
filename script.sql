-- 1 Introdução
-- 1.1 Escreva um cursor que exiba as variáveis rank e youtuber de toda tupla que tiver
-- video_count pelo menos igual a 1000 e cuja category seja igual a Sports ou Music.
DO $$
DECLARE
    cur_rank_youtubers CURSOR FOR
        SELECT * FROM tb_top_youtubers;
    tupla RECORD;
BEGIN
    OPEN cur_rank_youtubers;

    LOOP
        FETCH cur_rank_youtubers INTO tupla;

        EXIT WHEN NOT FOUND;

        IF tupla.video_count >= 1000 AND (tupla.category = 'Sports' OR tupla.category = 'Music') THEN
            RAISE NOTICE 'Rank: % - Youtuber: %', tupla.rank, tupla.youtuber;
        END IF;
    END LOOP;
    CLOSE cur_rank_youtubers;
END;
$$

-- 1.2 Escreva um cursor que exibe todos os nomes dos youtubers em ordem reversa. Para tal
-- - O SELECT deverá ordenar em ordem não reversa
-- - O Cursor deverá ser movido para a última tupla
-- - Os dados deverão ser exibidos de baixo para cima
DO $$
DECLARE
    cur_youtubers SCROLL CURSOR FOR
        SELECT * FROM tb_top_youtubers;
    tupla RECORD;
BEGIN
    OPEN cur_youtubers;

    LOOP
        FETCH cur_youtubers INTO tupla;

        EXIT WHEN NOT FOUND;
    END LOOP;

    LOOP
        FETCH BACKWARD FROM cur_youtubers INTO tupla;

        EXIT WHEN NOT FOUND;

        RAISE NOTICE 'Youtuber: %', tupla.youtuber;
    END LOOP;

    CLOSE cur_youtubers;
END;
$$

-- 1.3 Faça uma pesquisa sobre o anti-pattern chamado RBAR - Row By Agonizing Row.
-- Explique com suas palavras do que se trata.