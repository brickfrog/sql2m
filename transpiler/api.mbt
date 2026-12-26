///|
/// Translate a DuckDB `json_serialize_sql` document into Power Query M.
///
/// `ast_json` is the raw output of `json_serialize_sql(query)`.
/// `catalog_json` describes the base tables:
/// `{"tables":[{"name":"orders","columns":[{"name":"id","type":"INTEGER"}]}]}`.
///
/// Returns a JSON document: `{"ok":true,"m":"let ...","warnings":[...]}` or
/// `{"ok":false,"error":"..."}`.
pub fn transpile(ast_json : String, catalog_json : String) -> String {
  let result : Json = try {
    let m = compile_document(ast_json, catalog_json)
    { "ok": true, "m": Json(m.text), "warnings": Json(m.warnings) }
  } catch {
    Refuse(msg) => { "ok": false, "error": Json(msg) }
    err => { "ok": false, "error": Json("internal error: " + err.to_string()) }
  }
  result.stringify()
}
