-- ATENTIE: Acest script sterge TOATE obiectele si DATELE proiectului!
-- Rulati doar daca doriti o resetare completa a schemei.

-- 1. Stergere trigger DDL care blocheaza DROP TABLE
DROP TRIGGER trg_fara_drop;

-- 2. Stergere triggere DML
DROP TRIGGER trg_secu_sponsori;
DROP TRIGGER trg_actualizare_stoc;

-- 3. Stergere pachet
DROP PACKAGE pachet_gestiune_festival;

-- 4. Stergere proceduri si functii
DROP PROCEDURE raport_colectii_editie;
DROP PROCEDURE raport_activitate_scene;
DROP PROCEDURE valideaza_acces_concert;
DROP FUNCTION get_data_concert_artist;

-- 5. Stergere tabele (in ordinea inversa dependentelor FK)
DROP TABLE bilet;
DROP TABLE contract_sponsorizare;
DROP TABLE concert;
DROP TABLE tip_bilet;
DROP TABLE editie;
DROP TABLE sponsor;
DROP TABLE scena;
DROP TABLE artist;
DROP TABLE client;
