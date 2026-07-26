# Audit log

Lives at `brain/audit-log.md`. Written by `audit` and by `tune-up` at its scoring gate. Read by both to compute the delta from your last score.

Newest entry at the top. Never edit a past entry; the value of this file is that it is an honest record of what changed and when.

---

<!--
ENTRY FORMAT. Copy this shape exactly; audit parses it to find the previous score.

### YYYY-MM-DD, triggered by: audit | tune-up | onboard
- Total: X/100 (delta: +/-Y from YYYY-MM-DD)
- Context: X/25
- Connections: X/25
- Capabilities: X/25
- Cadence: X/25
- Provisioning: N/5 identifiers set
- Workforce readiness: N/5 brain files complete, M agents deployed
- Top gap: <the highest-leverage C, which is not always the lowest-scoring one>
- Action taken: <what was done, or "deferred">
-->

### YYYY-MM-DD, triggered by: onboard
- Total: ~~baseline_score/100 (delta: baseline, no prior score)
- Context: ~~X/25
- Connections: ~~X/25
- Capabilities: ~~X/25
- Cadence: ~~X/25
- Provisioning: ~~N/5 identifiers set
- Workforce readiness: ~~N/5 brain files complete, ~~M agents deployed
- Top gap: ~~which_C_and_why
- Action taken: baseline recorded at install

---

## Reading your own trend

- **Flat for two months** means something is stuck. That is the signal to run `/level-up` rather than another `/audit`.
- **A drop** is usually a connector that quietly broke or a memory log that stopped being appended. Diagnose it; do not panic about it.
- **A healthy first month is around 55 to 65.** If you are expecting 90, you will be disappointed by a system that is working correctly.
- Full band definitions and the scoring rules live in `reference/4-cs-framework.md`.
