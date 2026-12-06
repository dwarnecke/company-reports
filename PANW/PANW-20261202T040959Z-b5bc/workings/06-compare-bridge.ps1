# Diagnostic only. Money is USD billions and shares are billions.
$ErrorActionPreference = 'Stop'
$refute = Join-Path $PSScriptRoot '06-compare-refute-input.ps1'
$swsExplicitYears = 10
$basicShares = [decimal]'0.821'
$slateRate = [decimal]'0.0494'+[decimal]'0.05'
$slateShares = [decimal]'0.764'
$slateExplicitYears = 10
$morningstarFairValue = [decimal]300
$simplyWallStFairValue = [decimal]'352.95'
$slateFairValue = [decimal]'46.97'
$mchRate = [decimal]'0.095'
$mchYears = 5
$mchMultiple = [decimal]20
$mchNetCash = [decimal]'1.759'
$mchShares = [decimal]'0.823'
$mchFairValue = [decimal]'94.04'

function Get-WeightedValue($cases,[switch]$OmitExcessAssets) {
    $probability = [decimal]0
    $total = [decimal]0
    foreach ($case in $cases) {
        $probability += $case.Probability
        $value = $case.DCF.Value
        if ($OmitExcessAssets -and $case.Id -ne 'E') {
            $value = [Math]::Max([decimal]0,($case.DCF.Raw-$case.ExcessAssets/$case.ShareCount))
        }
        $total += $case.Probability*$value
    }
    if ($probability -ne 1) { throw "Probability sum $probability" }
    return $total
}

function Get-EnterpriseValuePerShare($cases,[decimal]$ExitMultiple=0,[decimal]$NetCash=-1,[decimal]$Shares=0) {
    $value = [decimal]0
    foreach ($case in $cases) {
        if ($case.Id -eq 'E') {
            $value += $case.Probability*$case.DCF.Value
            continue
        }
        $discount = [decimal]1
        $presentCash = [decimal]0
        foreach ($row in $case.DCF.Annual) {
            $unleveredTax = [Math]::Max([decimal]0,($row.EBIT*$case.TaxRate))
            $unleveredCash = $row.NI+$row.Interest+$row.Tax-$unleveredTax-$row.Invest
            $discount *= 1+$case.Rate
            $presentCash += $unleveredCash/$discount
        }
        if ($ExitMultiple -gt 0) {
            $terminalPV = $unleveredCash*$ExitMultiple/$discount
        } else {
            $terminalCash = $case.DCF.TerminalNopat-$case.DCF.TerminalInv
            $terminalPV = $terminalCash/($case.Rate-$case.Growth)/$discount + $case.DCF.PVFiniteShield
        }
        $financialAssets = if ($NetCash -ge 0) { $NetCash } else { $case.ExcessAssets-$case.OpeningDebt }
        $denominator = if ($Shares -gt 0) { $Shares } else { $case.ShareCount }
        $equity = $presentCash+$terminalPV+$financialAssets
        $value += $case.Probability*[Math]::Max([decimal]0,$equity/$denominator)
    }
    return $value
}

function Write-Step($label,[decimal]$before,[decimal]$after) {
    '{0,-53} level={1:F9} effect={2:+0.000000000;-0.000000000;0.000000000}' -f
        $label,$after,($after-$before)
}

if ([decimal]121 / [decimal]'1.10' / [decimal]'1.10' -ne 100) {
    throw 'Discount arithmetic check failed'
}
$base = @(& $refute)
$baseValue = Get-WeightedValue $base
Write-Step 'Refute starting value' $baseValue $baseValue

$enterpriseValue = Get-EnterpriseValuePerShare $base
$noExcessReturn = @(& $refute -PerpetuityReturnEqualsDiscount)
$competitiveValue = Get-EnterpriseValuePerShare $noExcessReturn
Write-Step 'Morningstar enterprise cash-flow convention' $baseValue $enterpriseValue
Write-Step 'Morningstar perpetuity R at same diagnostic rate' $enterpriseValue $competitiveValue
Write-Step 'Morningstar unexplained; not a model step' $competitiveValue $morningstarFairValue

$shortModel = @(& $refute -MaximumExplicitYears $swsExplicitYears)
$shortValue = Get-WeightedValue $shortModel
$shortBasic = $shortValue*$base[0].ShareCount/$basicShares
$shortWithoutExcessAssets = (Get-WeightedValue $shortModel -OmitExcessAssets)*$base[0].ShareCount/$basicShares
Write-Step 'Simply Wall St explicit horizon' $baseValue $shortValue
Write-Step 'Simply Wall St basic shares convention' $shortValue $shortBasic
Write-Step 'Simply Wall St omit separate excess asset add-on' $shortBasic $shortWithoutExcessAssets
Write-Step 'Simply Wall St residual to published fair value' $shortWithoutExcessAssets $simplyWallStFairValue

$slateModel = @(& $refute -DiagnosticRate $slateRate)
$slateValue = Get-WeightedValue $slateModel
$slateShortModel = @(& $refute -DiagnosticRate $slateRate -MaximumExplicitYears $slateExplicitYears)
$slateShort = Get-WeightedValue $slateShortModel
$slateEnterprise = Get-EnterpriseValuePerShare $slateShortModel
$slateTerminalModel = @(& $refute -DiagnosticRate $slateRate -MaximumExplicitYears $slateExplicitYears -PerpetuityReturnEqualsDiscount)
$slateCompetitive = Get-EnterpriseValuePerShare $slateTerminalModel
$slateOldShares = $slateCompetitive*$base[0].ShareCount/$slateShares
Write-Step 'Slate Finch published discount rate' $baseValue $slateValue
Write-Step 'Slate Finch explicit horizon' $slateValue $slateShort
Write-Step 'Slate Finch enterprise cash-flow convention' $slateShort $slateEnterprise
Write-Step 'Slate Finch zero-value new terminal growth' $slateEnterprise $slateCompetitive
Write-Step 'Slate Finch displayed FY26 share denominator proxy' $slateCompetitive $slateOldShares
Write-Step 'Slate Finch residual to published fair value' $slateOldShares $slateFairValue

$mchRateModel = @(& $refute -DiagnosticRate $mchRate)
$mchRateValue = Get-EnterpriseValuePerShare $mchRateModel
$mchShortModel = @(& $refute -DiagnosticRate $mchRate -MaximumExplicitYears $mchYears)
$mchShortValue = Get-EnterpriseValuePerShare $mchShortModel
$mchExitValue = Get-EnterpriseValuePerShare $mchShortModel -ExitMultiple $mchMultiple
$mchCashValue = Get-EnterpriseValuePerShare $mchShortModel -ExitMultiple $mchMultiple -NetCash $mchNetCash
$mchShareValue = Get-EnterpriseValuePerShare $mchShortModel -ExitMultiple $mchMultiple -NetCash $mchNetCash -Shares $mchShares
Write-Step 'MCH enterprise cash-flow convention' $baseValue $enterpriseValue
Write-Step 'MCH published WACC' $enterpriseValue $mchRateValue
Write-Step 'MCH explicit horizon' $mchRateValue $mchShortValue
Write-Step 'MCH 20x final-year FCFF' $mchShortValue $mchExitValue
Write-Step 'MCH quoted net cash' $mchExitValue $mchCashValue
Write-Step 'MCH quoted shares' $mchCashValue $mchShareValue
Write-Step 'MCH residual to published fair value' $mchShareValue $mchFairValue
