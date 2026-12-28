-- Raport editie folosind colectii (Nested Table, Index-by Table, VARRAY)
CREATE OR REPLACE PROCEDURE raport_colectii_editie (
    p_id_editie IN NUMBER
) IS

    TYPE t_artisti IS TABLE OF VARCHAR2(100);
    v_artisti t_artisti := t_artisti();
   
    TYPE t_tarife IS TABLE OF artist.tarif%TYPE INDEX BY PLS_INTEGER;
    v_tarife t_tarife;
    
    TYPE t_sponsori IS VARRAY(3) OF VARCHAR2(50);
    v_sponsori t_sponsori := t_sponsori();
    
    v_editie_nume editie.nume%TYPE;
    v_index PLS_INTEGER; 
    v_total NUMBER := 0;

BEGIN 
 
    SELECT nume 
    INTO v_editie_nume 
    FROM editie
    WHERE id_editie = p_id_editie; 
    
    DBMS_OUTPUT.PUT_LINE('RAPORT PENTRU: ' || v_editie_nume);

    SELECT a.nume 
    BULK COLLECT INTO v_artisti
    FROM artist a
    JOIN concert c ON c.id_artist = a.id_artist
    WHERE c.id_editie = p_id_editie; 
    
        
    DBMS_OUTPUT.PUT_LINE('Artistii programati: ');
    
    IF v_artisti.COUNT > 0 THEN
        v_index := v_artisti.FIRST;
        WHILE v_index IS NOT NULL LOOP 
            DBMS_OUTPUT.PUT_LINE( v_artisti(v_index) || ' ' );
            v_index := v_artisti.NEXT(v_index);
        END LOOP;
    ELSE
        DBMS_OUTPUT.PUT_LINE('Niciun artist programat.');
    END IF;
  
    FOR rec IN (SELECT a.id_artist, a.tarif 
                FROM artist a
                JOIN concert c ON a.id_artist = c.id_artist 
                WHERE c.id_editie = p_id_editie) 
    LOOP 
        v_tarife(rec.id_artist) := rec.tarif;
    END LOOP;

    v_index := v_tarife.FIRST;
    WHILE v_index IS NOT NULL LOOP
        v_total := v_total + v_tarife(v_index); 
        v_index := v_tarife.NEXT(v_index);
    END LOOP;
    
    DBMS_OUTPUT.PUT_LINE('Total tarife artisti: ' || v_total || ' RON');
    
    DBMS_OUTPUT.PUT_LINE('Top 3 Sponsori:');
    FOR rec_s IN ( SELECT s.nume 
                   FROM sponsor s
                   JOIN contract_sponsorizare cs ON s.id_sponsor = cs.id_sponsor
                   WHERE cs.id_editie = p_id_editie 
                   ORDER BY cs.suma_sponsorizata DESC 
                   FETCH FIRST 3 ROWS ONLY)
    LOOP
        v_sponsori.EXTEND;
        v_sponsori(v_sponsori.LAST) := rec_s.nume;
    END LOOP;
    
    IF v_sponsori.COUNT > 0 THEN 
        FOR i IN v_sponsori.FIRST .. v_sponsori.LAST LOOP
            DBMS_OUTPUT.PUT_LINE('Locul ' || i || ': ' || v_sponsori(i));
        END LOOP;
    ELSE
        DBMS_OUTPUT.PUT_LINE('Nu sunt sponsori.'); 
    END IF;
    
EXCEPTION 
    WHEN NO_DATA_FOUND THEN 
        DBMS_OUTPUT.PUT_LINE('Editia cu ID-ul specificat nu exista.');
    WHEN OTHERS THEN 
        DBMS_OUTPUT.PUT_LINE('Eroare necunoscuta: '); 
END;
/

SET SERVEROUTPUT ON;
BEGIN
    raport_colectii_editie(5);
END;
/

-- Raport activitate scene folosind cursoare (simplu si parametrizat)

CREATE OR REPLACE PROCEDURE raport_activitate_scene IS

    CURSOR c_scene IS 
        SELECT id_scena, nume, capacitate 
        FROM scena
        ORDER BY  id_scena;
        
    CURSOR c_concerte (p_id_scena NUMBER) IS
        SELECT a.nume AS nume_artist, c.data_ora_inceput, c.status
        FROM concert c
        JOIN artist a ON c.id_artist = a.id_artist
        WHERE c.id_scena = p_id_scena
        ORDER BY c.data_ora_inceput;
        
    v_id_scena_crt scena.id_scena%TYPE;
    v_nume_scena   scena.nume%TYPE;
    v_cap_scena    scena.capacitate%TYPE;
    
    v_artist       artist.nume%TYPE;
    v_data_start   concert.data_ora_inceput%TYPE;
    v_status       concert.status%TYPE;
    
    v_gasit_concerte BOOLEAN;
    
BEGIN 
    OPEN c_scene ;
    LOOP 
        FETCH c_scene INTO v_id_scena_crt, v_nume_scena, v_cap_scena;
        EXIT WHEN c_scene%NOTFOUND;
    
       DBMS_OUTPUT.PUT_LINE('SCENA: ' || v_nume_scena || ' Capacitate: ' || v_cap_scena );
       
       v_gasit_concerte :=FALSE;
       
       OPEN c_concerte ( v_id_scena_crt);
       LOOP
        FETCH c_concerte INTO v_artist, v_data_start, v_status ;
        EXIT WHEN c_concerte%NOTFOUND;
        
        v_gasit_concerte:= TRUE;
        
       DBMS_OUTPUT.PUT_LINE('   -> [' || TO_CHAR(v_data_start, 'DD-MM HH24:MI') || '] ' 
                                 || v_artist || ' (' || v_status || ')');
        END LOOP;
        
        IF v_gasit_concerte = FALSE THEN 
            DBMS_OUTPUT.PUT_LINE('   -> Nu exista concerte programate.');
        END IF;
        
        CLOSE c_concerte;
        
    END LOOP;
    CLOSE c_scene;
    
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Eroare ');  
END;
/

SET SERVEROUTPUT ON;

BEGIN
    raport_activitate_scene;
END;
/
