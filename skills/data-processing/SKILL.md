---
name: data-processing
description: Parse, transform, validate and move data reliably - CSV/JSON/Excel/PDF parsing, ETL and data pipelines, schema validation, deduplication, and batch processing of large files. Use when extracting data from files, cleaning or normalizing messy datasets, building an ingestion or ETL pipeline, validating data against a schema, processing many files in batch, or debugging encoding, type, or memory issues in a data workflow.
license: MIT
compatibility: Works in Claude Code, OpenCode and pi. Pure-markdown guidance, no runtime dependencies.
metadata:
  version: "1.0"
  domain: data
---

# Data Processing

Workflow for reliable data parsing, transformation, validation and batch processing. Treat all incoming data as untrusted and possibly malformed; validate at the boundary and fail with clear, actionable errors.

## When to use

- Parsing or extracting data from CSV, JSON, Excel, or PDF.
- Cleaning, normalizing, or deduplicating messy datasets.
- Building an ETL / ingestion pipeline.
- Validating data against a schema.
- Processing large files or many files in batch.

## Engineering standards (apply to every task)

- **Languages & tools.** Stack-agnostic: detect the language and libraries in use, then apply idiomatic patterns — Python (pandas, polars, csv, openpyxl), TypeScript/JavaScript (Node streams), Go, Java, or shell. Pick streaming-capable APIs for large data.
- **Clean code.** Intention-revealing names; small single-responsibility functions per pipeline stage; DRY; pure transform functions where possible; no dead code.
- **TDD & tests.** Prefer red-green-refactor. Ship each transform/validator together with its unit test, using representative fixtures including malformed and edge-case rows (AAA, deterministic, isolated). Add an end-to-end test on a small sample dataset.
- **Code documentation.** Document the input/output schema, assumptions (encoding, delimiter), and any non-obvious transform or trade-off. Do NOT write comments that narrate what the code already says.
- **Hygiene.** No noise comments. No generic or decorative emojis in code, commits, or docs unless the user explicitly asks. Match the existing code style. Reply in the user's language.

## Workflow

1. **Inspect a real sample first.** Check encoding, delimiter, headers, types, null markers, and a few edge rows before writing any transform.
2. **Define the target schema explicitly.** Know the output shape, required fields, and types before transforming. Validate against it.
3. **Separate the stages.** Extract > validate > transform > load. Each stage is independently testable and re-runnable.
4. **Stream, don't slurp.** For large files, process row-by-row / chunk-by-chunk; never load the whole file into memory.
5. **Make it idempotent and resumable.** Re-running on the same input must not duplicate or corrupt data. Track progress for long batches.
6. **Quarantine bad records**, don't crash the whole job. Collect and report rejects with row numbers and reasons.

## Parsing checklist

- Detect and set encoding explicitly (UTF-8 vs latin-1 vs UTF-16/BOM).
- For CSV: handle quoted fields, embedded delimiters/newlines, and ragged rows.
- For JSON: stream large arrays; validate structure before access.
- For Excel: handle multiple sheets, merged cells, and typed-vs-text cells.
- For PDF: distinguish text-layer extraction from OCR (scanned docs need OCR).
- Normalize whitespace, dates, numbers, and null markers to a canonical form.

## Validation checklist

- Required fields present and non-empty.
- Types coerced and range/format-checked (dates, emails, currency, IDs).
- Referential checks (foreign keys, allowed enums).
- Duplicate detection on the right business key.
- Reject report includes row number, field, value, and reason.

## Batch / scale checklist

- Process in chunks with bounded memory.
- Parallelize independent work, but bound concurrency to the sink's capacity.
- Checkpoint progress so a failed run resumes instead of restarting.
- Log throughput and reject counts; surface a final summary.
- Use transactions/upserts on the load step to stay idempotent.

## Anti-patterns to flag in review

- Reading an entire large file into memory.
- Assuming a fixed delimiter/encoding without detecting it.
- Silent type coercion that drops or mangles data.
- A single bad row aborting an entire batch.
- Loads that duplicate rows on re-run (no idempotency key).
- Regex "parsing" of structured formats (CSV/JSON) instead of a real parser.

## Output expectations

Deliver the pipeline/script plus a short note on assumptions (encoding, schema) and how rejects are reported. When reviewing, group findings by severity (blocker / should-fix / nit) with concrete fixes. Always answer in the user's language.
