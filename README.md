# nube ERP Data Dictionary

Technical data dictionary for nube ERP based on iDempiere.

## Purpose

This repository contains iDempiere application dictionary metadata for implementation, customization, support, BI reporting, development, and database analysis. It includes CSV snapshots and the SQL queries used to generate them.

## Repository contents

| Path | Description |
| --- | --- |
| `data/csv/DiccionarioNubeERP.csv` | Metadata for tables and their columns. |
| `data/csv/DiccionarioNubeERP_Vistas.csv` | Metadata for views and their columns. |
| `sql/generate-table-dictionary.sql` | Query for the table CSV. |
| `sql/generate-view-dictionary.sql` | Query for the view CSV. |
| `docs/data-dictionary.md` | CSV fields, language sources, and query filters. |
| `docs/generation-guide.md` | Steps and checks for regenerating the CSV files. |

## Language and translations

CSV headers use English `snake_case` aliases. The original description and help fields contain the base iDempiere text, which is English in these exports. The corresponding `_es_py` fields contain the Paraguay Spanish (`es_PY`) translation from `AD_Element_Trl` when one exists.

Table, view, and column display names use `es_PY` translations when available and fall back to their base names. Table and view descriptions are included only from the base dictionary; these exports do not include translated table or view descriptions.

## Snapshot coverage

Counts below describe the CSV files currently tracked in this repository. They can change when the exports are regenerated from another iDempiere database.

| Dataset | Column records | Distinct tables or views | CSV fields |
| --- | ---: | ---: | ---: |
| Tables | 17,548 | 834 | 30 |
| Views | 7,592 | 110 | 31 |

## Typical uses

- Technical ERP documentation and developer onboarding.
- BI, reporting, and Pentaho development.
- SQL query analysis and support.
- Implementation and maintenance guides.

## Security

The repository is intended to contain iDempiere metadata, not production transactions, credentials, tokens, or database connection strings. Review exported metadata before committing a new snapshot.

## Author

Ariel Corvalán  
Founder of nube ERP  
[nube.com.py](https://nube.com.py)
