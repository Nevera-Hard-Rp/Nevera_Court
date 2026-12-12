# Companion resources

**NEVERA Documents** (`nevera_documents`) is a **separate Tebex product**. It is **not** shipped inside Nevera Court (escrow would leak the paid printer source).

Nevera Court includes its own A4 viewer: inventory **Use** on `document_a4` opens the filled form in Court NUI.

If you also own **nevera_documents** (works with `ox_inventory` or `qb-inventory` and `ox_target` or `qb-target`; on ESX it needs `ox_inventory`), `ensure` it **before** Court. Court will then open documents in the printer UI instead.

```cfg
ensure nevera_documents    # before Court — only if you bought NEVERA Documents
ensure Nevera_Court
```

Add `Nevera_Court` (or `Nevera_Court_Lite`) to `Config.ExportAllowlist` in nevera_documents.

Do **not** paste a second `document_a4` from the printer item file (Court owns A4).
