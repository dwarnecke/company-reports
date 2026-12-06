# Compare-stage diagnostics for Quantinuum (QNT).
# Units: USD millions except rates, shares and per-share values.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Outside-view and date-rebasing inputs.
[decimal]$consensusFy26Revenue = 32.87
[decimal]$consensusFy27Revenue = 66.89
[decimal]$consensusFy28Revenue = 275.70
[decimal]$consensusQ4Fy26Revenue = 10.58
[decimal]$consensusQ4Fy27Revenue = 22.87
[decimal]$consensusFy26NetIncome = -896.20
[decimal]$consensusFy27NetIncome = -704.50
[decimal]$consensusFy28NetIncome = -613.10
[decimal]$consensusQ4Fy26NetIncome = -201.70
[decimal]$consensusQ4Fy27NetIncome = -172.10
[decimal]$consensusFy27Ebit = -460.10
[decimal]$consensusFy28Ebit = -380.70
[decimal]$consensusQ4Fy26Ebit = -104.30
[decimal]$consensusQ4Fy27Ebit = -117.00
[decimal]$periodOneQ4Fraction = 35.0 / 92.0
[decimal]$periodOneFy27Fraction = 330.0 / 365.0
[decimal]$periodTwoQ4Fraction = 35.0 / 92.0
[decimal]$periodTwoFy28Fraction = 331.0 / 366.0

# Primary-guidance correction. These are deliberately derived from management's
# ">100%" FY2027 growth guide over the $31m-$34m FY2026 range, not consensus.
[decimal]$correctedO2Fy27Service = 49.0
[decimal]$correctedO3Fy27Service = 58.0

[decimal]$miraeShares = 265.30
[decimal]$miraeCashAndInvestments = 2338.00
[decimal]$miraeTerminalGrowth = 0.030
[decimal[]]$miraeRatePath = @(0.171,0.171,0.171,0.161,0.151,0.141,0.139,0.137,0.135,0.133)
[decimal]$morganRate = 0.151
[decimal]$morganRevenueMultiple = 12.0
[int]$morganHorizon = 4

# Known decimal check.
[decimal]$known = [decimal]3.00 / [decimal]4.00
if ($known -ne [decimal]0.75) { throw 'Decimal arithmetic check failed.' }

# Reuse the refute-stage schedules and corrected policy inputs without its display output.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

# Preserve the refute result, apply the compare finding to the two going-concern
# schedules that had no outcome-specific reason to miss management's FY2027 guide,
# and recompute under the unchanged refute policies.
$refuteCorrected = $corrected
[decimal]$refuteWeighted = $correctedWeighted
$o2Case = $cases | Where-Object Id -eq 'O2'
$o3CaseInput = $cases | Where-Object Id -eq 'O3'
$o2Case.Service[0] += ($correctedO2Fy27Service - [decimal]48.0) * $fy27Fraction
$o3CaseInput.Service[0] += ($correctedO3Fy27Service - [decimal]50.0) * $fy27Fraction
$corrected=@(); $compareSensitivity=@(); [decimal]$correctedWeighted=0
foreach($case in $cases) {
    $value=Get-Value $case $r $r $correctedShares $true $false $true
    $corrected+=$value
    $correctedWeighted+=$case.Probability*$value.PerShare
    if($case.Id -in @('O2','O3')){
        $compareSensitivity += [pscustomobject]@{
            Id=$case.Id
            Minus=(Get-Value $case ($r-.01) ($r-.01) $correctedShares $true $false $true).PerShare
            Plus=(Get-Value $case ($r+.01) ($r+.01) $correctedShares $true $false $true).PerShare
            NoBorrow=(Get-Value $case $r $r $correctedShares $false $false $true).PerShare
            Frozen=(Get-Value $case $r $r $correctedShares $true $true $true).PerShare
        }
    }
}

function Get-PathDf {
    param([decimal[]]$Rates,[int]$Period)
    [decimal]$compound = 1
    for ($i=0; $i -lt $Period; $i++) { $compound *= (1 + $Rates[$i]) }
    return 1 / $compound
}

function Get-CompareValue {
    param(
        $Case,
        [decimal[]]$Rates,
        [decimal]$TerminalRate,
        [decimal]$TerminalGrowth,
        [decimal]$ShareCount,
        [decimal]$OutsideAssets,
        [bool]$Borrowing
    )
    [decimal]$debt=$openingDebt; [decimal]$nwc=$openingNwc; [decimal]$taxPool=$openingTaxBenefit; [decimal]$pv=0
    $rows=@()
    for($i=0;$i-lt10;$i++) {
        [decimal]$revenue=$Case.Service[$i]+$Case.Hardware[$i]
        [decimal]$gp=$Case.Service[$i]*$Case.Sgm[$i]+$Case.Hardware[$i]*$Case.Hgm[$i]
        [decimal]$ebit=$gp-$Case.Rnd[$i]-$Case.Sales[$i]-$Case.Gna[$i]-$Case.Sbc[$i]-$Case.Da[$i]
        [decimal]$interest=$debt*$debtRate; [decimal]$pretax=$ebit-$interest; [decimal]$tax=0
        if($pretax -gt 0) {
            [decimal]$grossTax=$pretax*$terminalTaxRate
            [decimal]$usableTaxBenefit=Get-Min $taxPool $grossTax
            if($usableTaxBenefit -gt 0) {
                [decimal]$lossOffset=$pretax
                if($pretax -gt $ukLossAllowance){$lossOffset=$ukLossAllowance+($pretax-$ukLossAllowance)*.50}
                [decimal]$maxShelter=$lossOffset*$terminalTaxRate
                $usableTaxBenefit=Get-Min $usableTaxBenefit $maxShelter
            }
            $tax=$grossTax-$usableTaxBenefit; $taxPool-=$usableTaxBenefit
        } else { $taxPool+=(-$pretax)*$terminalTaxRate }
        [decimal]$ni=$pretax-$tax; [decimal]$targetNwc=$revenue*$Case.Nwc[$i]
        [decimal]$wc=$targetNwc-$nwc; $nwc=$targetNwc
        [decimal]$netInvestment=$Case.Capex[$i]-$Case.Da[$i]+$wc+$Case.Other[$i]
        [decimal]$borrow=0; if($Borrowing){$borrow=$L*$netInvestment}; if($debt+$borrow-lt0){$borrow=-$debt}; $debt+=$borrow
        [decimal]$ocf=$ni+$Case.Da[$i]-$Case.Capex[$i]-$wc-$Case.Other[$i]+$borrow
        $pv += $ocf*(Get-PathDf $Rates ($i+1))
        $rows += [pscustomobject]@{P=$i+1;Revenue=$revenue;Ebit=$ebit;NI=$ni;OCF=$ocf;Debt=$debt}
    }
    $last=$rows[-1]; [decimal]$margin=$last.Ebit/$last.Revenue
    [decimal]$rev11=$last.Revenue*(1+$TerminalGrowth); [decimal]$ebit11=$rev11*$margin
    [decimal]$nopat11=$ebit11*(1-$terminalTaxRate); [decimal]$ni11=($ebit11-$debt*$debtRate)*(1-$terminalTaxRate)
    [decimal]$netInv11=($TerminalGrowth/$TerminalRate)*$nopat11
    [decimal]$borrow11=0; if($Borrowing){$borrow11=$L*$netInv11}
    [decimal]$ocf11=$ni11-$netInv11+$borrow11; [decimal]$tv=$ocf11/($TerminalRate-$TerminalGrowth)
    [decimal]$equity=$pv+$tv*(Get-PathDf $Rates 10)+$OutsideAssets
    if($equity-lt0){$equity=0}
    return [pscustomobject]@{PerShare=$equity/$ShareCount;Rows=$rows;Equity=$equity}
}

function Get-WeightedCompareValue {
    param(
        [decimal[]]$Rates,
        [decimal]$TerminalRate,
        [Nullable[decimal]]$GrowthOverride,
        [decimal]$ShareCount,
        [decimal]$OutsideAssets,
        [bool]$Borrowing
    )
    [decimal]$weighted=0
    foreach($case in $cases) {
        [decimal]$growth=$case.G
        if($null-ne$GrowthOverride){$growth=[decimal]$GrowthOverride}
        $value=Get-CompareValue $case $Rates $TerminalRate $growth $ShareCount $OutsideAssets $Borrowing
        $weighted += $case.Probability*$value.PerShare
    }
    return $weighted
}

function Get-MultipleBridgeValue {
    param([decimal]$Rate,[decimal]$Multiple,[int]$Horizon)
    [decimal[]]$rates=@(); for($i=0;$i-lt10;$i++){$rates+=$Rate}
    [decimal]$weighted=0
    foreach($case in $cases) {
        # Get the corrected operating cash flows at the outside discount rate, then
        # replace the continuing-value convention with an EV/revenue multiple.
        $v=Get-CompareValue $case $rates $Rate $case.G $correctedShares $excessCash $true
        [decimal]$pvInterim=0
        for($i=0;$i-lt$Horizon;$i++){$pvInterim+=$v.Rows[$i].OCF*(Get-PathDf $rates ($i+1))}
        [decimal]$terminalEv=$Multiple*$v.Rows[$Horizon-1].Revenue
        [decimal]$terminalEquity=$terminalEv-$v.Rows[$Horizon-1].Debt
        [decimal]$equity=$pvInterim+$terminalEquity*(Get-PathDf $rates $Horizon)+$excessCash
        if($equity-lt0){$equity=0}
        $weighted+=$case.Probability*($equity/$correctedShares)
    }
    return $weighted
}

# Consensus periods rebased to Nov. 26 year-ends.
[decimal]$consensusP1Revenue=$consensusQ4Fy26Revenue*$periodOneQ4Fraction+$consensusFy27Revenue*$periodOneFy27Fraction
[decimal]$consensusP1Ni=$consensusQ4Fy26NetIncome*$periodOneQ4Fraction+$consensusFy27NetIncome*$periodOneFy27Fraction
[decimal]$consensusP2Revenue=$consensusQ4Fy27Revenue*$periodTwoQ4Fraction+$consensusFy28Revenue*$periodTwoFy28Fraction
[decimal]$consensusP2Ni=$consensusQ4Fy27NetIncome*$periodTwoQ4Fraction+$consensusFy28NetIncome*$periodTwoFy28Fraction
[decimal]$consensusP1Ebit=$consensusQ4Fy26Ebit*$periodOneQ4Fraction+$consensusFy27Ebit*$periodOneFy27Fraction
[decimal]$consensusP2Ebit=$consensusQ4Fy27Ebit*$periodTwoQ4Fraction+$consensusFy28Ebit*$periodTwoFy28Fraction

[decimal]$goingConcernProbability=0
[decimal]$weightedP1Revenue=0; [decimal]$weightedP1Ni=0; [decimal]$weightedP2Revenue=0; [decimal]$weightedP2Ni=0
foreach($case in $cases){
    $v=$corrected|Where-Object Id -eq $case.Id
    $goingConcernProbability+=$case.Probability
    $weightedP1Revenue+=$case.Probability*$v.Rows[0].Revenue
    $weightedP1Ni+=$case.Probability*$v.Rows[0].NI
    $weightedP2Revenue+=$case.Probability*$v.Rows[1].Revenue
    $weightedP2Ni+=$case.Probability*$v.Rows[1].NI
}
$weightedP1Revenue/=$goingConcernProbability; $weightedP1Ni/=$goingConcernProbability
$weightedP2Revenue/=$goingConcernProbability; $weightedP2Ni/=$goingConcernProbability
$o3=$corrected|Where-Object Id -eq 'O3'
[decimal]$o3P1Margin=$o3.Rows[0].NI/$o3.Rows[0].Revenue
[decimal]$o3P2Margin=$o3.Rows[1].NI/$o3.Rows[1].Revenue
[decimal]$gapP1=$consensusP1Ni-$o3.Rows[0].NI
[decimal]$gapP2=$consensusP2Ni-$o3.Rows[1].NI
[decimal]$scaleP1=($consensusP1Revenue-$o3.Rows[0].Revenue)*$o3P1Margin
[decimal]$scaleP2=($consensusP2Revenue-$o3.Rows[1].Revenue)*$o3P2Margin
[decimal]$basisP1=($consensusP1Ni-$consensusP1Ebit)-($o3.Rows[0].NI-$o3.Rows[0].Ebit)
[decimal]$basisP2=($consensusP2Ni-$consensusP2Ebit)-($o3.Rows[1].NI-$o3.Rows[1].Ebit)
[decimal]$marginP1=$gapP1-$basisP1-$scaleP1
[decimal]$marginP2=$gapP2-$basisP2-$scaleP2

# Bridge sequences. Each row changes one convention from the immediately prior row.
[decimal[]]$baseRates=@(); for($i=0;$i-lt10;$i++){$baseRates+=$r}
[decimal]$bridgeBase=$correctedWeighted
[decimal]$miraeSharesStep=Get-WeightedCompareValue $baseRates $r $null $miraeShares $excessCash $true
[decimal]$miraeAssetsStep=Get-WeightedCompareValue $baseRates $r $null $miraeShares $miraeCashAndInvestments $true
[decimal]$miraeFinancingStep=Get-WeightedCompareValue $baseRates $r $null $miraeShares $miraeCashAndInvestments $false
[decimal]$miraeRatesStep=Get-WeightedCompareValue $miraeRatePath $miraeRatePath[-1] $null $miraeShares $miraeCashAndInvestments $false
[decimal]$miraeGrowthStep=Get-WeightedCompareValue $miraeRatePath $miraeRatePath[-1] $miraeTerminalGrowth $miraeShares $miraeCashAndInvestments $false
[decimal[]]$morganRates=@(); for($i=0;$i-lt10;$i++){$morganRates+=$morganRate}
[decimal]$morganRateStep=Get-WeightedCompareValue $morganRates $morganRate $null $correctedShares $excessCash $true
[decimal]$morganMultipleStep=Get-MultipleBridgeValue $morganRate $morganRevenueMultiple $morganHorizon

Write-Output ('Known decimal check: {0:N2}' -f $known)
Write-Output ('Consensus P1 revenue ${0:N3}m, NI ${1:N3}m, EPS ${2:N3}; P2 revenue ${3:N3}m, NI ${4:N3}m, EPS ${5:N3}' -f $consensusP1Revenue,$consensusP1Ni,($consensusP1Ni/$correctedShares),$consensusP2Revenue,$consensusP2Ni,($consensusP2Ni/$correctedShares))
Write-Output ('Conditional probability-weighted model P1 revenue ${0:N3}m, NI ${1:N3}m, EPS ${2:N3}; P2 revenue ${3:N3}m, NI ${4:N3}m, EPS ${5:N3}' -f $weightedP1Revenue,$weightedP1Ni,($weightedP1Ni/$correctedShares),$weightedP2Revenue,$weightedP2Ni,($weightedP2Ni/$correctedShares))
Write-Output ('O3 P1 revenue ${0:N3}m, NI ${1:N3}m, EPS ${2:N3}; P2 revenue ${3:N3}m, NI ${4:N3}m, EPS ${5:N3}' -f $o3.Rows[0].Revenue,$o3.Rows[0].NI,($o3.Rows[0].NI/$correctedShares),$o3.Rows[1].Revenue,$o3.Rows[1].NI,($o3.Rows[1].NI/$correctedShares))
Write-Output ('Gaps: P1 total ${0:N3}m = basis ${1:N3}m + scale ${2:N3}m + margin ${3:N3}m; P2 total ${4:N3}m = basis ${5:N3}m + scale ${6:N3}m + margin ${7:N3}m' -f $gapP1,$basisP1,$scaleP1,$marginP1,$gapP2,$basisP2,$scaleP2,$marginP2)
Write-Output ('Applied C1 weighted value: before ${0:N6}, after ${1:N6}, effect {2:+0.000000;-0.000000;0.000000}' -f $refuteWeighted,$correctedWeighted,($correctedWeighted-$refuteWeighted))
foreach($id in @('O2','O3')){
    $before=$refuteCorrected|Where-Object Id -eq $id; $after=$corrected|Where-Object Id -eq $id
    Write-Output ('C1 {0}: value before ${1:N6}, after ${2:N6}; P1 revenue before ${3:N3}m, after ${4:N3}m' -f $id,$before.PerShare,$after.PerShare,$before.Rows[0].Revenue,$after.Rows[0].Revenue)
}
foreach($s in $compareSensitivity){Write-Output ('Changed sensitivity {0}: -100bp ${1:N4}; +100bp ${2:N4}; no borrowing ${3:N4}; frozen ${4:N4}' -f $s.Id,$s.Minus,$s.Plus,$s.NoBorrow,$s.Frozen)}
Write-Output ('Mirae bridge: base ${0:N4}; shares ${1:N4} ({2:+0.0000;-0.0000;0.0000}); assets ${3:N4} ({4:+0.0000;-0.0000;0.0000}); no borrowing ${5:N4} ({6:+0.0000;-0.0000;0.0000}); rate path ${7:N4} ({8:+0.0000;-0.0000;0.0000}); g=3% ${9:N4} ({10:+0.0000;-0.0000;0.0000})' -f $bridgeBase,$miraeSharesStep,($miraeSharesStep-$bridgeBase),$miraeAssetsStep,($miraeAssetsStep-$miraeSharesStep),$miraeFinancingStep,($miraeFinancingStep-$miraeAssetsStep),$miraeRatesStep,($miraeRatesStep-$miraeFinancingStep),$miraeGrowthStep,($miraeGrowthStep-$miraeRatesStep))
Write-Output ('Morgan bridge: base ${0:N4}; r=15.1% ${1:N4} ({2:+0.0000;-0.0000;0.0000}); P4 12x revenue multiple with model drivers ${3:N4} ({4:+0.0000;-0.0000;0.0000})' -f $bridgeBase,$morganRateStep,($morganRateStep-$bridgeBase),$morganMultipleStep,($morganMultipleStep-$morganRateStep))
