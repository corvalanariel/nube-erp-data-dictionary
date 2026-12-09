# Generation Guide

This guide explains how to regenerate the dictionary CSV snapshots from an iDempiere PostgreSQL database.

## Source files

| Output | Query |
| --- | --- |
| `data/csv/DiccionarioNubeERP.csv` | `sql/generate-table-dictionary.sql` |
| `data/csv/DiccionarioNubeERP_Vistas.csv` | `sql/generate-view-dictionary.sql` |

The queries read iDempiere dictionary metadata, including `AD_Table`, `AD_Column`, their translation tables, references, and validation rules. They do not query ERP transaction records.

## Export procedure

1. Connect to the iDempiere PostgreSQL database whose dictionary you want to document.
2. Run `sql/generate-table-dictionary.sql` and export the complete result to `data/csv/DiccionarioNubeERP.csv`.
3. Run `sql/generate-view-dictionary.sql` and export the complete result to `data/csv/DiccionarioNubeERP_Vistas.csv`.
4. Preserve the query's English column aliases, column order, Unicode text, and CSV quoting. Descriptions may contain commas, quotes, or line breaks.
5. Review the new CSV files against the checks below before committing them.

## Translation behavior

- Base description and help values are retained as the original text (English in these exports).
- `column_description_es_py` and `column_help_es_py` come from `AD_Element_Trl` for `AD_Language = 'es_PY'`.
- Table, view, and column display names use the `es_PY` translation when available and fall back to the base name.
- Table and view descriptions remain in their base form; the queries do not select translated table or view descriptions.
- Missing translated description or help values remain null in the query result. Display-name fields use their explicit `COALESCE` fallbacks.

See [data-dictionary.md](data-dictionary.md) for every CSV field and its source.

## Query scope

- The table query includes active tables and active columns, excluding views.
- The view query includes objects marked as views and active columns. It does not currently filter `AD_Table.isactive` for the view object.
- Both queries order results by object name, column sequence, and column name.

The SQL files have had redundant blank lines removed; their `SELECT` fields, joins, filters, and ordering are unchanged by that formatting cleanup.

## Checks before commit

- Confirm the table CSV has the 30 headers and the view CSV has the 31 headers defined by the SQL aliases.
- Confirm each CSV row has the same number of fields as its header and that the file can be parsed as CSV.
- Confirm the original description/help and the corresponding `es_PY` translation fields are present.
- Review changes to the row counts and translations against the database snapshot you intended to export.
- Keep the two output files in `data/csv/` and commit them together with any SQL or documentation changes that affect their schema.

The current row and object counts are listed in the repository README; they describe the tracked snapshot and can change after regeneration.
