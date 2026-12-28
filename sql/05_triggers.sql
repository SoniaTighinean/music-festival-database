-- Trigger DML la nivel de comanda: permite stergerea sponsorilor doar intre 08:00 si 13:59
CREATE OR REPLACE TRIGGER trg_secu_sponsori
BEFORE DELETE ON sponsor
BEGIN
    IF TO_CHAR(SYSDATE,'HH24') NOT BETWEEN '08' AND '13' THEN 
        RAISE_APPLICATION_ERROR(-20001, 'Securitate: Stergerea sponsorilor este permisa doar intre 08:00 si 14:00!');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Acces permis. Stergere efectuata' );
    END IF;
END;
/

SET SERVEROUTPUT ON ;
BEGIN 
    DELETE FROM contract_sponsorizare WHERE id_sponsor=5;
    
    DELETE FROM sponsor WHERE id_sponsor=5;
    ROLLBACK;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE(SQLERRM);
        ROLLBACK;
END;
/

-- Trigger DML la nivel de linie: actualizeaza stocul disponibil la vanzarea unui bilet

CREATE OR REPLACE TRIGGER trg_actualizare_stoc
BEFORE INSERT ON bilet 
FOR EACH ROW
DECLARE
    v_stoc_curent NUMBER;
BEGIN 
    SELECT cantitate_disponibila INTO v_stoc_curent
    FROM tip_bilet 
    WHERE id_tip_bilet = :NEW.id_tip_bilet;
    
    IF v_stoc_curent <= 0 THEN
        RAISE_APPLICATION_ERROR(-20002, 'Eroare: Stoc epuizat!');
    ELSE 
        UPDATE tip_bilet
        SET cantitate_disponibila = cantitate_disponibila - 1
        WHERE id_tip_bilet = :NEW.id_tip_bilet;
    END IF;
END;
/

SET SERVEROUTPUT ON;
BEGIN 
    FOR r IN (SELECT cantitate_disponibila FROM tip_bilet WHERE id_tip_bilet = 1) LOOP
        DBMS_OUTPUT.PUT_LINE('Stoc Initial: ' || r.cantitate_disponibila);
    END LOOP;
    
    INSERT INTO bilet VALUES (888, 1, 1, 'SERIE-TEST', SYSDATE, 'VALID', 'QR_TEST');
    
    FOR r IN (SELECT cantitate_disponibila FROM tip_bilet WHERE id_tip_bilet = 1) LOOP
        DBMS_OUTPUT.PUT_LINE('Stoc Final: ' || r.cantitate_disponibila);
    END LOOP;
    
    ROLLBACK;
END;
/

-- Trigger DDL: interzice stergerea (DROP) obiectelor din schema
CREATE OR REPLACE TRIGGER trg_fara_drop
BEFORE DROP ON SCHEMA
BEGIN 
    RAISE_APPLICATION_ERROR(-20003, 'Eroare: Este interzisa stergerea tabelelor din aceasta baza de date!');
END;
/

BEGIN 
    EXECUTE IMMEDIATE 'DROP TABLE client';
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Incercare esuata! Trigger-ul a blocat stergerea.');
        DBMS_OUTPUT.PUT_LINE('Mesaj eroare: ' || SQLERRM);
END;
/
