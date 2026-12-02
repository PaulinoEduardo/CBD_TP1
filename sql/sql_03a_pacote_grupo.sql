SET SERVEROUTPUT ON;

CREATE OR REPLACE PACKAGE PKG_MONITORIZACAO IS
    e_parametro_invalido EXCEPTION;

    FUNCTION Valor_Acumulado(p_id_adjudicante   IN NUMBER,
                             p_id_adjudicatario IN NUMBER,
                             p_anos             IN NUMBER) RETURN NUMBER;

    PROCEDURE Relatorio_Concentracao(p_id_adjudicante IN NUMBER);

    PROCEDURE Gerar_Alertas(p_anos IN NUMBER);
END PKG_MONITORIZACAO;
/
