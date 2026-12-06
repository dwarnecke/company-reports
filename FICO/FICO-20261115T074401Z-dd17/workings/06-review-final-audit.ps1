# FICO stage 06 final review: independent reconstruction of every outcome changed by Refute.
# Valuation date: 2026-11-15. Units: USD millions except shares, ratios and per-share values.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Dec([string]$x) { [decimal]::Parse($x,[Globalization.CultureInfo]::InvariantCulture) }
function AbsDec([decimal]$x) { if ($x -lt 0) { -$x } else { $x } }
function Assert-Dec([string]$label,[decimal]$actual,[decimal]$expected,[decimal]$tolerance) {
    if ((AbsDec ($actual-$expected)) -gt $tolerance) { throw "$label failed: actual=$actual expected=$expected tolerance=$tolerance" }
}

$decimalTest = (Dec '1.10') * (Dec '1.10')
Assert-Dec 'Decimal control' $decimalTest (Dec '1.21') (Dec '0')

# Common valuation inputs.
$valuationDate = [datetime]'2026-11-15'
$r = (Dec '.0515') + (Dec '.0441')
$shares = Dec '21.493929'
$excessAssets = Dec '154.023'
$taxRate = Dec '.26'
$scores0 = Dec '1652.222'
$software0 = Dec '882.651'
$normalizedOperatingIncome0 = Dec '1357.987'
$da0 = Dec '16.718'
$currentLeverage = Dec '3.29'
$knownP1LiabilityPayments = (Dec '65.000') + (Dec '22.794')
$stubDebtReduction = (Dec '807.581') * (Dec '46') / (Dec '365')
$interestRates = @((Dec '.0564'),(Dec '.0625'),(Dec '.0625'),(Dec '.0625'),(Dec '.0625'),(Dec '.0625'),(Dec '.0625'),(Dec '.0625'),(Dec '.0625'),(Dec '.0625'))

# Reconstruct the Refute-stage balance-sheet corrections from filed components.
$assets = Dec '2075.022'
$cash = Dec '217.599'; $minimumOperatingCash = Dec '100.000'; $excessCash = $cash-$minimumOperatingCash
$marketableSecurities = Dec '51.714'
$equitySaleAssetAfterTax = Dec '36.424'
$accountsPayable = Dec '34.672'
$accruedComp = Dec '122.267'
$otherAccrued = Dec '203.181'
$deferredRevenue = Dec '222.074'
$operatingLeaseLiability = Dec '18.816'
$otherLiabilities = Dec '88.119'
$interestPayable = Dec '52.269'
$currentFinanceLease = Dec '2.485'
$noncurrentFinanceLease = Dec '.492'
$financeLeaseBook = $currentFinanceLease+$noncurrentFinanceLease
$allSixLiabilityLines = $accountsPayable+$accruedComp+$otherAccrued+$deferredRevenue+$operatingLeaseLiability+$otherLiabilities
$operatingLiabilitiesCorrect = $allSixLiabilityLines-$interestPayable-$financeLeaseBook

$currentDebtCarrying = Dec '337.500'
$longDebtCarrying = Dec '4921.604'
$debtBook = $currentDebtCarrying+$longDebtCarrying+$financeLeaseBook
$covenantDebt = (Dec '5285.000')+$financeLeaseBook

$icOriginal = $assets-$excessCash-$marketableSecurities-$equitySaleAssetAfterTax-(Dec '689.929')
$icAfterR1 = $assets-$excessCash-$marketableSecurities-$equitySaleAssetAfterTax-$allSixLiabilityLines
$icCorrect = $assets-$excessCash-$equitySaleAssetAfterTax-$operatingLiabilitiesCorrect
$reportedCovenantEbitda = ($covenantDebt-$cash-$marketableSecurities)/$currentLeverage
$correctCovenantFactor = $reportedCovenantEbitda/($normalizedOperatingIncome0+$da0)

Assert-Dec 'R1 liability total' $allSixLiabilityLines (Dec '689.129') (Dec '0')
Assert-Dec 'R3 operating liabilities' $operatingLiabilitiesCorrect (Dec '633.883') (Dec '0')
Assert-Dec 'R2 carrying debt plus finance leases' $debtBook (Dec '5262.081') (Dec '0')
Assert-Dec 'R3 corrected invested capital' $icCorrect (Dec '1287.116') (Dec '0')

function New-ReviewOutcome {
    param([string]$Id,[string]$Name,[decimal]$Probability,[decimal[]]$ScoresGrowth,[decimal[]]$SoftwareGrowth,
          [decimal[]]$Margin,[decimal[]]$Da,[decimal[]]$Capex,[decimal[]]$Wc,[decimal[]]$Other,[decimal]$G)
    [pscustomobject]@{Id=$Id;Name=$Name;Probability=$Probability;ScoresGrowth=$ScoresGrowth;SoftwareGrowth=$SoftwareGrowth;
        Margin=$Margin;Da=$Da;Capex=$Capex;Wc=$Wc;Other=$Other;G=$G}
}

$outcomes = @(
 New-ReviewOutcome 'O1' 'Standard renewal' (Dec '.26') @((Dec '.09'),(Dec '.09'),(Dec '.08'),(Dec '.08'),(Dec '.08'),(Dec '.07'),(Dec '.06'),(Dec '.05'),(Dec '.045'),(Dec '.045')) @((Dec '.11'),(Dec '.11'),(Dec '.11'),(Dec '.10'),(Dec '.10'),(Dec '.08'),(Dec '.07'),(Dec '.06'),(Dec '.055'),(Dec '.05')) @((Dec '.545'),(Dec '.555'),(Dec '.565'),(Dec '.575'),(Dec '.585'),(Dec '.59'),(Dec '.595'),(Dec '.60'),(Dec '.60'),(Dec '.60')) @((Dec '.006'),(Dec '.006'),(Dec '.006'),(Dec '.006'),(Dec '.006'),(Dec '.006'),(Dec '.006'),(Dec '.006'),(Dec '.006'),(Dec '.006')) @((Dec '.015'),(Dec '.015'),(Dec '.015'),(Dec '.015'),(Dec '.015'),(Dec '.015'),(Dec '.015'),(Dec '.015'),(Dec '.015'),(Dec '.015')) @((Dec '.010'),(Dec '.010'),(Dec '.010'),(Dec '.010'),(Dec '.010'),(Dec '.010'),(Dec '.010'),(Dec '.010'),(Dec '.010'),(Dec '.010')) @((Dec '.005'),(Dec '.005'),(Dec '.005'),(Dec '.005'),(Dec '.005'),(Dec '.005'),(Dec '.005'),(Dec '.005'),(Dec '.005'),(Dec '.005')) (Dec '.035')
 New-ReviewOutcome 'O2' 'Dual standard' (Dec '.47') @((Dec '.02'),(Dec '.02'),(Dec '.02'),(Dec '.02'),(Dec '.02'),(Dec '.02'),(Dec '.025'),(Dec '.03'),(Dec '.03'),(Dec '.032')) @((Dec '.10'),(Dec '.10'),(Dec '.10'),(Dec '.10'),(Dec '.10'),(Dec '.07'),(Dec '.06'),(Dec '.05'),(Dec '.045'),(Dec '.04')) @((Dec '.52'),(Dec '.52'),(Dec '.52'),(Dec '.52'),(Dec '.52'),(Dec '.525'),(Dec '.53'),(Dec '.535'),(Dec '.54'),(Dec '.54')) @((Dec '.006'),(Dec '.006'),(Dec '.006'),(Dec '.006'),(Dec '.006'),(Dec '.006'),(Dec '.006'),(Dec '.006'),(Dec '.006'),(Dec '.006')) @((Dec '.015'),(Dec '.015'),(Dec '.015'),(Dec '.015'),(Dec '.015'),(Dec '.015'),(Dec '.015'),(Dec '.015'),(Dec '.015'),(Dec '.015')) @((Dec '.012'),(Dec '.012'),(Dec '.012'),(Dec '.012'),(Dec '.012'),(Dec '.012'),(Dec '.012'),(Dec '.012'),(Dec '.012'),(Dec '.012')) @((Dec '.005'),(Dec '.005'),(Dec '.005'),(Dec '.005'),(Dec '.005'),(Dec '.005'),(Dec '.005'),(Dec '.005'),(Dec '.005'),(Dec '.005')) (Dec '.035')
 New-ReviewOutcome 'O3' 'Software counterweight' (Dec '.16') @((Dec '-.07'),(Dec '-.07'),(Dec '-.07'),(Dec '-.07'),(Dec '-.07'),(Dec '0'),(Dec '.01'),(Dec '.02'),(Dec '.025'),(Dec '.03')) @((Dec '.14'),(Dec '.14'),(Dec '.14'),(Dec '.14'),(Dec '.14'),(Dec '.09'),(Dec '.08'),(Dec '.07'),(Dec '.06'),(Dec '.05')) @((Dec '.49'),(Dec '.46'),(Dec '.43'),(Dec '.41'),(Dec '.40'),(Dec '.41'),(Dec '.42'),(Dec '.43'),(Dec '.44'),(Dec '.45')) @((Dec '.008'),(Dec '.008'),(Dec '.009'),(Dec '.009'),(Dec '.010'),(Dec '.010'),(Dec '.010'),(Dec '.010'),(Dec '.010'),(Dec '.010')) @((Dec '.018'),(Dec '.018'),(Dec '.019'),(Dec '.019'),(Dec '.020'),(Dec '.020'),(Dec '.020'),(Dec '.020'),(Dec '.020'),(Dec '.020')) @((Dec '.013'),(Dec '.013'),(Dec '.014'),(Dec '.014'),(Dec '.015'),(Dec '.015'),(Dec '.015'),(Dec '.015'),(Dec '.015'),(Dec '.015')) @((Dec '.006'),(Dec '.006'),(Dec '.006'),(Dec '.006'),(Dec '.007'),(Dec '.007'),(Dec '.007'),(Dec '.007'),(Dec '.007'),(Dec '.007')) (Dec '.035')
 New-ReviewOutcome 'O4' 'Bureau displacement' (Dec '.10') @((Dec '-.12'),(Dec '-.12'),(Dec '-.12'),(Dec '-.12'),(Dec '-.12'),(Dec '-.02'),(Dec '-.015'),(Dec '-.01'),(Dec '-.005'),(Dec '0')) @((Dec '.04'),(Dec '.04'),(Dec '.04'),(Dec '.04'),(Dec '.04'),(Dec '.035'),(Dec '.03'),(Dec '.025'),(Dec '.0225'),(Dec '.02')) @((Dec '.45'),(Dec '.39'),(Dec '.34'),(Dec '.30'),(Dec '.28'),(Dec '.29'),(Dec '.30'),(Dec '.31'),(Dec '.32'),(Dec '.33')) @((Dec '.010'),(Dec '.010'),(Dec '.011'),(Dec '.011'),(Dec '.012'),(Dec '.012'),(Dec '.012'),(Dec '.012'),(Dec '.012'),(Dec '.012')) @((Dec '.020'),(Dec '.020'),(Dec '.020'),(Dec '.020'),(Dec '.020'),(Dec '.020'),(Dec '.020'),(Dec '.020'),(Dec '.020'),(Dec '.020')) @((Dec '.010'),(Dec '.010'),(Dec '.010'),(Dec '.010'),(Dec '.010'),(Dec '.010'),(Dec '.010'),(Dec '.010'),(Dec '.010'),(Dec '.010')) @((Dec '.005'),(Dec '.005'),(Dec '.005'),(Dec '.005'),(Dec '.005'),(Dec '.005'),(Dec '.005'),(Dec '.005'),(Dec '.005'),(Dec '.005')) (Dec '.015')
)

function Get-ReviewValue {
    param($Outcome,[decimal]$DebtAtFye,[decimal]$InvestedCapital,[bool]$CorrectCovenant)

    $scores=$scores0; $software=$software0
    $openingDebt=$DebtAtFye-$stubDebtReduction
    $openingCovenantDebt=if($CorrectCovenant){$covenantDebt-$stubDebtReduction}else{$openingDebt}
    $openingCapital=$InvestedCapital
    $financingShare=$DebtAtFye/$InvestedCapital
    $wrongFactor=($DebtAtFye/$currentLeverage)/($normalizedOperatingIncome0+$da0)
    $covenantFactor=if($CorrectCovenant){$correctCovenantFactor}else{$wrongFactor}
    $discountFactor=Dec '1'; $pvFlows=Dec '0'; $rows=@(); $maxBalanceError=Dec '0'

    for($i=0;$i -lt 10;$i++){
        $period=$i+1
        if($i -eq 0){
            $scoreFy=$scores0*(1+$Outcome.ScoresGrowth[0])
            $scores=(Dec '10.5')/(Dec '12')*$scoreFy+(Dec '1.5')/(Dec '12')*$scoreFy*(1+$Outcome.ScoresGrowth[1])
            $softwareFy=$software0*(1+$Outcome.SoftwareGrowth[0])
            $software=(Dec '10.5')/(Dec '12')*$softwareFy+(Dec '1.5')/(Dec '12')*$softwareFy*(1+$Outcome.SoftwareGrowth[1])
        } else {
            $scores=$scores*(1+$Outcome.ScoresGrowth[$i])
            $software=$software*(1+$Outcome.SoftwareGrowth[$i])
        }
        $revenue=$scores+$software
        $opIncome=$revenue*$Outcome.Margin[$i]
        $interest=$openingDebt*$interestRates[$i]
        $pretax=$opIncome-$interest
        $tax=if($pretax -gt 0){$pretax*$taxRate}else{Dec '0'}
        $netIncome=$pretax-$tax
        $da=$revenue*$Outcome.Da[$i]
        $capex=$revenue*$Outcome.Capex[$i]
        $wc=$revenue*$Outcome.Wc[$i]
        if($period -eq 1){$wc+=$knownP1LiabilityPayments}
        $other=$revenue*$Outcome.Other[$i]
        $netInvestment=$capex-$da+$wc+$other
        $desiredBorrowing=$financingShare*$netInvestment
        $ceiling=if($period -eq 1){Dec '4'}else{Dec '3.5'}
        $covenantEbitda=($opIncome+$da)*$covenantFactor
        if($CorrectCovenant){
            $capacity=$ceiling*$covenantEbitda+$minimumOperatingCash+$marketableSecurities
            $capacityChange=$capacity-$openingCovenantDebt
        } else {
            $capacity=$ceiling*$covenantEbitda
            $capacityChange=$capacity-$openingDebt
        }
        $netBorrowing=if($desiredBorrowing -lt $capacityChange){$desiredBorrowing}else{$capacityChange}
        $ownerCash=$netIncome+$da-$capex-$wc-$other+$netBorrowing
        $endingDebt=$openingDebt+$netBorrowing
        $endingCovenantDebt=$openingCovenantDebt+$netBorrowing
        $endingCapital=$openingCapital+$netInvestment
        $balanceError=(($endingCapital-$endingDebt)-($openingCapital-$openingDebt))-($netIncome-$ownerCash)
        if((AbsDec $balanceError) -gt $maxBalanceError){$maxBalanceError=AbsDec $balanceError}
        $discountFactor=$discountFactor*(1+$r)
        $pv=$ownerCash/$discountFactor
        $pvFlows+=$pv
        $rows += [pscustomobject]@{Period=$period;EndDate=$valuationDate.AddYears($period).ToString('yyyy-MM-dd');Revenue=$revenue;NetIncome=$netIncome;NetInvestment=$netInvestment;NetBorrowing=$netBorrowing;OwnerCash=$ownerCash;PV=$pv;EndingCapital=$endingCapital;EndingDebt=$endingDebt}
        $openingDebt=$endingDebt; $openingCovenantDebt=$endingCovenantDebt; $openingCapital=$endingCapital
    }

    $terminalRevenue=($scores+$software)*(1+$Outcome.G)
    $terminalOpIncome=$terminalRevenue*$Outcome.Margin[9]
    $terminalInterest=$openingDebt*$interestRates[9]
    $terminalPretax=$terminalOpIncome-$terminalInterest
    $terminalTax=if($terminalPretax -gt 0){$terminalPretax*$taxRate}else{Dec '0'}
    $terminalNetIncome=$terminalPretax-$terminalTax
    $terminalDa=$terminalRevenue*$Outcome.Da[9]
    $terminalCapex=$terminalRevenue*$Outcome.Capex[9]
    $terminalWc=$terminalRevenue*$Outcome.Wc[9]
    $terminalOther=$terminalRevenue*$Outcome.Other[9]
    $terminalInvestment=$terminalCapex-$terminalDa+$terminalWc+$terminalOther
    $terminalDesired=$financingShare*$terminalInvestment
    $terminalCapacityBase=($terminalOpIncome+$terminalDa)*$covenantFactor
    if($CorrectCovenant){
        $terminalCapacity=(Dec '3.5')*$terminalCapacityBase+$minimumOperatingCash+$marketableSecurities
        $terminalCapacityChange=$terminalCapacity-$openingCovenantDebt
    } else {
        $terminalCapacity=(Dec '3.5')*$terminalCapacityBase
        $terminalCapacityChange=$terminalCapacity-$openingDebt
    }
    $terminalBorrowing=if($terminalDesired -lt $terminalCapacityChange){$terminalDesired}else{$terminalCapacityChange}
    $terminalOwnerCash=$terminalNetIncome-$terminalInvestment+$terminalBorrowing
    $terminalValue=$terminalOwnerCash/($r-$Outcome.G)
    $pvTerminal=$terminalValue/$discountFactor
    $equityValue=$pvFlows+$pvTerminal+$excessAssets
    $terminalNopat=$terminalOpIncome*(1-$taxRate)
    $reinvestmentRate=$terminalInvestment/$terminalNopat
    $ronic=$Outcome.G/$reinvestmentRate
    $incrementalRonic=($terminalNopat*$Outcome.G)/$terminalInvestment

    [pscustomobject]@{Outcome=$Outcome;Rows=$rows;PerShare=$equityValue/$shares;PVFlows=$pvFlows;TerminalValue=$terminalValue;PVTerminal=$pvTerminal;EquityValue=$equityValue;DiscountFactor10=$discountFactor;TerminalRevenue=$terminalRevenue;TerminalOwnerCash=$terminalOwnerCash;TerminalNopat=$terminalNopat;TerminalInvestment=$terminalInvestment;ReinvestmentRate=$reinvestmentRate;Ronic=$ronic;IncrementalRonic=$incrementalRonic;MaxBalanceError=$maxBalanceError;FinancingShare=$financingShare}
}

function Get-ReviewSet([decimal]$Debt,[decimal]$IC,[bool]$CorrectCovenant){
    $set=@{}
    foreach($o in $outcomes){$set[$o.Id]=Get-ReviewValue $o $Debt $IC $CorrectCovenant}
    $set['O5']=[pscustomobject]@{PerShare=Dec '0'}
    $set
}
function Get-Weighted([hashtable]$set){
    $value=Dec '0'
    foreach($o in $outcomes){$value+=$o.Probability*$set[$o.Id].PerShare}
    $value
}

$beforeRefute=Get-ReviewSet (Dec '5288.063') $icOriginal $false
$afterR1=Get-ReviewSet (Dec '5288.063') $icAfterR1 $false
$afterR2=Get-ReviewSet $debtBook $icAfterR1 $false
$afterR3=Get-ReviewSet $debtBook $icCorrect $false
$finalSet=Get-ReviewSet $debtBook $icCorrect $true

$probabilitySum=Dec '.01'
foreach($o in $outcomes){$probabilitySum+=$o.Probability}
Assert-Dec 'Probability sum' $probabilitySum (Dec '1') (Dec '.000000001')

$expectedFinal=@{O1=Dec '1230.40';O2=Dec '796.63';O3=Dec '538.29';O4=Dec '91.99';O5=Dec '0.00'}
foreach($id in @('O1','O2','O3','O4','O5')){Assert-Dec "$id final table" ([decimal]::Round($finalSet[$id].PerShare,2)) $expectedFinal[$id] (Dec '0')}
$expectedStages=@{
    O1=@((Dec '1249.70'),(Dec '1249.55'),(Dec '1249.15'),(Dec '1230.40'),(Dec '1230.40'))
    O2=@((Dec '804.38'),(Dec '804.38'),(Dec '804.45'),(Dec '804.30'),(Dec '796.63'))
    O3=@((Dec '543.67'),(Dec '543.67'),(Dec '543.98'),(Dec '543.86'),(Dec '538.29'))
    O4=@((Dec '91.93'),(Dec '91.93'),(Dec '92.73'),(Dec '92.73'),(Dec '91.99'))
}
foreach($id in @('O1','O2','O3','O4')){
    $actualStages=@($beforeRefute[$id].PerShare,$afterR1[$id].PerShare,$afterR2[$id].PerShare,$afterR3[$id].PerShare,$finalSet[$id].PerShare)
    for($j=0;$j -lt 5;$j++){Assert-Dec "$id change-log stage $j" ([decimal]::Round($actualStages[$j],2)) $expectedStages[$id][$j] (Dec '0')}
    Assert-Dec "$id RONIC identity" $finalSet[$id].Ronic $finalSet[$id].IncrementalRonic (Dec '.000000000001')
}
$weightedUnrounded=Get-Weighted $finalSet
$weightedFromTable=(Dec '.26')*$expectedFinal.O1+(Dec '.47')*$expectedFinal.O2+(Dec '.16')*$expectedFinal.O3+(Dec '.10')*$expectedFinal.O4+(Dec '.01')*$expectedFinal.O5
Assert-Dec 'Weighted value from rounded table' ([decimal]::Round($weightedFromTable,2)) (Dec '789.65') (Dec '0')
Assert-Dec 'Weighted value from unrounded schedules' ([decimal]::Round($weightedUnrounded,2)) (Dec '789.65') (Dec '0')

# Confirm every changed outcome is represented in the Refute change log.
$refuteText=Get-Content -LiteralPath (Join-Path $PSScriptRoot '..\04-refute.md') -Raw
foreach($id in @('O1','O2','O3','O4','O5')){
    if($refuteText -notmatch "\| R[1-8] \| $id") { throw "Refute change log does not contain $id" }
}

# Validate the exact final JSON shape and values.
$jsonText=@'
[
  {"name": "Standard renewal", "probability": 0.26, "fair_value": 1230.40},
  {"name": "Dual standard", "probability": 0.47, "fair_value": 796.63},
  {"name": "Software counterweight", "probability": 0.16, "fair_value": 538.29},
  {"name": "Bureau displacement", "probability": 0.10, "fair_value": 91.99},
  {"name": "Capital restructuring", "probability": 0.01, "fair_value": 0.00}
]
'@
$parsed=$jsonText | ConvertFrom-Json
if($parsed.Count -ne 5){throw "JSON outcome count failed"}
$jsonIds=@('O1','O2','O3','O4','O5')
$jsonNames=@('Standard renewal','Dual standard','Software counterweight','Bureau displacement','Capital restructuring')
$jsonProbability=Dec '0'
for($i=0;$i -lt $parsed.Count;$i++){
    $propertyNames=@($parsed[$i].PSObject.Properties.Name)
    if(($propertyNames -join ',') -ne 'name,probability,fair_value'){throw "JSON properties failed for row ${i}: $($propertyNames -join ',')"}
    if($parsed[$i].name -ne $jsonNames[$i]){throw "JSON name failed for row $i"}
    $jsonProbability+=[decimal]$parsed[$i].probability
    Assert-Dec "JSON fair value row $i" ([decimal]$parsed[$i].fair_value) $expectedFinal[$jsonIds[$i]] (Dec '0')
}
Assert-Dec 'JSON probability' $jsonProbability (Dec '1') (Dec '.000000001')

Write-Output ("Decimal test {0:N2}; probability {1:N9}; JSON probability {2:N9}" -f $decimalTest,$probabilitySum,$jsonProbability)
Write-Output ("Baseline audit: liabilities {0:N3}; operating liabilities {1:N3}; debt {2:N3}; IC {3:N3}; L {4:N9}; covenant factor {5:N9}; stub reduction {6:N3}" -f $allSixLiabilityLines,$operatingLiabilitiesCorrect,$debtBook,$icCorrect,($debtBook/$icCorrect),$correctCovenantFactor,$stubDebtReduction)
Write-Output ("Weighted: unrounded schedules {0:N9}; rounded-table inputs {1:N9}; both round to {2:N2}" -f $weightedUnrounded,$weightedFromTable,[decimal]::Round($weightedUnrounded,2))
foreach($id in @('O1','O2','O3','O4','O5')){
    $before=$beforeRefute[$id].PerShare; $r1=$afterR1[$id].PerShare; $r2=$afterR2[$id].PerShare; $r3=$afterR3[$id].PerShare; $final=$finalSet[$id].PerShare
    Write-Output ("{0}: before {1:N6}; R1 {2:N6}; R2 {3:N6}; R3 {4:N6}; final {5:N6}" -f $id,$before,$r1,$r2,$r3,$final)
    if($id -ne 'O5'){
        $x=$finalSet[$id]
        Write-Output (" {0} timing {1}..{2}; DF10 {3:N9}; PV flows {4:N6}; TV {5:N6}; PV TV {6:N6}; equity {7:N6}; RONIC {8:P6}; incremental RONIC {9:P6}; max balance error {10:N12}" -f $id,$x.Rows[0].EndDate,$x.Rows[9].EndDate,$x.DiscountFactor10,$x.PVFlows,$x.TerminalValue,$x.PVTerminal,$x.EquityValue,$x.Ronic,$x.IncrementalRonic,$x.MaxBalanceError)
    }
}
Write-Output 'JSON_VALIDATED'
Write-Output $jsonText
