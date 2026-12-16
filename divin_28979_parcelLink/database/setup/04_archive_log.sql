-- ============================================================
-- Name        : Divin Izere
-- Student ID  : 28979
-- Email       : Izeredivin46@gmail.com
-- Group       : I
-- Project     : PARCEL LINK - Logistics and Supply Chain
-- Course      : INSY 8311 - Database Development with PL/SQL
-- ============================================================
-- Phase III, Task 4: archive logging.
-- RUN AS: SYSDBA in CDB$ROOT.

-- WHY ARCHIVELOG CANNOT BE SET FOR ONE PDB:
-- Redo logs and archived logs belong to the whole container database (CDB).
-- All PDBs share one instance, one set of online redo logs and one control file.
-- Archive mode is therefore stored at CDB level and changing it needs a restart
-- of the entire CDB, which would affect every PDB on the server.

-- 1) Check current mode (safe on the shared lab server):
SELECT name, log_mode FROM v$database;
ARCHIVE LOG LIST;

-- 2) LOCAL INSTALLATION ONLY. Do NOT run on the shared lab server.
-- SHUTDOWN IMMEDIATE;
-- STARTUP MOUNT;
-- ALTER DATABASE ARCHIVELOG;
-- ALTER DATABASE OPEN;
-- ALTER PLUGGABLE DATABASE ALL OPEN;
-- SELECT log_mode FROM v$database;
