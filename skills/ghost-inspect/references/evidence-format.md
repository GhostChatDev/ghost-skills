# Evidence format

One record per fact. Every skill in this pack uses this format. The blank form is
[../templates/evidence-record.md](../templates/evidence-record.md).

## Fields

| Field | Rule |
| --- | --- |
| ID | `EV-001`, `EV-002`... Never reused, never renumbered. A retired record stays and says `withdrawn`. |
| Question | The one investigation question this record serves. |
| Target | Name plus version, commit or hash. Write `unknown` if you were not given one. |
| Source locator | File path with lines, symbol, URL, or artifact section. As exact as the evidence allows. |
| Acquisition | How you got it: `supplied excerpt`, `read file`, `tool: <name>`. Add the command or call if a tool was used. |
| Acquired at | A time only if a tool or the person gave it. Otherwise `unknown`. |
| Observation | What the evidence directly shows. No "probably", no "so that". |
| Interpretation | What you conclude from it. Always its own field, with a confidence word: `high`, `medium`, `low`. |
| Supports / contradicts | Other evidence IDs. `none` is a valid answer. |
| Redactions | What was removed and why (for example `API key removed`). `none` if nothing. |
| Limitations | What this record cannot show. |

## Rules

1. **Unknown is a value.** Write `unknown`. Never fill a gap with a plausible
   timestamp, hash, line number or tool output.
2. **Observation and interpretation never share a sentence.** If you wrote "because",
   "so" or "therefore", that part belongs in Interpretation.
3. **Quote little.** A short excerpt (a few lines) is enough; point to the rest by
   locator. Do not paste whole files into a report.
4. **Contradictions stay visible.** If two records disagree, list both IDs in each
   other's `contradicts` field. Do not pick a winner silently.
5. **Missing is a finding.** "I could not read X" is recorded as a limitation, and
   it lowers the confidence of every conclusion that needed X.
6. **Examples are labelled.** A synthetic record carries the words `SYNTHETIC EXAMPLE`.

## Confidence words

- `high`: the observation states the behaviour directly, in the code that runs.
- `medium`: the behaviour follows from the observation plus one stated assumption.
- `low`: a guess from names, comments or structure. Say what would settle it.

## Redaction

Remove credentials, tokens, personal data and proprietary text **before** writing
the record, not after. Replace with `[REDACTED: kind]`. The pack cannot guarantee
that text already sent to a model was not seen; see
[safety-boundaries.md](safety-boundaries.md).
