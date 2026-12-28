-- Pachet pentru gestiunea operatiunilor festivalului (functii, proceduri, tipuri de date)
CREATE OR REPLACE PACKAGE pachet_gestiune_festival AS

    TYPE rec_detaliu_vanzare IS RECORD (
        nume_client_complet VARCHAR2(150),
        serie_bilet         VARCHAR2(50),
        tip_bilet           VARCHAR2(50),
        pret_bilet          NUMBER
    );

    TYPE t_lista_vanzari IS TABLE OF rec_detaliu_vanzare INDEX BY PLS_INTEGER;

    FUNCTION get_valoare_achizitii_client(p_id_client NUMBER) RETURN NUMBER;

    FUNCTION get_stoc_ramas(p_denumire_tip VARCHAR2) RETURN NUMBER;

    PROCEDURE adauga_client(
        p_nume          VARCHAR2, 
        p_prenume       VARCHAR2, 
        p_email         VARCHAR2, 
        p_telefon       VARCHAR2,
        p_data_nasterii DATE,
        p_tara          VARCHAR2
    );

    PROCEDURE raport_vanzari_tip(p_denumire_tip VARCHAR2);

END pachet_gestiune_festival;
/ 
CREATE OR REPLACE PACKAGE BODY pachet_gestiune_festival AS

    FUNCTION get_valoare_achizitii_client(p_id_client NUMBER) RETURN NUMBER IS
        v_total NUMBER := 0;
    BEGIN
        SELECT SUM(tb.pret)
        INTO v_total
        FROM bilet b
        JOIN tip_bilet tb ON b.id_tip_bilet = tb.id_tip_bilet
        WHERE b.id_client = p_id_client AND b.status = 'VALID';

        RETURN NVL(v_total, 0);
    EXCEPTION
        WHEN OTHERS THEN RETURN 0;
    END get_valoare_achizitii_client;

    FUNCTION get_stoc_ramas(p_denumire_tip VARCHAR2) RETURN NUMBER IS
        v_stoc NUMBER := 0;
    BEGIN
        SELECT cantitate_disponibila
        INTO v_stoc
        FROM tip_bilet
        WHERE UPPER(denumire) LIKE UPPER('%' || p_denumire_tip || '%')
        AND ROWNUM = 1;

        RETURN v_stoc;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN RETURN -1;
        WHEN OTHERS THEN RETURN 0;
    END get_stoc_ramas;

    PROCEDURE adauga_client(
        p_nume VARCHAR2, p_prenume VARCHAR2, p_email VARCHAR2, 
        p_telefon VARCHAR2, p_data_nasterii DATE, p_tara VARCHAR2
    ) IS
        v_id_nou NUMBER;
    BEGIN
        SELECT NVL(MAX(id_client), 0) + 1 INTO v_id_nou FROM client;

        INSERT INTO client (id_client, nume, prenume, email, telefon, data_nasterii, data_inregistrare, tara, status)
        VALUES (v_id_nou, p_nume, p_prenume, p_email, p_telefon, p_data_nasterii, SYSDATE, p_tara, 'ACTIV');

        DBMS_OUTPUT.PUT_LINE('Succes: Clientul ' || p_nume || ' ' || p_prenume || ' a fost adaugat cu ID ' || v_id_nou);
        COMMIT;
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN DBMS_OUTPUT.PUT_LINE('Eroare: Email existent!');
        WHEN OTHERS THEN DBMS_OUTPUT.PUT_LINE('Eroare: ' || SQLERRM);
    END adauga_client;


    PROCEDURE raport_vanzari_tip(p_denumire_tip VARCHAR2) IS
        v_lista_mea t_lista_vanzari;
        v_idx PLS_INTEGER := 1;
    BEGIN
        DBMS_OUTPUT.PUT_LINE('RAPORT BILETE TIP: ' || UPPER(p_denumire_tip) );

        FOR r IN (
            SELECT c.nume || ' ' || c.prenume AS nume_intreg, b.serie_bilet, tb.denumire, tb.pret
            FROM client c
            JOIN bilet b ON c.id_client = b.id_client
            JOIN tip_bilet tb ON b.id_tip_bilet = tb.id_tip_bilet
            WHERE UPPER(tb.denumire) LIKE UPPER('%' || p_denumire_tip || '%')
        ) LOOP
            v_lista_mea(v_idx).nume_client_complet := r.nume_intreg;
            v_lista_mea(v_idx).serie_bilet         := r.serie_bilet;
            v_lista_mea(v_idx).tip_bilet           := r.denumire;
            v_lista_mea(v_idx).pret_bilet          := r.pret;
            v_idx := v_idx + 1;
        END LOOP;

        IF v_lista_mea.COUNT = 0 THEN
            DBMS_OUTPUT.PUT_LINE('Nu s-au gasit bilete.');
        ELSE
            FOR i IN 1 .. v_lista_mea.COUNT LOOP
                DBMS_OUTPUT.PUT_LINE('Bilet: ' || v_lista_mea(i).serie_bilet || 
                                     ' | Pret: ' || v_lista_mea(i).pret_bilet || ' RON' ||
                                     ' | Client: ' || v_lista_mea(i).nume_client_complet);
            END LOOP;
        END IF;
    END raport_vanzari_tip;

END pachet_gestiune_festival;
/
SET SERVEROUTPUT ON;
DECLARE
    v_total NUMBER;
    v_stoc  NUMBER;
BEGIN

    pachet_gestiune_festival.adauga_client('James', 'Smith', 'james@example.com', '0712345678', TO_DATE('15-03-1995', 'DD-MM-YYYY'), 'SUA');

    v_total := pachet_gestiune_festival.get_valoare_achizitii_client(1);
    DBMS_OUTPUT.PUT_LINE('Clientul cu ID=1 a cheltuit: ' || v_total || ' RON');

    v_stoc := pachet_gestiune_festival.get_stoc_ramas('VIP');
    DBMS_OUTPUT.PUT_LINE('Stoc ramas bilete VIP: ' || v_stoc);

    pachet_gestiune_festival.raport_vanzari_tip('VIP');
    
    ROLLBACK;
    DELETE FROM client WHERE email = 'james@example.com';
    COMMIT;
END;
/
