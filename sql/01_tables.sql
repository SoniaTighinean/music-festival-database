-- Definirea tabelelor si a constrangerilor (PK, FK, UNIQUE, CHECK)
CREATE TABLE client (
    id_client       NUMBER(5) CONSTRAINT pk_client PRIMARY KEY,
    nume            VARCHAR2(50) NOT NULL,
    prenume         VARCHAR2(50) NOT NULL,
    email           VARCHAR2(100) NOT NULL CONSTRAINT uq_email_client UNIQUE,
    telefon         VARCHAR2(15),
    data_nasterii   DATE NOT NULL,
    data_inregistrare DATE DEFAULT SYSDATE,
    tara            VARCHAR2(50),
    status     VARCHAR2(20) DEFAULT 'ACTIV',
    CONSTRAINT ck_status_client CHECK (status IN ('ACTIV', 'INACTIV', 'BLOCAT'))
);


CREATE TABLE artist (
    id_artist       NUMBER(5) CONSTRAINT pk_artist PRIMARY KEY,
    nume            VARCHAR2(100) NOT NULL,
    gen_muzical     VARCHAR2(30),
    tara            VARCHAR2(50),
    tarif           NUMBER(10,2), 
    descriere       VARCHAR2(500)
);


CREATE TABLE scena (
    id_scena        NUMBER(5) CONSTRAINT pk_scena PRIMARY KEY,
    nume      VARCHAR2(50) NOT NULL,
    capacitate      NUMBER(6) NOT NULL,
    locatie_in_festival VARCHAR2(100),
    tip_scena       VARCHAR2(20),
    CONSTRAINT ck_tip_scena CHECK (tip_scena IN ('INDOOR', 'OUTDOOR'))
);


CREATE TABLE sponsor (
    id_sponsor      NUMBER(5) CONSTRAINT pk_sponsor PRIMARY KEY,
    nume            VARCHAR2(100) NOT NULL,
    tip_industrie   VARCHAR2(50),
    website         VARCHAR2(100),
    email           VARCHAR2(100)
);


CREATE TABLE editie (
    id_editie       NUMBER(5) CONSTRAINT pk_editie PRIMARY KEY,
    nume            VARCHAR2(100) NOT NULL,
    data_inceput    DATE NOT NULL,
    data_sfarsit    DATE NOT NULL,
    locatie_oras    VARCHAR2(50),
    buget_total     NUMBER(12,2),
    CONSTRAINT ck_date_editie CHECK (data_sfarsit >= data_inceput)
);


CREATE TABLE tip_bilet (
    id_tip_bilet    NUMBER(5) CONSTRAINT pk_tip_bilet PRIMARY KEY,
    id_editie       NUMBER(5) NOT NULL,
    denumire        VARCHAR2(50) NOT NULL,
    pret            NUMBER(8,2) NOT NULL,
    cantitate_totala NUMBER(6) NOT NULL,
    cantitate_disponibila NUMBER(6) NOT NULL,
    data_start_vanzare DATE,
    CONSTRAINT fk_tip_bilet_editie FOREIGN KEY (id_editie) REFERENCES editie(id_editie),
    CONSTRAINT ck_stoc_pozitiv CHECK (cantitate_disponibila >= 0)
);


CREATE TABLE concert (
    id_concert      NUMBER(5) CONSTRAINT pk_concert PRIMARY KEY,
    id_editie       NUMBER(5) NOT NULL,
    id_artist       NUMBER(5) NOT NULL,
    id_scena        NUMBER(5) NOT NULL,
    data_ora_inceput DATE NOT NULL,
    data_ora_sfarsit DATE NOT NULL,
    status          VARCHAR2(20) DEFAULT 'PROGRAMAT',
    CONSTRAINT fk_concert_editie FOREIGN KEY (id_editie) REFERENCES editie(id_editie),
    CONSTRAINT fk_concert_artist FOREIGN KEY (id_artist) REFERENCES artist(id_artist),
    CONSTRAINT fk_concert_scena FOREIGN KEY (id_scena) REFERENCES scena(id_scena),
    CONSTRAINT ck_ore_concert CHECK (data_ora_sfarsit > data_ora_inceput),
    CONSTRAINT ck_status_concert CHECK (status IN ('PROGRAMAT', 'ANULAT', 'LIVE', 'FINALIZAT'))
);


CREATE TABLE bilet (
    id_bilet        NUMBER(8) CONSTRAINT pk_bilet PRIMARY KEY,
    id_client       NUMBER(5) NOT NULL,
    id_tip_bilet    NUMBER(5) NOT NULL,
    serie_bilet     VARCHAR2(50) NOT NULL CONSTRAINT uq_serie_bilet UNIQUE,
    data_achizitie  DATE DEFAULT SYSDATE,
    status          VARCHAR2(20) DEFAULT 'VALID',
    cod_qr          VARCHAR2(100),
    CONSTRAINT fk_bilet_client FOREIGN KEY (id_client) REFERENCES client(id_client),
    CONSTRAINT fk_bilet_tip FOREIGN KEY (id_tip_bilet) REFERENCES tip_bilet(id_tip_bilet),
    CONSTRAINT ck_status_bilet CHECK (status IN ('VALID', 'FOLOSIT', 'ANULAT'))
);


CREATE TABLE contract_sponsorizare (
    id_contract_sponsorizare NUMBER(5) CONSTRAINT pk_contract PRIMARY KEY,
    id_sponsor      NUMBER(5) NOT NULL,
    id_editie       NUMBER(5) NOT NULL,
    suma_sponsorizata NUMBER(12,2) NOT NULL,
    data_semnarii   DATE DEFAULT SYSDATE,
    tip_pachet      VARCHAR2(30),
    CONSTRAINT fk_contract_sponsor FOREIGN KEY (id_sponsor) REFERENCES sponsor(id_sponsor),
    CONSTRAINT fk_contract_editie FOREIGN KEY (id_editie) REFERENCES editie(id_editie)
);
