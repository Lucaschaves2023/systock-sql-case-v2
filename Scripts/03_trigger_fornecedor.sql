-- DROP FUNCTION public.fn_gera_idfornecedor_produto();

CREATE OR REPLACE FUNCTION public.fn_gera_idfornecedor_produto()
 RETURNS trigger
 LANGUAGE plpgsql
AS $function$
BEGIN
    IF NEW.idfornecedor IS NULL THEN
        NEW.idfornecedor := nextval('public.seq_idfornecedor');

        INSERT INTO public.fornecedor (idfornecedor, razao_social)
        VALUES (NEW.idfornecedor, 'Fornecedor Automático ' || NEW.idfornecedor)
        ON CONFLICT (idfornecedor) DO NOTHING;
    END IF;

    RETURN NEW;
END;
$function$
;


create trigger trg_gera_idfornecedor before
insert
    on
    public.produtos_filial for each row execute function fn_gera_idfornecedor_produto();

BEGIN