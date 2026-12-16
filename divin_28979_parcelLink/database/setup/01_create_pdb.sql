-- ============================================================
-- Name        : Divin Izere
-- Student ID  : 28979
-- Email       : Izeredivin46@gmail.com
-- Group       : I
-- Project     : PARCEL LINK - Logistics and Supply Chain
-- Course      : INSY 8311 - Database Development with PL/SQL
-- ============================================================
-- Phase III, Task 1: create the pluggable database.
-- RUN AS: SYSDBA, connected to the CDB root (CDB$ROOT).
-- Group I, so the PDB name is i_28979_divin_parcellink_db (27 characters).
DEFINE pdb_name = i_28979_divin_parcellink_db

SHOW CON_NAME;

-- Option A: Oracle Managed Files is on (db_create_file_dest is set)
CREATE PLUGGABLE DATABASE &pdb_name
  ADMIN USER pdb_setup IDENTIFIED BY "Setup#2026"
  ROLES = (CONNECT);

-- Option B: no OMF. Comment out Option A and use your own seed path:
-- CREATE PLUGGABLE DATABASE &pdb_name
--   ADMIN USER pdb_setup IDENTIFIED BY "Setup#2026"
--   FILE_NAME_CONVERT = ('<path>/pdbseed/', '<path>/&pdb_name/');

ALTER PLUGGABLE DATABASE &pdb_name OPEN;
-- Auto-open after every CDB restart:
ALTER PLUGGABLE DATABASE &pdb_name SAVE STATE;

SHOW PDBS;
