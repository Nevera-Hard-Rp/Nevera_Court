# Upgrade scripts — older databases only

**New install? Skip this folder.** Use `../nevera_court.sql` + `../nevera_court_laws.sql`.

Updating an older Nevera Court:

1. Run `../nevera_court.sql` again — adds every missing table and the Judicial Police columns. No rows are deleted.
2. The resource adds the newest columns itself on start (audit `license`, Judicial Police `acknowledged_by_license`).
   If your MySQL user may not ALTER tables, run `audit_rockstar_license.sql` and `judicial_claim_license.sql` once.

Only if the console / troubleshooting tells you to:

| File | When |
|---|---|
| `05_migrate_laws_i18n_columns.sql` | Very old DB without `title_hr/de/fr/es` on laws |
| `migrate_law_i18n.sql` · `migrate_law_es.sql` · `05_seed_laws_es.sql` | Same — old law language columns / Spanish texts |
| `06_migrate_forms_sig_image.sql` | Console: `doj_forms.sig_hash/image_url missing` |
| `esx_identifier_length.sql` | ESX DB created before the 100-char id columns |
| `audit_rockstar_license.sql` · `judicial_claim_license.sql` | Only if auto-add on start is not allowed |
