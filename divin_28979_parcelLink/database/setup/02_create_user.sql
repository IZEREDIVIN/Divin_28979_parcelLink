-- ============================================================
-- Name        : Divin Izere
-- Student ID  : 28979
-- Email       : Izeredivin46@gmail.com
-- Group       : I
-- Project     : PARCEL LINK - Logistics and Supply Chain
-- Course      : INSY 8311 - Database Development with PL/SQL
-- ============================================================
-- Phase III, Task 2: create the PDB admin user.
-- RUN AS: SYSDBA. Switches into your PDB first.
DEFINE pdb_name = i_28979_divin_parcellink_db
ALTER SESSION SET CONTAINER = &pdb_name;

-- Lab-only weak password (exam convention). Never do this on a real system.
CREATE USER divin_admin IDENTIFIED BY divin;
GRANT CREATE SESSION TO divin_admin;
GRANT DBA TO divin_admin;

-- Confirm connection (take a screenshot showing the PDB name):
-- CONNECT divin_admin/divin@//localhost:1521/&pdb_name
-- SHOW USER;
-- SHOW CON_NAME;
