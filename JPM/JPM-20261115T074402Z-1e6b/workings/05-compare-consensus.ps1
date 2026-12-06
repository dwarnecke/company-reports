$ErrorActionPreference = 'Stop'

# JPMorgan Chase & Co. - Compare-stage calculations
# Units: USD millions except per-share values; rates are decimals.
# Consensus inputs are outside data; model inputs come from the corrected
# Refute-stage schedules. Every output below is a diagnostic unless stated.

$test = [decimal]1.25 + [decimal]2.75
if ($test -ne [decimal]4.00) { throw 'Decimal arithmetic test failed.' }

function D([string]$x) { return [decimal]$x }
function Factors([decimal]$rate,[int]$count=10) {
    $result = @(); $factor = D '1'
    foreach ($period in 1..$count) {
        $factor *= ((D '1') + $rate)
        $result += ((D '1') / $factor)
    }
    return ,$result
}

# Import the fully corrected schedules and suppress the audit report.
. .\04-refute-audit.ps1 | Out-Null

# S&P Global Market Intelligence consensus as displayed by Simply Wall St,
# updated 2026-11-15. "Earnings" is common-stockholder income: its reported
# 2026-09-30 TTM value is $64,527m, exactly the refute-stage filed bridge.
$consensus = [ordered]@{
    '2026' = [pscustomobject]@{ Revenue = D '207754'; NetIncome = D '67197' }
    '2027' = [pscustomobject]@{ Revenue = D '217271'; NetIncome = D '67885' }
    '2028' = [pscustomobject]@{ Revenue = D '227177'; NetIncome = D '70292' }
}

# Period 1: 46 days of CY2026 and 319 days of CY2027.
# Period 2: 46 days of CY2027 and 320 days of leap-year CY2028.
$p1w2026 = (D '46') / (D '365'); $p1w2027 = (D '319') / (D '365')
$p2w2027 = (D '46') / (D '366'); $p2w2028 = (D '320') / (D '366')
$consensusP1Revenue = $consensus['2026'].Revenue*$p1w2026 + $consensus['2027'].Revenue*$p1w2027
$consensusP1NI = $consensus['2026'].NetIncome*$p1w2026 + $consensus['2027'].NetIncome*$p1w2027
$consensusP2Revenue = $consensus['2027'].Revenue*$p2w2027 + $consensus['2028'].Revenue*$p2w2028
$consensusP2NI = $consensus['2027'].NetIncome*$p2w2027 + $consensus['2028'].NetIncome*$p2w2028

$weightedP1Revenue = D '0'; $weightedP1NI = D '0'
$weightedP2Revenue = D '0'; $weightedP2NI = D '0'
$weightedValue = D '0'
foreach ($o in $outcomes) {
    $weightedP1Revenue += $o.Probability * $audit[$o.Id].Corrected.Rows[0].Revenue
    $weightedP1NI += $o.Probability * $audit[$o.Id].Corrected.Rows[0].CommonNI
    $weightedP2Revenue += $o.Probability * $audit[$o.Id].Corrected.Rows[1].Revenue
    $weightedP2NI += $o.Probability * $audit[$o.Id].Corrected.Rows[1].CommonNI
    $weightedValue += $o.Probability * $audit[$o.Id].Corrected.PerShare
}

$o2p1 = $audit['O2'].Corrected.Rows[0]
$o2p2 = $audit['O2'].Corrected.Rows[1]
$gapP1 = $consensusP1NI - $o2p1.CommonNI
# The annual-consensus interpolation mechanically imports 46/365 of already-
# realized FY2026 significant items into a future period. Remove the Q2 Visa
# and equity-investment gains, net of the Q3 securities loss, as a basis item.
$cy2026SignificantRevenue = (D '4550') + (D '1026') - (D '658')
$cy2026SignificantStockholderNI = ((D '3443') + (D '776') - (D '498')) * $stockholderShare
$gapP1BasisRevenue = $cy2026SignificantRevenue * $p1w2026
$gapP1BasisNI = $cy2026SignificantStockholderNI * $p1w2026
$gapP1Scale = ($consensusP1Revenue - $gapP1BasisRevenue - $o2p1.Revenue) * ($o2p1.CommonNI/$o2p1.Revenue)
$gapP1Margin = $gapP1 - $gapP1BasisNI - $gapP1Scale
$gapP2 = $consensusP2NI - $o2p2.CommonNI
$gapP2Scale = ($consensusP2Revenue - $o2p2.Revenue) * ($o2p2.CommonNI/$o2p2.Revenue)
$gapP2Margin = $gapP2 - $gapP2Scale

function Weighted-At-Rate([decimal]$rate) {
    $value = D '0'
    foreach ($o in $outcomes) {
        $run = Audit-Outcome $o $rate $true $true $true $false $false
        $value += $o.Probability * $run.PerShare
    }
    return $value
}

function Weighted-At-TerminalGrowth([decimal]$terminalGrowth) {
    $discount = Factors $r 10
    $value = D '0'
    foreach ($o in $outcomes) {
        $run = $audit[$o.Id].Corrected
        $last = $run.Rows[9]
        $revenue11 = $last.Revenue * ((D '1') + $terminalGrowth)
        $addback11 = $revenue11 * $correctedEmbeddedDebtInterestRatio
        $expense11 = $revenue11 * $o.Expense[9]
        $provision11 = $revenue11 * $o.Provision[9]
        $otherLoss11 = $revenue11 * $o.OtherLoss[9]
        $interest11 = $last.Debt * $debtRates[9]
        $pretax11 = $revenue11 + $addback11 - $expense11 - $provision11 - $otherLoss11 - $interest11
        $commonEquityNI11 = $pretax11 * ((D '1') - $o.Tax[9]) - (D '1169')
        $commonNI11 = $commonEquityNI11 * $stockholderShare
        $investment11 = $last.IC * $terminalGrowth
        $borrowing11 = $investment11 * $correctedL
        $ownerCash11 = $commonNI11 - $investment11 + $borrowing11
        $terminalValue = $ownerCash11 / ($r - $terminalGrowth)
        $perShare = ($run.PVExplicit + $terminalValue*$discount[9]) / $shares
        $value += $o.Probability * $perShare
    }
    return $value
}

function Weighted-At-TerminalROE([decimal]$terminalROE) {
    $discount = Factors $r 10
    $value = D '0'
    foreach ($o in $outcomes) {
        $run = $audit[$o.Id].Corrected
        # Outside FCFE convention: retained common income = g / terminal ROE.
        $terminalFCFE = $run.CommonNI11 * ((D '1') - ($o.G/$terminalROE))
        $terminalValue = $terminalFCFE / ($r - $o.G)
        $perShare = ($run.PVExplicit + $terminalValue*$discount[9]) / $shares
        $value += $o.Probability * $perShare
    }
    return $value
}

function Weighted-At-Horizon([int]$horizon) {
    $discount = Factors $r 10
    $value = D '0'
    foreach ($o in $outcomes) {
        $run = $audit[$o.Id].Corrected
        $pvExplicit = D '0'
        foreach ($i in 0..($horizon-1)) { $pvExplicit += $run.Rows[$i].PV }
        # Preserve the next modeled cash flow, then capitalize it at the
        # outcome's existing terminal growth. This changes horizon only.
        $firstTerminalCash = $run.Rows[$horizon].OwnerCash
        $terminalValue = $firstTerminalCash / ($r - $o.G)
        $perShare = ($pvExplicit + $terminalValue*$discount[$horizon-1]) / $shares
        $value += $o.Probability * $perShare
    }
    return $value
}

$henryRate = Weighted-At-Rate (D '0.0905')
$henryGrowth = Weighted-At-TerminalGrowth (D '0.0300')
$henryROE = Weighted-At-TerminalROE (D '0.1440')
$henryShares = $weightedValue * $shares / (D '2700')

$kaamosRate = Weighted-At-Rate (D '0.0965')
$kaamosGrowth = Weighted-At-TerminalGrowth (D '0.0250')
$kaamosHorizon = Weighted-At-Horizon 4
$kaamosShares = $weightedValue * $shares / (D '2440')
$kaamosExcess = $weightedValue + (D '20000')/$shares

$vireoRate = Weighted-At-Rate (D '0.1009')
$vireoGrowth = Weighted-At-TerminalGrowth (D '0.0450')
$vireoHorizon = Weighted-At-Horizon 5
$vireoShares = $weightedValue * $shares / (D '2658')
$vireoROE = Weighted-At-TerminalROE (D '0.1850')

# Calendar-2027 O2 expense check against management's preliminary ~$114bn.
$o2 = $outcomes | Where-Object Id -eq 'O2'
$o2CY2027Revenue = $results['O2'].Base.Rows[0].Revenue
$o2CY2027Expense = $o2CY2027Revenue * $o2.Expense[0]
$expenseGap = (D '114000') - $o2CY2027Expense
$expenseP1Gap = $expenseGap * $p1w2027
$expenseP1AfterTaxAward = $expenseP1Gap * ((D '1')-$o2.Tax[0]) * $stockholderShare
$expenseP1PerShareEffect = -$expenseP1AfterTaxAward / ((D '1')+$r) / $shares

Write-Output ('Decimal test|{0:N2}' -f $test)
Write-Output ('Consensus weights|P1 {0:N12}+{1:N12}|P2 {2:N12}+{3:N12}' -f $p1w2026,$p1w2027,$p2w2027,$p2w2028)
Write-Output ('CONSENSUS|P1|revenue {0:N6}|NI {1:N6}|EPS {2:N6}' -f $consensusP1Revenue,$consensusP1NI,($consensusP1NI/$shares))
Write-Output ('MODEL-WEIGHTED|P1|revenue {0:N6}|NI {1:N6}|EPS {2:N6}' -f $weightedP1Revenue,$weightedP1NI,($weightedP1NI/$shares))
Write-Output ('MODEL-O2|P1|revenue {0:N6}|NI {1:N6}|EPS {2:N6}' -f $o2p1.Revenue,$o2p1.CommonNI,($o2p1.CommonNI/$shares))
Write-Output ('GAP|P1|total {0:N6}|basisNI {1:N6}|basisRevenue {2:N6}|scale {3:N6}|margin {4:N6}|check {5:N6}' -f $gapP1,$gapP1BasisNI,$gapP1BasisRevenue,$gapP1Scale,$gapP1Margin,($gapP1BasisNI+$gapP1Scale+$gapP1Margin))
Write-Output ('CONSENSUS|P2|revenue {0:N6}|NI {1:N6}|EPS {2:N6}' -f $consensusP2Revenue,$consensusP2NI,($consensusP2NI/$shares))
Write-Output ('MODEL-WEIGHTED|P2|revenue {0:N6}|NI {1:N6}|EPS {2:N6}' -f $weightedP2Revenue,$weightedP2NI,($weightedP2NI/$shares))
Write-Output ('MODEL-O2|P2|revenue {0:N6}|NI {1:N6}|EPS {2:N6}' -f $o2p2.Revenue,$o2p2.CommonNI,($o2p2.CommonNI/$shares))
Write-Output ('GAP|P2|total {0:N6}|basis 0|scale {1:N6}|margin {2:N6}|check {3:N6}' -f $gapP2,$gapP2Scale,$gapP2Margin,($gapP2Scale+$gapP2Margin))
Write-Output ('BASE|weighted {0:N6}|equity {1:N6}' -f $weightedValue,($weightedValue*$shares))
Write-Output ('EXPENSE|O2 CY2027 revenue {0:N6}|expense {1:N6}|gap-to-114 {2:N6}|P1 effect {3:N6}|weighted {4:N6}' -f $o2CY2027Revenue,$o2CY2027Expense,$expenseGap,$expenseP1PerShareEffect,($expenseP1PerShareEffect*$o2.Probability))
Write-Output ('BRIDGE|Henry|rate9.05 {0:N6}|effect {1:N6}|g3 {2:N6}|effect {3:N6}|ROE14.4 {4:N6}|effect {5:N6}|shares2700 {6:N6}|effect {7:N6}' -f $henryRate,($henryRate-$weightedValue),$henryGrowth,($henryGrowth-$weightedValue),$henryROE,($henryROE-$weightedValue),$henryShares,($henryShares-$weightedValue))
Write-Output ('BRIDGE|Kaamos|rate9.65 {0:N6}|effect {1:N6}|g2.5 {2:N6}|effect {3:N6}|horizon4 {4:N6}|effect {5:N6}|shares2440 {6:N6}|effect {7:N6}|excess20bn {8:N6}|effect {9:N6}' -f $kaamosRate,($kaamosRate-$weightedValue),$kaamosGrowth,($kaamosGrowth-$weightedValue),$kaamosHorizon,($kaamosHorizon-$weightedValue),$kaamosShares,($kaamosShares-$weightedValue),$kaamosExcess,($kaamosExcess-$weightedValue))
Write-Output ('BRIDGE|Vireo|rate10.09 {0:N6}|effect {1:N6}|g4.5 {2:N6}|effect {3:N6}|horizon5 {4:N6}|effect {5:N6}|shares2658 {6:N6}|effect {7:N6}|ROE18.5 {8:N6}|effect {9:N6}' -f $vireoRate,($vireoRate-$weightedValue),$vireoGrowth,($vireoGrowth-$weightedValue),$vireoHorizon,($vireoHorizon-$weightedValue),$vireoShares,($vireoShares-$weightedValue),$vireoROE,($vireoROE-$weightedValue))
$probabilitySum = ($outcomes | ForEach-Object {$_.Probability} | Measure-Object -Sum).Sum + (D '0.005')
Write-Output ('Probability sum|{0:N12}' -f $probabilitySum)
