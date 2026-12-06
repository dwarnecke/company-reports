# Salesforce (CRM) independent refutation recomputation
# Units: USD millions except per-share values. Rates are decimals.
# All financial arithmetic is [decimal]. Discount factors are rolled by division.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ------------------------------ Inputs ---------------------------------------
[decimal]$modelR = 0.0933
[decimal]$treasury10Y = 0.0491
[decimal]$equityRiskPremium = 0.0441
[decimal]$baseR = $treasury10Y + $equityRiskPremium
[decimal]$terminalGrowth = 0.035
[decimal]$taxRate = 0.23
[decimal]$debtInterestRate = 0.0475
[decimal]$shares = 789.63736263736263736263736264

[decimal]$cash = 8310
[decimal]$marketableSecurities = 3093
[decimal]$strategicInvestments = 11324
[decimal]$strategicTaxLiability = 347 + (3171 * $taxRate)
[decimal]$netStrategicInvestments = $strategicInvestments - $strategicTaxLiability
[decimal]$reportedDebt = 39288
[decimal]$financeLeaseLiability = 633
[decimal]$debt = $reportedDebt + $financeLeaseLiability
[decimal]$equity = 38378
[decimal]$minimumOperatingCash = 2000
[decimal]$completedPostQuarterAcquisitions = 5100
[decimal]$excessCashAtValuation = $cash + $marketableSecurities - $completedPostQuarterAcquisitions - $minimumOperatingCash
[decimal]$excessAssets = $excessCashAtValuation + $netStrategicInvestments
[decimal]$latestExcessCash = $cash + $marketableSecurities - $minimumOperatingCash
[decimal]$latestInvestedCapital = $debt + $equity - $latestExcessCash - $netStrategicInvestments
[decimal]$openingInvestedCapital = $latestInvestedCapital + $completedPostQuarterAcquisitions
[decimal]$debtShare = $debt / $latestInvestedCapital
[decimal]$openingNwc = 6320 + 2286 - 7018 - 18787
[decimal]$openingContractAsset = 2074 + 2870

$fy27Revenue = [ordered]@{
    Sales=[decimal]9750; Service=[decimal]10700; Platform=[decimal]11000
    Marketing=[decimal]5700; Integration=[decimal]6950; Professional=[decimal]2150
}
[decimal]$fy27Weight = [decimal]68 / [decimal]365
[decimal]$fy28Weight = [decimal]297 / [decimal]365
[decimal]$brazePeriod1Cash = 5660

$scenarios = @(
    [pscustomobject]@{
        Id='O1'; Name='Agentic control plane'; Probability=[decimal]0.25; HasMoat=$true; ReturnOnNewCapital=[decimal]0.12
        PreGrowth=[ordered]@{Sales=[decimal]0.10;Service=[decimal]0.12;Platform=[decimal]0.18;Marketing=[decimal]0.10;Integration=[decimal]0.12;Professional=[decimal]0.00}
        EndGrowth=[ordered]@{Sales=[decimal]0.045;Service=[decimal]0.050;Platform=[decimal]0.055;Marketing=[decimal]0.045;Integration=[decimal]0.050;Professional=[decimal]0.020}
        PreMargin=[decimal]0.215;EndMargin=[decimal]0.300;PreDa=[decimal]0.085;EndDa=[decimal]0.050
        PreCapex=[decimal]0.015;EndCapex=[decimal]0.018;PreNwc=[decimal]-0.3914;EndNwc=[decimal]-0.360
        PreContract=[decimal]0.1125;EndContract=[decimal]0.100;PreAcq=[decimal]0.020;EndAcq=[decimal]0.010
    },
    [pscustomobject]@{
        Id='O2'; Name='Durable incumbent'; Probability=[decimal]0.40; HasMoat=$true; ReturnOnNewCapital=[decimal]0.12
        PreGrowth=[ordered]@{Sales=[decimal]0.060;Service=[decimal]0.070;Platform=[decimal]0.090;Marketing=[decimal]0.050;Integration=[decimal]0.070;Professional=[decimal]0.000}
        EndGrowth=[ordered]@{Sales=[decimal]0.035;Service=[decimal]0.035;Platform=[decimal]0.035;Marketing=[decimal]0.035;Integration=[decimal]0.035;Professional=[decimal]0.020}
        PreMargin=[decimal]0.205;EndMargin=[decimal]0.250;PreDa=[decimal]0.085;EndDa=[decimal]0.050
        PreCapex=[decimal]0.015;EndCapex=[decimal]0.015;PreNwc=[decimal]-0.3914;EndNwc=[decimal]-0.350
        PreContract=[decimal]0.1125;EndContract=[decimal]0.100;PreAcq=[decimal]0.030;EndAcq=[decimal]0.015
    },
    [pscustomobject]@{
        Id='O3'; Name='Interface erosion'; Probability=[decimal]0.25; HasMoat=$false; ReturnOnNewCapital=$null
        PreGrowth=[ordered]@{Sales=[decimal]-0.010;Service=[decimal]0.010;Platform=[decimal]0.020;Marketing=[decimal]-0.020;Integration=[decimal]0.000;Professional=[decimal]-0.050}
        EndGrowth=[ordered]@{Sales=[decimal]0.020;Service=[decimal]0.020;Platform=[decimal]0.020;Marketing=[decimal]0.020;Integration=[decimal]0.020;Professional=[decimal]0.000}
        PreMargin=[decimal]0.175;EndMargin=[decimal]0.150;PreDa=[decimal]0.080;EndDa=[decimal]0.045
        PreCapex=[decimal]0.015;EndCapex=[decimal]0.012;PreNwc=[decimal]-0.3914;EndNwc=[decimal]-0.300
        PreContract=[decimal]0.1125;EndContract=[decimal]0.080;PreAcq=[decimal]0.040;EndAcq=[decimal]0.020
    },
    [pscustomobject]@{
        Id='O4'; Name='Acquisition drag'; Probability=[decimal]0.08; HasMoat=$true; ReturnOnNewCapital=[decimal]0.12
        PreGrowth=[ordered]@{Sales=[decimal]0.080;Service=[decimal]0.090;Platform=[decimal]0.120;Marketing=[decimal]0.080;Integration=[decimal]0.100;Professional=[decimal]0.020}
        EndGrowth=[ordered]@{Sales=[decimal]0.030;Service=[decimal]0.030;Platform=[decimal]0.030;Marketing=[decimal]0.030;Integration=[decimal]0.030;Professional=[decimal]0.010}
        PreMargin=[decimal]0.185;EndMargin=[decimal]0.180;PreDa=[decimal]0.095;EndDa=[decimal]0.060
        PreCapex=[decimal]0.015;EndCapex=[decimal]0.015;PreNwc=[decimal]-0.3914;EndNwc=[decimal]-0.330
        PreContract=[decimal]0.1125;EndContract=[decimal]0.110;PreAcq=[decimal]0.070;EndAcq=[decimal]0.030
    }
)

function Get-Fade {
    param([decimal]$Start,[decimal]$End,[int]$Period)
    if ($Period -le 5) { return $Start }
    [decimal]$portion = [decimal]($Period - 5) / [decimal]5
    return $Start + (($End - $Start) * $portion)
}

function Get-RevenuePath {
    param([Parameter(Mandatory)]$Scenario)
    $names = @('Sales','Service','Platform','Marketing','Integration','Professional')
    $segments = [ordered]@{}
    foreach ($name in $names) {
        [decimal]$fy28 = $fy27Revenue[$name] * (1 + $Scenario.PreGrowth[$name])
        $segments[$name] = ($fy27Revenue[$name] * $fy27Weight) + ($fy28 * $fy28Weight)
    }
    $path = @()
    for ($period = 1; $period -le 10; $period++) {
        if ($period -gt 1) {
            foreach ($name in $names) {
                [decimal]$growth = Get-Fade $Scenario.PreGrowth[$name] $Scenario.EndGrowth[$name] $period
                $segments[$name] = $segments[$name] * (1 + $growth)
            }
        }
        [decimal]$total = 0
        foreach ($name in $names) { $total += $segments[$name] }
        $path += $total
    }
    return ,$path
}

function Invoke-IndependentValuation {
    param(
        [Parameter(Mandatory)]$Scenario,
        [decimal]$DiscountRate=$baseR,
        [switch]$NoNewBorrowing,
        [switch]$HoldPreFadeRatios,
        [switch]$CorrectTerminalTransition,
        [switch]$UseOutcomeConsistentO4R
    )
    $revenuePath = Get-RevenuePath $Scenario
    [decimal]$returnOnNewCapital = if ($UseOutcomeConsistentO4R -and $Scenario.Id -eq 'O4') {
        $DiscountRate
    } elseif ($Scenario.HasMoat) {
        $Scenario.ReturnOnNewCapital
    } else {
        $DiscountRate
    }
    [decimal]$p10Margin = if ($HoldPreFadeRatios) { $Scenario.PreMargin } else { $Scenario.EndMargin }
    [decimal]$p10Nopat = ($revenuePath[9] * $p10Margin) * (1 - $taxRate)
    [decimal]$p10RequiredNetInvestment = ($terminalGrowth / $returnOnNewCapital) * $p10Nopat

    [decimal]$priorNwc = $openingNwc
    [decimal]$priorContract = $openingContractAsset
    [decimal]$priorInvestedCapital = $openingInvestedCapital
    [decimal]$priorDebt = $debt
    [decimal]$discountFactor = 1
    [decimal]$pvExplicit = 0
    [decimal]$p5NetInvestment = 0
    [decimal]$maxBalanceError = 0
    $rows = @()

    for ($period=1; $period -le 10; $period++) {
        [decimal]$revenue = $revenuePath[$period-1]
        if ($HoldPreFadeRatios) {
            [decimal]$margin=$Scenario.PreMargin;[decimal]$daRatio=$Scenario.PreDa
            [decimal]$capexRatio=$Scenario.PreCapex;[decimal]$nwcRatio=$Scenario.PreNwc
        } else {
            [decimal]$margin=Get-Fade $Scenario.PreMargin $Scenario.EndMargin $period
            [decimal]$daRatio=Get-Fade $Scenario.PreDa $Scenario.EndDa $period
            [decimal]$capexRatio=Get-Fade $Scenario.PreCapex $Scenario.EndCapex $period
            [decimal]$nwcRatio=Get-Fade $Scenario.PreNwc $Scenario.EndNwc $period
        }
        [decimal]$contractRatio=Get-Fade $Scenario.PreContract $Scenario.EndContract $period
        [decimal]$acqRatio=Get-Fade $Scenario.PreAcq $Scenario.EndAcq $period
        [decimal]$operatingIncome=$revenue*$margin
        [decimal]$interest=$priorDebt*$debtInterestRate
        [decimal]$netIncome=($operatingIncome-$interest)*(1-$taxRate)
        [decimal]$da=$revenue*$daRatio
        [decimal]$capex=$revenue*$capexRatio
        [decimal]$nwc=$revenue*$nwcRatio
        [decimal]$wcInvestment=$nwc-$priorNwc
        [decimal]$contractAsset=$revenue*$contractRatio
        [decimal]$contractInvestment=$contractAsset-$priorContract
        [decimal]$acquisitionReinvestment=if($period -eq 1){$brazePeriod1Cash}else{$revenue*$acqRatio}
        [decimal]$rawOtherReinvestment=$contractInvestment+$acquisitionReinvestment
        [decimal]$rawNetInvestment=$capex-$da+$wcInvestment+$rawOtherReinvestment
        if ($period -eq 5) { $p5NetInvestment=$rawNetInvestment }
        if ($CorrectTerminalTransition -and $period -gt 5) {
            [decimal]$transitionPortion=[decimal]($period-5)/[decimal]5
            [decimal]$netInvestment=$p5NetInvestment+(($p10RequiredNetInvestment-$p5NetInvestment)*$transitionPortion)
            [decimal]$otherReinvestment=$rawOtherReinvestment+($netInvestment-$rawNetInvestment)
        } else {
            [decimal]$netInvestment=$rawNetInvestment
            [decimal]$otherReinvestment=$rawOtherReinvestment
        }
        [decimal]$proposedBorrowing=$debtShare*$netInvestment
        [decimal]$netBorrowing=if($NoNewBorrowing -and $proposedBorrowing -gt 0){0}else{$proposedBorrowing}
        if (($priorDebt+$netBorrowing) -lt 0) { $netBorrowing=-$priorDebt }
        [decimal]$endingDebt=$priorDebt+$netBorrowing
        [decimal]$ownerCashFlow=$netIncome+$da-$capex-$wcInvestment-$otherReinvestment+$netBorrowing
        [decimal]$investedCapital=$priorInvestedCapital+$netInvestment
        [decimal]$ownersCapital=$investedCapital-$endingDebt
        [decimal]$balanceCheck=$investedCapital-$endingDebt-$ownersCapital
        [decimal]$absoluteBalanceCheck=if($balanceCheck -lt 0){-$balanceCheck}else{$balanceCheck}
        if ($absoluteBalanceCheck -gt $maxBalanceError) { $maxBalanceError=$absoluteBalanceCheck }
        $discountFactor=$discountFactor/(1+$DiscountRate)
        [decimal]$pv=$ownerCashFlow*$discountFactor
        $pvExplicit+=$pv
        $rows += [pscustomobject]@{Period=$period;Revenue=$revenue;Margin=$margin;OperatingIncome=$operatingIncome
            NetIncome=$netIncome;Da=$da;Capex=$capex;WcInvestment=$wcInvestment;RawOther=$rawOtherReinvestment
            OtherReinvestment=$otherReinvestment;RawNetInvestment=$rawNetInvestment;NetInvestment=$netInvestment
            NetBorrowing=$netBorrowing;OwnerCashFlow=$ownerCashFlow;Pv=$pv;Debt=$endingDebt
            InvestedCapital=$investedCapital;OwnersCapital=$ownersCapital;BalanceCheck=$balanceCheck}
        $priorNwc=$nwc;$priorContract=$contractAsset;$priorInvestedCapital=$investedCapital;$priorDebt=$endingDebt
    }
    $last=$rows[-1]
    [decimal]$p11Revenue=$last.Revenue*(1+$terminalGrowth)
    [decimal]$p11Nopat=($p11Revenue*$p10Margin)*(1-$taxRate)
    [decimal]$p11NetInvestment=($terminalGrowth/$returnOnNewCapital)*$p11Nopat
    [decimal]$p11NetIncome=(($p11Revenue*$p10Margin)-($last.Debt*$debtInterestRate))*(1-$taxRate)
    [decimal]$terminalDebtShare=if($NoNewBorrowing){0}else{$debtShare}
    [decimal]$p11OwnerCashFlow=$p11NetIncome-$p11NetInvestment+($terminalDebtShare*$p11NetInvestment)
    [decimal]$terminalValue=$p11OwnerCashFlow/($DiscountRate-$terminalGrowth)
    [decimal]$pvTerminal=$terminalValue*$discountFactor
    [decimal]$unflooredEquity=$pvExplicit+$pvTerminal+$excessAssets
    [decimal]$flooredEquity=if($unflooredEquity -lt 0){0}else{$unflooredEquity}
    return [pscustomobject]@{PerShare=$flooredEquity/$shares;UnflooredPerShare=$unflooredEquity/$shares
        PvExplicit=$pvExplicit;PvTerminal=$pvTerminal;TerminalValue=$terminalValue;Rows=$rows
        P10RequiredNetInvestment=$p10RequiredNetInvestment;P11NetInvestment=$p11NetInvestment
        ReturnOnNewCapital=$returnOnNewCapital;MaxBalanceError=$maxBalanceError}
}

function F2([decimal]$x){$x.ToString('0.00')}
function F1([decimal]$x){$x.ToString('0.0')}

# ----------------------------- Checks and output ------------------------------
[decimal]$known=100
$known=$known/[decimal]1.10
$known=$known/[decimal]1.10
Write-Output ('CHECK|100 discounted two years at 10%|'+$known.ToString('0.000000')+'|expected 82.644628')

$published=@{O1=[decimal]371.11;O2=[decimal]219.61;O3=[decimal]91.30;O4=[decimal]187.54;O5=[decimal]0}
$old=@{};$transitionOnly=@{};$rateCorrected=@{};$corrected=@{};$sensitivities=@{}
foreach($scenario in $scenarios){
    $old[$scenario.Id]=Invoke-IndependentValuation $scenario -DiscountRate $modelR
    $transitionOnly[$scenario.Id]=Invoke-IndependentValuation $scenario -DiscountRate $modelR -CorrectTerminalTransition
    $rateCorrected[$scenario.Id]=Invoke-IndependentValuation $scenario -CorrectTerminalTransition
    $corrected[$scenario.Id]=Invoke-IndependentValuation $scenario -CorrectTerminalTransition -UseOutcomeConsistentO4R
    $sensitivities[$scenario.Id]=[pscustomobject]@{
        Minus=Invoke-IndependentValuation $scenario -DiscountRate ($baseR-[decimal]0.01) -CorrectTerminalTransition -UseOutcomeConsistentO4R
        Plus=Invoke-IndependentValuation $scenario -DiscountRate ($baseR+[decimal]0.01) -CorrectTerminalTransition -UseOutcomeConsistentO4R
        NoBorrow=Invoke-IndependentValuation $scenario -NoNewBorrowing -CorrectTerminalTransition -UseOutcomeConsistentO4R
        Hold=Invoke-IndependentValuation $scenario -HoldPreFadeRatios -CorrectTerminalTransition -UseOutcomeConsistentO4R
    }
    $oldP10=$old[$scenario.Id].Rows[-1]
    $newP10=$corrected[$scenario.Id].Rows[-1]
    Write-Output ($scenario.Id+'|published '+(F2 $published[$scenario.Id])+'|recomputed old '+(F2 $old[$scenario.Id].PerShare)+
        '|transition only '+(F2 $transitionOnly[$scenario.Id].PerShare)+'|rate corrected '+(F2 $rateCorrected[$scenario.Id].PerShare)+
        '|final '+(F2 $corrected[$scenario.Id].PerShare)+'|old P10 NI '+(F1 $oldP10.NetInvestment)+
        '|old P11 NI '+(F1 $old[$scenario.Id].P11NetInvestment)+'|corrected P10 NI '+(F1 $newP10.NetInvestment)+
        '|final P11 NI '+(F1 $corrected[$scenario.Id].P11NetInvestment)+
        '|balance '+$corrected[$scenario.Id].MaxBalanceError.ToString('0.000000'))
    Write-Output ($scenario.Id+' SENS|-100 '+(F2 $sensitivities[$scenario.Id].Minus.PerShare)+
        '|+100 '+(F2 $sensitivities[$scenario.Id].Plus.PerShare)+'|no borrow '+(F2 $sensitivities[$scenario.Id].NoBorrow.PerShare)+
        '|hold '+(F2 $sensitivities[$scenario.Id].Hold.PerShare))
    Write-Output ($scenario.Id+' FINAL BRIDGE|PV explicit '+(F1 $corrected[$scenario.Id].PvExplicit)+
        '|terminal value '+(F1 $corrected[$scenario.Id].TerminalValue)+'|PV terminal '+(F1 $corrected[$scenario.Id].PvTerminal)+
        '|excess assets '+(F1 $excessAssets)+'|equity '+(F1 ($corrected[$scenario.Id].UnflooredPerShare*$shares)))
    Write-Output ($scenario.Id+' TRANSITION|P|raw NI|corrected NI|corrected other reinvestment|debt|owner CF')
    foreach($row in $corrected[$scenario.Id].Rows | Where-Object {$_.Period -ge 5}){
        Write-Output ($scenario.Id+' TRANSITION|'+$row.Period+'|'+(F1 $row.RawNetInvestment)+'|'+(F1 $row.NetInvestment)+
            '|'+(F1 $row.OtherReinvestment)+'|'+(F1 $row.Debt)+'|'+(F1 $row.OwnerCashFlow))
    }
}

[decimal]$impairmentAssets=$excessAssets+([decimal]0.25*$openingInvestedCapital)
[decimal]$impairmentUnfloored=$impairmentAssets-$debt
[decimal]$impairmentFloored=if($impairmentUnfloored -lt 0){0}else{$impairmentUnfloored}
[decimal]$o5=$impairmentFloored/$shares
[decimal]$oldWeighted=[decimal]0.02*$o5
[decimal]$transitionWeighted=[decimal]0.02*$o5
[decimal]$rateWeighted=[decimal]0.02*$o5
[decimal]$newWeighted=[decimal]0.02*$o5
[decimal]$probabilitySum=[decimal]0.02
foreach($scenario in $scenarios){
    $oldWeighted+=$scenario.Probability*$old[$scenario.Id].PerShare
    $transitionWeighted+=$scenario.Probability*$transitionOnly[$scenario.Id].PerShare
    $rateWeighted+=$scenario.Probability*$rateCorrected[$scenario.Id].PerShare
    $newWeighted+=$scenario.Probability*$corrected[$scenario.Id].PerShare
    $probabilitySum+=$scenario.Probability
}
Write-Output ('TOTAL|probability '+$probabilitySum.ToString('0.00')+'|old weighted '+(F2 $oldWeighted)+
    '|transition weighted '+(F2 $transitionWeighted)+'|rate weighted '+(F2 $rateWeighted)+'|final weighted '+(F2 $newWeighted)+
    '|R1 '+(($transitionWeighted-$oldWeighted).ToString('+0.00;-0.00;0.00'))+
    '|R2 '+(($rateWeighted-$transitionWeighted).ToString('+0.00;-0.00;0.00'))+
    '|R3 '+(($newWeighted-$rateWeighted).ToString('+0.00;-0.00;0.00'))+
    '|total '+(($newWeighted-$oldWeighted).ToString('+0.00;-0.00;0.00')))
