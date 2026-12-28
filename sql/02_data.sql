-- Inserarea datelor initiale in tabele
INSERT INTO client VALUES (1, 'Popescu', 'Ion', 'ion.popescu@example.com', '0722111222', TO_DATE('15-05-1990', 'DD-MM-YYYY'), SYSDATE-100, 'Romania', 'ACTIV');
INSERT INTO client VALUES (2, 'Ionescu', 'Maria', 'maria.ionescu@example.com', '0733444555', TO_DATE('20-10-1995', 'DD-MM-YYYY'), SYSDATE-50, 'Romania', 'ACTIV');
INSERT INTO client VALUES (3, 'Smith', 'John', 'john.smith@example.com', '0744555666', TO_DATE('01-01-1988', 'DD-MM-YYYY'), SYSDATE-20, 'UK', 'ACTIV');
INSERT INTO client VALUES (4, 'Dupont', 'Pierre', 'pierre.dupont@example.com', '0755666777', TO_DATE('14-07-2000', 'DD-MM-YYYY'), SYSDATE-5, 'Franta', 'INACTIV');
INSERT INTO client VALUES (5, 'Muller', 'Hans', 'hans.muller@example.com', '0766777888', TO_DATE('10-12-1992', 'DD-MM-YYYY'), SYSDATE-1, 'Germania', 'ACTIV');

INSERT INTO artist VALUES (1, 'Imagine Dragons', 'Alternative Rock', 'SUA', 150000, 'Trupă rock americană din Las Vegas.');
INSERT INTO artist VALUES (2, 'David Guetta', 'EDM', 'Franta', 100000, 'DJ și producător muzical renumit.');
INSERT INTO artist VALUES (3, 'Inna', 'Dance', 'Romania', 25000, 'Artistă internațională de succes.');
INSERT INTO artist VALUES (4, 'Metallica', 'Heavy Metal', 'SUA', 500000, 'Legendă a muzicii rock.');
INSERT INTO artist VALUES (5, 'Subcarpati', 'Hip-Hop Folcloric', 'Romania', 15000, 'Trupă ce combină folclorul cu hip-hop.');

INSERT INTO scena VALUES (1, 'Main Stage', 60000, 'Zona Centrală Stadion', 'OUTDOOR');
INSERT INTO scena VALUES (2, 'Galaxy Stage', 15000, 'Sala Polivalentă', 'INDOOR');
INSERT INTO scena VALUES (3, 'Alchemy', 10000, 'Cortul A', 'INDOOR');
INSERT INTO scena VALUES (4, 'Daydreaming', 5000, 'Parc Zona Sud', 'OUTDOOR');
INSERT INTO scena VALUES (5, 'Retro Stage', 3000, 'Cortul B', 'INDOOR');

INSERT INTO sponsor VALUES (1, 'Coca Cola', 'Băuturi', 'www.coca-cola.ro', 'contact@coca-cola.ro');
INSERT INTO sponsor VALUES (2, 'Banca Transilvania', 'Finanțe', 'www.bancatransilvania.ro', 'marketing@btrl.ro');
INSERT INTO sponsor VALUES (3, 'Kaufland', 'Retail', 'www.kaufland.ro', 'parteneriate@kaufland.ro');
INSERT INTO sponsor VALUES (4, 'Mastercard', 'Finanțe', 'www.mastercard.ro', 'contact@mastercard.com');
INSERT INTO sponsor VALUES (5, 'Ursus', 'Băuturi', 'www.ursus.ro', 'horeca@ursus.ro');

INSERT INTO editie VALUES (1, 'Festival 2021', TO_DATE('01-08-2021', 'DD-MM-YYYY'), TO_DATE('04-08-2021', 'DD-MM-YYYY'), 'Cluj-Napoca', 5000000);
INSERT INTO editie VALUES (2, 'Festival 2022', TO_DATE('04-08-2022', 'DD-MM-YYYY'), TO_DATE('07-08-2022', 'DD-MM-YYYY'), 'Cluj-Napoca', 6000000);
INSERT INTO editie VALUES (3, 'Festival 2023', TO_DATE('03-08-2023', 'DD-MM-YYYY'), TO_DATE('06-08-2023', 'DD-MM-YYYY'), 'Cluj-Napoca', 7500000);
INSERT INTO editie VALUES (4, 'Festival 2024', TO_DATE('08-08-2024', 'DD-MM-YYYY'), TO_DATE('11-08-2024', 'DD-MM-YYYY'), 'Cluj-Napoca', 8000000);
INSERT INTO editie VALUES (5, 'Festival 2025', TO_DATE('07-08-2025', 'DD-MM-YYYY'), TO_DATE('10-08-2025', 'DD-MM-YYYY'), 'Cluj-Napoca', 10000000);

INSERT INTO tip_bilet VALUES (1, 5, 'General Access 4 Days', 800, 50000, 49990, TO_DATE('01-01-2025', 'DD-MM-YYYY'));
INSERT INTO tip_bilet VALUES (2, 5, 'VIP Pass', 2500, 2000, 1995, TO_DATE('01-01-2025', 'DD-MM-YYYY'));
INSERT INTO tip_bilet VALUES (3, 5, 'Day 1 Ticket', 300, 5000, 5000, TO_DATE('01-03-2025', 'DD-MM-YYYY'));
INSERT INTO tip_bilet VALUES (4, 5, 'Camping Pass', 150, 10000, 9500, TO_DATE('01-02-2025', 'DD-MM-YYYY'));
INSERT INTO tip_bilet VALUES (5, 5, 'Early Bird GA', 500, 1000, 0, TO_DATE('01-10-2024', 'DD-MM-YYYY'));

INSERT INTO concert VALUES (1, 5, 1, 1, TO_DATE('07-08-2025 21:00', 'DD-MM-YYYY HH24:MI'), TO_DATE('07-08-2025 23:00', 'DD-MM-YYYY HH24:MI'), 'PROGRAMAT');
INSERT INTO concert VALUES (2, 5, 2, 1, TO_DATE('08-08-2025 23:30', 'DD-MM-YYYY HH24:MI'), TO_DATE('09-08-2025 01:30', 'DD-MM-YYYY HH24:MI'), 'PROGRAMAT');
INSERT INTO concert VALUES (3, 5, 3, 1, TO_DATE('07-08-2025 19:00', 'DD-MM-YYYY HH24:MI'), TO_DATE('07-08-2025 20:30', 'DD-MM-YYYY HH24:MI'), 'PROGRAMAT');
INSERT INTO concert VALUES (4, 5, 5, 3, TO_DATE('09-08-2025 22:00', 'DD-MM-YYYY HH24:MI'), TO_DATE('09-08-2025 23:30', 'DD-MM-YYYY HH24:MI'), 'PROGRAMAT');
INSERT INTO concert VALUES (5, 5, 4, 1, TO_DATE('10-08-2025 21:00', 'DD-MM-YYYY HH24:MI'), TO_DATE('10-08-2025 23:00', 'DD-MM-YYYY HH24:MI'), 'PROGRAMAT');

INSERT INTO contract_sponsorizare VALUES (1, 1, 5, 500000, SYSDATE-200, 'Platinum');
INSERT INTO contract_sponsorizare VALUES (2, 2, 5, 300000, SYSDATE-150, 'Gold');
INSERT INTO contract_sponsorizare VALUES (3, 3, 5, 100000, SYSDATE-100, 'Silver');
INSERT INTO contract_sponsorizare VALUES (4, 4, 5, 450000, SYSDATE-180, 'Gold');
INSERT INTO contract_sponsorizare VALUES (5, 5, 5, 200000, SYSDATE-120, 'Silver');
INSERT INTO contract_sponsorizare VALUES (6, 1, 4, 450000, TO_DATE('01-01-2024', 'DD-MM-YYYY'), 'Platinum');
INSERT INTO contract_sponsorizare VALUES (7, 2, 4, 280000, TO_DATE('05-02-2024', 'DD-MM-YYYY'), 'Gold');
INSERT INTO contract_sponsorizare VALUES (8, 1, 3, 400000, TO_DATE('01-01-2023', 'DD-MM-YYYY'), 'Platinum');
INSERT INTO contract_sponsorizare VALUES (9, 3, 4, 90000, TO_DATE('10-03-2024', 'DD-MM-YYYY'), 'Silver');
INSERT INTO contract_sponsorizare VALUES (10, 5, 4, 180000, TO_DATE('15-04-2024', 'DD-MM-YYYY'), 'Silver');

INSERT INTO bilet VALUES (1, 1, 1, 'SERIE-001', SYSDATE-10, 'VALID', 'QR_CODE_1');
INSERT INTO bilet VALUES (2, 1, 4, 'SERIE-002', SYSDATE-10, 'VALID', 'QR_CODE_2'); 
INSERT INTO bilet VALUES (3, 2, 2, 'SERIE-VIP-003', SYSDATE-5, 'VALID', 'QR_CODE_3');
INSERT INTO bilet VALUES (4, 3, 1, 'SERIE-004', SYSDATE-2, 'VALID', 'QR_CODE_4');
INSERT INTO bilet VALUES (5, 5, 1, 'SERIE-005', SYSDATE-1, 'VALID', 'QR_CODE_5');
INSERT INTO bilet VALUES (6, 2, 4, 'SERIE-006', SYSDATE-5, 'VALID', 'QR_CODE_6');
INSERT INTO bilet VALUES (7, 1, 3, 'SERIE-007', SYSDATE-20, 'FOLOSIT', 'QR_CODE_7'); 
INSERT INTO bilet VALUES (8, 4, 1, 'SERIE-008', SYSDATE-50, 'ANULAT', 'QR_CODE_8'); 
INSERT INTO bilet VALUES (9, 3, 2, 'SERIE-VIP-009', SYSDATE-3, 'VALID', 'QR_CODE_9');
INSERT INTO bilet VALUES (10, 5, 4, 'SERIE-010', SYSDATE-1, 'VALID', 'QR_CODE_10');

COMMIT;
