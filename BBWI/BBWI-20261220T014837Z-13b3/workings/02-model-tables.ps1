$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-dcf.ps1')

function D0($number) { $number.ToString('N0',[Globalization.CultureInfo]::InvariantCulture) }
function D1($number) { $number.ToString('N1',[Globalization.CultureInfo]::InvariantCulture) }
function D2($number) { $number.ToString('N2',[Globalization.CultureInfo]::InvariantCulture) }
function Pct($number) { D2 ($number*100) }
function Tuple($numbers) { ($numbers | ForEach-Object { D0 $_ }) -join ' / ' }

$forecast = foreach ($id in $cases.Keys) {
    $result = $results[$id]
    $s = $result.Rows
    ''
    "### $id $( $names[$id] )"
    ''
    "P1 bridge: FY2026 stub $(D1 $bridge.StubSales) revenue and $(D1 $bridge.StubEBIT) EBIT; FY2027 through December 19 $(D1 $s[0].FYEarly) revenue and $(D1 $s[0].FYEarlyEBIT) EBIT. FY2027 full fiscal revenue estimate $(D1 $s[0].FYFull)."
    "P2 to P3 sales change $(Pct ($s[2].Revenue/$s[1].Revenue-1))%. EBIT margin change $(Pct ($s[2].Margin-$s[1].Margin)) points. P5 and P10 versus research $(Pct ($s[4].Revenue/$researchSize[$id][0]-1))% and $(Pct ($s[9].Revenue/$researchSize[$id][1]-1))%."
    ''
    '| P | Ending date | Revenue | Stores/direct/international/Ulta/Amazon | COGS/buying and occupancy/selling/marketing/G&A | EBIT | EBIT % | Interest/tax/NI to common | Capex/D&A/delta WC | Net investment | Net borrowing | Owner flow / PV |'
    '|---:|---|---:|---|---|---:|---:|---|---|---:|---:|---|'
    foreach ($y in $s) {
        "| $($y.Period) | $($y.End) | $(D0 $y.Revenue) | $(Tuple @($y.Store,$y.Direct,$y.Intl,$y.Ulta,$y.Amazon)) | $(Tuple @($y.COGS,$y.Buy,$y.Sell,$y.Mkt,$y.GA)) | $(D0 $y.EBIT) | $(Pct $y.Margin) | $(Tuple @($y.Interest,$y.Tax,$y.NetIncome)) | $(Tuple @($y.Capex,$y.DA,$y.WCInvestment)) | $(D0 $y.NetInvestment) | $(D0 $y.Borrow) | $(Tuple @($y.OCF,$y.PV)) |"
    }
}
$balance = foreach ($id in $cases.Keys) {
    ''
    "### $id $( $names[$id] )"
    ''
    '| P | Cash/A/R/inventory/other current | Trade AP/accruals | Working capital | PP&E | Other operating assets/liab. | Op. assets | Op. liabilities | Financing debt | Operating book equity | Financing and liabilities | Capex stores/digital/shared | SBC | EBIT/interest |'
    '|---:|---|---|---:|---:|---|---:|---:|---:|---:|---:|---|---:|---:|'
    foreach ($y in $results[$id].Rows) {
        "| $($y.Period) | $(Tuple @($y.OperatingCash,$y.AR,$y.Inv,$y.OtherCurrent)) | $(Tuple @($y.AP,$y.Accrued)) | $(D0 $y.WC) | $(D0 $y.PPE) | $(Tuple @($y.OtherOperatingAssets,$y.OtherOperatingLiabilities)) | $(D0 $y.OpAssets) | $(D0 $y.OpLiab) | $(D0 $y.Debt) | $(D0 $y.Equity) | $(D0 ($y.OpLiab+$y.Debt+$y.Equity)) | $(Tuple @($y.StoreCapex,$y.DigitalCapex,$y.SharedCapex)) | $(D0 $y.SBC) | $(D2 $y.Coverage) |"
    }
}
$values = @(
    '| ID | Terminal sales | EBIT / NOPAT | Interest / tax / NI | D&A / delta WC / capex | Net investment / borrowing | Owner cash flow | Terminal value at P10 | PV explicit | PV terminal | Total unfloored | Per share |',
    '|---|---:|---|---|---|---|---:|---:|---:|---:|---:|---:|'
)
foreach ($id in $cases.Keys) {
    $f = $results[$id]
    $values += "| $id | $(D0 $f.TermRevenue) | $(Tuple @($f.TermEBIT,$f.TermNOPAT)) | $(Tuple @($f.TermInterest,$f.TermTax,$f.TermNI)) | $(Tuple @($f.TermDA,$f.TermWC,$f.TermCapex)) | $(Tuple @($f.TermInvestment,$f.TermBorrow)) | $(D0 $f.TermOCF) | $(D0 $f.TV) | $(D0 $f.PVExplicit) | $(D0 $f.PVTerminal) | $(D0 $f.TotalUnfloored) | $(D2 $f.Value) |"
}
$e = $results.E
$values += @('',
    "E waterfall for P$($distress.Period): EBITDA $(D0 $distress.EBITDA) x $(D1 $distress.EVmultiple) = $(D0 ($distress.EBITDA*$distress.EVmultiple)); proceeds after cash, asset sales and cure costs $(D0 $e.Proceeds); priority claims $(D0 $e.Priority); notes and excess leases $(D0 $e.OtherClaims); event residual $(D0 $e.EventUnfloored); unfloored present value $(D2 $e.TotalUnfloored), or $(D2 ($e.TotalUnfloored/$shares)) per share; floored $(D2 $e.Value).",
    "E cash neutrality threshold EV / EBITDA $(D2 (($e.Priority+$e.OtherClaims-$distress.Cash-$distress.Easton+$distress.CashLeakage)/$distress.EBITDA)).",
    '',
    '| ID | R | Reinvestment/NOPAT | Peak period and margin | Base minus 100 bp | Base plus 100 bp | No new borrowing | Peak ratios | Base | Probability |',
    '|---|---:|---:|---|---:|---:|---:|---:|---:|---:|')
foreach ($id in $results.Keys) {
    $f = $results[$id]
    $t = $otherResults[$id]
    if ($id -eq 'E') {
        $peakText = 'Pre-event 12.50%'
        $ret = '-'
        $reinv = '-'
    } else {
        $peakText = "$($f.Peak), $(Pct $f.Rows[$f.Peak-1].Margin)%"
        $ret = "$(Pct $f.TerminalR)%"
        $reinv = "$(Pct $f.ReinvestRate)%"
    }
    $values += "| $id | $ret | $reinv | $peakText | $(D2 $t.Low) | $(D2 $t.High) | $(D2 $t.NoBorrow) | $(D2 $t.Peak) | $(D2 $f.Value) | $(D2 $probabilities[$id]) |"
}
$values += '',"Probability-weighted value per share $(D2 $weighted)."

$bridgeReport = $bridge | Format-List | Out-String -Width 200
$forecast | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-forecast.md')
$balance | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-balance-sheet.md')
$values | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-valuation.md')

$bridgeReport
$forecast
$values
