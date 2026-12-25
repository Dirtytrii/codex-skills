# Model Routing

Read this file only when selecting, overriding, or auditing a role model. These are recommendations, not proof that a model is available in the current product surface.

## Durable Windows

The model and reasoning fields are `inherit`: keep the user's current selection when creating or resuming a role. Omit model and effort overrides in the host API. Critical work stays with its owner and requires independent gates.

## One-Shot Development Executors

At dispatch, use the host's available worker models. Pass the eligible IDs in preference order via repeatable `--available-model`. Mechanical and bounded leaves prefer the available Luna family; semantic leaves prefer Terra. With no matching candidate, inherit. With no list, the card instructs the sender to resolve at dispatch. Only pass a supported effort and report what ran.

## Delegation Contract

Use `--delegation-policy auto|forbidden|optional|required` on development cards:

- `forbidden`: Dev Lead implements directly. Task-specific “no subagent”, critical/extreme risk, and `high-risk` tier override generic cost-saving advice.
- `optional`: the Dev Lead may work alone or, when authorized, delegate each isolated leaf task with an exact write scope, validation, and STOP gate.
- `required`: at least one eligible one-shot executor must be used. Use for explicit delegation requirements or an assigned mechanical/bounded/semantic executor card; fail closed if no eligible leaf exists.
- `auto`: resolves to the three rules above and prints the effective policy in the prompt.

Long-running means the work is likely to cross the current interaction/context boundary or includes slow staged validation. It triggers task cards, checkpoints, commits, or compressed handoff; duration alone never makes work delegable or parallel.

Generating a card does not create a worker. Only create a worker when authorized and selected. Respect host restrictions on delegation and model overrides. Report actual worker model, task card, rework and owner revalidation when a worker ran. Model availability is checked at execution time; substitutions are recorded rather than silently assumed.

## Isolated Assets Under A High-Risk Parent

The parent stays critical/L3. A separate leaf may use `--parent-risk critical|extreme --risk mechanical --executor-tier mechanical --task-size small` only for `--leaf-kind documentation|test-fixture`. This pilot is limited to exact `docs/*.md|rst|txt` paths (including subdirectories) or non-executable `tests/fixtures/*` / `test/fixtures/*` JSON/CSV/TXT assets; no implementation files, glob scopes or traversal.

Require an existing `--project`, an owner-approved `--leaf-safety` evidence handle, baseline context, source thread, explicit reads/allowlist/validation/STOP. The owner verifies isolation from high-risk behavior and shared changing state. Arguments attest to that judgment; the generator cannot prove business semantics. Leaf completion never closes the parent's L3 gates. Explicit no-subagent instructions, high-risk leaf code and final integration remain forbidden to cheap workers.

This does not lower model effort automatically. Compare actual end-to-end quality, retries and consumption before changing defaults.

## Spark Opportunity Lane

`gpt-5.3-codex-spark` is an opportunistic preview lane alongside the stable tiers. OpenAI currently describes it as a text-only, 128K, real-time coding model with a separate preview rate limit that may change with demand; credit rates are not final. Source: [Introducing GPT-5.3-Codex-Spark](https://openai.com/index/introducing-gpt-5-3-codex-spark/).

Select it only when all are true:

- the task is a `mechanical` or `bounded` one-shot development executor;
- current Spark availability/quota is explicitly confirmed;
- scope is short, text-only, and independently verifiable;
- the task card names the validation command and requires its result.

Use `--prefer-spark --spark-available`. Without confirmed availability, the generator falls back to Luna. Spark is forbidden for owner, semantic integration, high-risk, critical, architecture, final QA, and long-context work.

## Parallel Profile

Default: `serial`, one worker.

Parallel work is allowed only when each task has disjoint file/surface ownership, no shared evolving state, and independent validation. Two workers are the normal ceiling. Three to five workers require an explicit profile and are justified only by genuinely independent work, not by task size or duration alone. A parallel plan allows the lead to work alone. Specify `--delegation-policy required` only for explicit delegation requirements.

```bash
python scripts/prepare_role_window.py \
  --role 开发 \
  --objective "实现三个独立适配器" \
  --source-role 架构 \
  --delegation-policy required \
  --execution-profile parallel \
  --worker-count 3 \
  --disjoint-scope "每个 worker 一个独立目录" \
  --independent-validation "每个目录有独立测试命令"
```

Fail closed when scope overlaps, workers need shared evolving state, validation is only global, or the Dev Lead cannot review/integrate every result.

## Fallback

If the recommended model is unavailable, record the actual model and reason. Prefer reducing scope or upgrading ownership over silently substituting a weaker durable owner. User model choices always take precedence.
