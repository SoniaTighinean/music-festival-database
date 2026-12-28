-- Functie pentru obtinerea datei concertului unui artist intr-o editie

CREATE OR REPLACE FUNCTION get_data_concert_artist(
    p_nume_artist VARCHAR2, 
    p_nume_editie VARCHAR2
) RETURN VARCHAR2 
IS
    v_data_concert VARCHAR2(50);
BEGIN

    SELECT TO_CHAR(c.data_ora_inceput, 'DD-MM-YYYY HH24:MI')
    INTO v_data_concert
    FROM concert c
    JOIN artist a ON c.id_artist = a.id_artist
    JOIN editie e ON c.id_editie = e.id_editie
    WHERE UPPER(a.nume) = UPPER(p_nume_artist)
      AND UPPER(e.nume) = UPPER(p_nume_editie);

    RETURN 'Concertul are loc pe: ' || v_data_concert;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN 'Eroare: Artistul ' || p_nume_artist || ' nu canta la editia ' || p_nume_editie;
    WHEN TOO_MANY_ROWS THEN
        RETURN 'Eroare: Artistul ' || p_nume_artist || ' are mai multe concerte in aceeasi editie!';
    WHEN OTHERS THEN
        RETURN 'Eroare: ' || SQLERRM;
END get_data_concert_artist;
/

SET SERVEROUTPUT ON;

BEGIN
    DBMS_OUTPUT.PUT_LINE(get_data_concert_artist('Inna', 'Festival 2025'));

    DBMS_OUTPUT.PUT_LINE(get_data_concert_artist('Michael Jackson', 'Festival 2025'));

    INSERT INTO concert VALUES (6, 5, 3, 2,TO_DATE('08-08-2025 20:00', 'DD-MM-YYYY HH24:MI'),TO_DATE('08-08-2025 22:00', 'DD-MM-YYYY HH24:MI'), 'PROGRAMAT');
    DBMS_OUTPUT.PUT_LINE(get_data_concert_artist('Inna', 'Festival 2025'));

    ROLLBACK;
END;
/

-- Procedura pentru validarea accesului la concert (exceptii definite de utilizator)
CREATE OR REPLACE PROCEDURE valideaza_acces_concert ( 
    p_email_client IN VARCHAR2,
    p_id_concert IN NUMBER
) IS 
    v_id_bilet bilet.id_bilet%TYPE;
    v_status_bilet bilet.status%TYPE;
    v_data_nasterii client.data_nasterii%TYPE;
    v_varsta NUMBER;
    
    exc_client_minor EXCEPTION;
    exc_bilet_nevalid EXCEPTION;
    
BEGIN

    SELECT b.id_bilet, b.status, c.data_nasterii
    INTO v_id_bilet, v_status_bilet, v_data_nasterii
    FROM client c 
    JOIN bilet b ON c.id_client=b.id_client
    JOIN tip_bilet tb ON tb.id_tip_bilet=b.id_tip_bilet
    JOIN editie e ON e.id_editie=tb.id_editie
    JOIN concert co ON co.id_editie=e.id_editie
    WHERE c.email=p_email_client AND co.id_concert=p_id_concert
      AND tb.denumire NOT LIKE '%Camping%'
    ORDER BY CASE WHEN b.status = 'VALID' THEN 0 ELSE 1 END, b.id_bilet
    FETCH FIRST 1 ROWS ONLY;
    
    v_varsta :=TRUNC(MONTHS_BETWEEN(SYSDATE, v_data_nasterii)/12);
    
    IF v_varsta < 18 THEN 
        RAISE exc_client_minor;
    END IF;
    
    IF v_status_bilet IN ('FOLOSIT', 'ANULAT') THEN 
        RAISE exc_bilet_nevalid;
    END IF;
    
    UPDATE bilet
    SET status= 'FOLOSIT'
    WHERE id_bilet = v_id_bilet;
    
    COMMIT;
    
    DBMS_OUTPUT.PUT_LINE('Succes : Acces permis pentru clientul' || p_email_client );
    
EXCEPTION 
    WHEN exc_client_minor THEN 
        DBMS_OUTPUT.PUT_LINE('Refuzat: Acces interzis . Clientul este minor ( ' || v_varsta || ' ani)');
    WHEN exc_bilet_nevalid THEN 
        DBMS_OUTPUT.PUT_LINE('Refuzat: Acces interzis . Biletul nu e vaild ( Status bilet : ' || v_status_bilet || ' )') ;
    WHEN NO_DATA_FOUND THEN 
        DBMS_OUTPUT.PUT_LINE('Eroare: Nu s-a gasit niciun bilet asociat acestui client pentru editia concertului specificat.');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Eroare: ' || SQLERRM);
END;
/
       
SET SERVEROUTPUT ON;

BEGIN
    INSERT INTO client VALUES (999, 'Test', 'Minor', 'minor@example.com', '0700000000', TO_DATE('01-01-2010', 'DD-MM-YYYY'), SYSDATE, 'Romania', 'ACTIV');
    INSERT INTO bilet VALUES   (999, 999, 1, 'SERIE-MINOR', SYSDATE, 'VALID', 'QR_TEST');
    
    COMMIT;
    
    valideaza_acces_concert('ion.popescu@example.com',1);
    valideaza_acces_concert('ion.popescu@example.com',1);
    valideaza_acces_concert('minor@example.com',1);
    valideaza_acces_concert('nimeni@example.com', 1);
    
    DELETE FROM bilet WHERE id_client = 999;
    DELETE FROM client WHERE id_client = 999;
    
    UPDATE bilet SET status = 'VALID' WHERE id_client = 1 AND serie_bilet = 'SERIE-001';
    COMMIT;
END;
/
