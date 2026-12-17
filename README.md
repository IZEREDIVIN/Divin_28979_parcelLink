# PARCEL LINK

**Logistics and Supply Chain Database System (Oracle + PL/SQL)**

| | |
|---|---|
| **Student** | Divin Izere |
| **Student ID** | 28979 |
| **Email** | Izeredivin46@gmail.com |
| **Group** | I |
| **PDB name** | `i_28979_divin_parcellink_db` |
| **Course** | INSY 8311 – Database Development with PL/SQL (Instructor: Eric Maniraguha) |
| **GitHub** | https://github.com/IZEREDIVIN/Divin_28979_parcelLink |

---

## Problem and Objectives

**Problem:** Parcel companies often track shipments in spreadsheets or paper files. Parcels get lost or delayed, records are duplicated, driver and vehicle workloads are unclear, nobody can show who changed a record, and managers cannot get reliable reports.

**Main objective:** Build a normalised, secure Oracle database with PL/SQL logic that manages the full parcel delivery lifecycle and supports data-driven decisions.

**Specific objectives:**
1. Normalise a real dataset (500+ anonymised records) into 3NF with at least 5 related tables.
2. Build the system in its own PDB with tablespaces and an admin user.
3. Implement procedures, functions and a package for the delivery lifecycle.
4. Use window functions to rank routes and drivers and to compute running revenue.
5. Enforce "no INSERT, UPDATE or DELETE on weekdays or upcoming-month holidays" with triggers and an audit log.
6. Apply role-based access and SQL-injection protection.
7. Connect a live innovation tool to the database.

---

## Phases at a Glance

### Phase 0 – Proposal
Choose the project, dataset and innovation option, and record the research in `docs/research/research_log.md`.
**Status:** To do

### Phase I – Business Process Modeling
- **Process:** Parcel Registration, Dispatch and Delivery.
- **Actors:** sender, receiver, branch clerk, dispatcher, warehouse officer, driver, manager, payment provider, notification service.
- **Key decisions:** parcel accepted? fee paid? driver and vehicle available? recipient available (retry up to 3 times, then return)?
- **Tool:** draw.io (diagrams.net)
- **Published diagram link:** `<paste File → Publish → Link>`
- **Files:** `docs/business_process/` (diagram PDF and explanation PDF)

**Status:** In progress

### Phase II – Data Sourcing, Normalisation, Logical Design
- Raw data kept untouched in `data/raw/`, described in `data/dataset_card.md`.
- Quality problems reported as counts (missing values, duplicates, spelling variants).
- Normalised step by step: UNF → 1NF → 2NF → 3NF.
- Every raw field mapped to a target table and column.
- **Files:** `docs/design/normalization.md`, `docs/design/erd.png`, `docs/design/data_dictionary.md`

**Dataset:** `<name, link, licence, size>` file:///C:/Users/divin/Downloads/embed.html
**Status:** To do

### Phase III – Database Creation
- PDB `i_28979_divin_parcellink_db`, opened and state saved.
- Admin user `divin_admin` with the DBA role.
- Tablespaces: `parcellink_data` (100M), `parcellink_idx` (50M), `parcellink_temp` (50M).
- Archive log mode checked. ARCHIVELOG is enabled on a local install only.
- EM Express on port **5579**.
- **Files:** `database/setup/01_create_pdb.sql` to `06_em_express.sql`

**Status:** Scripts ready, run them and capture evidence

### Phase IV – Tables, Loading and Validation
- Tables in 3NF with named constraints (`pk_`, `fk_`, `uq_`, `ck_`), all ENABLED and VALIDATED.
- Referential rules chosen for every foreign key: CASCADE, SET NULL and NO ACTION.
- Indexes on every foreign key, stored in `parcellink_idx`.
- At least three views, including one read-only.
- Data loaded through a text staging table, then cleaned and inserted parent tables first.
- **Files:** `database/ddl/`, `database/dml/`, `database/tests/`

**Status:** To do

### Phase V – PL/SQL Development
- **Procedures:** `register_parcel`, `assign_driver`, `update_delivery_status`, `record_payment`
- **Functions:** `calc_delivery_fee`, `is_valid_delivery_time`, `get_customer_info`
- **Package:** `parcel_link_pkg` with a private helper
- **Cursor:** explicit cursor with `BULK COLLECT` / `FORALL`
- **Window functions:** route ranking, driver performance, `LAG` comparison, running revenue
- Exception handling in every subprogram. `COMMIT`, `ROLLBACK` and `SAVEPOINT` with a rollback proof.
- **Files:** `plsql/`, `tests/`

**Status:** To do

### Phase VI – Triggers, Auditing and Security
- **Rule:** no INSERT, UPDATE or DELETE on weekdays or on public holidays of the upcoming month.
- `HOLIDAYS` table and a function that checks weekday or holiday.
- Simple triggers and one compound trigger with clear error messages.
- `AUDIT_LOG` records user, date and time, table, operation and result (ALLOWED or DENIED). Denied attempts survive the rollback through an autonomous transaction.
- SQL Trace and TKPROF on two transactions, compared.
- Role-based access control and SQL-injection protection with bind variables.
- **Files:** `plsql/triggers/`, `queries/`, `trace/`, `docs/phase6_report.pdf`

**Status:** To do

### Phase VII – Innovation, Pipeline and Presentation
- **Innovation:** PARCEL LINK Clerk Portal, a web app connected live to my PDB (see [Innovation](#innovation)).
- Data pipeline diagram: raw data → quality check and design → PDB → cleaning and loading → business logic → triggers and audit → innovation → final results. Saved as `docs/pipeline/data_pipeline.png`.
- Final presentation (maximum 10 slides) in `docs/presentation/`, plus a live demo on my own PDB.
- **Files:** `innovation/`, `docs/pipeline/`, `docs/presentation/`

**Status:** To do

---

## Innovation

**PARCEL LINK Clerk Portal** – a simple web app that lets staff use the database without SQL Developer.

| | |
|---|---|
| **Option** | User interface (with a small dashboard and audit view) |
| **Tool** | Python 3 with Streamlit and the `oracledb` driver |
| **Connects to** | My PDB `i_28979_divin_parcellink_db` |
| **Folder** | [`innovation/`](innovation/) (source, README, screenshots) |

**What it does:**
1. **Register a parcel:** a clerk fills in a form and the app calls `parcel_link_pkg.register_parcel`.
2. **Update delivery status:** the app calls `update_delivery_status`.
3. **Track a parcel:** shows its full status history from `SHIPMENT_STATUS_HISTORY`.
4. **Dashboard:** deliveries per route and driver performance, read from the Phase V views and window-function queries.
5. **Audit view:** denied and allowed attempts per user, read from `AUDIT_LOG`.

**How it stays secure:**
- The app logs in as a limited user that can only `EXECUTE` the package and `SELECT` the views. It has no direct `INSERT`, `UPDATE` or `DELETE` on the tables.
- All business rules stay in PL/SQL. If the app tries to register a parcel on a weekday or holiday, the Phase VI trigger denies it, the app shows the Oracle error message, and the attempt appears as DENIED in `AUDIT_LOG`.
- Every query uses bind variables, so SQL injection through the forms fails.
- Credentials come from environment variables, never from the code or from GitHub.

**Run it:**
```bash
cd innovation
pip install streamlit oracledb pandas
set PARCEL_DB_USER=<app_user>
set PARCEL_DB_PASSWORD=<your_password>
set PARCEL_DB_DSN=localhost:1521/i_28979_divin_parcellink_db
streamlit run app.py
```
(On macOS or Linux use `export` instead of `set`.)

**Live demo plan:** register a parcel on an allowed day and show the new rows → try the same on a weekday and show the denial message → open the audit view and show the DENIED row.

---

## How to Run

> Never commit passwords. Use `<your_password>` placeholders.

```bash
git clone https://github.com/IZEREDIVIN/Divin_28979_parcelLink.git
cd Divin_28979_parcelLink/database/setup
sqlplus sys/<your_sys_password>@//localhost:1521/<CDB_SERVICE> as sysdba
```

```sql
@01_create_pdb.sql
@02_create_user.sql
@03_tablespaces.sql   -- set dbf_dir first
@06_em_express.sql
@04_archive_log.sql
@05_verify.sql
```

```sql
CONNECT divin_admin/<your_password>@//localhost:1521/i_28979_divin_parcellink_db
```

Then run, in file-number order:
1. `database/ddl/` (tables, constraints, indexes, views)
2. `database/dml/` (staging, cleaning, loading)
3. `plsql/` (procedures, functions, packages, triggers, analytics)
4. `database/tests/` and `tests/`

See `innovation/README.md` for the innovation tool.

---

## Security Summary

| Area | Approach |
|---|---|
| Rule enforcement | Weekday and holiday triggers on all protected tables |
| Auditing | `AUDIT_LOG` records every attempt, allowed or denied |
| Access control | Role-based privileges; users without privileges are blocked |
| SQL injection | Bind variables and validated input; attempt tested and shown to fail |
| Innovation | The portal uses a limited user that can only call the package, so it cannot bypass the triggers |

---

## Challenges and Future Work

**Challenges** (fill in with the real problems I met and how I solved them):
- `<challenge 1 → solution>`
- `<challenge 2 → solution>`

**Future work:** real-time tracking, SMS or email notifications, route optimisation, delay prediction and a mobile app for drivers.

---

## Repository Structure

```
Divin_28979_parcelLink/
├── README.md
├── data/                 raw/ · dataset_card.md
├── docs/                 research · proposal · business_process · design · pipeline · presentation · phase6_report.pdf
├── database/             setup · ddl · dml · tests
├── plsql/                procedures · functions · packages · analytics · triggers
├── queries/              audit log and test queries
├── tests/                test scripts and results
├── trace/                TKPROF output
├── innovation/           README · source · screenshots
└── screenshots/          evidence showing the PDB name
```

Every script starts with a comment header (name, student ID, email, group, project).

---

*"Commit to the Lord whatever you do, and he will establish your plans." – Proverbs 16:3*
**Excel with excellence!**
