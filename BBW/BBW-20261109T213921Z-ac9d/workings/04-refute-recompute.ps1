# BBW refute-stage independent recomputation
# Monetary amounts are USD millions; per-share amounts are USD.
# Reported inputs appear first. Forecast drivers are imported from the model-stage
# assumption register, but every cash flow, discount factor and value is rebuilt here.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$Value) {
    return [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture)
}

function Sum-D([object[]]$Values) {
    [decimal]$sum = D '0'
    foreach ($value in $Values) { $sum += [decimal]$value }
    return $sum
}

function Abs-D([decimal]$Value) {
    if ($Value -lt 0) { return -$Value }
    return $Value
}

# Known-value decimal test.
$decimalTest = (D '0.1') + (D '0.2')
if ($decimalTest -ne (D '0.3')) { throw 'Decimal arithmetic test failed.' }

# Filing inputs: FY2025, H1 FY2026, H1 FY2025.
$baselineInputs = [ordered]@{
    Revenue = @((D '529.832'), (D '240.561'), (D '252.642'))
    GrossProfit = @((D '295.629'), (D '142.361'), (D '144.498'))
    PretaxIncome = @((D '67.227'), (D '35.511'), (D '34.949'))
    NetIncome = @((D '52.203'), (D '27.059'), (D '27.686'))
    DA = @((D '14.952'), (D '8.114'), (D '7.368'))
    Capex = @((D '25.545'), (D '15.421'), (D '6.328'))
    SBC = @((D '2.930'), (D '-0.189'), (D '1.172'))
    OtherReinvestment = @((D '0.272'), (D '0.066'), (D '0.000'))
    NetBorrowing = @((D '0.000'), (D '0.000'), (D '0.000'))
}

# Cash-flow-statement cash contributions; investment is the negative of each sum.
$wcFY = @((D '-11.317'),(D '-5.433'),(D '3.340'),(D '8.021'),(D '-0.698'),(D '-0.586'),(D '1.147'))
$wcCurrent = @((D '0.881'),(D '5.066'),(D '-1.730'),(D '-9.813'),(D '-0.399'),(D '-1.482'),(D '-1.399'))
$wcPrior = @((D '-11.240'),(D '2.928'),(D '2.950'),(D '3.657'),(D '-0.481'),(D '-1.513'),(D '-0.083'))

# Segment inputs. The stage-3 figures are retained to isolate the transcription
# effect; the corrected figures reproduce the filings exactly.
$initialDTC = D '471.742'
$stage3Commercial = D '41.524'
$stage3Franchise = D '4.485'
$correctCommercial = (D '38.750') + (D '19.034') - (D '16.251')
$correctFranchise = (D '5.126') + (D '1.517') - (D '2.167')

# Valuation constants.
$shares = D '12.330489'
$oldTreasury = D '0.0486'
$newTreasury = D '0.0488'
$erp = D '0.0441'
$oldRate = $oldTreasury + $erp
$newRate = $newTreasury + $erp
$g = D '0.0200'
$initialNWC = D '60.429'
$initialPPE = D '79.058'
$initialOther = D '5.506'
$operatingCash = D '15.000'
$initialIC = $initialNWC + $initialPPE + $initialOther + $operatingCash
$inflation = D '0.0200'
$q2Revenue = D '115.291'
$q2NetIncome = D '8.760'
$q2MaxInventoryRefundPretax = D '2.800'
$q2TaxRateJudgment = D '0.2400'
$q2ReportedNetMargin = $q2NetIncome / $q2Revenue
$q2LowerBoundNetMargin = ($q2NetIncome - ($q2MaxInventoryRefundPretax * ((D '1') - $q2TaxRateJudgment))) / $q2Revenue

# Import only the stage-3 driver vectors/probabilities and retain the modeled
# results for comparison. This does not reuse stage-3 cash flows or valuations.
. .\03-model-dcf.ps1 | Out-Null
$drivers = $outcomes
$reportedModels = $models
$reportedWeighted = $weightedValue

function Invoke-IndependentDCF(
    [decimal]$StartingCommercial,
    [decimal]$StartingFranchise,
    [decimal]$Rate
) {
    $result = @()
    foreach ($o in $drivers) {
        [decimal]$dtc = $initialDTC
        [decimal]$commercial = $StartingCommercial
        [decimal]$franchise = $StartingFranchise
        [decimal]$nwc = $initialNWC
        [decimal]$ppe = $initialPPE
        [decimal]$other = $initialOther
        [decimal]$priorIC = $initialIC
        [decimal]$discountFactor = D '1'
        [decimal]$inflationFactor = D '1'
        [decimal]$explicitPV = D '0'
        [decimal]$maxBridgeResidual = D '0'
        [decimal]$maxComponentResidual = D '0'
        [decimal]$maxRollResidual = D '0'
        $rows = @()

        for ($i = 0; $i -lt 10; $i++) {
            $period = $i + 1
            $dtc = $dtc * ((D '1') + [decimal]$o.DTCPrice[$i]) * ((D '1') + [decimal]$o.DTCVolume[$i])
            $commercial = $commercial * ((D '1') + [decimal]$o.PartnerLocations[$i]) * ((D '1') + [decimal]$o.PartnerUnitRevenue[$i])
            $franchise = $franchise * ((D '1') + [decimal]$o.FranchiseLocations[$i]) * ((D '1') + [decimal]$o.FranchiseUnitRevenue[$i])
            $revenue = $dtc + $commercial + $franchise
            $netIncome = $revenue * [decimal]$o.NetMargin[$i]
            $da = $revenue * [decimal]$o.DARatio[$i]
            $capex = $revenue * [decimal]$o.CapexRatio[$i]
            $wcInvestment = $revenue * [decimal]$o.WCRatio[$i]
            $otherInvestment = $revenue * [decimal]$o.OtherRatio[$i]
            $netInvestment = $capex - $da + $wcInvestment + $otherInvestment
            $ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherInvestment

            $nwc += $wcInvestment
            $ppe += $capex - $da
            $other += $otherInvestment
            $ic = $operatingCash + $nwc + $ppe + $other

            $discountFactor *= ((D '1') + $Rate)
            $inflationFactor *= ((D '1') + $inflation)
            $pv = $ownerCash / $discountFactor
            $explicitPV += $pv

            $bridgeResidual = Abs-D ($ownerCash - ($netIncome + $da - $capex - $wcInvestment - $otherInvestment))
            $componentResidual = Abs-D ($ic - ($operatingCash + $nwc + $ppe + $other))
            $rollResidual = Abs-D ($ic - ($priorIC + $netInvestment))
            if ($bridgeResidual -gt $maxBridgeResidual) { $maxBridgeResidual = $bridgeResidual }
            if ($componentResidual -gt $maxComponentResidual) { $maxComponentResidual = $componentResidual }
            if ($rollResidual -gt $maxRollResidual) { $maxRollResidual = $rollResidual }
            $priorIC = $ic

            $externalShare = if ($revenue -eq 0) { D '0' } else { ($commercial + $franchise) / $revenue }
            $ownerMargin = if ($revenue -eq 0) { D '0' } else { $ownerCash / $revenue }
            $realDTC = if ($inflationFactor -eq 0) { D '0' } else { $dtc / $inflationFactor }
            $rows += [pscustomobject]@{
                Period=$period; DTC=$dtc; Commercial=$commercial; Franchise=$franchise
                Revenue=$revenue; NetIncome=$netIncome; DA=$da; Capex=$capex
                WCInvestment=$wcInvestment; OtherInvestment=$otherInvestment
                NetInvestment=$netInvestment; OwnerCash=$ownerCash; PV=$pv
                NWC=$nwc; PPE=$ppe; Other=$other; IC=$ic
                ExternalShare=$externalShare; OwnerMargin=$ownerMargin; RealDTC=$realDTC
                CorpLocations=[decimal]$o.CorpLocations[$i]
                Failure=[int](($o.FailurePeriod -gt 0) -and ($period -ge [int]$o.FailurePeriod))
            }
        }

        [decimal]$terminalRevenue = D '0'
        [decimal]$terminalNI = D '0'
        [decimal]$terminalNetInvestment = D '0'
        [decimal]$terminalOwnerCash = D '0'
        [decimal]$terminalValue = D '0'
        [decimal]$pvTerminal = D '0'
        [decimal]$flowRONIC = D '0'
        [decimal]$balanceRONIC = D '0'
        if ([int]$o.FailurePeriod -eq 0) {
            $p10 = $rows[9]
            $terminalRevenue = $p10.Revenue * ((D '1') + $g)
            $terminalNI = $terminalRevenue * [decimal]$o.NetMargin[9]
            $terminalNetInvestment = $terminalNI * ($g / $Rate)
            $terminalOwnerCash = $terminalNI - $terminalNetInvestment
            $terminalValue = $terminalOwnerCash / ($Rate - $g)
            $pvTerminal = $terminalValue / $discountFactor
            if ($terminalNetInvestment -ne 0) {
                $flowRONIC = ($terminalNI * $g) / $terminalNetInvestment
                $balanceRONIC = ($terminalNI - $p10.NetIncome) / $terminalNetInvestment
            }
        }

        $unflooredEquity = $explicitPV + $pvTerminal
        $reportedEquity = if ($unflooredEquity -lt 0) { D '0' } else { $unflooredEquity }
        $perShare = $reportedEquity / $shares

        # Independent P5-ratios-held test using central revenues.
        [decimal]$preFadePV = D '0'
        [decimal]$preFadeDF = D '1'
        foreach ($row in $rows) {
            $preFadeDF *= ((D '1') + $Rate)
            if ($row.Period -le 5) {
                $preFadeCash = $row.OwnerCash
            } else {
                $preFadeCash = $row.Revenue * ([decimal]$o.NetMargin[4] + [decimal]$o.DARatio[4] - [decimal]$o.CapexRatio[4] - [decimal]$o.WCRatio[4] - [decimal]$o.OtherRatio[4])
            }
            $preFadePV += $preFadeCash / $preFadeDF
        }
        if ([int]$o.FailurePeriod -eq 0) {
            $preFadeTerminalRevenue = $rows[9].Revenue * ((D '1') + $g)
            $preFadeTerminalCash = $preFadeTerminalRevenue * ([decimal]$o.NetMargin[4] + [decimal]$o.DARatio[4] - [decimal]$o.CapexRatio[4] - [decimal]$o.WCRatio[4] - [decimal]$o.OtherRatio[4])
            $preFadePV += ($preFadeTerminalCash / ($Rate - $g)) / $preFadeDF
        }
        $preFadePerShare = if ($preFadePV -lt 0) { D '0' } else { $preFadePV / $shares }

        # Ordered partition assignment, rebuilt from the rule.
        $avgE = ($rows[7].ExternalShare + $rows[8].ExternalShare + $rows[9].ExternalShare) / (D '3')
        $avgRealDTC = ($rows[7].RealDTC + $rows[8].RealDTC + $rows[9].RealDTC) / (D '3')
        $avgMargin = ($rows[7].OwnerMargin + $rows[8].OwnerMargin + $rows[9].OwnerMargin) / (D '3')
        $cashPositive = @($rows[7..9] | Where-Object { $_.OwnerMargin -gt 0 }).Count
        $failure = @($rows | Where-Object { $_.Failure -eq 1 }).Count -gt 0
        if ($failure) {
            $assigned = 'O5'
        } elseif (($avgE -ge (D '0.20')) -and ($avgRealDTC -ge $initialDTC) -and (($rows[9].Commercial + $rows[9].Franchise) * [decimal]$o.ExternalContributionMargin -gt 0) -and ($cashPositive -ge 2)) {
            $assigned = 'O1'
        } elseif ($avgE -ge (D '0.20')) {
            $assigned = 'O3'
        } else {
            $symptoms = 0
            if ($avgRealDTC -le ((D '0.80') * $initialDTC)) { $symptoms++ }
            if ($rows[9].CorpLocations -le (D '322')) { $symptoms++ }
            if ($avgMargin -lt (D '0.03')) { $symptoms++ }
            $assigned = if ($symptoms -ge 2) { 'O4' } else { 'O2' }
        }

        $result += [pscustomobject]@{
            ID=$o.ID; Name=$o.Name; Probability=[decimal]$o.Probability
            Rows=$rows; ExplicitPV=$explicitPV; TerminalValue=$terminalValue
            PVTerminal=$pvTerminal; UnflooredEquity=$unflooredEquity
            PerShare=$perShare; PreFadePerShare=$preFadePerShare
            Assigned=$assigned; AvgE=$avgE; AvgRealDTC=$avgRealDTC; AvgMargin=$avgMargin
            TerminalRevenue=$terminalRevenue; TerminalNI=$terminalNI
            TerminalNetInvestment=$terminalNetInvestment; TerminalOwnerCash=$terminalOwnerCash
            FlowRONIC=$flowRONIC; BalanceRONIC=$balanceRONIC
            MaxBridgeResidual=$maxBridgeResidual; MaxComponentResidual=$maxComponentResidual
            MaxRollResidual=$maxRollResidual
        }
    }
    return $result
}

function Get-Weighted([object[]]$Scenarios) {
    [decimal]$value = D '0'
    foreach ($scenario in $Scenarios) { $value += $scenario.Probability * $scenario.PerShare }
    return $value
}

$original = Invoke-IndependentDCF $stage3Commercial $stage3Franchise $oldRate
$segmentCorrected = Invoke-IndependentDCF $correctCommercial $correctFranchise $oldRate
$fullyCorrected = Invoke-IndependentDCF $correctCommercial $correctFranchise $newRate

$originalWeighted = Get-Weighted $original
$segmentCorrectedWeighted = Get-Weighted $segmentCorrected
$fullyCorrectedWeighted = Get-Weighted $fullyCorrected

"DECIMAL TEST: 0.1 + 0.2 = $decimalTest"
"RATES: old Treasury=$oldTreasury; latest Treasury=$newTreasury; ERP=$erp; old r=$oldRate; corrected r=$newRate"

"`nBASELINE RECOMPUTATION:"
foreach ($key in $baselineInputs.Keys) {
    $x = $baselineInputs[$key]
    $ttm = $x[0] + $x[1] - $x[2]
    $recheck = ($x[0] - $x[2]) + $x[1]
    "$key : $($x[0]) + $($x[1]) - $($x[2]) = $ttm; recheck=$recheck"
}
$wcFYInvestment = -(Sum-D $wcFY)
$wcCurrentInvestment = -(Sum-D $wcCurrent)
$wcPriorInvestment = -(Sum-D $wcPrior)
$wcTTM = $wcFYInvestment + $wcCurrentInvestment - $wcPriorInvestment
$ownerCashTTM = (D '51.576') + (D '15.698') - (D '34.638') - $wcTTM - (D '0.338')
"Working capital: FY=$wcFYInvestment; current=$wcCurrentInvestment; prior=$wcPriorInvestment; TTM=$wcTTM"
"Owner cash TTM: 51.576 + 15.698 - 34.638 - $wcTTM - 0.338 = $ownerCashTTM"
"Segments: stage3 commercial=$stage3Commercial, franchise=$stage3Franchise; corrected commercial=$correctCommercial, franchise=$correctFranchise; external total old=$($stage3Commercial+$stage3Franchise), corrected=$($correctCommercial+$correctFranchise)"

"`nVALUATION RECOMPUTATION AND ISOLATED EFFECTS:"
for ($i=0; $i -lt $fullyCorrected.Count; $i++) {
    $stage3 = $reportedModels | Where-Object ID -eq $fullyCorrected[$i].ID
    $segEffect = $segmentCorrected[$i].PerShare - $original[$i].PerShare
    $rateEffect = $fullyCorrected[$i].PerShare - $segmentCorrected[$i].PerShare
    "$($fullyCorrected[$i].ID): modeled=$($stage3.PerShare); independent-old=$($original[$i].PerShare); segment-corrected=$($segmentCorrected[$i].PerShare); fully-corrected=$($fullyCorrected[$i].PerShare); segment-effect=$segEffect; rate-effect=$rateEffect; assignment=$($fullyCorrected[$i].Assigned)"
}
"Weighted: modeled=$reportedWeighted; independent-old=$originalWeighted; segment-corrected=$segmentCorrectedWeighted; fully-corrected=$fullyCorrectedWeighted; segment-effect=$($segmentCorrectedWeighted-$originalWeighted); rate-effect=$($fullyCorrectedWeighted-$segmentCorrectedWeighted)"

"`nSCHEDULE CHECKS:"
foreach ($scenario in $fullyCorrected) {
    $p1 = $scenario.Rows[0]
    $p10 = $scenario.Rows[9]
    "$($scenario.ID): P1 rev=$($p1.Revenue), NI margin=$($p1.NetIncome/$p1.Revenue), capex=$($p1.Capex), DA=$($p1.DA); P10 rev=$($p10.Revenue); explicitPV=$($scenario.ExplicitPV); TV=$($scenario.TerminalValue); PVTV=$($scenario.PVTerminal); unfloored=$($scenario.UnflooredEquity); pre-fade/share=$($scenario.PreFadePerShare); bridge residual=$($scenario.MaxBridgeResidual); component residual=$($scenario.MaxComponentResidual); roll residual=$($scenario.MaxRollResidual); flow RONIC=$($scenario.FlowRONIC); balance RONIC=$($scenario.BalanceRONIC)"
}
"Probability sum=$(Sum-D @($fullyCorrected.Probability)); initial IC=$initialIC"
"Q2 one-off bound: reported net margin=$q2ReportedNetMargin; if all 2.800 pretax inventory refund benefit were in Q2, margin=$q2LowerBoundNetMargin; exact amount is undisclosed"
