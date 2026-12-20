# Model Tiers

This project describes what each skill needs from a model using two axes: **Effort Tier** and **Reasoning Depth**. These are stable, provider-agnostic labels — mapped to your available models once at project setup by the `calibrate` skill.

---

## Effort Tiers

| Tier | Meaning |
|---|---|
| **THOROUGH** | Exhaustive analysis. Considers edge cases, synthesises across the whole codebase, slow is fine. |
| **FOCUSED** | Targeted work on a specific scope. Good quality, moderate speed. |
| **RAPID** | Fast pass, surface-level checks, high throughput. |

## Reasoning Depth

| Depth | Meaning |
|---|---|
| **ARCHITECTURAL** | Cross-cutting concerns, system design, long-horizon thinking. |
| **TACTICAL** | Implementation correctness, local patterns, code quality. |
| **MECHANICAL** | Formatting, linting, trivial transforms. |

---

## Skill capability map

**Keep this in sync with `skills/*/*/SKILL.md` on disk.** The table below can silently drift as skills are added, renamed, or removed — nothing enforces the match automatically. `checkup` and `calibrate` should both verify the skill list here matches the actual `skills/` tree as part of their run, and flag any mismatch for correction.

### Meta skills — operate on the session and agent layer

| Skill | Effort | Reasoning | Why |
|---|---|---|---|
| `calibrate` | THOROUGH | ARCHITECTURAL | Reasoning about model strengths requires the most capable model available |
| `onboard` | FOCUSED | ARCHITECTURAL | Infers the stack across the repo and fixes project conventions; runs inline in the session |
| `checkup` | THOROUGH | ARCHITECTURAL | Non-mechanical quality heuristics span the whole codebase and require cross-cutting judgement |
| `skill-creator` | FOCUSED | ARCHITECTURAL | Designing skill structure requires understanding the whole skill system and tier routing |
| `sync-yab` | FOCUSED | ARCHITECTURAL | Three-way merge of template-owned files plus a conflict-resolution dialog; runs inline in the session (`needs_session_tools: true`) |
| `propose-yab` | FOCUSED | ARCHITECTURAL | Generalises a local improvement into a proposal for the YAB repo; runs inline in the session (`needs_session_tools: true`) |
| `style` | RAPID | MECHANICAL | Load and apply a communication style definition |
| `note` | RAPID | MECHANICAL | Append an observation to a ticket's knowledge-base note |

### Product skills — operate on the codebase and product

| Skill | Effort | Reasoning | Why |
|---|---|---|---|
| `plan` | THOROUGH | ARCHITECTURAL | Full codebase read, cross-file design decisions, long-horizon planning |
| `audit` | THOROUGH | TACTICAL | Exhaustive runtime, migration, and edge-case analysis |
| `review` | FOCUSED | ARCHITECTURAL | Targeted architectural review of a PR diff |
| `brief` | FOCUSED | ARCHITECTURAL | Feature intake dialog: validate a rough idea against spec, create ticket |
| `analyze` | FOCUSED | ARCHITECTURAL | Cross-cutting analytics reasoning scoped to one feature |
| `experiment` | FOCUSED | ARCHITECTURAL | Design a product experiment: hypothesis, metrics, variant spec |
| `research` | FOCUSED | ARCHITECTURAL | Cited literature research (thesis/antithesis/synthesis or scoping map); owns approval gates and spawns its own search subagents — `needs_session_tools: true`, like `debrief` |
| `implement` | FOCUSED | TACTICAL | Implement a scoped work unit correctly and completely |
| `ship` | RAPID | TACTICAL | Structured housekeeping: close issues, update docs, bump version, merge |
| `draft-release-notes` | RAPID | TACTICAL | Draft [user] bullets from observable diff evidence; runs inline within `ship` with no model switch |
| `debrief` | FOCUSED | ARCHITECTURAL | Retrospective dialog scoped to one ticket; cross-skill and workflow reasoning |
| `summarize` | RAPID | MECHANICAL | Structured PM data fetch and format |
| `draft-scenarios` | FOCUSED | TACTICAL | Translate a ticket spec into red integration-test scenario stubs |
| `run-scenarios` | RAPID | MECHANICAL | Find a device and run the integration suite |
| `run-android` | RAPID | MECHANICAL | Launch the app on an Android device or emulator |
| `run-ios` | RAPID | MECHANICAL | Launch the app on an iOS device or Simulator |
| `dead-code-check` | RAPID | MECHANICAL | Scripted advisory scan for orphaned keys, events and files |
| `cleanup-firebase` | RAPID | MECHANICAL | Scripted deletion of old Firebase App Distribution builds |

---

## Available models

Models available to this project:

| Model | Access |
|---|---|
| claude-opus-5-5 | Anthropic API |
| claude-sonnet-5-5 | Anthropic API |
| claude-haiku-5-5 | Anthropic API |

The `calibrate` skill reads this list and proposes the mapping below. Re-run `calibrate` whenever the available models change.

---

## Active mapping

_Last updated: 2026-12-21._

| Effort | Reasoning | Model | Claude Code alias |
|---|---|---|---|
| THOROUGH | ARCHITECTURAL | claude-opus-5-5 | `opus` |
| THOROUGH | TACTICAL | claude-opus-5-5 | `opus` |
| FOCUSED | ARCHITECTURAL | claude-sonnet-5-5 | `sonnet` |
| FOCUSED | TACTICAL | claude-sonnet-5-5 | `sonnet` |
| RAPID | TACTICAL | claude-haiku-5-5 | `haiku` |
| RAPID | MECHANICAL | claude-haiku-5-5 | `haiku` |

---

## How tiers are resolved

Each skill file declares its required tier in its frontmatter:

```yaml
---
name: plan
effort: THOROUGH
reasoning: ARCHITECTURAL
description: ...
---
```

The runtime (Claude Code, your agent harness) consults the **Active mapping** table above to select the concrete model for that invocation. If your runtime does not support automatic resolution, set the model manually per invocation based on the table.

---

## Codex mapping (OpenAI)

_Proposed 2026-12-21 from the [Codex models page](https://learn.chatgpt.com/docs/models); not yet applied to any stub — no skill routes to Codex today._

| Effort | Reasoning | Model | Effort setting |
|---|---|---|---|
| THOROUGH | ARCHITECTURAL | GPT-6.3 Astra | High; Max if the plan offers it |
| THOROUGH | TACTICAL | GPT-6.2 Sol | High; Extra High if offered |
| FOCUSED | ARCHITECTURAL | GPT-6.2 Sol | Medium |
| FOCUSED | TACTICAL | GPT-6.2 Sol | Medium |
| RAPID | TACTICAL | 6 Luna | High |
| RAPID | MECHANICAL | 6 Luna | Medium |

Notes:
- Ultra (parallel subagents) is deliberately unused: extra cost and unpredictability, and the page says most tasks do not need Max or Ultra.
- GPT-6.1 Terra has no row: its strengths (writing, visual understanding, computer use) are not what these skills need.
- Per-model effort support is not fully listed on the page (only "Luna supports up to Max, not Ultra"); availability also depends on the plan. Use the highest level the picker offers, up to the target.
- The page does not name a config key for effort; set it with `/model` in the CLI. `model = "gpt-6.2-sol"` in `config.toml` or `-m` selects the model.
- Model names churn (GPT-5.6 Sol/Terra were retired in the picker on 2026-12-02 and switch to GPT-6.2 Sol / GPT-6.1 Terra from 2026-12-23). Re-run `/calibrate` when they move.

---

## Reference: tier-to-model examples

For teams that haven't run `calibrate` yet, or want to cross-check proposals:

| Tier + Depth | Example models |
|---|---|
| THOROUGH + ARCHITECTURAL | Claude Opus, GPT-4o, Gemini 1.5 Pro, Llama 3.1 405B; LM Studio (Llama 3.1 70B+, DeepSeek R1 32B+ at Q8) |
| THOROUGH + TACTICAL | Claude Opus, GPT-4o, Gemini 1.5 Pro; LM Studio (Llama 3.1 70B+, Qwen 2.5 72B at Q4+) |
| FOCUSED + ARCHITECTURAL | Claude Sonnet, GPT-4o-mini, Gemini 1.5 Flash, Mistral Large; LM Studio (Llama 3.1 8B Q8, Qwen 2.5 14B, Mistral 7B Instruct) |
| FOCUSED + TACTICAL | Claude Sonnet, GPT-4o-mini, Gemini 1.5 Flash, Mistral Large; LM Studio (Llama 3.1 8B Q8, Qwen 2.5 14B, Mistral 7B Instruct) |
| RAPID + TACTICAL | Claude Haiku, GPT-3.5-turbo, Gemini Flash, Mistral Small; LM Studio (Phi-3 Mini, Gemma 2 9B Q4, Qwen 2.5 7B) |
| RAPID + MECHANICAL | Claude Haiku, GPT-3.5-turbo, Gemini Flash, Mistral Small; LM Studio (Phi-3 Mini, Gemma 2 2B, Qwen 2.5 3B) |

These are starting points. A strong local model may outperform a cloud model for a specific task — `calibrate` will reason about this given your actual list. For LM Studio models, list the loaded model name (visible in the LM Studio UI or via `GET http://localhost:1234/v1/models`) and include the quantisation level if known — it directly affects which tier the model fits.
