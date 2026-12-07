SELECT
    t.ad_table_id,
    t.tablename AS view_name,
    COALESCE(tt.name, t.name) AS view_display_name,
    t.description AS view_description_original,
    t.isview AS is_view,

    c.ad_column_id,
    c.columnname AS column_name,
    COALESCE(ct.name, c.name) AS column_display_name,
    COALESCE(et.printname, et.name, ct.name, c.name) AS column_display_label,
    c.description AS column_description_original,
    et.description AS column_description_es_py,
    c.help AS column_help_original,
    et.help AS column_help_es_py,

    c.ad_reference_id,
    r.name AS reference_type_name,
    c.fieldlength AS field_length,

    c.iskey AS is_key,
    c.isparent AS is_parent,
    c.ismandatory AS is_mandatory,
    c.isidentifier AS is_identifier,
    c.istranslated AS is_translated,
    c.isupdateable AS is_updateable,

    c.readonlylogic AS read_only_logic,
    c.defaultvalue AS default_value,
    c.callout AS callout,

    c.ad_reference_value_id,
    rv.name AS reference_value_name,

    vr.name AS validation_rule_name,
    vr.code AS validation_rule_code,

    c.columnsql AS column_sql,
    c.seqno AS sequence_number

FROM ad_table t
JOIN ad_column c
    ON c.ad_table_id = t.ad_table_id

LEFT JOIN ad_table_trl tt
    ON tt.ad_table_id = t.ad_table_id
   AND tt.ad_language = 'es_PY'

LEFT JOIN ad_column_trl ct
    ON ct.ad_column_id = c.ad_column_id
   AND ct.ad_language = 'es_PY'

LEFT JOIN ad_element_trl et
    ON et.ad_element_id = c.ad_element_id
   AND et.ad_language = 'es_PY'

LEFT JOIN ad_reference r
    ON r.ad_reference_id = c.ad_reference_id

LEFT JOIN ad_reference rv
    ON rv.ad_reference_id = c.ad_reference_value_id

LEFT JOIN ad_val_rule vr
    ON vr.ad_val_rule_id = c.ad_val_rule_id

WHERE t.isactive = 'Y'
  AND c.isactive = 'Y'
  AND t.isview = 'Y'

ORDER BY
    t.tablename,
    c.seqno,
    c.columnname;
