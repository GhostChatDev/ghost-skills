# Evidence record

One record per fact. Field rules are in
[../references/evidence-format.md](../references/evidence-format.md). Copy this block
for each record. Write `unknown` for anything you do not have.

```
ID:                EV-000
Question:          
Target:            name + version/commit/hash (or unknown)
Source locator:    path:lines | symbol | URL | artifact section
Acquisition:       supplied excerpt | read file | tool: <name> (call: <exact call>)
Acquired at:       unknown
Status:            active | withdrawn

OBSERVATION (what the evidence directly shows; no "because", no "so"):


INTERPRETATION (your conclusion; confidence: high | medium | low):


Supports:          EV-... | none
Contradicts:       EV-... | none
Redactions:        none | [REDACTED: kind] and why
Limitations:       what this record cannot show
```

Mark a synthetic record with `SYNTHETIC EXAMPLE` in its first line.
