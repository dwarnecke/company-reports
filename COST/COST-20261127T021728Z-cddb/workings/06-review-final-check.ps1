# COST review-stage independent recomputation of the refute-corrected outcomes.
# Uses the recorded driver arrays but a separately implemented cash-flow engine.
# Units are USD millions except per-share amounts and explicit rates.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ---------- Review inputs ----------
[decimal]$expectedO1 = 402.090450
[decimal]$expectedO2 = 319.477149
[decimal]$expectedO3 = 128.134456
[decimal]$expectedO4 = 0
[decimal]$expectedWeighted = 299.585878
[decimal]$tolerance = 0.000001

# The earlier script is loaded only for its recorded driver arrays and common
# inputs. None of its valuation functions or result objects are used below.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

# Small [decimal] repeated-multiplication control.
[decimal]$control = 1
foreach ($period in 1..2) { $control *= [decimal]1.10 }
if ($control -ne [decimal]1.21) { throw 'Known decimal control failed.' }

function Get-ReviewP1Growth {
    param([decimal]$FirstFiscalGrowth,[decimal]$SecondFiscalGrowth,[decimal]$FiledQ1Weight)
    return ((1 + $FirstFiscalGrowth) * (1 + ($FiledQ1Weight * $SecondFiscalGrowth))) - 1
}

function Get-Absolute([decimal]$Value) {
    if ($Value -lt 0) { return -$Value }
    return $Value
}

function Invoke-ReviewValuation {
    param(
        [Parameter(Mandatory)]$Case,
        [decimal]$ReviewDiscountRate=$r,
        [decimal]$ReviewBorrowingFraction=$L,
        [bool]$HoldPreFadeRatios=$false,
        [bool]$SeasonalP1=$true,
        [bool]$IncludeOtherReinvestment=$true
    )

    [decimal]$terminalReturn = if ($Case.Moat) { [decimal]$Case.R } else { $ReviewDiscountRate }
    [decimal]$usRevenue=$baseUS
    [decimal]$canadaRevenue=$baseCanada
    [decimal]$internationalRevenue=$baseInternational
    [decimal]$priorNWC=$openingNWC
    [decimal]$priorOtherOperatingAssets=2697+4133-2606-1643
    [decimal]$openingFinancialDebt=$openingDebt
    [decimal]$discountFactor=1
    [decimal]$onePeriodFactor=1/(1+$ReviewDiscountRate)
    [decimal]$presentValueExplicit=0
    [decimal]$maximumEquityIdentityError=0
    $reviewRows=@()

    for($i=0;$i -lt 10;$i++) {
        $ratioIndex=if($HoldPreFadeRatios -and $i -ge 5){4}else{$i}

        [decimal]$usGrowth=if($SeasonalP1 -and $i -eq 0){Get-ReviewP1Growth $Case.FY27US $Case.FY28US $q1USWeight}else{[decimal]$Case.USGrowth[$i]}
        [decimal]$canadaGrowth=if($SeasonalP1 -and $i -eq 0){Get-ReviewP1Growth $Case.FY27Canada $Case.FY28Canada $q1CanadaWeight}else{[decimal]$Case.CanadaGrowth[$i]}
        [decimal]$internationalGrowth=if($SeasonalP1 -and $i -eq 0){Get-ReviewP1Growth $Case.FY27International $Case.FY28International $q1InternationalWeight}else{[decimal]$Case.InternationalGrowth[$i]}

        $usRevenue*=1+$usGrowth
        $canadaRevenue*=1+$canadaGrowth
        $internationalRevenue*=1+$internationalGrowth
        [decimal]$revenue=$usRevenue+$canadaRevenue+$internationalRevenue

        [decimal]$ebit=$revenue*[decimal]$Case.OpMargin[$ratioIndex]
        [decimal]$interest=$openingFinancialDebt*[decimal]$Case.DebtRate[$i]
        [decimal]$netIncome=($ebit+($operatingCash*$cashYield)-$interest)*(1-$taxRate)
        [decimal]$da=$revenue*[decimal]$Case.DARatio[$ratioIndex]
        [decimal]$capex=$revenue*[decimal]$Case.CapexRatio[$ratioIndex]

        [decimal]$nwc=($revenue*$receivablesRatio)+($revenue*[decimal]$Case.InventoryRatio[$ratioIndex])+($revenue*$otherCurrentAssetRatio)-($revenue*[decimal]$Case.APRatio[$ratioIndex])-($revenue*$salaryRatio)-($revenue*$rewardRatio)-($revenue*$deferredFeeRatio)-($revenue*$otherCurrentOperatingLiabilityRatio)
        [decimal]$workingCapitalInvestment=$nwc-$priorNWC
        [decimal]$otherOperatingAssets=($revenue*$operatingLeaseAssetRatio)+($revenue*$otherLongTermAssetRatio)-($revenue*$operatingLeaseLiabilityRatio)-($revenue*$otherLongTermOperatingLiabilityRatio)
        [decimal]$otherReinvestment=if($IncludeOtherReinvestment){$otherOperatingAssets-$priorOtherOperatingAssets}else{0}
        [decimal]$netInvestment=$capex-$da+$workingCapitalInvestment+$otherReinvestment
        [decimal]$netBorrowing=$ReviewBorrowingFraction*$netInvestment
        [decimal]$ownerCashFlow=$netIncome-$netInvestment+$netBorrowing
        [decimal]$endingFinancialDebt=$openingFinancialDebt+$netBorrowing

        # Independent algebra check against the expanded owner-cash-flow form.
        [decimal]$expandedOwnerCashFlow=$netIncome+$da-$capex-$workingCapitalInvestment-$otherReinvestment+$netBorrowing
        [decimal]$identityError=Get-Absolute ($ownerCashFlow-$expandedOwnerCashFlow)
        if($identityError -gt $maximumEquityIdentityError){$maximumEquityIdentityError=$identityError}

        $discountFactor*=$onePeriodFactor
        [decimal]$presentValue=$ownerCashFlow*$discountFactor
        $presentValueExplicit+=$presentValue
        $reviewRows += [pscustomobject]@{
            Period=$i+1; Revenue=$revenue; NetIncome=$netIncome; NetInvestment=$netInvestment;
            OtherReinvestment=$otherReinvestment; NetBorrowing=$netBorrowing; OwnerCashFlow=$ownerCashFlow;
            PresentValue=$presentValue; EndingDebt=$endingFinancialDebt
        }

        $priorNWC=$nwc
        $priorOtherOperatingAssets=$otherOperatingAssets
        $openingFinancialDebt=$endingFinancialDebt
    }

    $period10=$reviewRows[9]
    [decimal]$period11Revenue=[decimal]$period10.Revenue*(1+[decimal]$Case.g)
    [decimal]$terminalMargin=if($HoldPreFadeRatios){[decimal]$Case.OpMargin[4]}else{[decimal]$Case.OpMargin[9]}
    [decimal]$period11EBIT=$period11Revenue*$terminalMargin
    [decimal]$period11NOPAT=$period11EBIT*(1-$taxRate)
    [decimal]$period11NetIncome=($period11EBIT+($operatingCash*$cashYield)-([decimal]$period10.EndingDebt*[decimal]$Case.DebtRate[9]))*(1-$taxRate)
    [decimal]$period11Investment=([decimal]$Case.g/$terminalReturn)*$period11NOPAT
    [decimal]$period11Borrowing=$ReviewBorrowingFraction*$period11Investment
    [decimal]$period11OwnerCashFlow=$period11NetIncome-$period11Investment+$period11Borrowing
    [decimal]$terminalValue=$period11OwnerCashFlow/($ReviewDiscountRate-[decimal]$Case.g)
    [decimal]$presentValueTerminal=$terminalValue*$discountFactor
    [decimal]$equityValue=$presentValueExplicit+$presentValueTerminal+$excessAssets
    [decimal]$perShare=$equityValue/$shares

    return [pscustomobject]@{
        Rows=$reviewRows; PVExplicit=$presentValueExplicit; PVTerminal=$presentValueTerminal;
        EquityValue=$equityValue; PerShare=$perShare; TerminalInvestment=$period11Investment;
        TerminalReturn=$terminalReturn; MaxIdentityError=$maximumEquityIdentityError
    }
}

# ---------- Baseline and source-derived correction controls ----------
[decimal]$reviewUSWeight=48569/219823
[decimal]$reviewCanadaWeight=9073/40561
[decimal]$reviewInternationalWeight=9665/42770
[decimal]$reviewNetOtherOperatingAssets=2697+4133-2606-1643
[decimal]$reviewOtherOperatingRatio=$reviewNetOtherOperatingAssets/303154
Write-Output (("SOURCE CONTROLS: Q1 weights US={0:P6}, Canada={1:P6}, International={2:P6}; net other operating assets={3:N3}; ratio={4:P6}") -f $reviewUSWeight,$reviewCanadaWeight,$reviewInternationalWeight,$reviewNetOtherOperatingAssets,$reviewOtherOperatingRatio)

$expectedValues=@{O1=$expectedO1;O2=$expectedO2;O3=$expectedO3}
$reviewResults=@{}
[decimal]$reviewProbabilitySum=0
[decimal]$reviewWeightedFullPrecision=0
[decimal]$reviewWeightedPrinted=0
[decimal]$reviewR1Effect=0
[decimal]$reviewR2Effect=0

foreach($case in $cases){
    $beforeFindings=Invoke-ReviewValuation -Case $case -SeasonalP1 $false -IncludeOtherReinvestment $false
    $afterR1=Invoke-ReviewValuation -Case $case -SeasonalP1 $true -IncludeOtherReinvestment $false
    $base=Invoke-ReviewValuation -Case $case
    [decimal]$minusRate=$r-0.01
    [decimal]$plusRate=$r+0.01
    $minus=Invoke-ReviewValuation -Case $case -ReviewDiscountRate $minusRate
    $plus=Invoke-ReviewValuation -Case $case -ReviewDiscountRate $plusRate
    $noBorrow=Invoke-ReviewValuation -Case $case -ReviewBorrowingFraction 0
    $held=Invoke-ReviewValuation -Case $case -HoldPreFadeRatios $true
    $reviewResults[$case.Id]=[pscustomobject]@{Base=$base;Minus=$minus;Plus=$plus;NoBorrow=$noBorrow;Held=$held}

    [decimal]$difference=$base.PerShare-[decimal]$expectedValues[$case.Id]
    if((Get-Absolute $difference) -gt $tolerance){throw ("{0} does not reproduce the corrected value." -f $case.Id)}
    if($base.MaxIdentityError -gt $tolerance){throw ("{0} owner-cash-flow identity failed." -f $case.Id)}

    $reviewProbabilitySum+=[decimal]$case.Probability
    $reviewWeightedFullPrecision+=[decimal]$case.Probability*[decimal]$base.PerShare
    $reviewR1Effect+=[decimal]$case.Probability*([decimal]$afterR1.PerShare-[decimal]$beforeFindings.PerShare)
    $reviewR2Effect+=[decimal]$case.Probability*([decimal]$base.PerShare-[decimal]$afterR1.PerShare)
    [decimal]$printedValue=[decimal]::Round([decimal]$base.PerShare,2,[MidpointRounding]::AwayFromZero)
    $reviewWeightedPrinted+=[decimal]$case.Probability*$printedValue
    Write-Output (("{0}: reviewed={1:N6}; earlier={2:N6}; difference={3:N9}; explicit PV={4:N3}; terminal PV={5:N3}; terminal investment={6:N3}; sensitivities={7:N2}/{8:N2}/{9:N2}/{10:N2}") -f $case.Id,$base.PerShare,$expectedValues[$case.Id],$difference,$base.PVExplicit,$base.PVTerminal,$base.TerminalInvestment,$minus.PerShare,$plus.PerShare,$noBorrow.PerShare,$held.PerShare)
}

# O4 was not changed but is rechecked for final-table completeness.
[decimal]$o4GrossReview=(21301-13300)+(3959*[decimal]0.90)+(19324*[decimal]0.65)+(1998*[decimal]0.25)+(35633*[decimal]0.60)+(2697*0)+(4133*[decimal]0.20)
[decimal]$o4UnflooredReview=($o4GrossReview*([decimal]1.00-[decimal]0.10))-53242
[decimal]$o4PerShareReview=$o4UnflooredReview/$shares
[decimal]$o4FlooredReview=if($o4PerShareReview -gt 0){$o4PerShareReview}else{0}
$reviewProbabilitySum+=[decimal]0.05
$reviewWeightedFullPrecision+=[decimal]0.05*$o4FlooredReview
$reviewWeightedPrinted+=[decimal]0.05*$expectedO4

if((Get-Absolute ($reviewProbabilitySum-1)) -gt [decimal]0.000000001){throw 'Probability sum failed.'}
if((Get-Absolute ($reviewWeightedFullPrecision-$expectedWeighted)) -gt $tolerance){throw 'Full-precision weighted value failed.'}
if((Get-Absolute ($reviewR1Effect-[decimal]-0.626504)) -gt [decimal]0.000001){throw 'R1 effect failed.'}
if((Get-Absolute ($reviewR2Effect-[decimal]-2.160275)) -gt [decimal]0.000002){throw 'R2 effect failed.'}

Write-Output (("O4: gross={0:N3}; unfloored/share={1:N6}; floored/share={2:N2}") -f $o4GrossReview,$o4PerShareReview,$o4FlooredReview)
Write-Output (("APPLIED FINDINGS: R1 weighted effect={0:N6}; R2 weighted effect={1:N6}; combined={2:N6}; C1 model effect=0.000000") -f $reviewR1Effect,$reviewR2Effect,($reviewR1Effect+$reviewR2Effect))
Write-Output (("FINAL CHECKS: probability sum={0:N12}; full-precision weighted={1:N6}; printed-table weighted={2:N6}; printed-table rounded={3:N2}") -f $reviewProbabilitySum,$reviewWeightedFullPrecision,$reviewWeightedPrinted,$reviewWeightedPrinted)
[string]$jsonControl='[{"name":"Flywheel Extension","probability":0.30,"fair_value":402.09},{"name":"Durable Maturity","probability":0.50,"fair_value":319.48},{"name":"Moat Erosion","probability":0.15,"fair_value":128.13},{"name":"Franchise Shock","probability":0.05,"fair_value":0.00}]'
$parsedJson=$jsonControl | ConvertFrom-Json
if($parsedJson.Count -ne 4){throw 'JSON outcome count failed.'}
$expectedJsonNames=@('Flywheel Extension','Durable Maturity','Moat Erosion','Franchise Shock')
$expectedJsonProbabilities=[decimal[]]@(0.30,0.50,0.15,0.05)
$expectedJsonValues=[decimal[]]@(402.09,319.48,128.13,0.00)
for($jsonIndex=0;$jsonIndex -lt 4;$jsonIndex++){
    [string[]]$propertyNames=$parsedJson[$jsonIndex].PSObject.Properties.Name
    if(($propertyNames -join ',') -ne 'name,probability,fair_value'){throw 'JSON fields failed.'}
    if($parsedJson[$jsonIndex].name -ne $expectedJsonNames[$jsonIndex]){throw 'JSON name failed.'}
    if([decimal]$parsedJson[$jsonIndex].probability -ne $expectedJsonProbabilities[$jsonIndex]){throw 'JSON probability failed.'}
    if([decimal]$parsedJson[$jsonIndex].fair_value -ne $expectedJsonValues[$jsonIndex]){throw 'JSON value failed.'}
}
Write-Output ("JSON CONTROL: parsed successfully; {0}" -f $jsonControl)
