<div align="center">

# Company Reports

**Agent-written equity research and DCF valuations, kept in one place so Claude can read them.**

![Companies](https://img.shields.io/badge/companies-95-1f6feb?style=flat-square)
![Runs](https://img.shields.io/badge/runs-459-8957e5?style=flat-square)
![Period](https://img.shields.io/badge/runs-Oct%2028%20→%20Dec%204%2C%202026-2da44e?style=flat-square)
![Visibility](https://img.shields.io/badge/repo-private-6e7781?style=flat-square)

</div>

---

## What this is

Each folder here is a stock ticker. Inside it are the runs that the [agent-targets](https://github.com/dwarnecke/agent-targets) pipeline made for that company. A run is a chain of research agents that investigate a business, build a discounted cash flow model, test it and write one company report. The report ends in a **probability-weighted fair value per share**.

This repo exists so those reports can be opened in **Claude Cloud sessions**. Point a session at it to read a report, compare companies, check a claim against its sources, or ask what changed between two runs of the same company.

## Layout

```text
company-reports/
└── <TICKER>/
    └── <TICKER>-<UTC timestamp>-<id>/      one run
        ├── 01-research.md                  one file per stage, in order
        ├── …
        ├── <last stage>-report.md          the finished company report
        └── workings/                       scripts, tables, logs and run state
```

A run folder is named `<TICKER>-<YYYYMMDD>T<HHMMSS>Z-<id>`, for example `AAPL-20261204T205442Z-779f`. The time is UTC, so the **newest folder in a ticker is its latest run**.

### What is in a run

| File | What it holds |
|---|---|
| `NN-<stage>.md` | The agent's final message for that stage |
| `NN-report.md` | The company report: the weighted fair value, each outcome and its probability, the business, the risks and the sources. **Start here.** |
| `workings/outcomes.json` | The outcomes with their probabilities and per-share values, when the run kept them |
| `workings/*.csv`, `*.ps1` | The forecast tables and the scripts the agents ran to build them |
| `workings/*.md` | Research notes and evidence the stages kept |
| `workings/run.json`, `*.log`, `*.jsonl` | Run state and logs |

## How a run works

```mermaid
flowchart LR
    A[Research] --> B[Weigh] --> C[Model] --> D[Reinforce] --> E[Refute] --> F[Compare] --> G[Review] --> H[Report]
```

| Stage | What it does |
|---|---|
| **Research** | Investigates the company and gathers the baseline numbers |
| **Weigh** | Sets the outcomes that could happen and their probabilities |
| **Model** | Builds a forward DCF for each outcome |
| **Reinforce** | Researches the assumptions the value depends on most |
| **Refute** | Challenges the work, recomputes it and corrects it |
| **Compare** | Tests the model against outside views |
| **Review** | Rechecks the corrections |
| **Report** | Writes the final company report |

The pipeline changed while these runs were made, so **older runs have fewer stages**:

| Pipeline | Stages | Final file | Runs |
|---|---|---|---:|
| Four stages | Research → Model → Refute → Report | `04-report.md` | 95 |
| Seven stages | Research → Weigh → Model → Refute → Compare → Review → Report | `07-report.md` | 348 |
| Eight stages | Adds Reinforce after Model | `08-report.md` | 16 |

The latest run of every company is a four-stage run from December 4, 2026.

## Reading with Claude

Some prompts that work well in a session on this repo:

- *"Read the latest NVDA report and summarize the outcomes, probabilities and what drives the value."*
- *"Compare the weighted fair values in the latest AAPL, MSFT and GOOGL reports."*
- *"How did the AMD fair value change between its first and latest runs, and why?"*
- *"Check whether the revenue claims in the latest TSLA report match its research file."*

To find the final report of each company's latest run:

```bash
for t in */; do
  run=$(ls -d "$t"*/ | sort | tail -1)
  ls "$run"*report.md
done
```

## Good to know

- **The reports are written by AI agents** from public sources. They can be wrong, so check what matters against the cited sources.
- **They are not investment advice.** The fair values are model outputs. The closing price in a report is a comparison reference only and never sets the value.
- **Values are a snapshot.** Each report is valued at the date in its header, and prices move.
- **Foreign companies** are valued through their US-quoted security, in US dollars.
- **This repo is output only.** The code, prompts and design live in [agent-targets](https://github.com/dwarnecke/agent-targets). Add new runs here and do not edit existing ones.
