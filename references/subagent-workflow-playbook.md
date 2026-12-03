# Subagent & Dynamic Workflow Playbook (Mode B)

Use **Mode B** when:
- You are running unattended/headless (`scripts/overnight-serendipity.sh` with `agy -p /goal`), where `/swarm` UI monitoring is absent and quota predictability matters; OR
- A topic has 2–4 clean research vectors and you want **85–95% Prompt Cache hits** via clean-room subagents (`invoke_subagent`) or deterministic Python orchestration (`run_workflow`).

---

## Option B1: Hierarchical Clean-Room Subagents (`invoke_subagent`)

Invoke the workspace custom agents in `.agents/agents/` in parallel batches so raw scraping never pollutes the main synthesizer's context window:

1. **Parallel Batch 1 — Live Web Exploration (2–4 concurrent calls)**:
   - Launch `dr-explorer` instances (one per Inquiry Vector: Mechanism, Empirical/Clinical/Benchmark, Counter-Evidence & Deprecation Check).
   - Optionally launch `safari-browser` when a critical target page is JS-rendered or blocks CLI fetching.
   - Pass explicit `Current Date: YYYY-MM-DD` in every prompt.
   - Require each explorer to return **URLs + verbatim quotes + study design + gaps** (under ~500 words).
2. **Knowledge Gap Check**:
   - Inspect returned packets in the main thread; spawn 1 focused follow-up `dr-explorer` batch for any unresolved blind spots or conflicting metrics.
3. **Parallel Batch 2 — Independent Audit & Skeptic Review**:
   - Launch `dr-auditor` with the collected Evidence Packets and target `<topic-slug>/audit-methodology-empirical-evidence.md`.
   - Launch `dr-skeptic` (in parallel or right after `dr-auditor` returns) with target `<topic-slug>/CRITIQUE_REPORT_DEVILS_ADVOCATE.md`, instructing it to search counter-evidence independently and apply the Popperian + Null Critique rules.
4. **Synthesis & Deterministic Gate (Main Thread)**:
   - Synthesize `<topic-slug>/<topic-slug>-report.md` and `<topic-slug>/README.md` strictly from verified packets and sandbox results.
   - Run mandatory verification commands and browser cleanup:
     ```bash
     ./scripts/dr-ledger.py --verify-audit <topic-slug>/audit-methodology-empirical-evidence.md
     ./scripts/dr-sync-index.py --check-topic <topic-slug>
     ./scripts/dr-sync-index.py --add <topic-slug> "<Tóm tắt 1 câu cốt lõi>"
     ```
   - If any `safari` / `/browser` tabs were opened during exploration, run `list_tabs` and `close_tab` to close all research tabs before reporting to the user.

---

## Option B2: Deterministic Dynamic Workflow (`run_workflow`)

When you want strict JSON schemas and programmatic fan-out/fan-in across N inquiry vectors before synthesis, use `run_workflow` with `parallel()` and `pipeline()`:

```python
phase("Explore Vectors")
evidence_schema = {
    "type": "object",
    "properties": {
        "vector": {"type": "string"},
        "sources": {
            "type": "array",
            "items": {
                "type": "object",
                "properties": {
                    "url": {"type": "string"},
                    "date": {"type": "string"},
                    "evidence_level": {"type": "string"},
                    "verbatim_quote": {"type": "string"},
                    "key_finding": {"type": "string"}
                },
                "required": ["url", "verbatim_quote", "key_finding"]
            }
        },
        "knowledge_gaps": {"type": "array", "items": {"type": "string"}}
    },
    "required": ["vector", "sources", "knowledge_gaps"]
}

vectors = args["vectors"]  # e.g., 3-5 decomposed inquiry questions
packets = await parallel(
    vectors,
    lambda v: agent(
        f"Current date: {args['today']}. Topic: {args['topic']}.\n"
        f"Vector: {v}\n"
        "Use search_web and ./scripts/dr-ledger.py --fetch/--verify to collect live sources, "
        "check deprecation/retraction status, and return verified verbatim quotes via finish.",
        schema=evidence_schema,
        type_name="dr-explorer",
        role=f"Explore: {v[:30]}",
    )
)

phase("Audit & Critique")
audit_critique = await parallel(
    ["audit", "critique"],
    lambda role: agent(
        f"Verify all quotes with ./scripts/dr-ledger.py, run Python stdlib math for topic {args['topic']}, "
        f"and write {args['slug']}/audit-methodology-empirical-evidence.md.\nPackets: {packets}",
        schema={"type": "string"},
        type_name="dr-auditor",
        role="Empirical Auditor",
    ) if role == "audit" else agent(
        f"Current date: {args['today']}. Independently search counter-evidence for {args['topic']}, "
        f"audit falsifiability/iatrogenic risks, issue Null Critique where valid, "
        f"and write {args['slug']}/CRITIQUE_REPORT_DEVILS_ADVOCATE.md.\nPackets: {packets}",
        schema={"type": "string"},
        type_name="dr-skeptic",
        role="Popperian Skeptic",
    ),
)
audit_summary, critique_summary = audit_critique
```

> Note: In `run_workflow`, check `parallel(items, fn)` behavior from the `run-workflow` skill: if one agent in `parallel` fails, the whole call fails. For higher resilience on flaky network URLs, wrap per-item work or keep prompts focused with clean retry instructions (`dr-ledger.py --fetch` fallback). Always keep `write_file` targets strictly disjoint across parallel agents.
