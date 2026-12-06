$ErrorActionPreference = 'Stop'

# All monetary values are $ billions except share counts and per-share values.
# model-calcs.ps1 regenerates all ten annual schedules from the disclosed drivers.
. .\model-calcs.ps1 | Out-Null

$known = [decimal]9 * [decimal]11
Write-Output "KNOWN|9x11=$known"

$reviewR = [decimal]0.0919
$reviewG = [decimal]0.0300
$originalOpeningOther = [decimal]0.383253
$vendorAdvance = [decimal]0.028003
$correctedOpeningOther = $originalOpeningOther - $vendorAdvance
$cover = [decimal]295.656689
$awards = [decimal]9.319315
$options = [decimal]4.979585
$optionStrike = [decimal]15.44
$zeroPrincipal = [decimal]2.500000
$zeroConversionPrice = [decimal]194.97
$greenPrincipal = [decimal]0.022771
$greenConversionPrice = [decimal]20.84
$greenShares = ([decimal]22.771 * [decimal]47.9795) / [decimal]1000
$fixedSharesNoGreen = $cover + $awards
$fixedSharesWithGreen = $fixedSharesNoGreen + $greenShares
$o1DilutedShares = $fixedSharesWithGreen + $options

function Get-ReviewPv {
    param([decimal]$Amount, [int]$Period, [decimal]$Rate)
    $factor = [decimal]1
    if ($Period -gt 0) {
        1..$Period | ForEach-Object { $factor = $factor * ([decimal]1 + $Rate) }
    }
    return $Amount / $factor
}

# Re-derive the valuation-date excess assets from the filing balances and elapsed stub.
$q4GuideMid = (([decimal]4.4 + [decimal]4.6) / [decimal]2) - [decimal]3.052256
$stubRevenue = $q4GuideMid * [decimal]27 / [decimal]92
$ttmOwnerMargin = [decimal]0.063840 / [decimal]3.829939
$stubOwnerCash = $stubRevenue * $ttmOwnerMargin
$reviewExcessAssets = ([decimal]2.486702 + $stubOwnerCash - [decimal]0.500) - [decimal]0.184995 - [decimal]0.002950
Write-Output ("BASELINE|OriginalOther={0:F6}|VendorAdvance={1:F6}|CorrectedOther={2:F6}|Q4GuideMid={3:F6}|StubRevenue={4:F6}|StubOwnerCash={5:F9}|ExcessAssets={6:F9}" -f $originalOpeningOther,$vendorAdvance,$correctedOpeningOther,$q4GuideMid,$stubRevenue,$stubOwnerCash,$reviewExcessAssets)
Write-Output ("CLAIM_INPUTS|FixedSharesNoGreen={0:F6}|GreenShares={1:F6}|FixedSharesWithGreen={2:F6}|O1DilutedShares={3:F6}|OptionExerciseCash={4:F9}|ZeroDebt={5:F6}|GreenDebt={6:F6}" -f $fixedSharesNoGreen,$greenShares,$fixedSharesWithGreen,$o1DilutedShares,(($options*$optionStrike)/[decimal]1000),$zeroPrincipal,$greenPrincipal)

function Get-ReviewClaimValue {
    param([string]$Id, [decimal]$PreClaimEquity)
    if (($Id -eq 'O4') -or ($PreClaimEquity -le [decimal]0)) { return [decimal]0 }
    if ($Id -eq 'O1') {
        # Green notes convert; 0% notes remain debt.
        $equityAfterDebt = $PreClaimEquity - $zeroPrincipal
        $fixedShares = $cover + $awards + $greenShares
    } else {
        # Both note issues remain debt in O2 and O3.
        $equityAfterDebt = $PreClaimEquity - $zeroPrincipal - $greenPrincipal
        $fixedShares = $cover + $awards
    }
    if ($equityAfterDebt -le [decimal]0) { return [decimal]0 }
    $withoutOptions = ($equityAfterDebt * [decimal]1000) / $fixedShares
    if ($withoutOptions -gt $optionStrike) {
        return (($equityAfterDebt * [decimal]1000) + ($options * $optionStrike)) / ($fixedShares + $options)
    }
    return $withoutOptions
}

function Get-ReviewOutcome {
    param($Outcome)
    $id = $Outcome.Summary.Id
    $stagePvOriginal = [decimal]0
    $stagePvCorrected = [decimal]0
    $maxBridgeDifference = [decimal]0
    $maxRollDifference = [decimal]0
    $priorNwc = [decimal]0.913876
    $priorPpe = [decimal]0.539726
    $priorOther = $correctedOpeningOther

    foreach ($row in $Outcome.Rows) {
        $originalBridge = $row.NetIncomeCommon + $row.DA - $row.Capex - $row.WorkingCapitalInvestment - $row.OtherReinvestment
        $originalDifference = $originalBridge - $row.OwnerCash
        if ($originalDifference -lt [decimal]0) { $originalDifference = -$originalDifference }
        if ($originalDifference -gt $maxBridgeDifference) { $maxBridgeDifference = $originalDifference }

        $correctedOtherReinvestment = $row.OtherCapital - $priorOther
        $correctedOwnerCash = $row.NetIncomeCommon + $row.DA - $row.Capex - ($row.Nwc - $priorNwc) - $correctedOtherReinvestment
        $stagePvOriginal += Get-ReviewPv -Amount $row.OwnerCash -Period $row.T -Rate $reviewR
        $stagePvCorrected += Get-ReviewPv -Amount $correctedOwnerCash -Period $row.T -Rate $reviewR

        $nwcDiff = ($row.Nwc - $priorNwc) - $row.WorkingCapitalInvestment
        if ($nwcDiff -lt [decimal]0) { $nwcDiff = -$nwcDiff }
        $ppeDiff = ($priorPpe + $row.Capex - $row.DA) - $row.Ppe
        if ($ppeDiff -lt [decimal]0) { $ppeDiff = -$ppeDiff }
        foreach ($d in @($nwcDiff,$ppeDiff)) { if ($d -gt $maxRollDifference) { $maxRollDifference = $d } }

        $priorNwc = $row.Nwc
        $priorPpe = $row.Ppe
        $priorOther = $row.OtherCapital
    }

    $last = $Outcome.Rows[9]
    $terminalNi = $last.NetIncomeCommon * ([decimal]1 + $reviewG)
    $p10Nopat = $last.OperatingIncome * ([decimal]1 - $last.TaxRate)
    if (($id -eq 'O1') -or ($id -eq 'O3')) {
        $terminalReinvestment = $p10Nopat * $reviewG / $reviewR
        $terminalRule = 'RONIC capped at r'
    } else {
        $terminalReinvestment = $last.InvestedCapital * $reviewG
        $terminalRule = 'Schedule invested-capital roll'
    }
    $terminalOwnerCash = $terminalNi - $terminalReinvestment
    $terminalValue = $terminalOwnerCash / ($reviewR - $reviewG)
    $terminalPv = Get-ReviewPv -Amount $terminalValue -Period 10 -Rate $reviewR
    $preClaimEquity = $stagePvCorrected + $terminalPv + $reviewExcessAssets
    $perShare = Get-ReviewClaimValue -Id $id -PreClaimEquity $preClaimEquity

    $originalEquity = $Outcome.Summary.Equity
    $claimsOnly = Get-ReviewClaimValue -Id $id -PreClaimEquity $originalEquity
    if (($id -eq 'O1') -or ($id -eq 'O3')) {
        $terminalDelta = $terminalPv - $Outcome.Summary.TerminalPv
    } else { $terminalDelta = [decimal]0 }
    $afterTerminal = Get-ReviewClaimValue -Id $id -PreClaimEquity ($originalEquity + $terminalDelta)

    $testGreen = if ($id -eq 'O1') { $perShare -gt $greenConversionPrice } else { $perShare -le $greenConversionPrice }
    $testZero = $perShare -le $zeroConversionPrice
    $testOptions = if ($id -eq 'O1') { $perShare -gt $optionStrike } else { $perShare -le $optionStrike }

    Write-Host ("REVIEW|{0}|StageOriginal={1:F9}|StageCorrected={2:F9}|VendorPvEffect={3:F9}|P10NOPAT={4:F9}|TerminalNI={5:F9}|TerminalReinvestment={6:F9}|TerminalOwnerCash={7:F9}|TV={8:F9}|TVPV={9:F9}|Excess={10:F9}|PreClaimEquity={11:F9}|Final={12:F9}|BridgeMax={13:F12}|RollMax={14:F12}|TerminalRule={15}" -f $id,$stagePvOriginal,$stagePvCorrected,($stagePvCorrected-$stagePvOriginal),$p10Nopat,$terminalNi,$terminalReinvestment,$terminalOwnerCash,$terminalValue,$terminalPv,$reviewExcessAssets,$preClaimEquity,$perShare,$maxBridgeDifference,$maxRollDifference,$terminalRule)
    Write-Host ("CHANGE_CHECK|{0}|Modeled={1:F9}|ClaimsOnly={2:F9}|ClaimsEffect={3:F9}|AfterTerminal={4:F9}|TerminalEffect={5:F9}|Final={6:F9}|VendorEffect={7:F9}|TotalEffect={8:F9}" -f $id,$Outcome.Summary.PerShare,$claimsOnly,($claimsOnly-$Outcome.Summary.PerShare),$afterTerminal,($afterTerminal-$claimsOnly),$perShare,($perShare-$afterTerminal),($perShare-$Outcome.Summary.PerShare))
    Write-Host ("CLAIM_TEST|{0}|GreenRule={1}|ZeroDebtRule={2}|OptionRule={3}|Final={4:F9}" -f $id,[int]$testGreen,[int]$testZero,[int]$testOptions,$perShare)

    return [pscustomobject]@{ Id=$id; Probability=$Outcome.Summary.Probability; Value=$perShare; Modeled=$Outcome.Summary.PerShare; PreClaimEquity=$preClaimEquity; StagePv=$stagePvCorrected; TerminalPv=$terminalPv; TerminalValue=$terminalValue; TerminalOwnerCash=$terminalOwnerCash; TerminalReinvestment=$terminalReinvestment; P10Nopat=$p10Nopat }
}

$reviewed = @()
foreach ($outcome in @($o1,$o2,$o3)) { $reviewed += Get-ReviewOutcome -Outcome $outcome }

$o4Value = [decimal]0
$probabilitySum = [decimal]0.32 + [decimal]0.47 + [decimal]0.17 + [decimal]0.04
$weightedFull = [decimal]0
foreach ($x in $reviewed) { $weightedFull += $x.Probability * $x.Value }
$weightedFull += [decimal]0.04 * $o4Value
$weightedRoundedInputs = ([decimal]0.32 * [decimal]61.87) + ([decimal]0.47 * [decimal]6.77) + ([decimal]0.17 * [decimal]1.60) + ([decimal]0.04 * [decimal]0)
Write-Output ("FINAL_CHECK|ProbabilitySum={0:F12}|WeightedFull={1:F12}|WeightedRoundedInputs={2:F12}|WeightedFullToCent={3:F2}|WeightedRoundedToCent={4:F2}" -f $probabilitySum,$weightedFull,$weightedRoundedInputs,$weightedFull,$weightedRoundedInputs)

$expected = @{ O1=[decimal]61.865185212; O2=[decimal]6.768417474; O3=[decimal]1.595989260 }
foreach ($x in $reviewed) {
    Write-Output ("PRIOR_COMPARE|{0}|Earlier={1:F9}|Review={2:F9}|Difference={3:F12}" -f $x.Id,$expected[$x.Id],$x.Value,($x.Value-$expected[$x.Id]))
}

# Verify the refute-stage weighted change from the original model to the final model.
$originalWeighted = ([decimal]0.32 * $o1.Summary.PerShare) + ([decimal]0.47 * $o2.Summary.PerShare) + ([decimal]0.17 * $o3.Summary.PerShare) + ([decimal]0.04 * [decimal]0)
Write-Output ("CHANGELOG_TOTAL|Original={0:F12}|Final={1:F12}|Effect={2:F12}" -f $originalWeighted,$weightedFull,($weightedFull-$originalWeighted))
