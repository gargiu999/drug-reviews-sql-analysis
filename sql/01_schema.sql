-- =====================================================================
-- Drug Reviews SQL Analysis - Database schema (MySQL)
-- Bachelor's thesis, Economics & Big Data - Roma Tre University
-- Author: Marco Gargiulo
--
-- Relational model built from the Kaggle "Drug Review Dataset (Drugs.com)".
-- Structure as shown in the ER diagram (docs/er_diagram.png), obtained
-- via reverse engineering in MySQL Workbench.
-- Note: in the Workbench model the reviews table is named
-- `recensioni_mercato`; the analysis queries refer to it as `recensioni`.
-- =====================================================================

create database if not exists drug_reviews;
use drug_reviews;

-- Medical conditions
create table patologie (
    id_patologia   int primary key auto_increment,
    nome_patologia varchar(255) not null
);

-- Drugs
-- (The thesis also shows an extended version of this table with the
--  active ingredient and a foreign key to the condition, see below.)
create table farmaci (
    id_farmaco   int primary key auto_increment,
    nome_farmaco varchar(255) not null
);

-- Patients (anonymised: only the original id from the dataset)
create table pazienti (
    id_paziente      int primary key auto_increment,
    codice_originale varchar(255)
);

-- Patient reviews: rating 1-10, review date, "useful" count
create table recensioni (
    id_recensione   int primary key auto_increment,
    id_patologia    int,
    id_farmaco      int,
    id_paziente     int,
    voto            int,            -- rating from 1 to 10
    data_recensione varchar(255),
    utilita         int,            -- how many users found the review useful
    foreign key (id_patologia) references patologie(id_patologia),
    foreign key (id_farmaco)   references farmaci(id_farmaco),
    foreign key (id_paziente)  references pazienti(id_paziente)
);

-- ---------------------------------------------------------------------
-- Example from the thesis (chapter 1.2): drugs table with active
-- ingredient and referential link to the condition.
-- ---------------------------------------------------------------------
-- create table farmaci (
--     id_farmaco       int primary key auto_increment,
--     nome_farmaco     varchar(100) not null,
--     principio_attivo varchar(100),
--     id_patologia     int,
--     foreign key (id_patologia) references patologie(id_patologia)
-- );
