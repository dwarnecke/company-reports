$ErrorActionPreference = 'Stop'
$model = Join-Path $PSScriptRoot '02-model-dcf.ps1'

# Register ranges and what could move each endpoint before independent source work.
$ranges = @(
    @{ Key='MatureGrossBp'; Base=0; Low=-70; High=100; Basis='A/B mature adjusted gross bases 9.30% and 8.70%. Earlier 7.9–9.6% adjusted gross and sale-cohort resilience bound the comparison. Raise for realized same-market spreads with stable cure and concessions. Lower for principal purchase price competition or larger markdowns.' }
    @{ Key='MatureDirectBp'; Base=0; Low=-45; High=65; Basis='A/B mature external selling cost 2.65% and 2.80%. Observed direct costs were about 2.6–2.8% of 2023–25 revenue. Raise the cost for commissions plus inducements or direct scarcity. Lower for demonstrated cheaper direct or represented sales.' }
    @{ Key='LateHomeFactor'; Base=1; Low=0.70; High=1.22; Basis='A/B P10 65k/20k. Bounds are 45.5k–79.3k and 14.0k–24.4k. Raise for scaled buying, conversion and financed resale capacity. Lower for existing channels and inventory showing an enduring capacity ceiling.' }
    @{ Key='LateOverheadFactor'; Base=1; Low=0.80; High=1.22; Basis='P10 overhead $278m/$123m/$43m/$50m. Lower cost for repeatable consolidation or validated labor productivity. Raise for upfront spend, service compliance and market-level staffing.' }
    @{ Key='HoldDaysShift'; Base=0; Low=-18; High=41; Basis='A/B P10 days 97/105. A shorter repeatable and comparable ownership period supports the low end; long inventory aging and reported funded cycle times support the high end.' }
    @{ Key='AdvanceBpShift'; Base=0; Low=-1050; High=550; Basis='A/B P10 collateral advance 85%/84%. Lower for mandatory lender aging and collateral haircuts. Raise for seasoned eligible assets at a higher contractual rate.' }
    @{ Key='LateFeeFactor'; Base=1; Low=0.60; High=1.25; Basis='C/D mature unique fee closings 35k/45k. Proved portal/partner throughput and title/mortgage attach raise it. Direct referral leakage and agent networks reduce it.' }
    @{ Key='FeeCostBpShift'; Base=0; Low=-850; High=1200; Basis='C/D 57% fee fulfillment. Less cost for high referral volume and attached title. More for agent splits and originating/licensing costs.' }
    @{ Key='ResaleFundingRate'; Base=0.074; Low=0.063; High=0.094; Basis='Below base for documented senior collateral funding and faster turns, above for costly mezzanine mix, higher benchmark or renewed concentration premium.' }
    @{ Key='CorporateRate'; Base=0.075; Low=0.0625; High=0.105; Basis='Strong coverage and plain notes support lower coupons, covenant stress and high yield support higher coupons. No direct comparison of zero-coupon convert to straight debt.' }
    @{ Key='NormalGrowth'; Base=0.03; Low=0.02; High=0.04; Basis='Long-run inflation around 2%, with mature volume and pricing from flat real to roughly 2% real nominal bridge. Stable addressable turnover raises it, declining mobility or fee compression lowers it.' }
    @{ Key='MoatReturn'; Base=0.115; Low=0.1025; High=0.1245; Basis='Returns barely above r through an upper after-tax approximation of a 16.6% homebuilder inventory return. Verified realized excess funded returns raise it; low incremental turnover lowers it.' }
    @{ Key='CashFloor'; Base=500; Low=350; High=650; Basis='$305m net assets subject to a floor and a modeled stress-quarter liquidity need. A lower binding cash covenant and financing redundancy lower it. A broad facility draw interruption raises it.' }
    @{ Key='InvestmentRecovery'; Base=45; Low=20; High=73; Basis='$73m equity investments at book. Independent transactions or capital distributions raise it; contingent or restricted realizations lower it.' }
    @{ Key='StubCashCost'; Base=82; Low=55; High=108; Basis='Fraction of Q4 guidance adjusted for property finance around the date cut. Better margins and delayed outflow lower it. Faster close losses or interest paid raise it.' }
    @{ Key='TaxShieldFactor'; Base=1; Low=0; High=1; Basis='No shield after restrictive ownership change versus allowed reported balances, credit use and caps. Current tax-basis and unrestricted ownership support usage.' }
    @{ Key='LatePriceFactor'; Base=1; Low=0.93; High=1.10; Basis='A/B mature $460k. Heavier affordable-home mix or flat nominal appreciation reduces proceeds; mix normalization and sustained nominal price appreciation raise them.' }
    @{ Key='TechCapexFactor'; Base=1; Low=0.70; High=1.55; Basis='The low point reflects mostly maintenance software versus much higher security, title, origination and automation build-out. Reported software history and qualified capitalization bracket the scenarios.' }
    @{ Key='TransitionSbcFactor'; Base=1; Low=0.65; High=1.20; Basis='Market-condition awards and grant terms bound expense. Actual forfeitures, grant expiry or terms that free earlier grants lower costs; more recurring hire grants or slower prior-award runoff raise costs.' }
    @{ Key='MatureAcquireShift'; Base=0; Low=-700; High=1500; Basis='Recent low Q2 acquisition contract marketing cost and Q3 actual closed-home $6800 marketing plus operations anchor savings range. More organic lower, paid lead competition higher.' }
    @{ Key='MatureSbcFactor'; Base=1; Low=0.65; High=1.40; Basis='A mature $108m between FY2025 reported $159m and annualized Q3 2026 ordinary expense. Lower with maturity and fewer new grants, higher with retention and market expansion.' }
    @{ Key='MatureFeeTakeFactor'; Base=1; Low=0.75; High=1.20; Basis='Fee mandate $5000 for C/D. Referral-only yield lowers it and more retained brokerage, title or loan attachment raises it.' }
    @{ Key='TroughGrossShift'; Base=0; Low=-380; High=180; Basis='Lower for simultaneous markdown of stale inventory, higher for tighter acquisition controls that avert the 2022 cohort drag. Same unit downturn.' }
    @{ Key='LiquidationHaircut'; Base=0.16; Low=0.08; High=0.24; Basis='Past inventory marks and severe housing drawdown bound sale discount. Controlled runoff lowers it; concurrent liquidations and adverse selection raise it.' }
    @{ Key='LiquidationBurn'; Base=275; Low=125; High=400; Basis='Wind-down and claim period expense inferred from annual overhead and other iBuyer wind downs. Quicker settlement lowers burn and extended litigation or operating losses raise it.' }
)

$ranked = foreach ($range in $ranges) {
    $low = & $model -ValueOnly -Overrides @{$range.Key = $range.Low}
    $high = & $model -ValueOnly -Overrides @{$range.Key = $range.High}
    [pscustomobject]@{
        Assumption=$range.Key; Figure=$range.Base; Low=$range.Low; High=$range.High
        WeightedLow=$low; WeightedHigh=$high; Spread=[Math]::Abs($high - $low); EvidenceTest=$range.Basis
    }
}
$ranked = $ranked | Sort-Object Spread -Descending
$ranked | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-evidence-ranges.csv') -Encoding UTF8 -NoTypeInformation
foreach ($row in $ranked) {
    '{0}: {1} to {2}; value ${3:N6} to ${4:N6}; spread ${5:N6}' -f $row.Assumption,$row.Low,$row.High,$row.WeightedLow,$row.WeightedHigh,$row.Spread
}

$base = & $model -Objects
$minus = & $model -Objects -RateShift -0.01
$plus = & $model -Objects -RateShift 0.01
$noBorrow = & $model -Objects -NoNewBorrowing
$held = & $model -Objects -HoldPreFade
for ($i = 0; $i -lt $base.Outcomes.Count; $i++) {
    '{0} base/low r/high r/no new borrowing/hold pre-fade: {1:N6} / {2:N6} / {3:N6} / {4:N6} / {5:N6}' -f $base.Outcomes[$i].Id,$base.Outcomes[$i].Value,$minus.Outcomes[$i].Value,$plus.Outcomes[$i].Value,$noBorrow.Outcomes[$i].Value,$held.Outcomes[$i].Value
}
'Weighted: {0:N6} / {1:N6} / {2:N6} / {3:N6} / {4:N6}' -f $base.Weighted,$minus.Weighted,$plus.Weighted,$noBorrow.Weighted,$held.Weighted
