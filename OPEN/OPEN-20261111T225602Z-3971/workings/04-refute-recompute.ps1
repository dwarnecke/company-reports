# Opendoor Technologies Inc. (OPEN) refute-stage independent recomputation
# Financial-statement amounts are USD millions except per-share amounts and home counts.
# Inputs are the filing-derived baseline and the scenario drivers stated in 03-model-dcf.ps1.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$Value) {
    return [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture)
}

function Pow-Decimal([decimal]$Base, [int]$Exponent) {
    [decimal]$answer = 1
    if ($Exponent -gt 0) { 1..$Exponent | ForEach-Object { $answer *= $Base } }
    return $answer
}

function Clone-Scenario($Scenario) {
    $copy = [ordered]@{}
    foreach ($key in $Scenario.Keys) {
        if ($Scenario[$key] -is [array]) { $copy[$key] = @($Scenario[$key]) }
        else { $copy[$key] = $Scenario[$key] }
    }
    return $copy
}

# Load only the published model inputs and modeled results. The recomputation below
# uses a separate implementation rather than the model's Invoke-Scenario function.
. "$PSScriptRoot\03-model-dcf.ps1" | Out-Null

Write-Output 'Arithmetic and source-input checks'
Write-Output ("2 + 3 = {0}; pass={1}" -f ((D '2') + (D '3')), (((D '2') + (D '3')) -eq (D '5')))
Write-Output ("r = 0.0498 + 0.0441 = {0}; pass={1}" -f $r, ($r -eq (D '0.0939')))

# Independent TTM bridge: FY2025 + 9M2026 - 9M2025.
$ttmInputs = [ordered]@{
    Revenue = @((D '4371'), (D '2625'), (D '3635'))
    NetIncome = @((D '-1300'), (D '-553'), (D '-204'))
    DandA = @((D '44'), (D '24'), (D '33'))
    Capex = @((D '12'), (D '13'), (D '9'))
    WorkingCapitalInvestment = @((D '-1155'), (D '1697'), (D '-1045'))
}
foreach ($line in $ttmInputs.Keys) {
    $v = $ttmInputs[$line]
    $value = $v[0] + $v[1] - $v[2]
    Write-Output ("TTM {0}: FY25 {1}; 9M26 {2}; 9M25 {3}; result {4}" -f $line,$v[0],$v[1],$v[2],$value)
}

# Contractual coupon check from the September 30, 2026 debt footnote. Principal
# differs slightly from balance-sheet carrying value because of issuance costs.
$assetDebtPrincipal = (D '433')+(D '172')+(D '432')+(D '255')+(D '100')+(D '625')+(D '200')+(D '150')
$assetDebtInterest = (D '433')*(D '0.0659')+(D '172')*(D '0.0670')+(D '432')*(D '0.0656')+(D '255')*(D '0.0666')+(D '100')*(D '0.0643')+(D '625')*(D '0.0375')+(D '200')*(D '0.125')+(D '150')*(D '0.125')
$convertPrincipal = (D '62')+(D '650')
$convertInterest = (D '62')*(D '0.07')
$contractualPrincipal = $assetDebtPrincipal + $convertPrincipal
$contractualInterest = $assetDebtInterest + $convertInterest
Write-Output ("Debt coupon check: principal={0}; contractual annual interest={1}; blended coupon={2:P6}; modeled opening rate={3:P2}" -f $contractualPrincipal,$contractualInterest,($contractualInterest/$contractualPrincipal),(D '0.055'))

function Invoke-IndependentDcf {
    param(
        $Scenario,
        [decimal]$Rate,
        [bool]$ZeroBorrowing = $false,
        [bool]$HoldCapexRatioThroughTerminal = $false
    )

    [decimal]$averageHomePrice = D '0.375'
    [decimal]$openingWc = $openingOperatingWorkingCapital
    [decimal]$openingNfa = $openingNetFixedAssets
    [decimal]$openingDebtAudit = $openingDebt
    [decimal]$nolBalance = $openingFederalNol
    [decimal]$explicitPv = 0
    $auditRows = @()

    for ($yearIndex = 0; $yearIndex -lt 10; $yearIndex++) {
        $year = $yearIndex + 1
        if ($yearIndex -gt 0) { $averageHomePrice *= ((D '1') + $Scenario.PriceGrowth[$yearIndex]) }

        if (($Scenario.TerminalType -eq 'Restructuring') -and ($year -gt $Scenario.EventYear)) {
            $auditRows += [pscustomobject]@{Period=$year;Revenue=(D '0');HomeRevenue=(D '0');FeeRevenue=(D '0');ContributionProfit=(D '0');CashOperatingExpense=(D '0');AdjustedEbitda=(D '0');Sbc=(D '0');DandA=(D '0');Ebit=(D '0');Nopat=(D '0');Interest=(D '0');Tax=(D '0');NetIncome=(D '0');Capex=(D '0');WorkingCapital=(D '0');WorkingCapitalInvestment=(D '0');NetInvestment=(D '0');FinancingShare=(D '0');NetBorrowing=(D '0');OwnerCash=(D '0');NetFixedAssets=(D '0');InvestedCapital=(D '0');Debt=(D '0');OperatingEquity=(D '0');PvOwnerCash=(D '0')}
            continue
        }

        [decimal]$homeRevenue = $Scenario.Homes[$yearIndex] * $averageHomePrice
        [decimal]$feeRevenueAudit = $Scenario.FeeRevenue[$yearIndex]
        [decimal]$sales = $homeRevenue + $feeRevenueAudit
        [decimal]$contribution = $homeRevenue*$Scenario.HomeContributionMargin[$yearIndex] + $feeRevenueAudit*$Scenario.FeeContributionMargin[$yearIndex]
        [decimal]$cashOpex = $Scenario.CashOperatingExpense[$yearIndex]
        [decimal]$adjEbitdaAudit = $contribution - $cashOpex
        [decimal]$sbcAudit = $Scenario.Sbc[$yearIndex]
        [decimal]$daAudit = $Scenario.DandA[$yearIndex]
        [decimal]$ebitAudit = $adjEbitdaAudit - $sbcAudit - $daAudit
        [decimal]$nopatAudit = if ($ebitAudit -gt 0) { $ebitAudit*((D '1')-$statutoryTaxRate) } else { $ebitAudit }
        [decimal]$interestAudit = $openingDebtAudit*$Scenario.InterestRate[$yearIndex]
        [decimal]$pretaxAudit = $ebitAudit-$interestAudit
        [decimal]$taxAudit = 0
        if ($pretaxAudit -gt 0) {
            [decimal]$maxShield = $pretaxAudit*((D '1')-$nolTaxableShare)
            [decimal]$nolApplied = if ($nolBalance -gt $maxShield) { $maxShield } else { $nolBalance }
            if ($nolApplied -lt 0) { $nolApplied = 0 }
            $nolBalance -= $nolApplied
            $taxAudit = ($pretaxAudit-$nolApplied)*$statutoryTaxRate
        } else {
            $nolBalance += -$pretaxAudit
        }
        [decimal]$netIncomeAudit = $pretaxAudit-$taxAudit

        [decimal]$wcAudit = $minimumOperatingCash + $homeRevenue*$Scenario.WorkingCapitalRatio[$yearIndex] + $feeRevenueAudit*(D '0.05')
        [decimal]$wcInvestmentAudit = $wcAudit-$openingWc
        [decimal]$capexAudit = $Scenario.Capex[$yearIndex]
        if (($year -eq 10) -and ($Scenario.TerminalType -eq 'Perpetuity') -and ($nopatAudit -gt 0) -and (-not $HoldCapexRatioThroughTerminal)) {
            [decimal]$targetInvestment = $nopatAudit*$terminalGrowth/$r
            $capexAudit = $daAudit+$targetInvestment-$wcInvestmentAudit
            if ($capexAudit -lt $daAudit) { $capexAudit=$daAudit }
        }
        [decimal]$netInvestmentAudit = $capexAudit-$daAudit+$wcInvestmentAudit
        [decimal]$financingAudit = if ($ZeroBorrowing) { 0 } else { $Scenario.FinancingShare[$yearIndex] }
        [decimal]$netDebtFlow = if ($ZeroBorrowing) { 0 } else { $financingAudit*$netInvestmentAudit }
        [decimal]$ownerCashAudit = $netIncomeAudit+$daAudit-$capexAudit-$wcInvestmentAudit+$netDebtFlow
        [decimal]$nfaAudit = $openingNfa+$capexAudit-$daAudit
        if ($nfaAudit -lt 0) { $nfaAudit=0 }
        [decimal]$icAudit = $wcAudit+$nfaAudit
        [decimal]$debtAudit = if ($ZeroBorrowing) { $openingDebtAudit } else { $openingDebtAudit+$netDebtFlow }
        if ($debtAudit -lt 0) { $debtAudit=0 }
        [decimal]$opEquityAudit = $icAudit-$debtAudit
        [decimal]$pvAudit = $ownerCashAudit/(Pow-Decimal ((D '1')+$Rate) $year)
        $explicitPv += $pvAudit

        $auditRows += [pscustomobject]@{Period=$year;Revenue=$sales;HomeRevenue=$homeRevenue;FeeRevenue=$feeRevenueAudit;ContributionProfit=$contribution;CashOperatingExpense=$cashOpex;AdjustedEbitda=$adjEbitdaAudit;Sbc=$sbcAudit;DandA=$daAudit;Ebit=$ebitAudit;Nopat=$nopatAudit;Interest=$interestAudit;Tax=$taxAudit;NetIncome=$netIncomeAudit;Capex=$capexAudit;WorkingCapital=$wcAudit;WorkingCapitalInvestment=$wcInvestmentAudit;NetInvestment=$netInvestmentAudit;FinancingShare=$financingAudit;NetBorrowing=$netDebtFlow;OwnerCash=$ownerCashAudit;NetFixedAssets=$nfaAudit;InvestedCapital=$icAudit;Debt=$debtAudit;OperatingEquity=$opEquityAudit;PvOwnerCash=$pvAudit}
        $openingWc=$wcAudit
        $openingNfa=$nfaAudit
        $openingDebtAudit=$debtAudit
    }

    $lastAudit = $auditRows[-1]
    [decimal]$terminalAt10 = 0
    [decimal]$terminalOwner = 0
    [decimal]$terminalCapexAudit = 0
    if ($Scenario.TerminalType -eq 'Perpetuity') {
        [decimal]$terminalSales = $lastAudit.Revenue*((D '1')+$terminalGrowth)
        [decimal]$homeWeight = if ($lastAudit.Revenue -ne 0) { $lastAudit.HomeRevenue/$lastAudit.Revenue } else { 0 }
        [decimal]$terminalContributionMargin = $homeWeight*$Scenario.HomeContributionMargin[9] + ((D '1')-$homeWeight)*$Scenario.FeeContributionMargin[9]
        [decimal]$terminalDa = $terminalSales*($lastAudit.DandA/$lastAudit.Revenue)
        [decimal]$terminalEbitAudit = $terminalSales*($terminalContributionMargin-$lastAudit.CashOperatingExpense/$lastAudit.Revenue-$lastAudit.Sbc/$lastAudit.Revenue)-$terminalDa
        [decimal]$terminalNopatAudit = if ($terminalEbitAudit -gt 0) { $terminalEbitAudit*((D '1')-$statutoryTaxRate) } else { $terminalEbitAudit }
        [decimal]$terminalWcAudit = $lastAudit.WorkingCapital*((D '1')+$terminalGrowth)
        [decimal]$terminalWcInvestmentAudit = $terminalWcAudit-$lastAudit.WorkingCapital
        if ($HoldCapexRatioThroughTerminal) {
            $terminalCapexAudit = $terminalSales*($lastAudit.Capex/$lastAudit.Revenue)
        } else {
            [decimal]$terminalInvestmentAudit = if ($terminalNopatAudit -gt 0) { $terminalNopatAudit*$terminalGrowth/$r } else { 0 }
            $terminalCapexAudit = $terminalDa+$terminalInvestmentAudit-$terminalWcInvestmentAudit
            if ($terminalCapexAudit -lt $terminalDa) { $terminalCapexAudit=$terminalDa }
        }
        [decimal]$terminalReinvestmentAudit=$terminalCapexAudit-$terminalDa+$terminalWcInvestmentAudit
        [decimal]$terminalBorrowingAudit = if ($ZeroBorrowing) { 0 } else { $Scenario.FinancingShare[9]*$terminalReinvestmentAudit }
        [decimal]$terminalInterestAudit=$lastAudit.Debt*$Scenario.InterestRate[9]
        [decimal]$terminalPretaxAudit=$terminalEbitAudit-$terminalInterestAudit
        [decimal]$terminalTaxAudit=if($terminalPretaxAudit -gt 0){$terminalPretaxAudit*$statutoryTaxRate}else{0}
        [decimal]$terminalNetIncomeAudit=$terminalPretaxAudit-$terminalTaxAudit
        $terminalOwner=$terminalNetIncomeAudit+$terminalDa-$terminalCapexAudit-$terminalWcInvestmentAudit+$terminalBorrowingAudit
        if ($terminalOwner -gt 0) { $terminalAt10=$terminalOwner/($Rate-$terminalGrowth) }
    } elseif ($Scenario.TerminalType -eq 'Liquidation') {
        $terminalAt10=$lastAudit.InvestedCapital-$lastAudit.Debt
        if($terminalAt10 -lt 0){$terminalAt10=0}
    }

    [decimal]$pvTerminalAudit=$terminalAt10/(Pow-Decimal ((D '1')+$Rate) 10)
    [decimal]$unflooredAudit=$explicitPv+$pvTerminalAudit+$excessAssets+$postBalanceSheetOwnerCashAdjustment
    [decimal]$equityAudit=if($unflooredAudit -gt 0){$unflooredAudit}else{0}
    return [pscustomobject]@{Scenario=$Scenario;Rows=$auditRows;PvExplicit=$explicitPv;TerminalCapex=$terminalCapexAudit;TerminalOwnerCash=$terminalOwner;PvTerminal=$pvTerminalAudit;UnflooredEquityValue=$unflooredAudit;UnflooredPerShare=$unflooredAudit/$dilutedShares;PerShare=$equityAudit/$dilutedShares}
}

Write-Output ''
Write-Output 'Independent base recomputation and balance-sheet checks'
Write-Output 'ID | modeled/share | audit/share | difference | unfloored audit/share | max BS identity error | max bridge/roll error'
$auditBase = @{}
foreach ($scenario in $scenarios) {
    $audit = Invoke-IndependentDcf $scenario $r $false $false
    $auditBase[$scenario.ID]=$audit
    $modeled=($results | Where-Object {$_.Base.Scenario.ID -eq $scenario.ID}).Base
    [decimal]$maxBsError=0
    [decimal]$maxBridgeError=0
    [decimal]$priorIcCheck=$openingInvestedCapital
    [decimal]$priorDebtCheck=$openingDebt
    foreach($row in $audit.Rows){
        [decimal]$e1=[math]::Abs($row.InvestedCapital-($row.WorkingCapital+$row.NetFixedAssets))
        [decimal]$e2=[math]::Abs($row.OperatingEquity-($row.InvestedCapital-$row.Debt))
        [decimal]$e3=[math]::Abs($row.OwnerCash-($row.NetIncome+$row.DandA-$row.Capex-$row.WorkingCapitalInvestment+$row.NetBorrowing))
        [decimal]$e4=0
        [decimal]$e5=0
        if(($scenario.TerminalType -ne 'Restructuring') -or ($row.Period -le $scenario.EventYear)){
            $e4=[math]::Abs($row.InvestedCapital-($priorIcCheck+$row.NetInvestment))
            $e5=[math]::Abs($row.Debt-($priorDebtCheck+$row.NetBorrowing))
            $priorIcCheck=$row.InvestedCapital
            $priorDebtCheck=$row.Debt
        }
        if($e1 -gt $maxBsError){$maxBsError=$e1}; if($e2 -gt $maxBsError){$maxBsError=$e2}
        foreach($e in @($e3,$e4,$e5)){if($e -gt $maxBridgeError){$maxBridgeError=$e}}
    }
    Write-Output ("{0} | {1:N9} | {2:N9} | {3:N12} | {4:N9} | {5:N12} | {6:N12}" -f $scenario.ID,$modeled.PerShare,$audit.PerShare,($audit.PerShare-$modeled.PerShare),$audit.UnflooredPerShare,$maxBsError,$maxBridgeError)
}

# Applied timing correction: the valuation-date roll uses a $1m full-Q4 cash-tax
# estimate for the elapsed 41/92, but the remaining 51/92 was omitted from P1.
[decimal]$omittedFutureQ4Tax=$q4EstimatedTax*$remainingQ4Fraction
[decimal]$omittedTaxPv=$omittedFutureQ4Tax/((D '1')+$r)
$taxCorrected=@{}
[decimal]$taxCorrectedWeighted=0
Write-Output ''
Write-Output 'Applied remaining-Q4 cash-tax timing correction'
Write-Output ("Omitted P1 tax={0:N9}; PV at 9.39%={1:N9}; gross per-share effect={2:N12}" -f $omittedFutureQ4Tax,$omittedTaxPv,(-$omittedTaxPv/$dilutedShares))
Write-Output 'ID | modeled/share | corrected/share | signed effect | corrected unfloored/share'
foreach($scenario in $scenarios){
    $baseAudit=$auditBase[$scenario.ID]
    [decimal]$fixedUnfloored=$baseAudit.UnflooredEquityValue-$omittedTaxPv
    [decimal]$fixedEquity=if($fixedUnfloored -gt 0){$fixedUnfloored}else{0}
    $taxCorrected[$scenario.ID]=[pscustomobject]@{PerShare=$fixedEquity/$dilutedShares;UnflooredPerShare=$fixedUnfloored/$dilutedShares}
    $taxCorrectedWeighted += $scenario.Probability*$taxCorrected[$scenario.ID].PerShare
    Write-Output ("{0} | {1:N9} | {2:N9} | {3:N9} | {4:N9}" -f $scenario.ID,$baseAudit.PerShare,$taxCorrected[$scenario.ID].PerShare,($taxCorrected[$scenario.ID].PerShare-$baseAudit.PerShare),$taxCorrected[$scenario.ID].UnflooredPerShare)
}
Write-Output ("Weighted corrected value={0:N12}; signed effect={1:N12}" -f $taxCorrectedWeighted,($taxCorrectedWeighted-($scenarios | ForEach-Object {$_.Probability*$auditBase[$_.ID].PerShare} | Measure-Object -Sum).Sum))

# Mechanical sensitivity: paths A and D use qualitative filing evidence but their
# precise percentages cannot be verified. This tests policy-default L in every year;
# it is not an evidence-supported correction to the outcome-specific path.
$corrected = @{}
foreach($scenario in $scenarios){
    $fixed=Clone-Scenario $scenario
    if(($fixed.ID -eq 'A') -or ($fixed.ID -eq 'D')){ 0..9 | ForEach-Object {$fixed.FinancingShare[$_]=$L} }
    $corrected[$fixed.ID]=Invoke-IndependentDcf $fixed $r $false $false
}

Write-Output ''
Write-Output 'Unapplied policy-default-L financing sensitivity'
Write-Output 'ID | modeled/share | sensitivity/share | signed sensitivity | sensitivity unfloored/share'
foreach($scenario in $scenarios){
    $modeled=($results | Where-Object {$_.Base.Scenario.ID -eq $scenario.ID}).Base.PerShare
    $fixed=$corrected[$scenario.ID]
    Write-Output ("{0} | {1:N9} | {2:N9} | {3:N9} | {4:N9}" -f $scenario.ID,$modeled,$fixed.PerShare,($fixed.PerShare-$modeled),$fixed.UnflooredPerShare)
}
[decimal]$modeledWeighted=0
[decimal]$correctedWeighted=0
foreach($scenario in $scenarios){
    $modeledWeighted += $scenario.Probability*($results | Where-Object {$_.Base.Scenario.ID -eq $scenario.ID}).Base.PerShare
    $correctedWeighted += $scenario.Probability*$corrected[$scenario.ID].PerShare
}
Write-Output ("Weighted | {0:N9} | {1:N9} | {2:N9}" -f $modeledWeighted,$correctedWeighted,($correctedWeighted-$modeledWeighted))

Write-Output ''
Write-Output 'Policy-default-L sensitivity schedules for affected outcomes'
Write-Output 'ID | P | net investment | financing share | net borrowing | interest | net income | owner cash | debt | PV owner cash'
foreach($id in @('A','D')){
    foreach($row in $corrected[$id].Rows){
        Write-Output ("{0} | {1} | {2:N6} | {3:P6} | {4:N6} | {5:N6} | {6:N6} | {7:N6} | {8:N6} | {9:N6}" -f $id,$row.Period,$row.NetInvestment,$row.FinancingShare,$row.NetBorrowing,$row.Interest,$row.NetIncome,$row.OwnerCash,$row.Debt,$row.PvOwnerCash)
    }
    Write-Output ("{0} valuation | PV explicit {1:N9} | PV terminal {2:N9} | unfloored equity {3:N9} | per share {4:N9}" -f $id,$corrected[$id].PvExplicit,$corrected[$id].PvTerminal,$corrected[$id].UnflooredEquityValue,$corrected[$id].PerShare)
}

# Correction 2: the old pre-fade diagnostic overwrote P10 capex and terminal capex.
Write-Output ''
Write-Output 'Corrected pre-fade sensitivity (period-5 operating and reinvestment ratios held)'
Write-Output 'ID | published diagnostic/share | capex-formula corrected/share | all applied corrections/share | cumulative change'
foreach($scenario in $scenarios){
    $old=($results | Where-Object {$_.Base.Scenario.ID -eq $scenario.ID}).PreFade.PerShare
    $pf=New-PreFadeScenario $scenario
    $new=Invoke-IndependentDcf $pf $r $false $true
    [decimal]$allApplied=if($new.PerShare -gt 0){$new.PerShare-$omittedTaxPv/$dilutedShares}else{0}
    if($allApplied -lt 0){$allApplied=0}
    Write-Output ("{0} | {1:N9} | {2:N9} | {3:N9} | {4:N9}" -f $scenario.ID,$old,$new.PerShare,$allApplied,($allApplied-$old))
}

Write-Output ''
Write-Output 'Period-1 revenue checks against latest-quarter annualized run rate'
[decimal]$q3Annualized=(D '1022')*(D '4')
[decimal]$q4FloorAnnualized=(D '736')*(D '1.40')*(D '4')
Write-Output ("Q3 annualized={0}; Q4 guidance-floor annualized={1}" -f $q3Annualized,$q4FloorAnnualized)
Write-Output 'ID | P1 revenue | versus Q3 run rate | versus Q4 guidance-floor annualized'
foreach($scenario in $scenarios){
    $p1=$auditBase[$scenario.ID].Rows[0].Revenue
    Write-Output ("{0} | {1:N3} | {2:P3} | {3:P3}" -f $scenario.ID,$p1,($p1/$q3Annualized-(D '1')),($p1/$q4FloorAnnualized-(D '1')))
}

Write-Output ''
Write-Output 'Period-1 implied component decomposition'
[decimal]$futureQ4Revenue=$q4GuidedRevenueFloor*$remainingQ4Fraction
[decimal]$futureQ4Ebitda=$q4GuidedAdjEbitdaMidpoint*$remainingQ4Fraction
[decimal]$futureQ4Capex=$q4EstimatedCapex*$remainingQ4Fraction
[decimal]$futureQ4Da=$q4EstimatedDandA*$remainingQ4Fraction
[decimal]$futureQ4Tax=$q4EstimatedTax*$remainingQ4Fraction
Write-Output ("Remaining Q4 guided/estimated slice: revenue={0:N6}; adjusted EBITDA={1:N6}; capex={2:N6}; D&A={3:N6}; cash tax={4:N6}" -f $futureQ4Revenue,$futureQ4Ebitda,$futureQ4Capex,$futureQ4Da,$futureQ4Tax)
Write-Output 'ID | P1 revenue remainder | P1 adjusted EBITDA remainder | P1 capex remainder | P1 D&A remainder | P1 cash-tax remainder'
foreach($scenario in $scenarios){
    $p1row=$auditBase[$scenario.ID].Rows[0]
    Write-Output ("{0} | {1:N6} | {2:N6} | {3:N6} | {4:N6} | {5:N6}" -f $scenario.ID,($p1row.Revenue-$futureQ4Revenue),($p1row.AdjustedEbitda-$futureQ4Ebitda),($p1row.Capex-$futureQ4Capex),($p1row.DandA-$futureQ4Da),($p1row.Tax-$futureQ4Tax))
}

Write-Output ''
Write-Output 'Controlled Runoff policy owner-cash margins'
Write-Output 'P | revenue | owner cash | owner-cash margin'
foreach($row in $auditBase['E'].Rows){
    $margin=if($row.Revenue -ne 0){$row.OwnerCash/$row.Revenue}else{0}
    Write-Output ("{0} | {1:N6} | {2:N6} | {3:P6}" -f $row.Period,$row.Revenue,$row.OwnerCash,$margin)
}

Write-Output ''
Write-Output ("Probability sum={0}; independently recomputed pre-correction value={1:N9}; corrected weighted value={2:N9}; unapplied default-L sensitivity={3:N9}" -f (($scenarios | ForEach-Object {$_.Probability} | Measure-Object -Sum).Sum),$modeledWeighted,$taxCorrectedWeighted,$correctedWeighted)
