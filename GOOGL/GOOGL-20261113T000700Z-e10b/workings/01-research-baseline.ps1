# Alphabet Inc. (GOOGL) research-stage baseline calculations.
# Currency inputs are USD millions; shares are millions.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Pct([decimal]$Numerator, [decimal]$Denominator) {
    return [math]::Round([double](100 * $Numerator / $Denominator), 2)
}

# Required arithmetic smoke test.
$smoke = [decimal]2 + [decimal]3
if ($smoke -ne 5) { throw 'Decimal arithmetic smoke test failed.' }
Write-Output "Decimal arithmetic smoke test: 2 + 3 = $smoke"

# TTM = FY 2025 + nine months ended 2026-09-30 - nine months ended 2025-09-30.
$ttmLines = @(
    [pscustomobject]@{ Line='Revenue'; FY2025=[decimal]402836; YTD2026=[decimal]357269; YTD2025=[decimal]289007 },
    [pscustomobject]@{ Line='Net income available to common'; FY2025=[decimal]132170; YTD2026=[decimal]200855; YTD2025=[decimal]97715 },
    [pscustomobject]@{ Line='Operating income'; FY2025=[decimal]129039; YTD2026=[decimal]121042; YTD2025=[decimal]93105 },
    [pscustomobject]@{ Line='P&E depreciation'; FY2025=[decimal]21136; YTD2026=[decimal]21955; YTD2025=[decimal]15096 },
    [pscustomobject]@{ Line='Capital expenditures'; FY2025=[decimal]91447; YTD2026=[decimal]131953; YTD2025=[decimal]63596 },
    [pscustomobject]@{ Line='Operating working-capital investment'; FY2025=[decimal]-3844; YTD2026=[decimal]35132; YTD2025=[decimal]797 },
    [pscustomobject]@{ Line='Stock-based compensation expense'; FY2025=[decimal]27100; YTD2026=[decimal]23900; YTD2025=[decimal]17900 },
    [pscustomobject]@{ Line='Acquisitions, net of cash acquired'; FY2025=[decimal]1592; YTD2026=[decimal]34103; YTD2025=[decimal]1425 },
    [pscustomobject]@{ Line='Debt proceeds'; FY2025=[decimal]64564; YTD2026=[decimal]85222; YTD2025=[decimal]38002 },
    [pscustomobject]@{ Line='Debt repayments'; FY2025=[decimal]32427; YTD2026=[decimal]8879; YTD2025=[decimal]26094 },
    [pscustomobject]@{ Line='Equity-security gains'; FY2025=[decimal]24080; YTD2026=[decimal]127282; YTD2025=[decimal]21778 },
    [pscustomobject]@{ Line='Debt-security gains/(losses)'; FY2025=[decimal]540; YTD2026=[decimal]-526; YTD2025=[decimal]489 }
)

Write-Output "`nTTM reconciliation (USD millions):"
$ttmResult = foreach ($row in $ttmLines) {
    $ttm = $row.FY2025 + $row.YTD2026 - $row.YTD2025
    [pscustomobject]@{
        Line = $row.Line
        FY2025 = $row.FY2025
        YTD2026 = $row.YTD2026
        YTD2025 = $row.YTD2025
        TTM = $ttm
        Recheck = ($ttm - $row.YTD2026 + $row.YTD2025 -eq $row.FY2025)
    }
}
$ttmResult | Format-Table -AutoSize

$ttmRevenueMix = @(
    [pscustomobject]@{ Line='Google Search & other'; FY2025=[decimal]224532; YTD2026=[decimal]187020; YTD2025=[decimal]161459 },
    [pscustomobject]@{ Line='YouTube ads'; FY2025=[decimal]40367; YTD2026=[decimal]32145; YTD2025=[decimal]28984 },
    [pscustomobject]@{ Line='Google Network'; FY2025=[decimal]29792; YTD2026=[decimal]21729; YTD2025=[decimal]21964 },
    [pscustomobject]@{ Line='Subscriptions, platforms, and devices'; FY2025=[decimal]48030; YTD2026=[decimal]39585; YTD2025=[decimal]34452 },
    [pscustomobject]@{ Line='Google Cloud'; FY2025=[decimal]58705; YTD2026=[decimal]75505; YTD2025=[decimal]41041 },
    [pscustomobject]@{ Line='Other Bets'; FY2025=[decimal]1537; YTD2026=[decimal]1165; YTD2025=[decimal]1167 },
    [pscustomobject]@{ Line='Hedging gains/(losses)'; FY2025=[decimal]-127; YTD2026=[decimal]120; YTD2025=[decimal]-60 }
)
Write-Output "`nTTM revenue mix (USD millions):"
$ttmRevenueMix | ForEach-Object {
    $ttm = $_.FY2025 + $_.YTD2026 - $_.YTD2025
    [pscustomobject]@{ Line=$_.Line; TTM=$ttm; SharePct=(Pct $ttm ([decimal]471098)) }
} | Format-Table -AutoSize

# Alphabet stopped disclosing full-year acquired-intangible amortization separately.
# Nine-month intangible amortization was $920m in 2026 and $375m in 2025.
# Therefore exact TTM D&A = P&E depreciation TTM + 9M 2026 amortization
# + FY2025 Q4 amortization. The undisclosed Q4 amount cannot be negative.
$ttmDepreciation = [decimal]27995
$amortizationYTD2026 = [decimal]920
$amortizationYTD2025 = [decimal]375
$knownDandAFloor = $ttmDepreciation + $amortizationYTD2026
Write-Output "`nTTM D&A disclosure bridge (USD millions):"
Write-Output "P&E depreciation TTM: $ttmDepreciation"
Write-Output "FY2025 amortization consists of known 9M 2025 amortization $amortizationYTD2025 plus undisclosed Q4 amortization."
Write-Output "In the TTM bridge, known 9M 2025 amortization cancels, leaving 9M 2026 amortization $amortizationYTD2026 plus undisclosed Q4 2025 amortization."
Write-Output "Known D&A floor: $knownDandAFloor"
Write-Output "Exact D&A: $knownDandAFloor + FY2025 Q4 acquired-intangible amortization (not separately disclosed)"

# Working-capital cash-flow components. Cash inflow is positive; investment is its negative.
$wcComponents = @(
    [pscustomobject]@{ Period='FY2025'; AR=[decimal]-8779; Inventory=[decimal]-4542; OtherAssets=[decimal]907; AP=[decimal]12939; Accrued=[decimal]899; DeferredRevenue=[decimal]2420 },
    [pscustomobject]@{ Period='9M2025'; AR=[decimal]-3582; Inventory=[decimal]-1154; OtherAssets=[decimal]-2906; AP=[decimal]-771; Accrued=[decimal]6299; DeferredRevenue=[decimal]1317 },
    [pscustomobject]@{ Period='9M2026'; AR=[decimal]-10821; Inventory=[decimal]-10959; OtherAssets=[decimal]-17757; AP=[decimal]1925; Accrued=[decimal]-860; DeferredRevenue=[decimal]3340 }
)
Write-Output "`nOperating working-capital reconstruction (USD millions):"
foreach ($row in $wcComponents) {
    $cashChange = $row.AR + $row.Inventory + $row.OtherAssets + $row.AP + $row.Accrued + $row.DeferredRevenue
    $investment = -$cashChange
    Write-Output "$($row.Period): cash-flow effect=$cashChange; investment=$investment"
}
$ttmWcCashEffect = [decimal]3844 + [decimal]-35132 - [decimal]-797
$ttmWcInvestment = -$ttmWcCashEffect
Write-Output "TTM: cash-flow effect=$ttmWcCashEffect; investment=$ttmWcInvestment"

# Five-year history. D&A proxy uses P&E depreciation because later annual filings omit amortization.
$history = @(
    [pscustomobject]@{ Year=2021; Revenue=[decimal]257637; OperatingIncome=[decimal]78714; NetIncome=[decimal]76033; Depreciation=[decimal]10273; Capex=[decimal]24640; WCInvestment=[decimal]898; SBC=[decimal]15700 },
    [pscustomobject]@{ Year=2022; Revenue=[decimal]282836; OperatingIncome=[decimal]74842; NetIncome=[decimal]59972; Depreciation=[decimal]13475; Capex=[decimal]31485; WCInvestment=[decimal]2819; SBC=[decimal]19500 },
    [pscustomobject]@{ Year=2023; Revenue=[decimal]307394; OperatingIncome=[decimal]84293; NetIncome=[decimal]73795; Depreciation=[decimal]11946; Capex=[decimal]32251; WCInvestment=[decimal]4368; SBC=[decimal]22100 },
    [pscustomobject]@{ Year=2024; Revenue=[decimal]350018; OperatingIncome=[decimal]112390; NetIncome=[decimal]100118; Depreciation=[decimal]15311; Capex=[decimal]52535; WCInvestment=[decimal]5988; SBC=[decimal]22800 },
    [pscustomobject]@{ Year=2025; Revenue=[decimal]402836; OperatingIncome=[decimal]129039; NetIncome=[decimal]132170; Depreciation=[decimal]21136; Capex=[decimal]91447; WCInvestment=[decimal]-3844; SBC=[decimal]27100 }
)
Write-Output "`nFive-year ratios (% of revenue unless stated):"
$history | ForEach-Object {
    [pscustomobject]@{
        Year = $_.Year
        OperatingMarginPct = Pct $_.OperatingIncome $_.Revenue
        CapexPct = Pct $_.Capex $_.Revenue
        DepreciationPct = Pct $_.Depreciation $_.Revenue
        WCInvestmentPct = Pct $_.WCInvestment $_.Revenue
        SBCPct = Pct $_.SBC $_.Revenue
    }
} | Format-Table -AutoSize

$segments = @(
    [pscustomobject]@{ Segment='Google Services'; Rev2024=[decimal]304930; Rev2025=[decimal]342721; Op2024=[decimal]121263; Op2025=[decimal]139404 },
    [pscustomobject]@{ Segment='Google Cloud'; Rev2024=[decimal]43229; Rev2025=[decimal]58705; Op2024=[decimal]6112; Op2025=[decimal]13910 },
    [pscustomobject]@{ Segment='Other Bets'; Rev2024=[decimal]1648; Rev2025=[decimal]1537; Op2024=[decimal]-4444; Op2025=[decimal]-7515 },
    [pscustomobject]@{ Segment='Hedging gains/(losses)'; Rev2024=[decimal]211; Rev2025=[decimal]-127; Op2024=[decimal]0; Op2025=[decimal]0 },
    [pscustomobject]@{ Segment='Alphabet-level activities'; Rev2024=[decimal]0; Rev2025=[decimal]0; Op2024=[decimal]-10541; Op2025=[decimal]-16760 }
)
Write-Output "`nSegment margins and incremental margins:"
foreach ($row in $segments) {
    $margin2024 = if ($row.Rev2024 -ne 0) { Pct $row.Op2024 $row.Rev2024 } else { 'n/m' }
    $margin2025 = if ($row.Rev2025 -ne 0) { Pct $row.Op2025 $row.Rev2025 } else { 'n/m' }
    $deltaRevenue = $row.Rev2025 - $row.Rev2024
    $deltaOp = $row.Op2025 - $row.Op2024
    $incremental = if ($deltaRevenue -ne 0) { Pct $deltaOp $deltaRevenue } else { 'n/m' }
    Write-Output "$($row.Segment): 2024 margin=$margin2024%; 2025 margin=$margin2025%; incremental=$incremental%"
}

# Share count estimate at 2026-09-30 / 2026-10-21.
# The 9M EPS preferred effect is time-weighted and is not a point-date dilution measure.
$coverShares = [decimal]5888 + [decimal]827 + [decimal]5579
$recentRSUDilution = [decimal]131
$preferredSharesEachSeries = [decimal]9.5
$preferredMinDilution = $preferredSharesEachSeries * [decimal]2.2520 + $preferredSharesEachSeries * [decimal]2.2740
$preferredMaxDilution = $preferredSharesEachSeries * [decimal]2.8160 + $preferredSharesEachSeries * [decimal]2.8420
$estimatedDilutedSharesMin = $coverShares + $recentRSUDilution + $preferredMinDilution
$estimatedDilutedSharesMax = $coverShares + $recentRSUDilution + $preferredMaxDilution
Write-Output "`nShares (millions):"
Write-Output "Cover-page common outstanding: 5,888 A + 827 B + 5,579 C = $coverShares"
Write-Output "Plus recent GAAP incremental RSU/contingent effect: $recentRSUDilution"
Write-Output "Plus full mandatory-convertible preferred range: $preferredMinDilution to $preferredMaxDilution"
Write-Output "Point-date diluted range: $estimatedDilutedSharesMin to $estimatedDilutedSharesMax"
Write-Output "Conservative point-date diluted count used: $estimatedDilutedSharesMax"

# Excess assets judgment at 2026-09-30.
$cashAndEquivalents = [decimal]56334
$marketableDebt = [decimal]118380
$marketableEquity = [decimal]90384
$nonmarketable = [decimal]135230
$minimumOperatingCash = [decimal]30000
$liquidExcess = $cashAndEquivalents + $marketableDebt - $minimumOperatingCash
$grossSeparatelyValuedAssets = $liquidExcess + $marketableEquity + $nonmarketable
Write-Output "`nExcess/separately valued assets (USD millions):"
Write-Output "Cash/equivalents + marketable debt securities - $minimumOperatingCash operating minimum = $liquidExcess"
Write-Output "Plus marketable equity securities $marketableEquity and nonmarketable securities $nonmarketable"
Write-Output "Gross separately valued assets before debt/tax/liquidity adjustments: $grossSeparatelyValuedAssets"

# Mechanical owner-cash-flow bridge, shown only to make later work reproducible.
# This is not normalized and uses the D&A floor; acquisitions are treated as identified reinvestment.
$netBorrowingTTM = ([decimal]64564 - [decimal]32427) + ([decimal]85222 - [decimal]8879) - ([decimal]38002 - [decimal]26094)
$mechanicalOwnerCashFloor = [decimal]235310 + $knownDandAFloor - [decimal]159804 - [decimal]30491 - [decimal]34270 + $netBorrowingTTM
Write-Output "`nMechanical, unnormalized TTM owner-cash-flow floor (USD millions):"
Write-Output "235,310 + $knownDandAFloor - 159,804 - 30,491 - 34,270 + $netBorrowingTTM = $mechanicalOwnerCashFloor"
Write-Output "It excludes undisclosed FY2025 Q4 amortization and requires later normalization of security gains, legal items, taxes, and reinvestment."
