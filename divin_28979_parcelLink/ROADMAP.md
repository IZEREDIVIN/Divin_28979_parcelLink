# PARCEL LINK - Build Roadmap (do the phases in this order)

| Phase | What you do | Output in repo |
|---|---|---|
| 0 | Proposal: problem, objectives, dataset choice, innovation option | docs/proposal/, docs/research/research_log.md |
| I | Draw swimlane diagram YOURSELF in draw.io, publish link | docs/business_process/ |
| II | Download dataset (500+ rows, anonymised), quality counts, UNF to 3NF, ERD | data/, docs/design/ |
| III | PDB, admin user, tablespaces, archive log, EM Express | database/setup/ (ready) |
| IV | Tables, constraints, indexes, views, staging, cleaning, load | database/ddl, dml, tests |
| V | 3-5 procedures, 3-5 functions, package, cursor, window functions | plsql/ |
| VI | HOLIDAYS, audit log, triggers, TKPROF, security | plsql/triggers, trace/, queries/ |
| VII | Innovation, pipeline diagram, README, 10-slide deck, live demo | innovation/, docs/pipeline, docs/presentation |

Rules: every script starts with the header (name, ID, group, project);
every screenshot shows the PDB name; never commit passwords.
