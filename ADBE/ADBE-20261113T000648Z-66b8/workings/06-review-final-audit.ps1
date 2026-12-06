# Adobe review-stage final audit.
# All monetary values are USD millions except per-share values.
# The operating drivers are loaded from the refute-stage input register, but
# every cash flow, balance, discount factor and terminal receipt is recomputed
# here with a separate numerical terminal roll.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$text) { [decimal]::Parse($text, [Globalization.CultureInfo]::InvariantCulture) }
function F2([decimal]$value) { $value.ToString('N2', [Globalization.CultureInfo]::InvariantCulture) }
function F4([decimal]$value) { $value.ToString('N4', [Globalization.CultureInfo]::InvariantCulture) }
function FP([decimal]$value) { ((D '100') * $value).ToString('N2', [Globalization.CultureInfo]::InvariantCulture) + '%' }

$decimalTest = (D '1.25') + (D '2.75')
if ($decimalTest -ne (D '4.00')) { throw 'Decimal arithmetic test failed.' }

# Load the outcome driver arrays and then ignore the prior calculated results.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

# Re-enter the constants touched by the applied refute findings.
$reviewR = (D '.0510') + (D '.0441')
$reviewShares = D '389.7'
$reviewOperatingCash = D '2000'
$reviewDebt0 = D '6363'
$reviewEquity0 = D '11764'
$reviewExcessAssets = (D '5639') - (D '340') - (D '2000')
$reviewIc0 = $reviewDebt0 + $reviewEquity0 - $reviewExcessAssets
$reviewL = $reviewDebt0 / $reviewIc0
$reviewNwc0 = D '-6683'
$reviewLong0 = D '19511'
if (($reviewOperatingCash + $reviewNwc0 + $reviewLong0) -ne $reviewIc0) { throw 'Opening balance sheet failed.' }

# Q3 Form 10-Q: nine-month interest income and period-end cash plus investments.
$reviewFiledInterest9m = D '171'
$reviewCashInvestmentsOpen = D '6595'
$reviewCashInvestmentsClose = D '5639'
$reviewCashYield = ($reviewFiledInterest9m * (D '4') / (D '3')) / (($reviewCashInvestmentsOpen + $reviewCashInvestmentsClose) / (D '2'))
$reviewOperatingCashInterest = $reviewOperatingCash * $reviewCashYield

# Re-enter timing and starting revenue inputs.
$reviewQ4Fraction = (D '15') / (D '91')
$reviewFy27Fraction = (D '350') / (D '365')
$reviewQ4CmpMid = ((D '4665') + (D '4695')) / (D '2')
$reviewQ4BpcMid = ((D '1930') + (D '1950')) / (D '2')
$reviewQ4OtherMid = ((D '6800') + (D '6850')) / (D '2') - $reviewQ4CmpMid - $reviewQ4BpcMid
$reviewStartCmp = (D '4650') * (D '4')
$reviewStartBpc = (D '1910') * (D '4')
$reviewStartOther = (D '6760') * (D '4') - $reviewStartCmp - $reviewStartBpc

$reviewInterestRates = @((D '.0425'),(D '.0450'),(D '.0475'),(D '.0500'),(D '.0520'),(D '.0530'),(D '.0530'),(D '.0530'),(D '.0530'),(D '.0530'))
$reviewTaxRates = @((D '.2250'),(D '.2275'),(D '.2300'),(D '.2300'),(D '.2300'),(D '.2300'),(D '.2300'),(D '.2300'),(D '.2300'),(D '.2300'))

$reportedFinal = [ordered]@{
    W1 = D '516.95'
    W2 = D '377.50'
    W3 = D '257.42'
    W4 = D '127.13'
}
$reportedOriginal = [ordered]@{
    W1 = D '517.59'
    W2 = D '378.03'
    W3 = D '256.59'
    W4 = D '125.58'
}

function Review-Outcome($c) {
    [decimal]$cmp = $reviewStartCmp
    [decimal]$bpc = $reviewStartBpc
    [decimal]$other = $reviewStartOther
    [decimal]$debt = $reviewDebt0
    [decimal]$nwc = $reviewNwc0
    [decimal]$long = $reviewLong0
    [decimal]$df = D '1'
    [decimal]$pv = D '0'
    [decimal]$pvNoCashInterest = D '0'
    $rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        if ($i -eq 0) {
            $cmp = $reviewQ4CmpMid * $reviewQ4Fraction + $reviewStartCmp * ((D '1') + $c.Cmp[$i]) * $reviewFy27Fraction
            $bpc = $reviewQ4BpcMid * $reviewQ4Fraction + $reviewStartBpc * ((D '1') + $c.Bpc[$i]) * $reviewFy27Fraction
            $other = $reviewQ4OtherMid * $reviewQ4Fraction + $reviewStartOther * ((D '1') + $c.Other[$i]) * $reviewFy27Fraction
        } else {
            $cmp *= (D '1') + $c.Cmp[$i]
            $bpc *= (D '1') + $c.Bpc[$i]
            $other *= (D '1') + $c.Other[$i]
        }

        $revenue = $cmp + $bpc + $other
        $ebit = $revenue * $c.Margin[$i]
        $debtInterest = $debt * $reviewInterestRates[$i]
        $pretaxNoCashInterest = $ebit - $debtInterest
        $niNoCashInterest = $pretaxNoCashInterest * ((D '1') - $reviewTaxRates[$i])
        $ni = ($pretaxNoCashInterest + $reviewOperatingCashInterest) * ((D '1') - $reviewTaxRates[$i])
        $nopat = $ebit * ((D '1') - $reviewTaxRates[$i])
        $da = $revenue * $c.Da[$i]
        $capex = $revenue * $c.Capex[$i]
        $wc = $revenue * $c.Wc[$i]
        $otherReinvestment = $revenue * $c.Reinvest[$i]
        $netInvestment = $capex - $da + $wc + $otherReinvestment
        $netBorrowing = $reviewL * $netInvestment
        $ownerCashNoCashInterest = $niNoCashInterest + $da - $capex - $wc - $otherReinvestment + $netBorrowing
        $ownerCash = $ni + $da - $capex - $wc - $otherReinvestment + $netBorrowing

        $priorIc = if ($i -eq 0) { $reviewIc0 } else { $rows[$i - 1].Ic }
        $debt += $netBorrowing
        $nwc += $wc
        $long += $capex + $otherReinvestment - $da
        $ic = $reviewOperatingCash + $nwc + $long
        if ([math]::Abs([double]($ic - ($priorIc + $netInvestment))) -gt .000001) { throw "$($c.ID) operating balance failed in P$($i+1)." }
        if ([math]::Abs([double]($debt - $reviewL * $ic)) -gt .000001) { throw "$($c.ID) leverage failed in P$($i+1)." }

        $df /= (D '1') + $reviewR
        $pv += $ownerCash * $df
        $pvNoCashInterest += $ownerCashNoCashInterest * $df
        $rows += [pscustomobject]@{
            Revenue=$revenue; Ebit=$ebit; Ni=$ni; Nopat=$nopat; Da=$da; Capex=$capex
            Wc=$wc; OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment
            NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; Debt=$debt; Ic=$ic; Df=$df
        }
    }

    # Roll 1,000 terminal years numerically. Operating amounts and net borrowing
    # grow at g; operating-cash interest remains level because the reserve is level.
    $last = $rows[9]
    $g = $c.G
    [decimal]$terminalDebt = $last.Debt
    [decimal]$terminalRevenue = $last.Revenue * ((D '1') + $g)
    [decimal]$terminalEbit = $terminalRevenue * $c.Margin[9]
    [decimal]$terminalDa = $terminalRevenue * $c.Da[9]
    [decimal]$terminalCapex = $terminalRevenue * $c.Capex[9]
    [decimal]$terminalWc = $terminalRevenue * $c.Wc[9]
    [decimal]$terminalOtherReinvestment = $terminalRevenue * $c.Reinvest[9]
    [decimal]$terminalNetInvestment = $terminalCapex - $terminalDa + $terminalWc + $terminalOtherReinvestment
    [decimal]$terminalNetBorrowing = $reviewL * $terminalNetInvestment
    [decimal]$terminalDf = D '1'
    [decimal]$terminalValue = D '0'
    [decimal]$terminalValueNoCashInterest = D '0'
    [decimal]$firstTerminalOwnerNoCashInterest = D '0'

    for ($n = 1; $n -le 1000; $n++) {
        $terminalDebtInterest = $terminalDebt * $reviewInterestRates[9]
        $terminalNiNoCashInterest = ($terminalEbit - $terminalDebtInterest) * ((D '1') - $reviewTaxRates[9])
        $terminalNi = ($terminalEbit - $terminalDebtInterest + $reviewOperatingCashInterest) * ((D '1') - $reviewTaxRates[9])
        $terminalOwnerNoCashInterest = $terminalNiNoCashInterest + $terminalDa - $terminalCapex - $terminalWc - $terminalOtherReinvestment + $terminalNetBorrowing
        $terminalOwner = $terminalNi + $terminalDa - $terminalCapex - $terminalWc - $terminalOtherReinvestment + $terminalNetBorrowing
        if ($n -eq 1) { $firstTerminalOwnerNoCashInterest = $terminalOwnerNoCashInterest }
        $terminalDf /= (D '1') + $reviewR
        $terminalValue += $terminalOwner * $terminalDf
        $terminalValueNoCashInterest += $terminalOwnerNoCashInterest * $terminalDf

        $terminalDebt += $terminalNetBorrowing
        $terminalRevenue *= (D '1') + $g
        $terminalEbit *= (D '1') + $g
        $terminalDa *= (D '1') + $g
        $terminalCapex *= (D '1') + $g
        $terminalWc *= (D '1') + $g
        $terminalOtherReinvestment *= (D '1') + $g
        $terminalNetBorrowing *= (D '1') + $g
    }

    $terminalPv = $terminalValue * $last.Df
    $terminalPvNoCashInterest = $terminalValueNoCashInterest * $last.Df
    $equityValue = $pv + $terminalPv + $reviewExcessAssets
    $equityValueNoCashInterest = $pvNoCashInterest + $terminalPvNoCashInterest + $reviewExcessAssets
    $perShare = $equityValue / $reviewShares
    $perShareNoCashInterest = $equityValueNoCashInterest / $reviewShares

    # Recreate the original naive terminal convention for the R1 change-log audit.
    $naiveTerminalNoCashInterest = $firstTerminalOwnerNoCashInterest / ($reviewR - $g)
    $naiveEquityNoCashInterest = $pvNoCashInterest + $naiveTerminalNoCashInterest * $last.Df + $reviewExcessAssets
    $naivePerShareNoCashInterest = $naiveEquityNoCashInterest / $reviewShares

    $terminalNopat = ($last.Revenue * ((D '1') + $g) * $c.Margin[9]) * ((D '1') - $reviewTaxRates[9])
    $terminalReinvestmentRate = if ($terminalNopat -eq (D '0')) { D '0' } else { $terminalNetInvestment / $terminalNopat }
    $terminalRonic = if ($terminalReinvestmentRate -eq (D '0')) { D '0' } else { $g / $terminalReinvestmentRate }

    [pscustomobject]@{
        ID=$c.ID; Name=$c.Name; P=$c.P; Rows=$rows
        ExplicitPv=$pv; TerminalPv=$terminalPv; ExcessAssets=$reviewExcessAssets
        EquityValue=$equityValue; PerShare=$perShare
        NaiveNoCashInterest=$naivePerShareNoCashInterest
        CorrectNoCashInterest=$perShareNoCashInterest
        R1Effect=$perShareNoCashInterest-$naivePerShareNoCashInterest
        R2Effect=$perShare-$perShareNoCashInterest
        TerminalNetInvestment=$terminalNetInvestment
        TerminalNetBorrowing=$reviewL*$terminalNetInvestment
        TerminalRonic=$terminalRonic
    }
}

function Get-PreFadeFinancingCheck($c) {
    [decimal]$cmp = $reviewStartCmp
    [decimal]$bpc = $reviewStartBpc
    [decimal]$other = $reviewStartOther
    [decimal]$debt = $reviewDebt0
    for ($i = 0; $i -lt 10; $i++) {
        $j = if ($i -ge 5) { 4 } else { $i }
        if ($i -eq 0) {
            $cmp = $reviewQ4CmpMid * $reviewQ4Fraction + $reviewStartCmp * ((D '1') + $c.Cmp[$j]) * $reviewFy27Fraction
            $bpc = $reviewQ4BpcMid * $reviewQ4Fraction + $reviewStartBpc * ((D '1') + $c.Bpc[$j]) * $reviewFy27Fraction
            $other = $reviewQ4OtherMid * $reviewQ4Fraction + $reviewStartOther * ((D '1') + $c.Other[$j]) * $reviewFy27Fraction
        } else {
            $cmp *= (D '1') + $c.Cmp[$j]
            $bpc *= (D '1') + $c.Bpc[$j]
            $other *= (D '1') + $c.Other[$j]
        }
        $revenue = $cmp + $bpc + $other
        $netInvestment = $revenue * ($c.Capex[$j] - $c.Da[$j] + $c.Wc[$j] + $c.Reinvest[$j])
        $debt += $reviewL * $netInvestment
    }
    $terminalRevenue = ($cmp + $bpc + $other) * ((D '1') + $c.G)
    $terminalNetInvestment = $terminalRevenue * ($c.Capex[4] - $c.Da[4] + $c.Wc[4] + $c.Reinvest[4])
    [pscustomobject]@{ID=$c.ID; Debt10=$debt; TerminalNetBorrowing=$reviewL*$terminalNetInvestment}
}

$reviewResults = @()
[decimal]$probabilitySum = D '0'
[decimal]$reviewWeighted = D '0'
[decimal]$roundedTableWeighted = D '0'
foreach ($o in $outcomes) {
    $z = Review-Outcome $o
    $reviewResults += $z
    $probabilitySum += $z.P
    $reviewWeighted += $z.P * $z.PerShare
    $roundedTableWeighted += $z.P * $reportedFinal[$z.ID]
    if ([decimal]::Round($z.PerShare, 2) -ne $reportedFinal[$z.ID]) { throw "$($z.ID) final value does not match reported table." }
}
if ([math]::Abs([double]($probabilitySum-(D '1'))) -gt 0.000000001) { throw 'Probability sum failed.' }
if ([decimal]::Round($roundedTableWeighted,2) -ne (D '367.49')) { throw 'Rounded-table weighted value failed.' }
if ([decimal]::Round($reviewWeighted,2) -ne (D '367.49')) { throw 'Precise weighted value failed.' }

# R3 historical comparison, re-entered from FY2025 Form 10-K.
$fy25Ebit = D '8706'
$fy25Nopat = $fy25Ebit * ((D '1') - ((D '1604')/(D '8734')))
$averageHistoricalIc = (((D '11847')+$reviewOperatingCash)+((D '11238')+$reviewOperatingCash))/(D '2')
$historicalRoic = $fy25Nopat/$averageHistoricalIc

# R6 financing checks on the withdrawn pre-fade sensitivities.
$w2PreFade = Get-PreFadeFinancingCheck ($outcomes | Where-Object ID -eq 'W2')
$w4PreFade = Get-PreFadeFinancingCheck ($outcomes | Where-Object ID -eq 'W4')
if ($w2PreFade.TerminalNetBorrowing -ge (D '0') -or $w4PreFade.TerminalNetBorrowing -ge (D '0')) { throw 'R6 pre-fade financing check failed.' }

# Exact final JSON audit. It must be a bare array with exactly the requested fields.
$finalJson = '[{"name":"Agent Platform","probability":0.28,"fair_value":516.95},{"name":"Core Compounding","probability":0.42,"fair_value":377.50},{"name":"Enterprise Refuge","probability":0.20,"fair_value":257.42},{"name":"Interface Displacement","probability":0.10,"fair_value":127.13}]'
$parsedJson = $finalJson | ConvertFrom-Json
if ($parsedJson.Count -ne 4) { throw 'JSON outcome count failed.' }
for ($i = 0; $i -lt 4; $i++) {
    $propertyNames = @($parsedJson[$i].PSObject.Properties.Name)
    if (($propertyNames -join ',') -ne 'name,probability,fair_value') { throw "JSON field set failed at index $i." }
    $z = $reviewResults[$i]
    if ($parsedJson[$i].name -ne $z.Name) { throw "JSON name failed at index $i." }
    if ([decimal]$parsedJson[$i].probability -ne $z.P) { throw "JSON probability failed at index $i." }
    if ([decimal]$parsedJson[$i].fair_value -ne $reportedFinal[$z.ID]) { throw "JSON value failed at index $i." }
}

Write-Output "Decimal test: 1.25 + 2.75 = $(F2 $decimalTest) [PASS]"
Write-Output "Operating-cash yield: $(FP $reviewCashYield); annual interest on reserve: $(F2 $reviewOperatingCashInterest)"
Write-Output "Probability sum: $(F4 $probabilitySum) [PASS]"
Write-Output ''
Write-Output 'FINAL VALUATION RECOMPUTATION'
foreach ($z in $reviewResults) {
    Write-Output "$($z.ID): explicit PV $(F2 $z.ExplicitPv); terminal PV $(F2 $z.TerminalPv); excess assets $(F2 $z.ExcessAssets); equity $(F2 $z.EquityValue); per share $(F2 $z.PerShare); reported $(F2 $reportedFinal[$z.ID])"
}
Write-Output "Weighted from precise values: $(F2 $reviewWeighted); weighted from displayed cents: $(F2 $roundedTableWeighted)"
Write-Output ''
Write-Output 'APPLIED FINDING AUDIT'
foreach ($z in $reviewResults) {
    Write-Output "$($z.ID): original naive $(F2 $z.NaiveNoCashInterest); R1 corrected $(F2 $z.CorrectNoCashInterest) effect $(F2 $z.R1Effect); R2 final $(F2 $z.PerShare) effect $(F2 $z.R2Effect); terminal RONIC $(FP $z.TerminalRonic)"
}
Write-Output "Historical ROIC on consistent IC: $(FP $historicalRoic)"
Write-Output "R6 W2 pre-fade debt10 $(F2 $w2PreFade.Debt10), terminal NB $(F2 $w2PreFade.TerminalNetBorrowing)"
Write-Output "R6 W4 pre-fade debt10 $(F2 $w4PreFade.Debt10), terminal NB $(F2 $w4PreFade.TerminalNetBorrowing)"
Write-Output 'JSON parse, field set, ordering and table match: PASS'
Write-Output $finalJson

