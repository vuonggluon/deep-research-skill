# Native `/swarm` Orchestration Playbook for `/deep-research`

This playbook adapts Antigravity's native **`/swarm`** (separate worker conversations + shared message board + `@mention` wakeups + channels) to `/deep-research`, capturing parallel speed and clean-room adversarial verification while preventing the $O(N^2)$ token explosion, chatter bloat, and debate degradation documented in dossier `#49`.

---

## 1. Complexity Routing Matrix (When to Use `/swarm` vs Alternatives)

| Mode | Trigger Condition | Orchestration Mechanism | Why Optimal |
|---|---|---|---|
| **Mode A: Lean Single-Track** | Narrow factual check, 1–2 variables, single-domain verification | Main agent + `search_web` / `safari-browser` + `dr-ledger.py` | Zero orchestration overhead; prevents *Iatrogenic Latency* & wasted quota. |
| **Mode B: Subagents / `run_workflow`** | Moderate 2–4 vector research, **headless overnight `/goal`** (`overnight-serendipity.sh`), or quota-sensitive runs | `invoke_subagent` (`dr-explorer`, `dr-auditor`, `dr-skeptic`, `safari-browser`) or Python `run_workflow` `parallel()` | Clean-room Pinned Prefix caching (85–95% hit), strict JSON schemas, predictable quota. |
| **Mode C: Native `/swarm`** | Broad/interdisciplinary high-stakes topics (3–5+ inquiry vectors), conflicting evidence needing peer cross-examination, or interactive user steering via Live Board (`Alt+S` / Swarm Pane) | `swarm` (`title`, `add`, `channels`, `@mention`, `swarm_wait`, `model` failover) | Parallel deep web harvesting, independent `@skeptic <-> @author` peer verification before synthesis, live UI visibility, and lossless mid-run `model` quota failover. |

---

## 2. Swarm Roster & Exclusive File Ownership (Zero File Collisions)

Never allow two workers to edit the same file. Enforce **1 Worker = 1 Exclusive Write Target**:

1. **Coordinator (You — Main Conversation)**:
   - Never performs long web scrapes, heavy Python simulations, or report drafting inline.
   - Splits inquiry vectors, manages `channels`, evaluates `#seq` posts, resolves deadlocks, and reports concisely to the user.
2. **Parallel Explorers (`vec-1`, `vec-2`, `vec-3`, ... — Read-Only Collectors)**:
   - Example names: `vec-mechanism`, `vec-clinical`, `vec-counter` (short, lowercase, job-named; or `vec` pool with `tasks:[...]` if sharding many similar URLs/vectors).
   - Run on `workspace:"inherit"` (read-only).
   - Mandatory rules in every explorer brief:
     - Dynamic Temporal Anchor (`YYYY-MM-DD` explicitly passed in brief).
     - Lifecycle/Deprecation/Retraction check.
     - Live web fetching via `search_web`, `safari-browser`, or `./scripts/dr-ledger.py --fetch <url> --max-chars 15000`.
     - Post compact `[EVIDENCE]` packets with **explicit URL**, **verbatim quote**, **year/study design**, and **knowledge gaps**.
3. **Empirical & Math Auditor (`auditor`)**:
   - **Exclusive write target**: `<topic-slug>/audit-methodology-empirical-evidence.md` (plus any topic-local helper script if needed).
   - Runs `./scripts/dr-ledger.py --verify <url> "<quote>"` on key evidence from `#seq` posts and executes all quantitative models in `python3` stdlib sandbox.
   - Runs `./scripts/dr-ledger.py --verify-audit <topic-slug>/audit-methodology-empirical-evidence.md` before signing off.
4. **Grounded Popperian Skeptic & Verifier (`skeptic`)**:
   - **Exclusive write target**: `<topic-slug>/CRITIQUE_REPORT_DEVILS_ADVOCATE.md`.
   - Runs independent counter-evidence search (specifically checking for retractions, negative trials, absolute risk `< 5%`, and unit anomalies).
   - **Peer-to-Peer Verifier role**: Reviews `auditor` and `synthesizer` outputs, posts concrete `[CHALLENGE]` items directly to `@synthesizer` or `@auditor` **only if backed by verified counter-URL, Python math disproof, or methodological flaw** (Huang et al. ICLR 2024 Deterministic Arbiter Rule). Otherwise issues `Null Critique Formally Confirmed`.
5. **Synthesizer & Publisher (`synthesizer`)**:
   - **Exclusive write target**: `<topic-slug>/<topic-slug>-report.md`, `<topic-slug>/README.md`, and final root `README.md` sync via `./scripts/dr-sync-index.py`.
   - Waits for verified `[EVIDENCE]` / `[MATH]` `#seq` references from `explorers` + `auditor`, drafts the full dossier and executive summary, resolves `[CHALLENGE]` items from `@skeptic`, and executes:
     - `./scripts/dr-ledger.py --verify-audit <topic-slug>/audit-methodology-empirical-evidence.md`
     - `./scripts/dr-sync-index.py --check-topic <topic-slug>`
     - `./scripts/dr-sync-index.py --add <topic-slug> "<1-sentence summary>"`
6. **Optional System Helpers** (ONLY if `swarm_narrator` / `swarm_monitor` are present in the session's skill list — follow `native_swarm` rules):
   - `narrator` (`swarm_narrator`) and `monitor` (`swarm_monitor`), added in the initial creation turn.

> **Workspace Tip**: Because file ownership is partitioned 1-to-1 per Markdown file inside `<topic-slug>/`, workers can normally stay on `workspace:"inherit"` with **zero merge overhead**. Use `workspace:"share"` ONLY if multiple workers must run competing Python simulations or edit shared scripts simultaneously (and instruct them to land changes before `kill`).

---

## 3. Channel Topology (For Swarms ≥ 5 Workers)

When `swarm` supports `channel` and the swarm has multiple tracks, prevent cross-wakeups:

* `main`: Coordinator decisions, cross-area blockers, `[done]` completion gates ONLY.
* `#collect`: `vec-*` explorers + `auditor` (evidence harvesting & quote verification).
* `#verify`: `auditor`, `skeptic`, `synthesizer` (critique handoffs, math audits, pre-flight checks).

Archive finished channels (`op:"archive"`) once `#collect` completes so explorers aren't woken during publishing.

---

## 4. Anti-Chatter & Anti-Loop Board Protocol

To avoid $O(N^2)$ chatter bloat and infinite review churn:

1. **No Pleasantries**: Never post "Thanks!", "Sounds good!", or restate another worker's summary. Always cite sequence numbers (`#4`, `#7`).
2. **Structured Message Tags** (first line after `@target`):
   - `@auditor [EVIDENCE] <vector>: <URLs + verified verbatim quotes + gaps>`
   - `@synthesizer [MATH] <model summary + exact Python outputs + ledger status>`
   - `@synthesizer [CHALLENGE] <claim ref + counter-URL/Python proof + required fix>`
   - `@skeptic [PATCHED] <what changed + line/file ref>`
   - `@coordinator [done] <1-2 line verified deliverable + tool check output>`
   - `@coordinator [BLOCKER] <exact error / unreachable URL / quota note>`
3. **Hard Peer-to-Peer Iteration Cap (Max 2 Rounds)**:
   - `@skeptic <-> @synthesizer` (or `@auditor`) may run at most **2 challenge-patch rounds** directly.
   - If unresolved after Round 2, escalate `@coordinator [BLOCKER]` — Coordinator rules via **Vùng 2 (Khoảng bất định)** instead of burning quota in endless debate.
4. **`@mention` Is a Wakeup Doorbell, Never a CC**:
   - Tag ONLY the member(s) who must act next. Do NOT tag `@coordinator` on interim peer handoffs, and avoid `@all` except for global scope/date changes.

---

## 5. Turn Lifecycle & Quota Failover

1. **Creation Turn**:
   - Call `swarm{action:"title", title:"DR: <topic-slug>"}`.
   - Create channels if using `#collect` / `#verify`.
   - Call `swarm{action:"add", ...}` for initial workers (plus `narrator`/`monitor` if listed in skills).
   - **End turn immediately** (board tools `post_message`, `read_board`, `swarm_wait` unlock on the *next* turn). Print `open_board` on its own line if non-empty.
2. **Orchestration Loop**:
   - Use `swarm_wait{since:<last_seen_seq>}` (free while waiting) → `read_board{since:<last_seen_seq>}` → judge & route next `@mention` step.
   - **Pre-Flight Gate**: Do NOT accept `@coordinator [done]` from `synthesizer` until `dr-ledger.py --verify-audit` and `dr-sync-index.py --check-topic` BOTH report exit code 0 on the board.
3. **Lossless Quota Failover**:
   - If any worker stalls on quota/429 (`status` shows quota error), **NEVER `kill` and re-`add`**.
   - Check `swarm{action:"models"}` for `quota_remaining` and switch via `swarm{action:"model", name:"<worker>", model:"<available-model>"}` while the worker is `waiting`. It keeps its entire research context and resumes cleanly.
4. **Clean Shutdown**:
   - Close any Safari/browser tabs opened during exploration (`list_tabs` → `close_tab` on all research tabs).
   - Post one line `[done] <summary>` (no `@mention`) so `monitor` quiets down, then report directly to the user with the verified table and `file://` links.
