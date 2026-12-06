$ErrorActionPreference = 'Stop'

# DUOL compare-stage calculations. USD millions except per-share data.
# The Refute-stage script supplies the corrected outcome schedules and its
# independently stated filing inputs. Its emitted report is suppressed here.
$null = . .\04-refute-recompute.ps1

# Outside consensus inputs from MarketScreener's projected income statement,
# retrieved 2026-11-14. These are calendar-fiscal-year estimates.
$Consensus = [ordered]@{
    '2026' = [ordered]@{ Revenue = [decimal]'1222.0'; EBIT = [decimal]'133.7'; EBT = [decimal]'180.0'; NetIncome = [decimal]'137.2' }
    '2027' = [ordered]@{ Revenue = [decimal]'1393.0'; EBIT = [decimal]'165.8'; EBT = [decimal]'218.5'; NetIncome = [decimal]'176.0' }
    '2028' = [ordered]@{ Revenue = [decimal]'1612.0'; EBIT = [decimal]'211.0'; EBT = [decimal]'284.0'; NetIncome = [decimal]'233.1' }
}
$ConsensusQ4_2026 = [ordered]@{ Revenue = [decimal]'322.7'; EBIT = [decimal]'30.33'; EBT = [decimal]'42.27'; NetIncome = [decimal]'33.67' }

# Outside-method inputs from MCH Analysis, analysis dated 2026-11-07.
$OutsideRate = [decimal]'0.1000'
$OutsideTerminalMultiple = [decimal]'26.0'
$OutsideTerminalGrowth = [decimal]'0.0250'
$OutsideShares = [decimal]'47.0'
$OutsideNetCash = [decimal]'1050.0'
$OutsideOneYearDilution = [decimal]'0.0250'

# Basis inputs: latest-quarter interest income, book tax, and the Refute-stage
# current-tax convention while DTA remains.
$Q3InterestIncome = [decimal]'12.426'
$AnnualizedInterestIncome = $Q3InterestIncome * [decimal]'4'
$AfterTaxInterestIncome = $AnnualizedInterestIncome * ([decimal]'1' - $BookTaxRate)

# Required decimal-arithmetic smoke test.
$Known = [decimal]'10' / [decimal]'4'
if ($Known -ne [decimal]'2.5') { throw 'Decimal arithmetic check failed' }

function Rebase-AnnualFlow([decimal]$CurrentFY, [decimal]$NextFY, [int]$CurrentDays, [int]$CurrentYearDays, [int]$NextDays, [int]$NextYearDays) {
    return $CurrentFY * [decimal]$CurrentDays / [decimal]$CurrentYearDays + $NextFY * [decimal]$NextDays / [decimal]$NextYearDays
}

$Periods = @(
    [ordered]@{ P = 1; CurrentYear = 2026; NextYear = 2027; CurrentDays = 47; CurrentYearDays = 365; NextDays = 318; NextYearDays = 365 },
    [ordered]@{ P = 2; CurrentYear = 2027; NextYear = 2028; CurrentDays = 47; CurrentYearDays = 365; NextDays = 319; NextYearDays = 366 }
)

$ConsensusPeriods = @()
foreach ($p in $Periods) {
    if ($p.P -eq 1) {
        # Period 1 matches the model's timing: the unelapsed 47/92 of Q4 2026,
        # followed by 318/365 of FY2027. This avoids reintroducing reported 2026
        # quarters into a future-receipt comparison.
        $revenue = $ConsensusQ4_2026.Revenue * [decimal]'47' / [decimal]'92' + $Consensus['2027'].Revenue * [decimal]'318' / [decimal]'365'
        $ebit = $ConsensusQ4_2026.EBIT * [decimal]'47' / [decimal]'92' + $Consensus['2027'].EBIT * [decimal]'318' / [decimal]'365'
        $ebt = $ConsensusQ4_2026.EBT * [decimal]'47' / [decimal]'92' + $Consensus['2027'].EBT * [decimal]'318' / [decimal]'365'
        $netIncome = $ConsensusQ4_2026.NetIncome * [decimal]'47' / [decimal]'92' + $Consensus['2027'].NetIncome * [decimal]'318' / [decimal]'365'
    } else {
        $revenue = Rebase-AnnualFlow $Consensus[[string]$p.CurrentYear].Revenue $Consensus[[string]$p.NextYear].Revenue $p.CurrentDays $p.CurrentYearDays $p.NextDays $p.NextYearDays
        $ebit = Rebase-AnnualFlow $Consensus[[string]$p.CurrentYear].EBIT $Consensus[[string]$p.NextYear].EBIT $p.CurrentDays $p.CurrentYearDays $p.NextDays $p.NextYearDays
        $ebt = Rebase-AnnualFlow $Consensus[[string]$p.CurrentYear].EBT $Consensus[[string]$p.NextYear].EBT $p.CurrentDays $p.CurrentYearDays $p.NextDays $p.NextYearDays
        $netIncome = Rebase-AnnualFlow $Consensus[[string]$p.CurrentYear].NetIncome $Consensus[[string]$p.NextYear].NetIncome $p.CurrentDays $p.CurrentYearDays $p.NextDays $p.NextYearDays
    }
    $ConsensusPeriods += [pscustomobject]@{ P = $p.P; Revenue = $revenue; EBIT = $ebit; EBT = $ebt; NetIncome = $netIncome; EPS = $netIncome / $Shares }
}

$ModelPeriods = @()
for ($i = 0; $i -lt 2; $i++) {
    $weightedRevenue = [decimal]'0'
    $weightedNetIncome = [decimal]'0'
    foreach ($x in $Final.Results) {
        $weightedRevenue += $x.P * $x.Rows[$i].Revenue
        $weightedNetIncome += $x.P * $x.Rows[$i].NetIncome
    }
    $ModelPeriods += [pscustomobject]@{ P = $i + 1; Revenue = $weightedRevenue; NetIncome = $weightedNetIncome; EPS = $weightedNetIncome / $Shares }
}

$O2 = $Final.Results | Where-Object ID -eq 'O2'
$Gaps = @()
for ($i = 0; $i -lt 2; $i++) {
    $c = $ConsensusPeriods[$i]
    $m = $O2.Rows[$i]
    $gap = $c.NetIncome - $m.NetIncome
    # Consensus includes interest/other income earned by excess financial assets.
    # The DCF removes it because the assets are separately added to equity value.
    $consensusTaxRate = ($c.EBT - $c.NetIncome) / $c.EBT
    $interestBasis = ($c.EBT - $c.EBIT) * ([decimal]'1' - $consensusTaxRate)
    # The Refute model's normalized NI charges observed current tax while the DTA
    # exists; consensus net income carries its own forecast book-tax rate.
    # Direction is consensus minus model, so this is negative.
    $taxBasis = -($consensusTaxRate - $ObservedCurrentTaxRate) * $m.OpIncome
    $basis = $interestBasis + $taxBasis
    $netMargin = $m.NetIncome / $m.Revenue
    $scale = ($c.Revenue - $m.Revenue) * $netMargin
    $margin = $gap - $basis - $scale
    $Gaps += [pscustomobject]@{ P = $i + 1; Gap = $gap; InterestBasis = $interestBasis; TaxBasis = $taxBasis; Basis = $basis; Scale = $scale; Margin = $margin; O2NetMargin = $netMargin; ConsensusTaxRate = $consensusTaxRate }
}

# Bridge one convention at a time from the corrected model toward the outside
# MCH method. These are diagnostics; none changes the model.
$AtOutsideRate = RunSet 'At 10.0% outside rate' 'Observed' $true $CorrectedExcessAssets $OutsideRate

$WeightedShares47 = [decimal]'0'
$WeightedCash1050 = [decimal]'0'
$WeightedShares47Cash1050 = [decimal]'0'
$StaleInputEffects = @()
foreach ($x in $Final.Results) {
    $shares47 = $x.Equity / $OutsideShares
    $cash1050 = ($x.Equity - $CorrectedExcessAssets + $OutsideNetCash) / $Shares
    $both = ($x.Equity - $CorrectedExcessAssets + $OutsideNetCash) / $OutsideShares
    $WeightedShares47 += $x.P * $shares47
    $WeightedCash1050 += $x.P * $cash1050
    $WeightedShares47Cash1050 += $x.P * $both
    $StaleInputEffects += [pscustomobject]@{ ID = $x.ID; Shares47 = $shares47; Cash1050 = $cash1050; Both = $both; BothEffect = $both - $x.PerShare }
}

$WeightedFiveYear = [decimal]'0'
$Weighted26x = [decimal]'0'
$WeightedG250 = [decimal]'0'
$FiveYearValues = @()
$MultipleValues = @()
$G250Values = @()
foreach ($x in $Final.Results) {
    $pvFive = [decimal]'0'
    for ($i = 0; $i -lt 5; $i++) { $pvFive += $x.Rows[$i].PV }
    $factorFive = [decimal]'1'
    1..5 | ForEach-Object { $factorFive = $factorFive * ([decimal]'1' + $R) }
    $p5NOPAT = $x.Rows[4].OpIncome * ([decimal]'1' - $BookTaxRate)
    $p5SustainableCash = $p5NOPAT * ([decimal]'1' - ($Cases | Where-Object ID -eq $x.ID).G / $R)
    $p5TV = $p5SustainableCash * ([decimal]'1' + ($Cases | Where-Object ID -eq $x.ID).G) / ($R - ($Cases | Where-Object ID -eq $x.ID).G)
    $fiveYear = ($pvFive + $p5TV / $factorFive + $CorrectedExcessAssets) / $Shares
    $FiveYearValues += [pscustomobject]@{ ID = $x.ID; Value = $fiveYear }
    $WeightedFiveYear += $x.P * $fiveYear

    $factorTen = [decimal]'1'
    1..10 | ForEach-Object { $factorTen = $factorTen * ([decimal]'1' + $R) }
    $multipleTV = $x.TerminalOCF * $OutsideTerminalMultiple
    $multipleValue = ($x.PVFlows + $multipleTV / $factorTen + $CorrectedExcessAssets) / $Shares
    $MultipleValues += [pscustomobject]@{ ID = $x.ID; Value = $multipleValue }
    $Weighted26x += $x.P * $multipleValue

    $terminalNOPAT = $x.TerminalNOPAT
    $g250Cash = $terminalNOPAT * ([decimal]'1' - $OutsideTerminalGrowth / $R)
    $g250TV = $g250Cash * ([decimal]'1' + $OutsideTerminalGrowth) / ($R - $OutsideTerminalGrowth)
    $g250Value = ($x.PVFlows + $g250TV / $factorTen + $CorrectedExcessAssets) / $Shares
    $G250Values += [pscustomobject]@{ ID = $x.ID; Value = $g250Value }
    $WeightedG250 += $x.P * $g250Value
}

$WeightedOneYearDilution = $Final.Weighted / ([decimal]'1' + $OutsideOneYearDilution)

Write-Output "KNOWN_DECIMAL_TEST=$Known"
Write-Output "CONSENSUS_REBASE"
foreach ($x in $ConsensusPeriods) { Write-Output ("P{0} REV={1} EBIT={2} EBT={3} NI={4} EPS={5}" -f $x.P,$x.Revenue,$x.EBIT,$x.EBT,$x.NetIncome,$x.EPS) }
Write-Output "MODEL_WEIGHTED"
foreach ($x in $ModelPeriods) { Write-Output ("P{0} REV={1} NI={2} EPS={3}" -f $x.P,$x.Revenue,$x.NetIncome,$x.EPS) }
Write-Output "MODEL_O2"
for ($i = 0; $i -lt 2; $i++) { $x = $O2.Rows[$i]; Write-Output ("P{0} REV={1} NI={2} EPS={3}" -f ($i+1),$x.Revenue,$x.NetIncome,($x.NetIncome/$Shares)) }
Write-Output "GAPS_CONSENSUS_MINUS_O2"
foreach ($x in $Gaps) { Write-Output ("P{0} GAP={1} BASIS={2} INTEREST={3} TAX={4} SCALE={5} MARGIN={6} O2_NI_MARGIN={7} CONS_TAX_RATE={8}" -f $x.P,$x.Gap,$x.Basis,$x.InterestBasis,$x.TaxBasis,$x.Scale,$x.Margin,$x.O2NetMargin,$x.ConsensusTaxRate) }
for ($i = 0; $i -lt 2; $i++) {
    $c = $ConsensusPeriods[$i]; $w = $ModelPeriods[$i]; $m = $O2.Rows[$i]
    Write-Output ("P{0}_DIAGNOSTIC CONS_EBIT_MARGIN={1} REV_VS_WEIGHTED={2} REV_VS_O2={3}" -f ($i+1),($c.EBIT/$c.Revenue),($c.Revenue/$w.Revenue-[decimal]'1'),($c.Revenue/$m.Revenue-[decimal]'1'))
}
Write-Output "BRIDGE_WEIGHTED_BASE=$($Final.Weighted)"
Write-Output "RATE_10=$($AtOutsideRate.Weighted) EFFECT=$(($AtOutsideRate.Weighted-$Final.Weighted))"
Write-Output "SHARES_47=$WeightedShares47 EFFECT=$(($WeightedShares47-$Final.Weighted))"
Write-Output "CASH_1050=$WeightedCash1050 EFFECT=$(($WeightedCash1050-$Final.Weighted))"
Write-Output "HORIZON_5=$WeightedFiveYear EFFECT=$(($WeightedFiveYear-$Final.Weighted))"
Write-Output "TERMINAL_26X=$Weighted26x EFFECT=$(($Weighted26x-$Final.Weighted))"
Write-Output "TERMINAL_G_2.5=$WeightedG250 EFFECT=$(($WeightedG250-$Final.Weighted))"
Write-Output "SBC_DILUTION_ONCE=$WeightedOneYearDilution EFFECT=$(($WeightedOneYearDilution-$Final.Weighted))"
Write-Output "STALE_INPUTS_BOTH_WEIGHTED=$WeightedShares47Cash1050 EFFECT=$(($WeightedShares47Cash1050-$Final.Weighted))"
foreach ($x in $StaleInputEffects) { Write-Output ("STALE {0} BOTH={1} EFFECT={2}" -f $x.ID,$x.Both,$x.BothEffect) }
foreach ($x in $FiveYearValues) { Write-Output ("HORIZON5 {0} VALUE={1}" -f $x.ID,$x.Value) }
foreach ($x in $MultipleValues) { Write-Output ("MULTIPLE26 {0} VALUE={1}" -f $x.ID,$x.Value) }
foreach ($x in $G250Values) { Write-Output ("G250 {0} VALUE={1}" -f $x.ID,$x.Value) }
