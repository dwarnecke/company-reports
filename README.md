<div align="center">

# Company Reports

**Agent-written equity research and DCF valuations, kept in one place so Claude can read them.**

![Companies](https://img.shields.io/badge/companies-95-1f6feb?style=flat-square)
![Latest runs](https://img.shields.io/badge/latest%20runs-Dec%204%2C%202026-2da44e?style=flat-square)
![Visibility](https://img.shields.io/badge/repo-private-6e7781?style=flat-square)

</div>

---

## What this is

Each folder here is a stock ticker. Inside it are the runs that the [agent-targets](https://github.com/dwarnecke/agent-targets) pipeline made for that company. A run is a chain of research agents that investigate a business, build a discounted cash flow model, test it and write one company report. The report ends in a **probability-weighted fair value per share**.

This repo exists so those reports can be opened in **Claude Cloud sessions**. Point a session at it to read a report, compare companies, or check a claim against its sources.

## Layout

```text
company-reports/
└── <TICKER>/
    └── <TICKER>-<UTC timestamp>-<id>/      one run
        ├── 01-research.md
        ├── 02-model.md
        ├── 03-refute.md
        ├── 04-report.md                    the finished company report
        └── workings/                       scripts, tables, logs and run state
```

A run folder is named `<TICKER>-<YYYYMMDD>T<HHMMSS>Z-<id>`, for example `AAPL-20261204T205442Z-779f`. The time is UTC, so the newest folder in a ticker is its most recent run. **Use the most recent run of a company in any analysis.** Older runs stay in the repo as history.

### What is in a run

| File | What it holds |
|---|---|
| `01`–`03` `*.md` | The agent's final message for each stage |
| `04-report.md` | The company report: the weighted fair value, each outcome and its probability, the business, the risks and the sources. **Start here.** |
| `workings/outcomes.json` | The outcomes with their probabilities and per-share values, when the run kept them |
| `workings/*.csv`, `*.ps1` | The forecast tables and the scripts the agents ran to build them |
| `workings/*.md` | Research notes and evidence the stages kept |
| `workings/run.json`, `*.log`, `*.jsonl` | Run state and logs |

## How a run works

```mermaid
flowchart LR
    A[Research] --> B[Model] --> C[Refute] --> D[Report]
```

| Stage | What it does |
|---|---|
| **Research** | Investigates the company, gathers the baseline numbers and sets the outcomes that could happen with their probabilities |
| **Model** | Builds a forward DCF for each outcome and researches the assumptions the value depends on most |
| **Refute** | Challenges the work, recomputes it and corrects it against outside views |
| **Report** | Writes the final company report with one weighted fair value |

## Reading with Claude

Some prompts that work well in a session on this repo:

- *"Read the latest NVDA report and summarize the outcomes, probabilities and what drives the value."*
- *"Compare the weighted fair values in the latest AAPL, MSFT and GOOGL reports."*
- *"Check whether the revenue claims in the latest TSLA report match its research file."*

## Good to know

- **The reports are written by AI agents** from public sources. They can be wrong, so check what matters against the cited sources.
- **They are not investment advice.** The fair values are model outputs. The closing price in a report is a comparison reference only and never sets the value.
- **Values are a snapshot.** Each report is valued at the date in its header, and prices move.
- **Foreign companies** are valued through their US-quoted security, in US dollars.
- **This repo is output only.** The code, prompts and design live in [agent-targets](https://github.com/dwarnecke/agent-targets). Add new runs here and do not edit existing ones.
