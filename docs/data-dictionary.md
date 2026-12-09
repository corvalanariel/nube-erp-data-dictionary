# Data Dictionary

This document describes the fields and source data in the CSV snapshots.

## Files and record layout

| File | Contents | Fields |
| --- | --- | ---: |
| `data/csv/DiccionarioNubeERP.csv` | One row per selected table column, with table metadata repeated on each row. | 30 |
| `data/csv/DiccionarioNubeERP_Vistas.csv` | One row per selected view column, with view metadata repeated on each row. | 31 |

Both files use English `snake_case` headers. Their aliases are defined by the corresponding `SELECT` lists in `sql/`.

## Language sources

- `*_original` description and help fields come from the base iDempiere column metadata and contain the original text (English in these exports).
- `*_es_py` description and help fields come from `AD_Element_Trl` for `AD_Language = 'es_PY'`. They may be empty when no translation is available.
- Table and view display names use `AD_Table_Trl.name` for `es_PY`, falling back to the base `AD_Table.name`.
- Column display names use `AD_Column_Trl.name` for `es_PY`, falling back to the base column name.
- Column display labels prefer the translated element print name, then translated element name, translated column name, and finally the base column name.
- Table and view descriptions are source descriptions only; the queries do not select translated table or view descriptions.

## Table CSV fields

| Header | Meaning |
| --- | --- |
| `ad_table_id` | iDempiere table identifier. |
| `table_name` | Technical table name. |
| `table_display_name` | Display name, translated to `es_PY` when available. |
| `table_description_original` | Base table description. |
| `ad_column_id` | iDempiere column identifier. |
| `column_name` | Technical column name. |
| `column_display_name` | Display name, translated to `es_PY` when available. |
| `column_display_label` | Label using the translation and fallback order described above. |
| `column_description_original` | Base column description. |
| `column_description_es_py` | Paraguay Spanish column description. |
| `column_help_original` | Base column help text. |
| `column_help_es_py` | Paraguay Spanish column help text. |
| `ad_reference_id` | iDempiere reference identifier. |
| `reference_type_name` | Reference type name. |
| `field_length` | Configured field length. |
| `is_key` | Whether the column is marked as a key. |
| `is_parent` | Whether the column is marked as a parent. |
| `is_mandatory` | Whether the column is mandatory. |
| `is_identifier` | Whether the column participates in the record identifier. |
| `is_translated` | Whether the column is marked as translatable. |
| `is_updateable` | Whether the column is updateable. |
| `read_only_logic` | Read-only logic expression. |
| `default_value` | Configured default value. |
| `callout` | Configured iDempiere callout. |
| `ad_reference_value_id` | Identifier of the reference value definition. |
| `reference_value_name` | Reference value name. |
| `validation_rule_name` | Validation rule name. |
| `validation_rule_code` | Validation rule expression. |
| `column_sql` | SQL expression for a virtual column, when configured. |
| `sequence_number` | Column sequence from the iDempiere dictionary. |

## View CSV fields

The view CSV uses the same column metadata fields as the table CSV. Its first five fields describe the view:

| Header | Meaning |
| --- | --- |
| `ad_table_id` | iDempiere table identifier for the view. |
| `view_name` | Technical view name. |
| `view_display_name` | Display name, translated to `es_PY` when available. |
| `view_description_original` | Base view description. |
| `is_view` | Indicates whether the dictionary object is a view (`Y`). |

The remaining 26 fields are the column fields listed above, beginning with `ad_column_id`.

## Query filters and ordering

- The table query selects active tables and active columns, and excludes views (`COALESCE(isview, 'N') = 'N'`).
- The view query selects objects marked as views and active columns. It does not currently filter the view object's own `isactive` flag.
- Both queries order rows by object name, column sequence, and column name.

These details describe the SQL currently in the repository; update this document if the query filters or aliases change.
