# Model constants and evidence tests

Valuation date 2026-12-04. Treasury 10-year nominal par on December 3, 2026 0.0508, latest published usable row at cutoff, Treasury Daily Treasury Par Yield Curve Rates. Damodaran December 1, 2026 implied US ERP with adjusted trailing-12-month payouts 0.0462. r = 0.0970. Source URLs:
- https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date=2026-05-15&page=24&type=daily_treasury_yield_curve
- https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm

Forecast annual drivers and assumptions are at the top of 02-model-dcf.ps1. September balances sourced from Q3 2026 Form 10-Q condensed balance sheet. December 4 bridge estimated from stub operating flow, the $1.07 dividend payable to November 16 holders, announced buyback pace, and opening operating accounts. No market price input.

## Written before targeted evidence search

- Long-run benchmark oil price. Raise if credible demand and backward reserve replacement imply the market needs higher marginal-cost upstream projects after current disruptions ease. Lower if low-cost committed supply or weaker durable demand fills the balance at lower real prices.
- Refinery crack spread. Raise if cycle-spanning actual gasoline/distillate benchmarks and growing exports support persistent scarcity after excluding exceptional disruption. Lower if measured normal spreads or net capacity additions account for a structurally lower average.
- Upstream net production scale. Raise if binding awards, construction milestones or verified performance close the gap between CEO targets and net entitlement. Lower if realized field declines, production-sharing changes, project delays or underperforming wells outweigh new nameplate capacity.
- Upstream sustaining capex per boe. Raise if repeatable production peers' development spending, decommissioning and inflation imply more dollars to replace depleted barrels. Lower if low-cost project mix and disclosed achieved productivity let production stay level on less cash capex; check that the denominator and lease treatment match.
- Lifting cost per boe. Raise if basin unit costs, produced-water burdens or operating-cost disclosures show spending per comparable boe rising faster than modeled. Lower if repeatable scale efficiencies show up in filed per-unit production costs after stripping out geography and PSC mix.
- Tax. Raise if foreign taxes and durable host-country cash take raise comparable consolidated tax. Lower if jurisdictional mix and usable tax attributes can reproduce lower cash tax rates without assuming temporary credits forever.
- Growth. Raise if fleet/industry use plus inflation and new products support durable nominal growth after the company reaches mature scale. Lower if mature product uses contract in units or long-run inflation declines.
- Moat return. Raise if comparable co-located operating sites can show decade-scale incremental returns above the premium assumed. Lower if extra site cash only covers routine sustaining reinvestment across a full cycle.
- Affiliate earnings. Raise if capacity is contracted and evidence shows industrial returns after taxes and O&M. Lower if long-duration prices reset down, utilization falls or legally distributable earnings are much smaller than filed equity income.

