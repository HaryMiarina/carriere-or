--creer user

CREATE USER gold IDENTIFIED BY gold;
GRANT CREATE SESSION TO gold;
GRANT SYSDBA TO gold;
GRANT dba TO gold;
SELECT username FROM dba_users ORDER BY username;

SELECT granted_role, admin_option, default_role
FROM dba_role_privs
WHERE grantee = 'GOLD';

exit;
/* =========================
   1) UNITE
   ========================= */
CREATE TABLE unite (
  id_unite       NUMBER PRIMARY KEY,
  valeur         VARCHAR2(50) NOT NULL,
  date_creation  TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE SEQUENCE unite_seq START WITH 1 INCREMENT BY 1 NOCACHE;

CREATE OR REPLACE TRIGGER unite_bi
BEFORE INSERT ON unite
FOR EACH ROW
BEGIN
  IF :NEW.id_unite IS NULL THEN
    :NEW.id_unite := unite_seq.NEXTVAL;
  END IF;
END;
/
-- Inserts
INSERT INTO unite(valeur) VALUES ('L/m2/T');
INSERT INTO unite(valeur) VALUES ('Ar');
INSERT INTO unite(valeur) VALUES ('L');
INSERT INTO unite(valeur) VALUES ('Ar/L');
INSERT INTO unite(valeur) VALUES ('Ar/m2');
INSERT INTO unite(valeur) VALUES ('m2');


/* =========================
   2) CARRIERE
   ========================= */
CREATE TABLE carriere (
  id_carriere          NUMBER PRIMARY KEY,
  nom_carriere         VARCHAR2(50) NOT NULL UNIQUE,
  surface              NUMBER(12,2) NOT NULL,
  id_unite             NUMBER NOT NULL,
  pourcentage_gold     NUMBER(5,2) NOT NULL,
  pourcentage_cuivre   NUMBER(5,2) NOT NULL,
  CONSTRAINT fk_carriere_unite FOREIGN KEY (id_unite) REFERENCES unite(id_unite)
);

CREATE SEQUENCE carriere_seq START WITH 1 INCREMENT BY 1 NOCACHE;

CREATE OR REPLACE TRIGGER carriere_bi
BEFORE INSERT ON carriere
FOR EACH ROW
BEGIN
  IF :NEW.id_carriere IS NULL THEN
    :NEW.id_carriere := carriere_seq.NEXTVAL;
  END IF;
END;
/
-- Inserts (robuste: on récupère l'id de 'm2' plutôt que supposer 6)
INSERT INTO carriere(nom_carriere, surface, id_unite, pourcentage_gold, pourcentage_cuivre)
VALUES ('C1', 40, (SELECT id_unite FROM unite WHERE valeur='m2'), 1.2, 5);

INSERT INTO carriere(nom_carriere, surface, id_unite, pourcentage_gold, pourcentage_cuivre)
VALUES ('C2', 100, (SELECT id_unite FROM unite WHERE valeur='m2'), 0.9, 10);

INSERT INTO carriere(nom_carriere, surface, id_unite, pourcentage_gold, pourcentage_cuivre)
VALUES ('C3', 50, (SELECT id_unite FROM unite WHERE valeur='m2'), 1.3, 8);


/* =========================
   3) MATERIAUX
   ========================= */
CREATE TABLE materiaux (
  id_materiaux   NUMBER PRIMARY KEY,
  nom_materiaux  VARCHAR2(100) NOT NULL,
  prix_unitaire  NUMBER(18,2) NOT NULL,
  id_unite       NUMBER NOT NULL,
  date_creation  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_materiaux_unite FOREIGN KEY (id_unite) REFERENCES unite(id_unite)
);

CREATE SEQUENCE materiaux_seq START WITH 1 INCREMENT BY 1 NOCACHE;

CREATE OR REPLACE TRIGGER materiaux_bi
BEFORE INSERT ON materiaux
FOR EACH ROW
BEGIN
  IF :NEW.id_materiaux IS NULL THEN
    :NEW.id_materiaux := materiaux_seq.NEXTVAL;
  END IF;
END;
/
-- (optionnel) Exemples d'inserts cohérents avec tes unités :
-- gasoil : Ar/L
INSERT INTO materiaux(nom_materiaux, prix_unitaire, id_unite)
VALUES ('Gasoil', 0, (SELECT id_unite FROM unite WHERE valeur='Ar/L'));

-- main d'oeuvre : Ar
INSERT INTO materiaux(nom_materiaux, prix_unitaire, id_unite)
VALUES ('Main d''oeuvre', 0, (SELECT id_unite FROM unite WHERE valeur='Ar'));

-- additif : Ar/L
INSERT INTO materiaux(nom_materiaux, prix_unitaire, id_unite)
VALUES ('Additif', 0, (SELECT id_unite FROM unite WHERE valeur='Ar/L'));


/* =========================
   4) EXPLOITATION
   ========================= */
CREATE TABLE exploitation (
  id_exploitation    NUMBER PRIMARY KEY,
  id_materiaux       NUMBER NOT NULL,
  depense_materiaux  NUMBER(18,2) NOT NULL,
  id_unite           NUMBER NOT NULL,
  date_creation      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_exploit_materiaux FOREIGN KEY (id_materiaux) REFERENCES materiaux(id_materiaux),
  CONSTRAINT fk_exploit_unite FOREIGN KEY (id_unite) REFERENCES unite(id_unite)
);

INSERT INTO exploitation (id_materiaux, depense_materiaux, id_unite) VALUES (2,1200000,2);
INSERT INTO exploitation (id_materiaux, depense_materiaux, id_unite) VALUES (3,19,1);

CREATE SEQUENCE exploitation_seq START WITH 1 INCREMENT BY 1 NOCACHE;

CREATE OR REPLACE TRIGGER exploitation_bi
BEFORE INSERT ON exploitation
FOR EACH ROW
BEGIN
  IF :NEW.id_exploitation IS NULL THEN
    :NEW.id_exploitation := exploitation_seq.NEXTVAL;
  END IF;
END;
/
ALTER TABLE exploitation
ADD id_carriere NUMBER DEFAULT 1;

ALTER TABLE exploitation
ADD CONSTRAINT fk_exploitation_carriere
FOREIGN KEY (id_carriere)
REFERENCES carriere(id_carriere);
-- Exemple d'insert (à adapter):
-- Dépense gasoil = 30 (en L ou en Ar/L ?)
-- Ici on met l’unité de la dépense (ex: L si c’est une quantité, Ar si c’est un coût)
-- Exemple : dépense = 30 L de gasoil
INSERT INTO exploitation(id_materiaux, depense_materiaux, id_unite)
VALUES (
  (SELECT id_materiaux FROM materiaux WHERE nom_materiaux='Gasoil'),
  30,
  (SELECT id_unite FROM unite WHERE valeur='L')
);

--eviter doublon carriere
ALTER TABLE exploitation
ADD CONSTRAINT uq_exploit_carriere_materiau UNIQUE (id_carriere, id_materiaux);


/* =========================
   5) EXTRACTION
   ========================= */
CREATE TABLE extraction (
  id_extraction               NUMBER PRIMARY KEY,
  date_creation               TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  id_carriere                 NUMBER NOT NULL,
  valeur_extract              NUMBER(18,2) NOT NULL,      -- en T
  valeur_gold                 NUMBER(18,2) NOT NULL,      -- en g
  valeur_cuivre               NUMBER(18,2) NOT NULL,      -- en g
  cout_totale_exploitation    NUMBER(18,2) NOT NULL,      -- en Ar
  CONSTRAINT fk_extraction_carriere FOREIGN KEY (id_carriere) REFERENCES carriere(id_carriere)
);

CREATE SEQUENCE extraction_seq START WITH 1 INCREMENT BY 1 NOCACHE;

CREATE OR REPLACE TRIGGER extraction_bi
BEFORE INSERT ON extraction
FOR EACH ROW
BEGIN
  IF :NEW.id_extraction IS NULL THEN
    :NEW.id_extraction := extraction_seq.NEXTVAL;
  END IF;
END;
/
