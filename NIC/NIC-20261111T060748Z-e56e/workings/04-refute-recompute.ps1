$ErrorActionPreference = 'Stop'

# Nicolet Bankshares (NYSE: NIC) refute-stage recomputation.
# Valuation date: 2026-11-11. USD millions except per-share values and ratios.
# The original outcome drivers are inputs; all schedules and valuations below are
# rebuilt independently rather than copied from the model-stage output tables.

function D([string]$x) { [decimal]$x }
function MaxD([decimal]$a, [decimal]$b) { if ($a -ge $b) { $a } else { $b } }
function F2([decimal]$x) { $x.ToString('0.00') }
function F6([decimal]$x) { $x.ToString('0.000000') }
function P4([decimal]$x) { ($x * [decimal]100).ToString('0.0000') + '%' }

# Required decimal arithmetic smoke test.
$known = (D '1') / (D '8')
if ($known -ne (D '0.125')) { throw 'Decimal arithmetic smoke test failed.' }

# Load only the original constants and outcome-driver arrays. Suppress its report.
$null = . .\03-model-dcf.ps1

# Independently stated baseline inputs from the filed statements.
$fy25 = [ordered]@{ Revenue=D '392.040'; NetIncome=D '150.686'; DA=D '14.988'; Capex=D '1.768'; SBC=D '7.340' }
$ytd26 = [ordered]@{ Revenue=D '487.033'; NetIncome=D '135.825'; DA=D '4.501'; Capex=D '10.987'; SBC=D '12.989' }
$ytd25 = [ordered]@{ Revenue=D '288.054'; NetIncome=D '110.362'; DA=D '10.981'; Capex=D '1.003'; SBC=D '5.278' }
$ttm = [ordered]@{}
foreach ($line in $fy25.Keys) { $ttm[$line] = $fy25[$line] + $ytd26[$line] - $ytd25[$line] }
$ttmNetBorrowing = (D '-27.400') + (D '-141.106') - (D '-27.400')

# Filing balance-sheet classifications. The existing model removed $10m of
# restricted cash from total cash but did not disclose which cash line contains
# it. For the corrected central schedule, all $10m is conservatively assigned to
# non-interest-bearing cash. That gives the smallest certain earning-asset error:
# original 13,282.435 - (103.443 - 10.000) + loans HFS 9.080 = 13,198.072.
$cashDueFromBanks = D '103.443'
$interestEarningDeposits = D '407.088'
$restrictedCash = D '10.000'
$loansHeldForSale = D '9.080'
$correctedOpeningEA = $OpeningEarningAssets - ($cashDueFromBanks - $restrictedCash) + $loansHeldForSale
$alternativeOpeningEA = $OpeningEarningAssets - $cashDueFromBanks + $loansHeldForSale
$openingRWA = $OpeningCET1Capital / $CapitalRate

function Rebuild-Outcome {
    param(
        [object]$Outcome,
        [decimal]$OpeningEA,
        [bool]$CapTerminalReturn = $false,
        [bool]$NoFade = $false
    )

    $rwaToEA = $openingRWA / $OpeningEA
    $ea = $OpeningEA
    $loans = $OpeningLoans
    $deposits = $OpeningDeposits
    $feesGross = $OpeningGrossFees
    $relationshipIndex = D '100'
    $debt = $OpeningDebt
    $investedCapital = $OpeningInvestedCapital
    $regulatoryCapital = $OpeningCET1Capital - $ExcessAssets
    $df = D '1'
    $pvCash = D '0'
    $rows = @()
    $priorNCO = D '0'
    $priorWindowStartLoans = $OpeningLoans
    $priorCreditTriple = $false
    $priorErosionCondition = $false
    $metricStreak = 0

    for ($i=0; $i -lt 10; $i++) {
        $j = if ($NoFade -and $i -ge 5) { 4 } else { $i }
        $startEA = $ea
        $startLoans = $loans
        $startIC = $investedCapital
        $ea = $startEA * ((D '1') + $Outcome.EAGrowth[$j])
        $avgEA = ($startEA + $ea) / (D '2')
        $loans = $startLoans * ((D '1') + $Outcome.LoanGrowth[$j])
        $avgLoans = ($startLoans + $loans) / (D '2')
        $deposits = $deposits * ((D '1') + $Outcome.DepositGrowth[$j])
        $relationshipIndex = $relationshipIndex * ((D '1') + $Outcome.RelationshipGrowth[$j])
        $feesGross = $feesGross * ((D '1') + $Outcome.FeeGrowth[$j])
        $fees = $feesGross - $Durbin[$i]

        $debtInterest = $debt * $DebtRate[$i]
        $nii = $avgEA * $Outcome.NIM[$j]
        $revenue = $nii + $fees
        $dAndA = $IntangibleAmort[$i] + $revenue * $PhysicalDepRate
        $operatingExpense = $revenue * $Outcome.Efficiency[$j]
        $cashOperatingExpense = $operatingExpense - $dAndA
        $provision = $avgLoans * $Outcome.ProvisionRate[$j]
        $preTax = $revenue - $operatingExpense - $provision
        $tax = $preTax * $TaxRate
        $netIncome = $preTax - $tax

        $capex = $revenue * $Outcome.CapexRate[$j]
        $requiredRegulatoryCapital = $Outcome.CET1[$j] * $ea * $rwaToEA
        $requiredChange = $requiredRegulatoryCapital - $regulatoryCapital
        if ($Outcome.AllowCapitalRelease) { $regulatoryReinvestment = $requiredChange }
        else { $regulatoryReinvestment = MaxD (D '0') $requiredChange }
        $regulatoryCapital += $regulatoryReinvestment
        $msrReinvestment = $fees * $MSRReinvestmentRate
        $otherReinvestment = $regulatoryReinvestment + $msrReinvestment
        $netInvestment = $capex - $dAndA + $otherReinvestment
        $netBorrowing = $L * $netInvestment
        $ownerCash = $netIncome + $dAndA - $capex - $otherReinvestment + $netBorrowing

        $debt += $netBorrowing
        $investedCapital += $netInvestment
        $netOtherOperatingAssets = $investedCapital - $ea + $deposits
        $avgAssets = $avgEA / (D '0.895')
        $coreROA = $netIncome / $avgAssets
        $nco = $avgLoans * $Outcome.NCORate[$j]
        if ($i -eq 0) { $rollingTwoNCO = D '0' }
        else { $rollingTwoNCO = ($priorNCO + $nco) / $priorWindowStartLoans }
        $creditTriple = ($Outcome.NPAAssets[$j] -ge (D '0.020')) -and
            ($Outcome.ProvisionRate[$j] -ge (D '0.010')) -and ($coreROA -lt (D '0.0075'))
        $o4Pass = ($rollingTwoNCO -ge (D '0.020')) -or ($creditTriple -and $priorCreditTriple)
        $erosionCondition = (($relationshipIndex -le (D '90')) -or ($Outcome.WholesaleFunding[$j] -ge (D '0.12'))) -and
            (($Outcome.NIM[$j] -lt (D '0.034')) -or ($Outcome.Efficiency[$j] -gt (D '0.65')))
        $o3Pass = $erosionCondition -and $priorErosionCondition
        $metricPass = ($coreROA -ge (D '0.015')) -and ($Outcome.NIM[$j] -ge (D '0.038')) -and
            ($Outcome.Efficiency[$j] -le (D '0.55')) -and ($Outcome.CET1[$j] -ge (D '0.10'))
        if ($metricPass) { $metricStreak++ } else { $metricStreak = 0 }

        $df *= ((D '1') + $R)
        $pv = $ownerCash / $df
        $pvCash += $pv
        $rows += [pscustomobject]@{
            Period=$i+1; StartEA=$startEA; EA=$ea; Loans=$loans; Deposits=$deposits
            NII=$nii; Fees=$fees; Revenue=$revenue; DandA=$dAndA; Capex=$capex
            Provision=$provision; Tax=$tax; NetIncome=$netIncome; DebtInterest=$debtInterest
            RegulatoryReinvestment=$regulatoryReinvestment; OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            StartIC=$startIC; InvestedCapital=$investedCapital; Debt=$debt
            NetOtherOperatingAssets=$netOtherOperatingAssets; CoreROA=$coreROA
            O4Pass=[int]$o4Pass; O3Pass=[int]$o3Pass; O1MetricPass=[int]$metricPass
            O1MetricStreak=$metricStreak; DiscountFactor=$df; PVCash=$pv
        }
        $priorNCO = $nco
        $priorWindowStartLoans = $startLoans
        $priorCreditTriple = $creditTriple
        $priorErosionCondition = $erosionCondition
    }

    $last = $rows[-1]
    $g = $Outcome.TerminalGrowth
    $avgEA11 = $last.EA * ((D '1') + $g / (D '2'))
    $avgLoans11 = $last.Loans * ((D '1') + $g / (D '2'))
    $fees11 = $last.Fees * ((D '1') + $g)
    $terminalIndex = if ($NoFade) { 4 } else { 9 }
    $debtInterest11 = $last.Debt * $DebtRate[-1]
    $nii11 = $avgEA11 * $Outcome.NIM[$terminalIndex]
    $revenue11 = $nii11 + $fees11
    $cashExpenseRatio = ($last.Revenue * $Outcome.Efficiency[$terminalIndex] - $last.DandA) / $last.Revenue
    $dAndA11 = $revenue11 * $PhysicalDepRate
    $operatingExpense11 = $revenue11 * $cashExpenseRatio + $dAndA11
    $provision11 = $avgLoans11 * $Outcome.ProvisionRate[$terminalIndex]
    $preTax11 = $revenue11 - $operatingExpense11 - $provision11
    $netIncome11 = $preTax11 * ((D '1') - $TaxRate)
    $nopat11 = $netIncome11 + $debtInterest11 * ((D '1') - $TaxRate)
    $capex11 = $revenue11 * $Outcome.CapexRate[$terminalIndex]
    $regulatoryReinvestment11 = $last.RegulatoryReinvestment * (D '0') +
        (($OpeningCET1Capital - $ExcessAssets + ($rows | Measure-Object -Property RegulatoryReinvestment -Sum).Sum) * $g)
    $msrReinvestment11 = $fees11 * $MSRReinvestmentRate
    $otherReinvestment11 = $regulatoryReinvestment11 + $msrReinvestment11
    $netInvestment11 = $capex11 - $dAndA11 + $otherReinvestment11
    $uncappedRONC = if ($netInvestment11 -ne (D '0')) { $g * $nopat11 / $netInvestment11 } else { D '0' }
    $terminalCapApplied = $false
    if ($CapTerminalReturn -and $uncappedRONC -gt $R) {
        $requiredNetInvestment = $g * $nopat11 / $R
        $otherReinvestment11 += ($requiredNetInvestment - $netInvestment11)
        $netInvestment11 = $requiredNetInvestment
        $terminalCapApplied = $true
    }
    $netBorrowing11 = $L * $netInvestment11
    $ownerCash11 = $netIncome11 + $dAndA11 - $capex11 - $otherReinvestment11 + $netBorrowing11
    $terminalValue = $ownerCash11 / ($R - $g)
    $pvTerminal = $terminalValue / $last.DiscountFactor
    $unflooredEquity = $pvCash + $pvTerminal + $ExcessAssets
    $equity = MaxD (D '0') $unflooredEquity
    $perShare = $equity / $Shares

    $nopat10 = $last.NetIncome + $last.DebtInterest * ((D '1') - $TaxRate)
    $avgIC10 = ($last.StartIC + $last.InvestedCapital) / (D '2')
    $correctRONC = if ($netInvestment11 -ne (D '0')) { $g * $nopat11 / $netInvestment11 } else { D '0' }
    $balanceSheetNOPATReturn = $nopat10 / $avgIC10

    [pscustomobject]@{
        Outcome=$Outcome; Rows=$rows; PVCash=$pvCash; PVTerminal=$pvTerminal
        UnflooredEquity=$unflooredEquity; PerShare=$perShare; TerminalRevenue=$revenue11
        TerminalNetIncome=$netIncome11; TerminalNOPAT=$nopat11; TerminalNetInvestment=$netInvestment11
        TerminalOwnerCash=$ownerCash11; UncappedRONC=$uncappedRONC; CorrectRONC=$correctRONC
        BalanceSheetNOPATReturn=$balanceSheetNOPATReturn; TerminalCapApplied=$terminalCapApplied
    }
}

$checks = @()
$corrected = @()
foreach ($o in $Outcomes) {
    $reproduced = Rebuild-Outcome -Outcome $o -OpeningEA $OpeningEarningAssets
    $cashClassCorrected = Rebuild-Outcome -Outcome $o -OpeningEA $correctedOpeningEA
    $altCashClassOnly = Rebuild-Outcome -Outcome $o -OpeningEA $alternativeOpeningEA
    $fullyCorrected = Rebuild-Outcome -Outcome $o -OpeningEA $correctedOpeningEA -CapTerminalReturn $true
    $altCashClass = Rebuild-Outcome -Outcome $o -OpeningEA $alternativeOpeningEA -CapTerminalReturn $true
    $noFadeCorrected = Rebuild-Outcome -Outcome $o -OpeningEA $correctedOpeningEA -CapTerminalReturn $true -NoFade $true
    $checks += [pscustomobject]@{
        Id=$o.Id; Name=$o.Name; Probability=$o.Probability
        Published=($Results | Where-Object { $_.Outcome.Id -eq $o.Id }).Base.PerShare
        Reproduced=$reproduced.PerShare; CashCorrected=$cashClassCorrected.PerShare
        AlternativeCashCorrected=$altCashClassOnly.PerShare
        Corrected=$fullyCorrected.PerShare; AlternativeCashAllocation=$altCashClass.PerShare
        PublishedNoFade=($Results | Where-Object { $_.Outcome.Id -eq $o.Id }).NoFade.PerShare
        CorrectedNoFade=$noFadeCorrected.PerShare
        R1Effect=$cashClassCorrected.PerShare-$reproduced.PerShare
        R1AlternativeEffect=$altCashClassOnly.PerShare-$reproduced.PerShare
        R2Effect=$fullyCorrected.PerShare-$cashClassCorrected.PerShare
        UncappedRONC=$cashClassCorrected.UncappedRONC; CorrectRONC=$fullyCorrected.CorrectRONC
        BalanceSheetNOPATReturn=$fullyCorrected.BalanceSheetNOPATReturn
        MinNetOther=(($fullyCorrected.Rows | Measure-Object -Property NetOtherOperatingAssets -Minimum).Minimum)
        MaxNetOther=(($fullyCorrected.Rows | Measure-Object -Property NetOtherOperatingAssets -Maximum).Maximum)
    }
    $corrected += $fullyCorrected
}

$probabilityTotal = ($Outcomes | Measure-Object -Property Probability -Sum).Sum + (D '0.02')
$publishedWeighted = D '0'
$recomputedWeighted = D '0'
$r1Weighted = D '0'
$r1AlternativeWeighted = D '0'
$r2Weighted = D '0'
foreach ($c in $checks) {
    $publishedWeighted += $c.Published * $c.Probability
    $recomputedWeighted += $c.Corrected * $c.Probability
    $r1Weighted += $c.R1Effect * $c.Probability
    $r1AlternativeWeighted += $c.R1AlternativeEffect * $c.Probability
    $r2Weighted += $c.R2Effect * $c.Probability
}

'DECIMAL TEST'
"1 / 8 = $known"
''
'TTM RECOMPUTATION (USD millions)'
foreach ($line in $fy25.Keys) { "{0}: {1} + {2} - {3} = {4}" -f $line,(F2 $fy25[$line]),(F2 $ytd26[$line]),(F2 $ytd25[$line]),(F2 $ttm[$line]) }
"Net borrowing: -27.400 + -141.106 - -27.400 = $(F2 $ttmNetBorrowing)"
''
'CONSTANT CHECKS'
"r: $(P4 $Treasury10Y) + $(P4 $ImpliedERP) = $(P4 $R)"
"Probability: $(F6 $probabilityTotal)"
"Opening earning assets, published: $(F6 $OpeningEarningAssets)"
"Opening earning assets, corrected central/high case: $(F6 $correctedOpeningEA)"
"Opening earning assets, alternative restricted-cash allocation: $(F6 $alternativeOpeningEA)"
''
'VALUATION RECOMPUTATION'
'ID|Published|Independent reproduction|Cash classification corrected|Fully corrected|Alternative cash allocation|R1 effect|R1 alternative effect|R2 effect'
foreach ($c in $checks) {
    '{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}' -f $c.Id,(F6 $c.Published),(F6 $c.Reproduced),(F6 $c.CashCorrected),(F6 $c.Corrected),(F6 $c.AlternativeCashAllocation),(F6 $c.R1Effect),(F6 $c.R1AlternativeEffect),(F6 $c.R2Effect)
}
"Weighted|$(F6 $publishedWeighted)|||$(F6 $recomputedWeighted)||$(F6 $r1Weighted)|$(F6 $r1AlternativeWeighted)|$(F6 $r2Weighted)"
''
'TERMINAL RETURN CHECK (NOPAT basis)'
'ID|Uncapped RONC|Corrected RONC|Period-10 NOPAT / average invested capital|Net-other operating assets range'
foreach ($c in $checks) {
    '{0}|{1}|{2}|{3}|{4} to {5}' -f $c.Id,(P4 $c.UncappedRONC),(P4 $c.CorrectRONC),(P4 $c.BalanceSheetNOPATReturn),(F2 $c.MinNetOther),(F2 $c.MaxNetOther)
}
''
'PRE-FADE RATIO CHECK'
'ID|Published no-fade|Corrected no-fade|Corrected faded|No-fade minus faded'
foreach ($c in $checks) {
    '{0}|{1}|{2}|{3}|{4}' -f $c.Id,(F6 $c.PublishedNoFade),(F6 $c.CorrectedNoFade),(F6 $c.Corrected),(F6 ($c.CorrectedNoFade-$c.Corrected))
}
