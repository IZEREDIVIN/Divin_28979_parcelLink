-- ============================================================
-- Name        : Divin Izere
-- Student ID  : 28979
-- Email       : Izeredivin46@gmail.com
-- Group       : I
-- Project     : PARCEL LINK - Logistics and Supply Chain
-- Course      : INSY 8311 - Database Development with PL/SQL
-- ============================================================
-- Phase III, Task 5: EM Express HTTPS port 55xx (xx = last 2 digits of 28979 = 79).
-- RUN AS: SYSDBA, inside your PDB.
DEFINE pdb_name = i_28979_divin_parcellink_db
ALTER SESSION SET CONTAINER = &pdb_name;

EXEC DBMS_XDB_CONFIG.SETHTTPSPORT(5579);
SELECT DBMS_XDB_CONFIG.GETHTTPSPORT FROM dual;
-- Browse to https://localhost:5579/em and log in as divin_admin (container = PDB name).
-- If EM Express is unavailable, use SQL Developer > DBA panel and show the same info.
