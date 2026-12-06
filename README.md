# Company Reports

**Agent-written company research and DCF valuations, kept here so Claude Cloud sessions can read them.**

Each folder is a stock ticker. Inside it are the runs that the [agent-targets](https://github.com/dwarnecke/agent-targets) pipeline made for that company. Each run ends in a company report with a probability-weighted fair value per share, each outcome's probability and value, and the evidence behind them.

## Pipeline

| # | Stage | What it does |
|---|---|---|
| 1 | Research | Investigates the company, gathers the baseline numbers and sets the outcomes with their probabilities |
| 2 | Model | Builds a forward DCF for each outcome and researches the assumptions the value depends on most |
| 3 | Refute | Challenges the work, recomputes it and corrects it against outside views |
| 4 | Report | Writes the company report with one weighted fair value |

## Layout

```text
<TICKER>/<TICKER>-<UTC timestamp>-<id>/
├── 01-research.md
├── 02-model.md
├── 03-refute.md
├── 04-report.md       the company report
└── workings/          outcomes.json, forecast tables, scripts, logs and run state
```

For example, `AAPL/AAPL-20261204T205442Z-779f/`. The newest folder in a ticker is its most recent run, and **analysis should use the most recent run of a company**. Older runs stay as history. Start with `04-report.md`; the stage files and `workings/` hold the evidence behind it.

## Usage

Open a Claude Cloud session on this repository and ask about the reports, for example:

- *"Read the NVDA report and summarize its outcomes, probabilities and what drives the value."*
- *"Compare the weighted fair values in the AAPL, MSFT and GOOGL reports."*
- *"Check whether the revenue claims in the TSLA report match its research file."*

## Notes

- The reports are written by AI agents from public sources. They can be wrong, so check what matters against the cited sources.
- They are not investment advice. The fair values are model outputs, and the closing price in a report is a comparison reference only.
- Each report is valued at the date in its header. Prices move.
- A company with a US-quoted security (an ADR, an ADS or ordinary shares) is valued through it, in US dollars.
- This repository holds output only. Add new runs and do not edit existing ones.

## Documentation

- [Agent Targets](https://github.com/dwarnecke/agent-targets): the code, prompts and design that produce these reports
