-- ============================================================
-- Name        : Divin Izere
-- Student ID  : 28979
-- Email       : Izeredivin46@gmail.com
-- Group       : I
-- Project     : PARCEL LINK - Logistics and Supply Chain
-- Course      : INSY 8311 - Database Development with PL/SQL
-- ============================================================
-- Phase III, Task 6: verification. Spool the output as evidence.
-- RUN AS: divin_admin inside the PDB (or SYSDBA for v$ views).
SPOOL ../../screenshots/phase3_verify.txt
SET LINESIZE 200 PAGESIZE 100
COL name FORMAT A35
COL tablespace_name FORMAT A20
COL file_name FORMAT A60

SELECT SYSTIMESTAMP AS run_at FROM dual;
SHOW CON_NAME;

PROMPT 1) PDB exists and is open
SELECT name, open_mode FROM v$pdbs;

PROMPT 2) Admin user default and temporary tablespaces
SELECT username, default_tablespace, temporary_tablespace
FROM dba_users WHERE username = 'DIVIN_ADMIN';

PROMPT 3) Data and index tablespaces: size, autoextend, max size
SELECT tablespace_name, file_name, bytes/1024/1024 AS size_mb, autoextensible,
       maxbytes/1024/1024 AS max_mb, increment_by*8192/1024/1024 AS next_mb
FROM dba_data_files WHERE tablespace_name LIKE 'PARCELLINK%';

PROMPT 3b) Temporary tablespace
SELECT tablespace_name, file_name, bytes/1024/1024 AS size_mb, autoextensible,
       maxbytes/1024/1024 AS max_mb
FROM dba_temp_files WHERE tablespace_name LIKE 'PARCELLINK%';

PROMPT 4) Archive log mode
SELECT name, log_mode FROM v$database;
SPOOL OFF
