$ErrorActionPreference = 'Stop'

# Final review recomputation. Monetary amounts are USD billions except shares
# (millions) and per-share values. Only the commercial driver arrays are loaded
# from the model-stage script; no prior valuation result or cash-flow schedule is reused.

$decimalTest = [decimal]1.10 * [decimal]1.10
if ($decimalTest -ne [decimal]1.21) { throw 'Decimal arithmetic test failed' }

$driverLoadOutput = . "$PSScriptRoot\03-model-dcf.ps1"
$ReviewDrivers = @($Outcomes)
Remove-Variable driverLoadOutput

$ReviewDate = [datetime]'2026-11-09'
$Treasury = [decimal]0.0488
$LatestErp = [decimal]0.0441
$CorrectRate = $Treasury + $LatestErp
$OldRate = [decimal]0.0908
$OldShares = [decimal]442.620975
$FinalShares = [decimal]428.620975
$Excess = [decimal]5.976
$DebtCarrying = [decimal]3.549
$BookEquity = [decimal]6.837
$OpeningIC = $DebtCarrying + $BookEquity - $Excess
$DebtShare = $DebtCarrying/$OpeningIC
$OperatingCash = [decimal]2.000
$OpeningNwc = [decimal]0.145
$OpeningFixed = $OpeningIC-$OperatingCash-$OpeningNwc
$OpeningTermDebt = [decimal]0.591
$OpeningConvert = [decimal]2.958
$ConvertPrincipal = [decimal]3.000
$DebtRate = [decimal]0.0923
$TaxRate = [decimal]0.21
$ForeignTaxFloor = [decimal]0.005
$OpeningNol = [decimal]4.100

function Invoke-ReviewOutcome {
    param(
        [pscustomobject]$Driver,
        [decimal]$DiscountRate,
        [decimal]$ShareCount,
        [bool]$FadeCapex,
        [bool]$CashSettleConvert,
        [decimal]$TerminalCapitalRate
    )

    $rows = [System.Collections.Generic.List[object]]::new()
    $priorNwc = $OpeningNwc
    $priorFixed = $OpeningFixed
    $termDebt = $OpeningTermDebt
    $convertDebt = $OpeningConvert
    $nol = $OpeningNol
    $discountFactor = [decimal]1
    $pvExplicit = [decimal]0
    $positiveStreak = 0

    $revenue9 = $Driver.Covid[8]+$Driver.RSV[8]+$Driver.Flu[8]+$Driver.Intismeran[8]+$Driver.Alternative[8]+$Driver.Other[8]
    $revenue10 = $Driver.Covid[9]+$Driver.RSV[9]+$Driver.Flu[9]+$Driver.Intismeran[9]+$Driver.Alternative[9]+$Driver.Other[9]
    $ebit10 = $revenue10*([decimal]1-$Driver.CostRatio[9])-$Driver.RD[9]-$Driver.SGA[9]
    $nopat10 = $ebit10*([decimal]1-$TaxRate)
    $requiredNetInvestment10 = if ($Driver.TerminalGrowth -eq 0) { [decimal]0 } else { $nopat10*$Driver.TerminalGrowth/$TerminalCapitalRate }
    $wcInvestment10 = $Driver.NWCRatio*($revenue10-$revenue9)
    $targetCapex10 = $Driver.DA[9]+$requiredNetInvestment10-$wcInvestment10
    if ($targetCapex10 -lt 0) { $targetCapex10=[decimal]0 }

    for ($index=0; $index -lt 10; $index++) {
        $period=$index+1
        $periodEnd=$ReviewDate.AddYears($period).ToString('yyyy-MM-dd')

        if ($Driver.DistressPeriod -gt 0 -and $period -gt $Driver.DistressPeriod) {
            $discountFactor *= ([decimal]1+$DiscountRate)
            $rows.Add([pscustomobject]@{
                P=$period;End=$periodEnd;Revenue=[decimal]0;EBIT=[decimal]0;Interest=[decimal]0;Tax=[decimal]0;NetIncome=[decimal]0
                DA=[decimal]0;Capex=[decimal]0;WCInv=[decimal]0;OtherReinv=[decimal]0;NetInvestment=[decimal]0;NetBorrowing=[decimal]0
                OwnerCash=[decimal]0;PV=[decimal]0;NWC=[decimal]0;Fixed=[decimal]0;InvestedCapital=[decimal]0;Debt=[decimal]0
                TwoPositive=0
            })
            continue
        }

        $revenue=$Driver.Covid[$index]+$Driver.RSV[$index]+$Driver.Flu[$index]+$Driver.Intismeran[$index]+$Driver.Alternative[$index]+$Driver.Other[$index]
        $ebit=$revenue*([decimal]1-$Driver.CostRatio[$index])-$Driver.RD[$index]-$Driver.SGA[$index]
        $da=$Driver.DA[$index]
        $capex=$Driver.Capex[$index]
        if ($FadeCapex -and $Driver.DistressPeriod -eq 0 -and $period -ge 7) {
            $step=[decimal]($period-6)/[decimal]4
            $capex=$Driver.Capex[5]+$step*($targetCapex10-$Driver.Capex[5])
        }
        $otherReinvestment=$Driver.OtherReinvestment[$index]
        $interest=$termDebt*$DebtRate
        $pretax=$ebit-$interest
        $foreignTax=$revenue*$ForeignTaxFloor
        $federalTax=[decimal]0
        if ($pretax -gt 0) {
            $maximumUse=$pretax*[decimal]0.80
            $used=if($nol -lt $maximumUse){$nol}else{$maximumUse}
            $federalTax=($pretax-$used)*$TaxRate
            $nol-=$used
        } else {
            $nol+=-$pretax
        }
        $tax=$foreignTax+$federalTax
        $netIncome=$pretax-$tax
        $nwc=$revenue*$Driver.NWCRatio
        $wcInvestment=$nwc-$priorNwc
        $netInvestment=$capex-$da+$wcInvestment+$otherReinvestment
        $operatingBorrowing=$DebtShare*$netInvestment
        if (($termDebt+$operatingBorrowing) -lt 0) { $operatingBorrowing=-$termDebt }
        $netBorrowing=$operatingBorrowing
        if ($CashSettleConvert -and $period -eq 6) { $netBorrowing-=$ConvertPrincipal }
        $ownerCash=$netIncome+$da-$capex-$wcInvestment-$otherReinvestment+$netBorrowing

        $fixed=$priorFixed+$capex-$da+$otherReinvestment
        $investedCapital=$OperatingCash+$nwc+$fixed
        $termDebtEnd=$termDebt+$operatingBorrowing
        if ($CashSettleConvert -and $period -eq 6) { $convertDebt=[decimal]0 }
        elseif ((-not $CashSettleConvert) -and $period -eq 6) { $convertDebt=[decimal]0 }
        $debtEnd=$termDebtEnd+$convertDebt
        $discountFactor*=([decimal]1+$DiscountRate)
        $presentValue=$ownerCash/$discountFactor
        $pvExplicit+=$presentValue
        if($ownerCash -gt 0){$positiveStreak++}else{$positiveStreak=0}
        $twoPositive=if($positiveStreak -ge 2){1}else{0}

        $rows.Add([pscustomobject]@{
            P=$period;End=$periodEnd;Revenue=$revenue;EBIT=$ebit;Interest=$interest;Tax=$tax;NetIncome=$netIncome
            DA=$da;Capex=$capex;WCInv=$wcInvestment;OtherReinv=$otherReinvestment;NetInvestment=$netInvestment;NetBorrowing=$netBorrowing
            OwnerCash=$ownerCash;PV=$presentValue;NWC=$nwc;Fixed=$fixed;InvestedCapital=$investedCapital;Debt=$debtEnd;TwoPositive=$twoPositive
        })
        $priorNwc=$nwc
        $priorFixed=$fixed
        $termDebt=$termDebtEnd
        if($Driver.DistressPeriod -gt 0 -and $period -eq $Driver.DistressPeriod){$termDebt=0;$convertDebt=0}
    }

    $pvTerminal=[decimal]0
    $terminal=$null
    if($Driver.DistressPeriod -eq 0){
        $last=$rows[9]
        $growth=$Driver.TerminalGrowth
        $terminalRevenue=$last.Revenue*([decimal]1+$growth)
        $terminalMargin=$last.EBIT/$last.Revenue
        $terminalEbit=$terminalRevenue*$terminalMargin
        $terminalNetInvestment=if($growth -eq 0){[decimal]0}else{($last.EBIT*([decimal]1-$TaxRate))*$growth/$TerminalCapitalRate}
        $terminalWcInvestment=$Driver.NWCRatio*($terminalRevenue-$last.Revenue)
        $terminalDa=$last.DA*([decimal]1+$growth)
        $terminalCapex=$terminalDa+$terminalNetInvestment-$terminalWcInvestment
        $terminalOtherReinvestment=[decimal]0
        if($terminalCapex -lt 0){
            $terminalCapex=[decimal]0
            $terminalOtherReinvestment=$terminalNetInvestment-$terminalWcInvestment+$terminalDa
        }
        $terminalBorrowing=$DebtShare*$terminalNetInvestment
        $terminalInterest=$termDebt*$DebtRate
        $terminalNetIncome=($terminalEbit-$terminalInterest)*([decimal]1-$TaxRate)
        $terminalOwnerCash=$terminalNetIncome+$terminalDa-$terminalCapex-$terminalWcInvestment-$terminalOtherReinvestment+$terminalBorrowing
        $terminalValue=$terminalOwnerCash/($DiscountRate-$growth)
        $pvTerminal=$terminalValue/$discountFactor
        $terminal=[pscustomobject]@{Revenue=$terminalRevenue;NetInvestment=$terminalNetInvestment;OwnerCash=$terminalOwnerCash;Value=$terminalValue;PV=$pvTerminal}
    }

    $unfloored=$pvExplicit+$pvTerminal+$Excess
    $equity=if($unfloored -gt 0){$unfloored}else{[decimal]0}
    $perShare=$equity*[decimal]1000/$ShareCount
    [pscustomobject]@{Id=$Driver.Id;Probability=$Driver.Probability;Rows=$rows;Terminal=$terminal;PVExplicit=$pvExplicit;PVTerminal=$pvTerminal;Unfloored=$unfloored;PerShare=$perShare;TargetCapex10=$targetCapex10}
}

function Invoke-ReviewCase {
    param([string]$Name,[decimal]$Rate,[decimal]$Shares,[bool]$Fade,[bool]$CashSettle,[decimal]$TerminalCapitalRate)
    $results=[ordered]@{}
    [decimal]$weighted=0
    foreach($driver in $ReviewDrivers){
        $result=Invoke-ReviewOutcome -Driver $driver -DiscountRate $Rate -ShareCount $Shares -FadeCapex $Fade -CashSettleConvert $CashSettle -TerminalCapitalRate $TerminalCapitalRate
        $results[$driver.Id]=$result
        $weighted+=$driver.Probability*$result.PerShare
    }
    [pscustomobject]@{Name=$Name;Results=$results;Weighted=$weighted}
}

$initial=Invoke-ReviewCase 'Initial model' $OldRate $OldShares $false $false $OldRate
$afterR1=Invoke-ReviewCase 'After R1' $CorrectRate $OldShares $false $false $CorrectRate
$afterR2=Invoke-ReviewCase 'After R2' $CorrectRate $OldShares $true $false $CorrectRate
$final=Invoke-ReviewCase 'After R3/final' $CorrectRate $FinalShares $true $true $CorrectRate
$sensLow=Invoke-ReviewCase 'Correct sensitivity low' ($CorrectRate-[decimal]0.01) $FinalShares $true $true $CorrectRate
$sensHigh=Invoke-ReviewCase 'Correct sensitivity high' ($CorrectRate+[decimal]0.01) $FinalShares $true $true $CorrectRate
$sensLowFlawed=Invoke-ReviewCase 'Flawed sensitivity low' ($CorrectRate-[decimal]0.01) $FinalShares $true $true ($CorrectRate-[decimal]0.01)
$sensHighFlawed=Invoke-ReviewCase 'Flawed sensitivity high' ($CorrectRate+[decimal]0.01) $FinalShares $true $true ($CorrectRate+[decimal]0.01)

function Round-Cents([decimal]$Value){return [decimal]::Round($Value,2,[MidpointRounding]::AwayFromZero)}

# Validate every bridge, balance and timing row in the final case.
$probability=[decimal]0
$identityRows=0
foreach($driver in $ReviewDrivers){
    $probability+=$driver.Probability
    $result=$final.Results[$driver.Id]
    foreach($row in $result.Rows){
        $ownerBridge=$row.NetIncome+$row.DA-$row.Capex-$row.WCInv-$row.OtherReinv+$row.NetBorrowing
        if($ownerBridge -ne $row.OwnerCash){throw "Owner bridge mismatch $($driver.Id) P$($row.P)"}
        if($row.InvestedCapital -ne 0 -and ($OperatingCash+$row.NWC+$row.Fixed) -ne $row.InvestedCapital){throw "Balance mismatch $($driver.Id) P$($row.P)"}
        if($row.End -ne $ReviewDate.AddYears($row.P).ToString('yyyy-MM-dd')){throw "Timing mismatch $($driver.Id) P$($row.P)"}
        $identityRows++
    }
}
$probabilityDifference=$probability-[decimal]1
if($probabilityDifference -lt 0){$probabilityDifference=-$probabilityDifference}
if($probabilityDifference -gt [decimal]0.000000001){throw "Probability sum $probability"}

# Verify the final representative paths still map to their own outcome under the
# precedence rule. O5 is the residual after every prior test fails.
foreach($driver in $ReviewDrivers){
    $result=$final.Results[$driver.Id]
    $distress=($driver.DistressPeriod -gt 0)
    $broad=(-not $distress -and $driver.Melanoma[9] -eq 1 -and $driver.SecondTumor[9] -eq 1)
    $melanoma=(-not $distress -and -not $broad -and $driver.Melanoma[9] -eq 1)
    $alternative=(-not $distress -and -not $broad -and -not $melanoma -and $driver.AltApproval[9] -eq 1 -and $driver.AltRecurring[9] -eq 1)
    $seasonal=(-not $distress -and -not $broad -and -not $melanoma -and -not $alternative -and $result.Rows[7].TwoPositive -eq 1 -and $driver.VaccineFranchises[9] -ge 3 -and $driver.ExternalFunding[9] -eq 0)
    $assigned=if($distress){'O6'}elseif($broad){'O1'}elseif($melanoma){'O2'}elseif($alternative){'O3'}elseif($seasonal){'O4'}else{'O5'}
    if($assigned -ne $driver.Id){throw "Partition mapping mismatch: $($driver.Id) maps to $assigned"}
}

$descriptions=[ordered]@{
    O1='Melanoma intismeran succeeds and validates in at least one additional tumor, while vaccines and scale support a broad oncology franchise.'
    O2='Intismeran becomes a sustained melanoma franchise but does not achieve qualifying second-tumor validation within the decision window.'
    O3='Intismeran does not create a qualifying franchise, but another nonseasonal Moderna therapy reaches approval and recurring revenue.'
    O4='No qualifying therapy emerges, but respiratory vaccines and government partnerships make the business self-funding.'
    O5='No qualifying therapy or self-funding vaccine mechanism emerges, but the company remains solvent while shrinking and harvesting assets.'
    O6='Operating losses exhaust available funding and produce creditor-controlled distress by Period 4 with no common recovery.'
}
$names=[ordered]@{O1='Broad oncology';O2='Melanoma franchise';O3='Alternative therapy';O4='Seasonal self-funding';O5='Controlled runoff';O6='Financial distress'}

$jsonRows=@()
foreach($driver in $ReviewDrivers){
    $jsonRows += [ordered]@{
        id=$driver.Id
        name=$names[$driver.Id]
        description=$descriptions[$driver.Id]
        probability=$driver.Probability
        fair_value=(Round-Cents $final.Results[$driver.Id].PerShare)
    }
}
$jsonText=$jsonRows | ConvertTo-Json -Depth 4 -Compress
$parsed=$jsonText | ConvertFrom-Json
if($parsed.Count -ne 6){throw 'JSON row count mismatch'}
if((@($parsed.id | Sort-Object -Unique)).Count -ne 6){throw 'JSON IDs are not unique'}
[decimal]$jsonProbability=0
[decimal]$jsonWeighted=0
foreach($item in $parsed){
    if($item.probability -is [string] -or $item.fair_value -is [string]){throw "JSON numeric field serialized as string for $($item.id)"}
    $jsonProbability+=[decimal]$item.probability
    $jsonWeighted+=[decimal]$item.probability*[decimal]$item.fair_value
    if([decimal]$item.fair_value -ne (Round-Cents $final.Results[$item.id].PerShare)){throw "JSON value mismatch $($item.id)"}
}
$jsonProbabilityDifference=$jsonProbability-[decimal]1
if($jsonProbabilityDifference -lt 0){$jsonProbabilityDifference=-$jsonProbabilityDifference}
if($jsonProbabilityDifference -gt [decimal]0.000000001){throw "JSON probability sum $jsonProbability"}
if((Round-Cents $jsonWeighted) -ne (Round-Cents $final.Weighted)){throw "Rounded JSON weighted mismatch $jsonWeighted vs $($final.Weighted)"}

"DECIMAL_TEST=$decimalTest RATE=$CorrectRate SHARES=$FinalShares IC=$OpeningIC L=$DebtShare"
"VALIDATION rows=$identityRows probability=$probability partition=PASS json=PASS jsonProbability=$jsonProbability"
foreach($id in @('O1','O2','O3','O4','O5','O6')){
    $a=$initial.Results[$id].PerShare;$b=$afterR1.Results[$id].PerShare;$c=$afterR2.Results[$id].PerShare;$d=$final.Results[$id].PerShare
    "CASE $id initial=$a afterR1=$b afterR2=$c final=$d R1effect=$($b-$a) R2effect=$($c-$b) R3effect=$($d-$c)"
}
"WEIGHTED initial=$($initial.Weighted) afterR1=$($afterR1.Weighted) afterR2=$($afterR2.Weighted) final=$($final.Weighted) R1effect=$($afterR1.Weighted-$initial.Weighted) R2effect=$($afterR2.Weighted-$afterR1.Weighted) R3effect=$($final.Weighted-$afterR2.Weighted)"
"R4 lowCorrect=$($sensLow.Weighted) lowFlawed=$($sensLowFlawed.Weighted) correction=$($sensLow.Weighted-$sensLowFlawed.Weighted) highCorrect=$($sensHigh.Weighted) highFlawed=$($sensHighFlawed.Weighted) correction=$($sensHigh.Weighted-$sensHighFlawed.Weighted)"
"FINAL exactWeighted=$($final.Weighted) roundedExact=$(Round-Cents $final.Weighted) roundedInputWeighted=$jsonWeighted roundedInputWeightedToCents=$(Round-Cents $jsonWeighted)"
"JSON=$jsonText"
