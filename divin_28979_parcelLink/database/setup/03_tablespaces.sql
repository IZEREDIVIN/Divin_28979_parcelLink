-- ============================================================
-- Name        : Divin Izere
-- Student ID  : 28979
-- Email       : Izeredivin46@gmail.com
-- Group       : I
-- Project     : PARCEL LINK - Logistics and Supply Chain
-- Course      : INSY 8311 - Database Development with PL/SQL
-- ============================================================
-- Phase III, Task 3: tablespaces for PARCEL LINK.
-- RUN AS: SYSDBA, inside your PDB.
DEFINE pdb_name = i_28979_divin_parcellink_db
-- Folder that will hold the datafiles (must exist). Example: /opt/oracle/oradata/XE/&pdb_name
DEFINE dbf_dir  = '<path_to_pdb_datafile_folder>'
ALTER SESSION SET CONTAINER = &pdb_name;

CREATE TABLESPACE parcellink_data
  DATAFILE '&dbf_dir/parcellink_data01.dbf' SIZE 100M
  AUTOEXTEND ON NEXT 10M MAXSIZE 1G;

CREATE TABLESPACE parcellink_idx
  DATAFILE '&dbf_dir/parcellink_idx01.dbf' SIZE 50M
  AUTOEXTEND ON NEXT 10M MAXSIZE 500M;

CREATE TEMPORARY TABLESPACE parcellink_temp
  TEMPFILE '&dbf_dir/parcellink_temp01.dbf' SIZE 50M
  AUTOEXTEND ON NEXT 10M MAXSIZE 500M;

ALTER USER divin_admin
  DEFAULT TABLESPACE parcellink_data
  TEMPORARY TABLESPACE parcellink_temp
  QUOTA UNLIMITED ON parcellink_data
  QUOTA UNLIMITED ON parcellink_idx;
