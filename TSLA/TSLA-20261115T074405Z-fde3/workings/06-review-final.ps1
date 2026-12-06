# Tesla review-stage independent recomputation and final-table/JSON checks.
# Monetary inputs and outputs are USD millions except per-share amounts.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$v) { [decimal]$v }
function Review-Factor([decimal]$rate,[int]$period) {
    $factor=[decimal]1
    for($k=1;$k -le $period;$k++){$factor*=([decimal]1+$rate)}
    $factor
}
function Away2([decimal]$x) { [decimal][math]::Round($x,2,[MidpointRounding]::AwayFromZero) }

$smoke=(D '1')/(D '4')
if($smoke -ne (D '0.25')){throw 'Decimal arithmetic smoke test failed'}

# Load only the already-recorded drivers and constants. All schedules,
# discounting, terminal cash flow and values below are recomputed independently.
. (Join-Path $PSScriptRoot '04-refute-recompute.ps1') *> $null

function Review-Outcome($o,[bool]$holdP7) {
    $annualAutoUnits=$baseAutoVol*((D '1')+$o.DV[0])
    $annualAutoPrice=$baseAutoAsp*((D '1')+$o.AP[0])
    $annualEnergyUnits=$baseEnergyVol*((D '1')+$o.EV[0])
    $annualEnergyPrice=$baseEnergyPrice*((D '1')+$o.EP[0])
    $annualServices=$baseServices*((D '1')+$o.SG[0])
    $annualRevenue=$annualAutoUnits*$annualAutoPrice+$annualEnergyUnits*$annualEnergyPrice+$annualServices

    $autoUnits=$q4Remain*$q4AutoVol+$fy27Remain*$annualAutoUnits
    $autoSales=$q4Remain*$q4AutoVol*$q4AutoAsp+$fy27Remain*$annualAutoUnits*$annualAutoPrice
    $autoPrice=$autoSales/$autoUnits
    $energyUnits=$q4Remain*$q4EnergyVol+$fy27Remain*$annualEnergyUnits
    $energySales=$q4Remain*$q4EnergyVol*$q4EnergyPrice+$fy27Remain*$annualEnergyUnits*$annualEnergyPrice
    $energyPrice=$energySales/$energyUnits
    $serviceSales=$q4Remain*$q4Services+$fy27Remain*$annualServices

    $openingDebt=$financingDebt
    $productiveAssets=$openingPpe
    $operatingCapital=$openingOther
    $rows=@()
    $pv=[decimal]0
    $maxBalanceError=[decimal]0

    for($period=1;$period -le 10;$period++){
        $driverIndex=$period-1
        if($period -gt 1){
            $autoUnits*=((D '1')+$o.DV[$driverIndex])
            $autoPrice*=((D '1')+$o.AP[$driverIndex])
            $autoSales=$autoUnits*$autoPrice
            $energyUnits*=((D '1')+$o.EV[$driverIndex])
            $energyPrice*=((D '1')+$o.EP[$driverIndex])
            $energySales=$energyUnits*$energyPrice
            $serviceSales*=((D '1')+$o.SG[$driverIndex])
        }
        $ratioIndex=if($holdP7 -and $period -gt 7){6}else{$driverIndex}
        $sales=$autoSales+$energySales+$serviceSales
        $operatingIncome=$sales*$o.OM[$ratioIndex]
        $interest=$openingDebt*$interestRates[$driverIndex]
        $pretax=$operatingIncome-$interest
        $tax=if($pretax -gt 0){$pretax*$o.Tax}else{D '0'}
        $commonNI=$pretax-$tax
        if($period -eq 1){
            $depreciation=$q4Remain*$q4DA+$fy27Remain*$annualRevenue*$o.DA[$ratioIndex]
            $capitalSpending=$q4Remain*$q4Capex+$fy27Remain*$annualRevenue*$o.CX[$ratioIndex]
        }else{
            $depreciation=$sales*$o.DA[$ratioIndex]
            $capitalSpending=$sales*$o.CX[$ratioIndex]
        }
        $workingCapital=$sales*$o.WC[$ratioIndex]
        $otherReinvestment=$sales*$o.OR[$ratioIndex]
        $netInvestment=$capitalSpending-$depreciation+$workingCapital+$otherReinvestment
        $newBorrowing=$L*$netInvestment
        $ownerCash=$commonNI+$depreciation-$capitalSpending-$workingCapital-$otherReinvestment+$newBorrowing

        $endingProductiveAssets=$productiveAssets+$capitalSpending-$depreciation
        $endingOperatingCapital=$operatingCapital+$workingCapital+$otherReinvestment
        $endingInvestedCapital=$endingProductiveAssets+$endingOperatingCapital
        $endingDebt=$openingDebt+$newBorrowing
        $balanceCheck=[decimal][math]::Abs([double](($productiveAssets+$operatingCapital+$netInvestment)-$endingInvestedCapital))
        if($balanceCheck -gt $maxBalanceError){$maxBalanceError=$balanceCheck}

        $pv+=$ownerCash/(Review-Factor $r $period)
        $rows += [pscustomobject]@{Period=$period;Revenue=$sales;NI=$commonNI;DA=$depreciation;Capex=$capitalSpending;WC=$workingCapital;Other=$otherReinvestment;NB=$newBorrowing;OCF=$ownerCash;Debt=$endingDebt;IC=$endingInvestedCapital}
        $productiveAssets=$endingProductiveAssets
        $operatingCapital=$endingOperatingCapital
        $openingDebt=$endingDebt
    }

    $last=$rows[9]
    $terminalRatioIndex=if($holdP7){6}else{9}
    $terminalRevenue=$last.Revenue*((D '1')+$o.g)
    $terminalOI=$terminalRevenue*$o.OM[$terminalRatioIndex]
    $terminalInterest=$last.Debt*$interestRates[9]
    $terminalPretax=$terminalOI-$terminalInterest
    $terminalTax=if($terminalPretax -gt 0){$terminalPretax*$o.Tax}else{D '0'}
    $terminalNI=$terminalPretax-$terminalTax
    $terminalDA=$terminalRevenue*$o.DA[$terminalRatioIndex]
    $terminalCapex=$terminalRevenue*$o.CX[$terminalRatioIndex]
    $terminalWC=$terminalRevenue*$o.WC[$terminalRatioIndex]
    $terminalOther=$terminalRevenue*$o.OR[$terminalRatioIndex]
    $terminalNetInvestment=$terminalCapex-$terminalDA+$terminalWC+$terminalOther
    $terminalBorrowing=$L*$terminalNetInvestment
    $terminalOwnerCash=$terminalNI+$terminalDA-$terminalCapex-$terminalWC-$terminalOther+$terminalBorrowing

    $correctTerminal=$terminalOwnerCash/($r-$o.g)
    $shortcutTerminal=($last.OCF*((D '1')+$o.g))/($r-$o.g)
    $correctOldShares=($pv+$correctTerminal/(Review-Factor $r 10)+$excessAssets)/$modeledShares
    $correctFinalShares=($pv+$correctTerminal/(Review-Factor $r 10)+$excessAssets)/$shares
    $shortcutOldShares=($pv+$shortcutTerminal/(Review-Factor $r 10)+$excessAssets)/$modeledShares

    [pscustomobject]@{ID=$o.ID;Name=$o.Name;Probability=$o.P;Rows=$rows;TerminalOCF=$terminalOwnerCash;Value=$correctFinalShares;AfterR1=$correctOldShares;BeforeR1=$shortcutOldShares;BalanceError=$maxBalanceError}
}

$review=@()
$reviewP7=@()
foreach($o in $outcomes){
    $review+=Review-Outcome $o $false
    $reviewP7+=Review-Outcome $o $true
}

# O6 three-period failure/recovery path.
$failure=@(
    [pscustomobject]@{P=1;Revenue=D '100000';OM=D '-0.03';DA=D '7000';Capex=D '20000';WC=D '1000';Other=D '2500'},
    [pscustomobject]@{P=2;Revenue=D '85000';OM=D '-0.07';DA=D '6500';Capex=D '15000';WC=D '500';Other=D '2000'},
    [pscustomobject]@{P=3;Revenue=D '65000';OM=D '-0.12';DA=D '5500';Capex=D '9000';WC=D '-1000';Other=D '1000'}
)
$failurePv=D '0'
foreach($z in $failure){
    $failureNI=$z.Revenue*$z.OM-$financingDebt*$interestRates[$z.P-1]
    $failureOCF=$failureNI+$z.DA-$z.Capex-$z.WC-$z.Other
    $failurePv+=$failureOCF/(Review-Factor $r $z.P)
}
$failureUnfloored=($failurePv+$excessAssets)/$shares
$failureValue=if($failureUnfloored -lt 0){D '0'}else{$failureUnfloored}

# Historical baseline touched by R5.
$ttmRevenue=(D '94827')+(D '78669')-(D '69926')
$ttmNI=(D '3794')+(D '2378')-(D '2954')
$ttmDA=(D '6148')+(D '5061')-(D '4505')
$ttmCapex=(D '8527')+(D '13014')-(D '6134')
$ttmWC=(D '-642')+(D '-4368')-(D '-856')
$ttmReportedNetBorrowing=(D '40')+(D '880')-(D '-566')
$ttmOwnerCash=$ttmNI+$ttmDA-$ttmCapex-$ttmWC+$ttmReportedNetBorrowing

$expected=[ordered]@{O1=D '178.8249334619294971729935029';O2=D '84.73429257755744393440016368';O3=D '29.001595449399841296790384355';O4=D '17.228912558713263864817433128';O5=D '1.0863866841147291130844315542'}
$tolerance=D '0.000000001'
foreach($x in $review){
    if([decimal][math]::Abs([double]($x.Value-$expected[$x.ID])) -gt $tolerance){throw "Value mismatch $($x.ID)"}
    if($x.BalanceError -gt (D '0.000001')){throw "Balance mismatch $($x.ID)"}
}

$exactWeighted=D '0'
foreach($x in $review){$exactWeighted+=$x.Probability*$x.Value}
$exactWeighted+=(D '0.02')*$failureValue
$probabilityTotal=($review|Measure-Object -Property Probability -Sum).Sum+(D '0.02')
if([decimal][math]::Abs([double]($probabilityTotal-(D '1'))) -gt (D '0.000000001')){throw 'Probability total failed'}

$finalTable=@(
    [pscustomobject]@{ID='O1';Name='Autonomous Network';Probability=D '0.30';FairValue=D '178.82'},
    [pscustomobject]@{ID='O2';Name='Robotics Scale';Probability=D '0.08';FairValue=D '84.73'},
    [pscustomobject]@{ID='O3';Name='Industrial Expansion';Probability=D '0.37';FairValue=D '29.00'},
    [pscustomobject]@{ID='O4';Name='Energy Pivot';Probability=D '0.13';FairValue=D '17.23'},
    [pscustomobject]@{ID='O5';Name='Capital Impairment';Probability=D '0.10';FairValue=D '1.09'},
    [pscustomobject]@{ID='O6';Name='Funding Failure';Probability=D '0.02';FairValue=D '0.00'}
)
$tableWeighted=D '0'
foreach($row in $finalTable){$tableWeighted+=$row.Probability*$row.FairValue}

$jsonText=@'
[
  {"name": "Autonomous Network", "probability": 0.30, "fair_value": 178.82},
  {"name": "Robotics Scale", "probability": 0.08, "fair_value": 84.73},
  {"name": "Industrial Expansion", "probability": 0.37, "fair_value": 29.00},
  {"name": "Energy Pivot", "probability": 0.13, "fair_value": 17.23},
  {"name": "Capital Impairment", "probability": 0.10, "fair_value": 1.09},
  {"name": "Funding Failure", "probability": 0.02, "fair_value": 0.00}
]
'@
$parsed=$jsonText|ConvertFrom-Json
if($parsed.Count -ne 6){throw 'JSON outcome count failed'}
for($i=0;$i -lt 6;$i++){
    $propertyNames=@($parsed[$i].PSObject.Properties.Name)
    if(($propertyNames -join ',') -ne 'name,probability,fair_value'){throw "JSON properties failed at $i"}
    if($parsed[$i].name -ne $finalTable[$i].Name -or [decimal]$parsed[$i].probability -ne $finalTable[$i].Probability -or [decimal]$parsed[$i].fair_value -ne $finalTable[$i].FairValue){throw "JSON/table mismatch at $i"}
}

# Check that every centrally changed outcome appears under both value-changing
# refute findings R1 and R4. Compare adopted no findings and changed no values.
$refuteReport=Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '..\04-refute.md')
foreach($id in @('O1','O2','O3','O4','O5')){
    if($refuteReport -notmatch "\| R1 \| $id \|" -or $refuteReport -notmatch "\| R4 \| $id \|"){throw "Change-log coverage failed for $id"}
}

Write-Output "Decimal smoke test: 1/4 = $smoke"
Write-Output "`nINDEPENDENT VALUE RECOMPUTATION"
$review|ForEach-Object{[pscustomobject]@{ID=$_.ID;BeforeR1=$_.BeforeR1;AfterR1=$_.AfterR1;Final=$_.Value;TerminalOCF=$_.TerminalOCF;BalanceError=$_.BalanceError}}|Format-Table -AutoSize
[pscustomobject]@{ID='O6';Unfloored=$failureUnfloored;Final=$failureValue}|Format-Table -AutoSize

Write-Output "`nR2 P7-RATIO SENSITIVITY RECOMPUTATION (old share basis used by R2)"
$reviewP7|ForEach-Object{[pscustomobject]@{ID=$_.ID;SensitivityOldShares=$_.AfterR1}}|Format-Table -AutoSize

Write-Output "`nBASELINE TOUCHED BY R5"
[pscustomobject]@{Revenue=$ttmRevenue;NetIncome=$ttmNI;DA=$ttmDA;Capex=$ttmCapex;WCInvestment=$ttmWC;ReportedNetBorrowing=$ttmReportedNetBorrowing;OwnerCash=$ttmOwnerCash}|Format-List

Write-Output "`nFINAL TABLE AND JSON CHECKS"
$finalTable|Format-Table -AutoSize
[pscustomobject]@{ProbabilityTotal=$probabilityTotal;ExactWeighted=$exactWeighted;ExactRounded=(Away2 $exactWeighted);TableWeighted=$tableWeighted;TableRounded=(Away2 $tableWeighted);JsonObjects=$parsed.Count;JsonValid=$true}|Format-List
Write-Output $jsonText
