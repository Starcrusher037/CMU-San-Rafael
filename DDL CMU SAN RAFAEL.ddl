-- Generado por Oracle SQL Developer Data Modeler 23.1.0.087.0806
--   en:        2025-09-13 11:17:34 CLST
--   sitio:      Oracle Database 21c
--   tipo:      Oracle Database 21c



DROP TABLE afp CASCADE CONSTRAINTS;

DROP TABLE atencion_medica CASCADE CONSTRAINTS;

DROP TABLE comuna CASCADE CONSTRAINTS;

DROP TABLE diagnostico CASCADE CONSTRAINTS;

DROP TABLE equipo CASCADE CONSTRAINTS;

DROP TABLE especialidad CASCADE CONSTRAINTS;

DROP TABLE historial_paciente CASCADE CONSTRAINTS;

DROP TABLE medico CASCADE CONSTRAINTS;

DROP TABLE paciente CASCADE CONSTRAINTS;

DROP TABLE pago_atencion CASCADE CONSTRAINTS;

DROP TABLE prevision CASCADE CONSTRAINTS;

DROP TABLE procedimiento CASCADE CONSTRAINTS;

DROP TABLE region CASCADE CONSTRAINTS;

DROP TABLE resultado CASCADE CONSTRAINTS;

DROP TABLE servicio CASCADE CONSTRAINTS;

DROP TABLE solicitud_examen CASCADE CONSTRAINTS;

DROP TABLE solicitud_procedimiento CASCADE CONSTRAINTS;

DROP TABLE tipo_atencion CASCADE CONSTRAINTS;

DROP TABLE tipo_pago CASCADE CONSTRAINTS;

-- predefined type, no DDL - MDSYS.SDO_GEOMETRY

-- predefined type, no DDL - XMLTYPE

CREATE TABLE afp (
    id_afp     SMALLINT NOT NULL,
    nombre_afp VARCHAR2(25) NOT NULL
);

ALTER TABLE afp
    ADD CONSTRAINT ck_afp_nombre CHECK ( nombre_afp IN ( '"CUPRUM"', '"HABITAT"', '"MODELO"', '"PLANVITAL"', '"PROVIDA"',
                                                         '"UNO"', '"CAPITAL"    ' ) );

ALTER TABLE afp ADD CONSTRAINT pk_afp PRIMARY KEY ( id_afp );

ALTER TABLE afp ADD CONSTRAINT afp_nombre_afp_un UNIQUE ( nombre_afp );

CREATE TABLE atencion_medica (
    id_atencion                    NUMBER NOT NULL,
    fecha_atencion                 DATE NOT NULL,
    tipo_atencion_id_tipo_atencion NUMBER NOT NULL,
    medico_rut_medico              NUMBER NOT NULL,
    paciente_rut_paciente          NUMBER
);

ALTER TABLE atencion_medica ADD CONSTRAINT pk_atencion_medica PRIMARY KEY ( id_atencion );

CREATE TABLE comuna (
    id_comuna        NUMBER NOT NULL,
    nombre_comuna    VARCHAR2(40) NOT NULL,
    region_id_region SMALLINT NOT NULL
);

ALTER TABLE comuna ADD CONSTRAINT pk_comuna PRIMARY KEY ( id_comuna );

ALTER TABLE comuna ADD CONSTRAINT comuna_nombre_comuna_un UNIQUE ( nombre_comuna );

CREATE TABLE diagnostico (
    descripcion_diagnostico     VARCHAR2(200) NOT NULL,
    atencion_medica_id_atencion NUMBER NOT NULL,
    id_diagnostico              NUMBER NOT NULL
);

ALTER TABLE diagnostico ADD CONSTRAINT pk_diagnostico PRIMARY KEY ( id_diagnostico );

CREATE TABLE equipo (
    id_equipo     SMALLINT NOT NULL,
    nombre_equipo VARCHAR2(20) NOT NULL
);

ALTER TABLE equipo
    ADD CONSTRAINT ck_equipo_nombre_equipo CHECK ( nombre_equipo IN ( '"LABORATORIO CLINICO"', '"MEDICINA GENERAL"', '"SALUD MENTAL"'
    ) );

ALTER TABLE equipo ADD CONSTRAINT pk_equipo PRIMARY KEY ( id_equipo );

ALTER TABLE equipo ADD CONSTRAINT equipo_nombre_equipo_un UNIQUE ( nombre_equipo );

CREATE TABLE especialidad (
    id_especialidad     SMALLINT NOT NULL,
    nombre_especialidad VARCHAR2(25) NOT NULL
);

ALTER TABLE especialidad ADD CONSTRAINT pk_especialidad PRIMARY KEY ( id_especialidad );

ALTER TABLE especialidad ADD CONSTRAINT esp_nombre_esp_un UNIQUE ( nombre_especialidad );

CREATE TABLE historial_paciente (
    atencion_medica_id_atencion NUMBER NOT NULL
);

CREATE TABLE medico (
    rut_medico                   NUMBER NOT NULL,
    p_nombre                     VARCHAR2(25) NOT NULL,
    s_nombre                     VARCHAR2(25) NOT NULL,
    a_paterno                    VARCHAR2(25) NOT NULL,
    a_materno                    VARCHAR2(25) NOT NULL,
    fecha_ingreso                DATE NOT NULL,
    afp_id_afp                   SMALLINT NOT NULL,
    prevision_id_prevision       SMALLINT NOT NULL,
    equipo_id_equipo             SMALLINT NOT NULL,
    medico_rut_medico            NUMBER,
    especialidad_id_especialidad SMALLINT NOT NULL
);

ALTER TABLE medico ADD CONSTRAINT pk_medico PRIMARY KEY ( rut_medico );

CREATE TABLE paciente (
    rut_paciente     NUMBER NOT NULL,
    p_nombre         VARCHAR2(25) NOT NULL,
    s_nombre         VARCHAR2(25) NOT NULL,
    a_paterno        VARCHAR2(25) NOT NULL,
    a_materno        VARCHAR2(25) NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    sexo             CHAR(1) NOT NULL,
    direccion        VARCHAR2(40) NOT NULL,
    tipo_usuario     VARCHAR2(30) NOT NULL,
    comuna_id_comuna NUMBER
);

ALTER TABLE paciente
    ADD CONSTRAINT ck_paciente_sexo CHECK ( sexo IN ( '"F"', '"M"', '"O"' ) );

ALTER TABLE paciente
    ADD CONSTRAINT ck_paciente_tipo_paciente CHECK ( tipo_usuario IN ( '"ESTUDIANTE"', '"EXTERNO"', '"FUNCIONARIO"' ) );

ALTER TABLE paciente ADD CONSTRAINT pk_paciente PRIMARY KEY ( rut_paciente );

CREATE TABLE pago_atencion (
    id_pago                NUMBER NOT NULL,
    monto_cancelado        NUMBER NOT NULL,
    tipo_pago_id_tipo_pago SMALLINT NOT NULL
);

ALTER TABLE pago_atencion ADD CONSTRAINT ck_pago_atc_monto_cancelado CHECK ( monto_cancelado > 0 );

ALTER TABLE pago_atencion ADD CONSTRAINT pk_pago_atencion PRIMARY KEY ( id_pago );

CREATE TABLE prevision (
    id_prevision     SMALLINT NOT NULL,
    nombre_prevision VARCHAR2(25) NOT NULL
);

ALTER TABLE prevision
    ADD CONSTRAINT ck_prevision_nombre_prev CHECK ( nombre_prevision IN ( '"FONASA"', '"ISAPRE"' ) );

ALTER TABLE prevision ADD CONSTRAINT pk_prevision PRIMARY KEY ( id_prevision );

ALTER TABLE prevision ADD CONSTRAINT prevision_nombre_prevision_un UNIQUE ( nombre_prevision );

CREATE TABLE procedimiento (
    id_procedimiento     SMALLINT NOT NULL,
    nombre_procedimiento VARCHAR2(40) NOT NULL,
    tipo_muestra         VARCHAR2(50),
    preparacion          VARCHAR2(200) NOT NULL
);

ALTER TABLE procedimiento ADD CONSTRAINT pk_procedimiento PRIMARY KEY ( id_procedimiento );

ALTER TABLE procedimiento ADD CONSTRAINT proc_nom_proc_un UNIQUE ( nombre_procedimiento );

CREATE TABLE REGION 
    ( 
     id_region     SMALLINT  NOT NULL , 
     nombre_region VARCHAR2 (30)  NOT NULL 
    ) 
;

ALTER TABLE REGION 
    ADD CONSTRAINT CK_REGION_NOMBRE_REGION 
    CHECK (nombre_region IN ( '"ANTOFAGASTA"',
                                                                                                                                 '"ARICA Y PARINACOTA"'
                                                                                                                                 ,
                                                                                                                                 '"ATACAMA"'
                                                                                                                                 ,
                                                                                                                                 '"AYSEN"'
                                                                                                                                 ,
                                                                                                                                 '"BIO_BIO"'
                                                                                                                                 ,
                                                                                                                                 '"COQUIMBO"'
                                                                                                                                 ,
                                                                                                                                 '"DE LOS RIOS"'
                                                                                                                                 ,
                                                                                                                                 '"LA ARAUCANIA"'
                                                                                                                                 ,
                                                                                                                                 '"LOS LAGOS"'
                                                                                                                                 ,
                                                                                                                                 '"MAGALLANES"'
                                                                                                                                 ,
                                                                                                                                 '"MAULE"'
                                                                                                                                 ,
                                                                                                                                 '"METROPOLITANA"'
                                                                                                                                 ,
                                                                                                                                 '"O'
                                                                                                                                 HIGGINS
                                                                                                                                 "', '"
                                                                                                                                 TARAPACA
                                                                                                                                 "', '"
                                                                                                                                 VALPARAISO
                                                                                                                                 "', '"
                                                                                                                                 ÑUBLE
                                                                                                                                 "')) 
;

ALTER TABLE region ADD CONSTRAINT pk_region PRIMARY KEY ( id_region );

ALTER TABLE region ADD CONSTRAINT region_nombre_region_un UNIQUE ( nombre_region );

CREATE TABLE resultado (
    soli_examen_id_soli_examen NUMBER NOT NULL
);

CREATE TABLE servicio (
    id_servicio                 SMALLINT NOT NULL,
    atencion_medica_id_atencion NUMBER NOT NULL
);

ALTER TABLE servicio ADD CONSTRAINT pk_servicio PRIMARY KEY ( id_servicio );

CREATE TABLE solicitud_examen (
    id_solicitud_examen         NUMBER NOT NULL,
    fecha_solicitud             DATE NOT NULL,
    atencion_medica_id_atencion NUMBER
);

ALTER TABLE solicitud_examen ADD CONSTRAINT pk_solicitud_examen PRIMARY KEY ( id_solicitud_examen );

CREATE TABLE solicitud_procedimiento (
    soli_examen_id_soli_examen     NUMBER,
    procedimiento_id_procedimiento SMALLINT NOT NULL
);

CREATE TABLE tipo_atencion (
    id_tipo_atencion NUMBER NOT NULL,
    nombre_tipo      VARCHAR2(20) NOT NULL
);

ALTER TABLE tipo_atencion
    ADD CONSTRAINT ck_tipo_atencion_nombre_tipo CHECK ( nombre_tipo IN ( '"GENERAL"', '"PREVENTIVO"', '"URGENCIA"' ) );

ALTER TABLE tipo_atencion ADD CONSTRAINT pk_tipo_atencion PRIMARY KEY ( id_tipo_atencion );

ALTER TABLE tipo_atencion ADD CONSTRAINT tipo_atencion_nombre_tipo_un UNIQUE ( nombre_tipo );

CREATE TABLE tipo_pago (
    id_tipo_pago                SMALLINT NOT NULL,
    nombre_pago                 VARCHAR2(15) NOT NULL,
    atencion_medica_id_atencion NUMBER NOT NULL
);

ALTER TABLE tipo_pago
    ADD CONSTRAINT ck_tipo_pago_nombre_pago CHECK ( nombre_pago IN ( '"CREDITO"', '"DEBITO"', '"EFECTIVO"' ) );

ALTER TABLE tipo_pago ADD CONSTRAINT pk_tipo_pago PRIMARY KEY ( id_tipo_pago );

ALTER TABLE tipo_pago ADD CONSTRAINT tipo_pago_nombre_pago_un UNIQUE ( nombre_pago );

ALTER TABLE atencion_medica
    ADD CONSTRAINT fk_atc_medica_medico FOREIGN KEY ( medico_rut_medico )
        REFERENCES medico ( rut_medico );

ALTER TABLE atencion_medica
    ADD CONSTRAINT fk_atc_medica_paciente FOREIGN KEY ( paciente_rut_paciente )
        REFERENCES paciente ( rut_paciente );

ALTER TABLE atencion_medica
    ADD CONSTRAINT fk_atc_medica_tipo_atencion FOREIGN KEY ( tipo_atencion_id_tipo_atencion )
        REFERENCES tipo_atencion ( id_tipo_atencion );

ALTER TABLE comuna
    ADD CONSTRAINT fk_comuna_region FOREIGN KEY ( region_id_region )
        REFERENCES region ( id_region );

ALTER TABLE diagnostico
    ADD CONSTRAINT fk_diag_atc_medica FOREIGN KEY ( atencion_medica_id_atencion )
        REFERENCES atencion_medica ( id_atencion );

ALTER TABLE historial_paciente
    ADD CONSTRAINT fk_hist_pcte_atc_medica FOREIGN KEY ( atencion_medica_id_atencion )
        REFERENCES atencion_medica ( id_atencion );

ALTER TABLE medico
    ADD CONSTRAINT fk_medico_afp FOREIGN KEY ( afp_id_afp )
        REFERENCES afp ( id_afp );

ALTER TABLE medico
    ADD CONSTRAINT fk_medico_equipo FOREIGN KEY ( equipo_id_equipo )
        REFERENCES equipo ( id_equipo );

ALTER TABLE medico
    ADD CONSTRAINT fk_medico_esp FOREIGN KEY ( especialidad_id_especialidad )
        REFERENCES especialidad ( id_especialidad );

ALTER TABLE medico
    ADD CONSTRAINT fk_medico_medico FOREIGN KEY ( medico_rut_medico )
        REFERENCES medico ( rut_medico );

ALTER TABLE medico
    ADD CONSTRAINT fk_medico_prev FOREIGN KEY ( prevision_id_prevision )
        REFERENCES prevision ( id_prevision );

ALTER TABLE paciente
    ADD CONSTRAINT fk_paciente_com FOREIGN KEY ( comuna_id_comuna )
        REFERENCES comuna ( id_comuna );

ALTER TABLE pago_atencion
    ADD CONSTRAINT fk_pago_atc_tipo_pago FOREIGN KEY ( tipo_pago_id_tipo_pago )
        REFERENCES tipo_pago ( id_tipo_pago );

ALTER TABLE resultado
    ADD CONSTRAINT fk_res_soli_examen FOREIGN KEY ( soli_examen_id_soli_examen )
        REFERENCES solicitud_examen ( id_solicitud_examen );

ALTER TABLE servicio
    ADD CONSTRAINT fk_serv_atc_medica FOREIGN KEY ( atencion_medica_id_atencion )
        REFERENCES atencion_medica ( id_atencion );

ALTER TABLE solicitud_examen
    ADD CONSTRAINT fk_soli_examen_atc_medica FOREIGN KEY ( atencion_medica_id_atencion )
        REFERENCES atencion_medica ( id_atencion );

ALTER TABLE solicitud_procedimiento
    ADD CONSTRAINT fk_soli_proc_proc FOREIGN KEY ( procedimiento_id_procedimiento )
        REFERENCES procedimiento ( id_procedimiento );

ALTER TABLE solicitud_procedimiento
    ADD CONSTRAINT fk_soli_proc_soli_examen FOREIGN KEY ( soli_examen_id_soli_examen )
        REFERENCES solicitud_examen ( id_solicitud_examen );

ALTER TABLE tipo_pago
    ADD CONSTRAINT fk_tipo_pago_atc_med FOREIGN KEY ( atencion_medica_id_atencion )
        REFERENCES atencion_medica ( id_atencion );



-- Informe de Resumen de Oracle SQL Developer Data Modeler: 
-- 
-- CREATE TABLE                            19
-- CREATE INDEX                             0
-- ALTER TABLE                             53
-- CREATE VIEW                              0
-- ALTER VIEW                               0
-- CREATE PACKAGE                           0
-- CREATE PACKAGE BODY                      0
-- CREATE PROCEDURE                         0
-- CREATE FUNCTION                          0
-- CREATE TRIGGER                           0
-- ALTER TRIGGER                            0
-- CREATE COLLECTION TYPE                   0
-- CREATE STRUCTURED TYPE                   0
-- CREATE STRUCTURED TYPE BODY              0
-- CREATE CLUSTER                           0
-- CREATE CONTEXT                           0
-- CREATE DATABASE                          0
-- CREATE DIMENSION                         0
-- CREATE DIRECTORY                         0
-- CREATE DISK GROUP                        0
-- CREATE ROLE                              0
-- CREATE ROLLBACK SEGMENT                  0
-- CREATE SEQUENCE                          0
-- CREATE MATERIALIZED VIEW                 0
-- CREATE MATERIALIZED VIEW LOG             0
-- CREATE SYNONYM                           0
-- CREATE TABLESPACE                        0
-- CREATE USER                              0
-- 
-- DROP TABLESPACE                          0
-- DROP DATABASE                            0
-- 
-- REDACTION POLICY                         0
-- 
-- ORDS DROP SCHEMA                         0
-- ORDS ENABLE SCHEMA                       0
-- ORDS ENABLE OBJECT                       0
-- 
-- ERRORS                                   0
-- WARNINGS                                 0
