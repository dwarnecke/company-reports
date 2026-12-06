# Independent re-derivation of the Intuit model and refute-stage corrections.
# USD millions except shares and per-share values. No values are imported from 03-model-dcf.ps1.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Required decimal check.
[decimal]$known = [decimal]1
$known *= [decimal]'1.10'
$known *= [decimal]'1.10'
if ($known -ne [decimal]'1.2100') { throw 'Decimal discount test failed.' }

# Discount, tax, and valuation inputs.
[decimal]$treasury = [decimal]'0.0492'
[decimal]$erp = [decimal]'0.0441'
[decimal]$r = $treasury + $erp
[decimal]$g = [decimal]'0.0350'
[decimal]$taxRate = [decimal]'0.24'
[decimal]$shares = [decimal]'265.015'
[decimal]$startingDebt = [decimal]'5952'

# Independently reconstructed TTM statement and cash-flow inputs.
[decimal]$ttmRevenue = [decimal]21448 + [decimal]4354 - [decimal]3885
[decimal]$ttmOperatingIncome = [decimal]5884 + [decimal]868 - [decimal]534
[decimal]$ttmNetIncome = [decimal]4566 + [decimal]695 - [decimal]446
[decimal]$ttmDepreciation = [decimal]187 + [decimal]47 - [decimal]44
[decimal]$ttmAmortization = [decimal]659 + [decimal]165 - [decimal]165
[decimal]$ttmDa = $ttmDepreciation + $ttmAmortization
[decimal]$ttmCapex = [decimal]175 + [decimal]75 - [decimal]38
[decimal]$ttmSbc = [decimal]2056 + [decimal]495 - [decimal]543
[decimal]$ttmOperatingAssetLiabilityCashContribution = -[decimal]4 - [decimal]349 + [decimal]636
[decimal]$ttmWorkingCapitalInvestment = -$ttmOperatingAssetLiabilityCashContribution
[decimal]$ttmAcquisitions = [decimal]0 + [decimal]126 - [decimal]0
[decimal]$fy26LoanInvestment = [decimal]6755 - [decimal]2210 - [decimal]4253
[decimal]$q1Fy27LoanInvestment = [decimal]1798 - [decimal]781 - [decimal]1048
[decimal]$q1Fy26LoanInvestment = [decimal]1297 - [decimal]213 - [decimal]876
[decimal]$ttmLoanInvestment = $fy26LoanInvestment + $q1Fy27LoanInvestment - $q1Fy26LoanInvestment

if ($ttmRevenue -ne [decimal]21917 -or $ttmOperatingIncome -ne [decimal]6218 -or $ttmNetIncome -ne [decimal]4815) { throw 'TTM income reconstruction failed.' }
if ($ttmDa -ne [decimal]849 -or $ttmCapex -ne [decimal]212 -or $ttmSbc -ne [decimal]2008 -or $ttmWorkingCapitalInvestment -ne -[decimal]283 -or $ttmAcquisitions -ne [decimal]126 -or $ttmLoanInvestment -ne [decimal]53) { throw 'TTM reinvestment reconstruction failed.' }

# Excess assets and invested capital, independently rebuilt.
[decimal]$continuingTtmRevenue = $ttmRevenue - [decimal]1269
[decimal]$minimumOperatingCash = $continuingTtmRevenue * [decimal]'0.05'
[decimal]$existingCashInvestments = [decimal]5321 + [decimal]371
[decimal]$existingExcess = $existingCashInvestments - $minimumOperatingCash
[decimal]$mailchimpNetValue = [decimal]3500
[decimal]$excessAssets = $existingExcess + $mailchimpNetValue
[decimal]$latestInvestedCapital = $startingDebt + [decimal]18235 - $existingExcess
[decimal]$L = $startingDebt / $latestInvestedCapital
[decimal]$postSaleOpeningCapital = $latestInvestedCapital - $mailchimpNetValue

# First-period guidance bridge.
[decimal]$fy27Gbs = ([decimal]13068 + [decimal]13158) / [decimal]2
[decimal]$fy27Consumer = ([decimal]8757 + [decimal]8941) / [decimal]2
[decimal]$fy27Mailchimp = ([decimal]1256 + [decimal]1266) / [decimal]2
[decimal]$remainingFy27Weight = [decimal]249 / [decimal]365
[decimal]$earlyFy28Weight = [decimal]116 / [decimal]365
[decimal]$p1Mailchimp = $fy27Mailchimp * ([decimal]2 / [decimal]12)

$cases = [ordered]@{
    A = [ordered]@{
        Name='Agentic control'; Probability=[decimal]'0.30'; HasMoat=$true; R=[decimal]'0.18'; Interest=[decimal]'0.05'; L=$L; Override=$false; P1GbsGrowth=[decimal]'0.14'; P1ConsumerGrowth=[decimal]'0.09'
        Gbs=[decimal[]]@('0.13','0.12','0.11','0.10','0.09','0.08','0.07','0.06','0.052'); Consumer=[decimal[]]@('0.09','0.085','0.08','0.075','0.07','0.065','0.06','0.052','0.045')
        Margin=[decimal[]]@('0.31','0.32','0.33','0.34','0.345','0.345','0.343','0.342','0.341','0.34'); DA=[decimal[]]@('0.03','0.029','0.028','0.027','0.026','0.025','0.024','0.023','0.022','0.02'); Capex=[decimal[]]@('0.015','0.016','0.016','0.016','0.016','0.015','0.015','0.014','0.014','0.013'); WC=[decimal[]]@('0.05','0.05','0.05','0.05','0.05','0.05','0.05','0.05','0.05','0.05'); Other=[decimal[]]@('0.015','0.015','0.015','0.015','0.015','0.014','0.013','0.012','0.011','0.01')
    }
    B = [ordered]@{
        Name='Workflow incumbent'; Probability=[decimal]'0.40'; HasMoat=$true; R=[decimal]'0.14'; Interest=[decimal]'0.05'; L=$L; Override=$false; P1GbsGrowth=[decimal]'0.10'; P1ConsumerGrowth=[decimal]'0.04'
        Gbs=[decimal[]]@('0.09','0.085','0.08','0.075','0.07','0.065','0.06','0.053','0.045'); Consumer=[decimal[]]@('0.04','0.04','0.04','0.038','0.038','0.037','0.036','0.035','0.035')
        Margin=[decimal[]]@('0.305','0.31','0.312','0.313','0.313','0.312','0.311','0.31','0.305','0.30'); DA=[decimal[]]@('0.03','0.029','0.028','0.027','0.026','0.025','0.024','0.023','0.022','0.02'); Capex=[decimal[]]@('0.013','0.013','0.014','0.014','0.014','0.014','0.0135','0.013','0.0125','0.012'); WC=[decimal[]]@('0.05','0.05','0.05','0.05','0.05','0.05','0.05','0.05','0.05','0.05'); Other=[decimal[]]@('0.01','0.01','0.01','0.01','0.01','0.009','0.0085','0.008','0.0075','0.007')
    }
    C = [ordered]@{
        Name='Open unbundling'; Probability=[decimal]'0.25'; HasMoat=$false; R=$r; Interest=[decimal]'0.05'; L=$L; Override=$false; P1GbsGrowth=[decimal]'0.05'; P1ConsumerGrowth=-[decimal]'0.02'
        Gbs=[decimal[]]@('0.02','0.01','0','0.01','0.02','0.025','0.03','0.03','0.03'); Consumer=[decimal[]]@('-0.04','-0.05','-0.04','-0.02','0','0.01','0.02','0.02','0.02')
        Margin=[decimal[]]@('0.27','0.25','0.23','0.21','0.19','0.185','0.19','0.193','0.197','0.20'); DA=[decimal[]]@('0.03','0.029','0.028','0.027','0.026','0.025','0.024','0.023','0.022','0.02'); Capex=[decimal[]]@('0.012','0.011','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01'); WC=[decimal[]]@('0.05','0.05','0.05','0.05','0.05','0.05','0.05','0.05','0.05','0.05'); Other=[decimal[]]@('0.008','0.008','0.008','0.008','0.008','0.007','0.0065','0.006','0.0055','0.005')
    }
    D = [ordered]@{
        Name='Trust rupture'; Probability=[decimal]'0.04'; HasMoat=$false; R=$r; Interest=[decimal]'0.065'; L=[decimal]0; Override=$true; P1Gbs=[decimal]11500; P1Consumer=[decimal]7500; P1GbsGrowth=[decimal]0; P1ConsumerGrowth=[decimal]0
        Gbs=[decimal[]]@('-0.15','-0.05','0','0.02','0.03','0.03','0.03','0.03','0.03'); Consumer=[decimal[]]@('-0.20','-0.08','-0.02','0.01','0.02','0.025','0.025','0.025','0.025')
        Margin=[decimal[]]@('0.10','0.05','0.08','0.11','0.13','0.14','0.145','0.15','0.15','0.15'); DA=[decimal[]]@('0.03','0.03','0.029','0.028','0.027','0.026','0.025','0.024','0.022','0.02'); Capex=[decimal[]]@('0.01','0.008','0.008','0.009','0.01','0.01','0.01','0.01','0.01','0.01'); WC=[decimal[]]@('0.10','0.10','0.10','0.10','0.10','0.09','0.08','0.07','0.06','0.05'); Other=[decimal[]]@('0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005')
    }
}

function Clone-Decimals([decimal[]]$values) {
    [decimal[]]$answer = @()
    foreach ($value in $values) { $answer += [decimal]$value }
    return $answer
}

function Invoke-IndependentValuation {
    param($Case,[decimal]$Rate,[bool]$NoBorrowing=$false,[bool]$HoldPreFade=$false,[bool]$ConvergeTerminalReinvestment=$false)

    [decimal[]]$margin = Clone-Decimals $Case.Margin
    [decimal[]]$daRatio = Clone-Decimals $Case.DA
    [decimal[]]$capexRatio = Clone-Decimals $Case.Capex
    [decimal[]]$wcRatio = Clone-Decimals $Case.WC
    [decimal[]]$otherRatio = Clone-Decimals $Case.Other
    if ($HoldPreFade) {
        for ($i=5; $i -lt 10; $i++) {
            $margin[$i]=$margin[4]; $daRatio[$i]=$daRatio[4]; $capexRatio[$i]=$capexRatio[4]; $wcRatio[$i]=$wcRatio[4]
        }
    }

    [decimal[]]$gbs=@(0,0,0,0,0,0,0,0,0,0)
    [decimal[]]$consumer=@(0,0,0,0,0,0,0,0,0,0)
    [decimal[]]$mailchimp=@(0,0,0,0,0,0,0,0,0,0)
    if ($Case.Override) { $gbs[0]=$Case.P1Gbs; $consumer[0]=$Case.P1Consumer }
    else {
        $gbs[0]=$fy27Gbs*($remainingFy27Weight+$earlyFy28Weight*([decimal]1+$Case.P1GbsGrowth))
        $consumer[0]=$fy27Consumer*($remainingFy27Weight+$earlyFy28Weight*([decimal]1+$Case.P1ConsumerGrowth))
    }
    $mailchimp[0]=$p1Mailchimp
    for ($i=1; $i -lt 10; $i++) {
        $gbs[$i]=$gbs[$i-1]*([decimal]1+$Case.Gbs[$i-1]); $consumer[$i]=$consumer[$i-1]*([decimal]1+$Case.Consumer[$i-1])
    }

    [decimal[]]$revenue=@(0,0,0,0,0,0,0,0,0,0)
    [decimal[]]$wcTarget=@(0,0,0,0,0,0,0,0,0,0)
    [decimal[]]$baseNetInvestment=@(0,0,0,0,0,0,0,0,0,0)
    [decimal]$priorWc=$minimumOperatingCash
    for ($i=0; $i -lt 10; $i++) {
        $revenue[$i]=$gbs[$i]+$consumer[$i]+$mailchimp[$i]
        $wcTarget[$i]=$revenue[$i]*$wcRatio[$i]
        [decimal]$wcInvestment=$wcTarget[$i]-$priorWc
        $baseNetInvestment[$i]=$revenue[$i]*$capexRatio[$i]-$revenue[$i]*$daRatio[$i]+$wcInvestment+$revenue[$i]*$otherRatio[$i]
        $priorWc=$wcTarget[$i]
    }

    [decimal]$terminalR = if ($Case.HasMoat) { [decimal]$Case.R } else { $Rate }
    [decimal]$p10TargetNetInvestment=($g/$terminalR)*($revenue[9]*$margin[9]*([decimal]1-$taxRate))

    [decimal]$debt=$startingDebt
    [decimal]$capital=$postSaleOpeningCapital
    [decimal]$operatingEquity=$capital-$debt
    [decimal]$df=[decimal]1
    [decimal]$pvForecast=[decimal]0
    $rows=@()
    for ($i=0; $i -lt 10; $i++) {
        [decimal]$ebit=$revenue[$i]*$margin[$i]
        [decimal]$interest=$debt*$Case.Interest
        [decimal]$pretax=$ebit-$interest
        [decimal]$tax=if($pretax -gt [decimal]0){$pretax*$taxRate}else{[decimal]0}
        [decimal]$ni=$pretax-$tax
        [decimal]$netInvestment=$baseNetInvestment[$i]
        [decimal]$incrementalConvergence=[decimal]0
        if ($ConvergeTerminalReinvestment -and $i -ge 5) {
            [decimal]$fraction=[decimal]($i-4)/[decimal]5
            [decimal]$desired=$baseNetInvestment[4]+$fraction*($p10TargetNetInvestment-$baseNetInvestment[4])
            $incrementalConvergence=$desired-$netInvestment
            $netInvestment=$desired
        }
        [decimal]$loanShare=if($NoBorrowing){[decimal]0}else{[decimal]$Case.L}
        [decimal]$netBorrowing=$loanShare*$netInvestment
        [decimal]$ownerCf=$ni-$netInvestment+$netBorrowing
        $debt+=$netBorrowing
        $capital+=$netInvestment
        $operatingEquity+=$netInvestment-$netBorrowing
        [decimal]$check=$capital-($debt+$operatingEquity)
        [decimal]$absCheck=if($check -lt 0){-$check}else{$check}
        if($absCheck -gt [decimal]'0.000001'){throw 'Independent balance sheet failed.'}
        $df*=([decimal]1+$Rate)
        [decimal]$pv=$ownerCf/$df
        $pvForecast+=$pv
        $rows += [pscustomobject]@{Period=$i+1;Revenue=$revenue[$i];EBIT=$ebit;NetIncome=$ni;BaseNetInvestment=$baseNetInvestment[$i];IncrementalConvergence=$incrementalConvergence;NetInvestment=$netInvestment;NetBorrowing=$netBorrowing;OwnerCashFlow=$ownerCf;PV=$pv;Debt=$debt;Capital=$capital;Equity=$operatingEquity;BalanceCheck=$check}
    }

    [decimal]$revenue11=$revenue[9]*([decimal]1+$g)
    [decimal]$ebit11=$revenue11*$margin[9]
    [decimal]$interest11=$debt*$Case.Interest
    [decimal]$pretax11=$ebit11-$interest11
    [decimal]$ni11=if($pretax11 -gt 0){$pretax11*([decimal]1-$taxRate)}else{$pretax11}
    [decimal]$nopat11=$ebit11*([decimal]1-$taxRate)
    [decimal]$netInvestment11=($g/$terminalR)*$nopat11
    [decimal]$loanShare11=if($NoBorrowing){[decimal]0}else{[decimal]$Case.L}
    [decimal]$netBorrowing11=$loanShare11*$netInvestment11
    [decimal]$ownerCf11=$ni11-$netInvestment11+$netBorrowing11
    [decimal]$tv=$ownerCf11/($Rate-$g)
    [decimal]$pvTv=$tv/$df
    [decimal]$equityValue=$pvForecast+$pvTv+$excessAssets
    [decimal]$perShare=$equityValue/$shares
    if($perShare -lt 0){$perShare=0}
    return [pscustomobject]@{Rows=$rows;P10Target=$p10TargetNetInvestment;P11NetInvestment=$netInvestment11;PVForecast=$pvForecast;PVTerminal=$pvTv;EquityValue=$equityValue;PerShare=$perShare;TerminalR=$terminalR}
}

# Model values copied only for comparison after independent recalculation.
$reportedValues=[ordered]@{A=[decimal]'499.40';B=[decimal]'373.02';C=[decimal]'184.08';D=[decimal]'86.81';E=[decimal]'0.00'}
$reportedSensitivities=[ordered]@{
    A=@('599.07','428.88','479.21','504.84'); B=@('440.96','324.71','355.32','383.18'); C=@('205.61','167.60','173.21','180.55'); D=@('93.58','81.12','86.81','79.37')
}

$originalRecomputed=[ordered]@{}
$corrected=[ordered]@{}
$correctedSensitivity=[ordered]@{}
[decimal]$weightedBefore=[decimal]0
[decimal]$weightedAfter=[decimal]0
foreach($key in $cases.Keys){
    $case=$cases[$key]
    $originalRecomputed[$key]=Invoke-IndependentValuation $case $r
    $corrected[$key]=Invoke-IndependentValuation $case $r -ConvergeTerminalReinvestment $true
    $correctedSensitivity[$key]=[pscustomobject]@{
        Minus100=(Invoke-IndependentValuation $case ($r-[decimal]'0.01') -ConvergeTerminalReinvestment $true).PerShare
        Plus100=(Invoke-IndependentValuation $case ($r+[decimal]'0.01') -ConvergeTerminalReinvestment $true).PerShare
        NoBorrow=(Invoke-IndependentValuation $case $r -NoBorrowing $true -ConvergeTerminalReinvestment $true).PerShare
        Hold=(Invoke-IndependentValuation $case $r -HoldPreFade $true -ConvergeTerminalReinvestment $true).PerShare
    }
    $weightedBefore+=$case.Probability*$originalRecomputed[$key].PerShare
    $weightedAfter+=$case.Probability*$corrected[$key].PerShare
}

# Outcome E: the model used carrying debt as a creditor claim. Face principal is the correct claim.
[decimal]$recoveryProceeds=[decimal]'11157.6'
[decimal]$modelRecoveryClaims=[decimal]'13347.0'
[decimal]$correctedRecoveryClaims=$modelRecoveryClaims+([decimal]6000-[decimal]5952)
[decimal]$modelUnflooredRecovery=($recoveryProceeds-$modelRecoveryClaims)/$shares
[decimal]$correctedUnflooredRecovery=($recoveryProceeds-$correctedRecoveryClaims)/$shares
[decimal]$correctedRecoveryValue=[decimal]0

# Probability check.
[decimal]$probabilitySum=[decimal]'0.01'
foreach($case in $cases.Values){$probabilitySum+=$case.Probability}
if($probabilitySum -ne [decimal]1){throw 'Probabilities do not sum to one.'}

Write-Output ('Known discount check: {0:N4}; r: {1:P4}; probability sum: {2:N2}' -f $known,$r,$probabilitySum)
Write-Output ('TTM check: revenue {0:N1}; EBIT {1:N1}; NI {2:N1}; D&A {3:N1}; capex {4:N1}; WC investment {5:N1}; SBC {6:N1}; acquisitions {7:N1}; loans {8:N1}' -f $ttmRevenue,$ttmOperatingIncome,$ttmNetIncome,$ttmDa,$ttmCapex,$ttmWorkingCapitalInvestment,$ttmSbc,$ttmAcquisitions,$ttmLoanInvestment)
Write-Output ('Excess assets {0:N1}; invested capital {1:N1}; L {2:P4}' -f $excessAssets,$latestInvestedCapital,$L)
Write-Output ''
Write-Output 'INDEPENDENT RECOMPUTATION AND CORRECTED VALUES'
foreach($key in $cases.Keys){
    $old=$originalRecomputed[$key];$new=$corrected[$key]
    Write-Output ('{0}: reported {1:N2}; independently recomputed {2:N2}; corrected {3:N2}; P10 old net investment {4:N1}; P10 steady-state target {5:N1}; P11 required {6:N1}' -f $key,$reportedValues[$key],$old.PerShare,$new.PerShare,$old.Rows[9].NetInvestment,$new.P10Target,$new.P11NetInvestment)
}
Write-Output ('E: reported/floored 0.00; old unfloored {0:N2}; corrected claims {1:N1}; corrected unfloored {2:N2}; corrected/floored 0.00' -f $modelUnflooredRecovery,$correctedRecoveryClaims,$correctedUnflooredRecovery)
Write-Output ('Weighted value before {0:N2}; after {1:N2}; signed change {2:N2}' -f $weightedBefore,$weightedAfter,($weightedAfter-$weightedBefore))
Write-Output ''
Write-Output 'CORRECTED SENSITIVITIES'
foreach($key in $cases.Keys){$s=$correctedSensitivity[$key];Write-Output ('{0}: minus100 {1:N2}; plus100 {2:N2}; no borrowing {3:N2}; hold P5 ratios {4:N2}' -f $key,$s.Minus100,$s.Plus100,$s.NoBorrow,$s.Hold)}
Write-Output 'E: 0.00; 0.00; 0.00; 0.00'
