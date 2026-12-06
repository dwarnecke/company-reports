param([switch]$WriteSchedules)
$ErrorActionPreference = 'Stop'

# Import only revenue/cost drivers and named underwriting assumptions. Never execute the model.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

# Rebuild documentary inputs independently (USD millions, diluted shares in millions).
# Q3 10-Q consolidated balance sheet and Notes 9, 13, 20, 22, 23; Nov 13 424B7 and 10-Q Note 17.
$filedLiquid = [decimal]209.454 + [decimal]788.458 + [decimal]664.482
$filedDebt = [decimal]67.114 + [decimal]28.392
$filedWc = [decimal]165.076 + [decimal]57.230 + [decimal]317.919 - [decimal]69.581 -
    [decimal]175.268 - [decimal]109.291 - [decimal]132.519 + [decimal]14.034 + [decimal]2.305
$filedIc = $minimumCash + $filedWc + [decimal]859.423 + [decimal]1145.061 + [decimal]3222.103 - [decimal]67.522
$filedExcess = $filedLiquid + [decimal]1990 - $stubCashUse - $minimumCash + $outsideInvestmentValue - [decimal]7.269
$publicInvestmentsInWc = [decimal]71.598
$accruedInvestmentInterest = [decimal]14.126
$currentAcquisitionPayable = [decimal]3.142
$noncurrentAcquisitionPayable = [decimal]0.842
$noncurrentResearchPrepaid = [decimal]117.354
$noncurrentSpares = [decimal]10.431
$refundableCapexCredit = [decimal]19.778
$researchUseAnnual = ([decimal]1.8 + [decimal]1.8) * 4
$creditCollectionPeriod = 2
$cleanWc = $filedWc - $publicInvestmentsInWc - $accruedInvestmentInterest + $currentAcquisitionPayable
$cleanExcess = $filedExcess + $accruedInvestmentInterest - $currentAcquisitionPayable - $noncurrentAcquisitionPayable
$restoredOperatingAssets = $noncurrentResearchPrepaid + $noncurrentSpares + $refundableCapexCredit
$cleanIc = $filedIc + ($cleanWc - $filedWc) + $restoredOperatingAssets
$filedShares = ([decimal]462881896 + 29500000 + 2783889 + 18515487 + 8358879) / 1000000
$rateChecked = [decimal]0.0508 + [decimal]0.0462
$leverageChecked = $filedDebt / $filedIc
$prevYear = [datetime]'2026-09-30'
$fiscalEnd = [datetime]'2026-12-31'
$stubWeight = [decimal]($fiscalEnd - $valuationDate).Days / ($fiscalEnd - $prevYear).Days
$nextWeight = [decimal]($valuationDate.AddYears(1) - $fiscalEnd).Days / ($fiscalEnd.AddYears(1) - $fiscalEnd).Days
$useChange = [decimal]$finalOverrides.MatureQuantumUse - 1
$researchSize = @{ A=@(2500,8500); B=@(1500,3000); C=@(900,1200); E=@(500,650) }

if (([decimal]1.10 * [decimal]1.10) -ne [decimal]1.21) { throw 'Decimal control failed.' }
if ($filedShares -ne $shares -or $filedDebt -ne $openingDebt -or $filedWc -ne $sepWorkingCapital) { throw 'Filed input check failed.' }

function Sum-Decimal($items) {
    $s = [decimal]0
    foreach ($item in $items) { $s += [decimal]$item }
    return $s
}

function Convert-DriverRow($driver, $expense, [decimal]$useFactor) {
    $d = [decimal[]]$driver
    $e = [decimal[]]$expense
    $lines = @(
        ($d[0]*$d[1]), ($d[2]*$d[3]*$useFactor), $d[4], $d[5], ($d[6]*$d[7]),
        ($d[8]*$d[9]), $d[10], $d[11]
    )
    $direct = $e[8]
    for ($j = 0; $j -lt 8; $j++) { $direct += $lines[$j] * $e[$j] }
    return [pscustomobject]@{
        Sales=(Sum-Decimal $lines); Cogs=$direct; Rd=$e[9]; Sga=$e[10]; Sbc=$e[11]
        PlantCapex=$e[12]; FabCapex=$e[13]; WcRatio=$e[14]; Amort=$e[15]; Other=$e[16]
    }
}

function Simulate-Path([string]$id, [decimal]$discount, [int]$stage, [bool]$borrow, [bool]$freeze) {
    $pvMultiplier = [decimal]1
    if ($id -eq 'D') {
        $liquidation = (300 + 75 + 145 + 360 + 220) - (125 + 465 + 545 + 45)
        for ($period = 1; $period -le 4; $period++) { $pvMultiplier *= 1 + $discount }
        $raw = $liquidation / $pvMultiplier / $filedShares
        return [pscustomobject]@{Value=[Math]::Max([decimal]0,$raw); Raw=$raw; Id=$id}
    }

    $horizon = 1 + $revenuePlan[$id].Count
    $newReturn = $discount
    if ($id -eq 'A' -and $stage -lt 3) { $newReturn = [decimal]0.14 }
    $investmentRate = $growth / $newReturn
    $gearing = [decimal]0
    $capital = $filedIc
    $excess = $filedExcess
    $ppe = $openingPlatformPpe
    $foundry = $openingFoundryPpe
    $sw = $openingSoftware
    $acquired = $openingIntangible - $sw
    $gw = $openingGoodwill
    $otherBook = $openingOtherNetOperating
    $nwc = $openingWc
    $unspentResearch = [decimal]0
    if ($stage -ge 1) {
        $nwc += $cleanWc - $filedWc
        $capital += $cleanWc - $filedWc
        $excess = $cleanExcess
    }
    if ($stage -ge 2) {
        $otherBook += $restoredOperatingAssets
        $capital += $restoredOperatingAssets
        $unspentResearch = $noncurrentResearchPrepaid
    }
    if ($borrow) { $gearing = $filedDebt / $capital }
    $debt = $filedDebt
    $availableNol = [decimal]$initialNol
    $creditBank = [decimal]$initialCredit
    $priorNetOperating = $minimumCash + $ppe + $foundry + $sw + $acquired + $gw + $otherBook + $nwc - $openingPension
    $equity = $priorNetOperating - $debt
    $presentFlows = [decimal]0
    $schedule = [System.Collections.Generic.List[object]]::new()
    $frozen = $null

    for ($period = 1; $period -le $horizon; $period++) {
        $useFactor = 1 + $useChange * [Math]::Min([decimal]1, [decimal]$period/10)
        if ($period -eq 1) {
            $stub = Convert-DriverRow $q4Revenue $q4Costs $useFactor
            $next = Convert-DriverRow $fy27Revenue $fy27Costs $useFactor
            $plan = @{}
            foreach ($field in $next.PSObject.Properties.Name) {
                $plan[$field] = $stub.$field * $stubWeight + $next.$field * $nextWeight
            }
            $plan.WcRatio = $next.WcRatio
        } else {
            $plan = Convert-DriverRow $revenuePlan[$id][$period-2] $costPlan[$id][$period-2] $useFactor
        }

        $revenue = $plan.Sales
        $openingPpeDep = $ppe * $parentPpeDepRate
        $foundryDep = $foundry * $foundryPpeDepRate
        $swDep = $sw / 3
        $acqDep = [Math]::Min($acquired,[decimal]$plan.Amort)
        $depreciation = $openingPpeDep + $foundryDep + $swDep + $acqDep
        $operating = $revenue - ($plan.Cogs + $plan.Rd + $plan.Sga + $plan.Sbc + $depreciation)
        $plantSpend = $plan.PlantCapex
        $fabSpend = $plan.FabCapex
        $closingWc = $revenue * $plan.WcRatio
        if ($freeze -and $null -ne $frozen) {
            $plantSpend = $revenue * $frozen.Ppe
            $fabSpend = $revenue * $frozen.Fab
            $closingWc = $revenue * $frozen.Wc
            $depreciation = $revenue * $frozen.Da
            $openingPpeDep = $depreciation - $foundryDep - $swDep - $acqDep
            $operating = $revenue * $frozen.Ebit
        }

        $deltaWc = $closingWc - $nwc
        $saleProceeds = $assetRemoval = [decimal]0
        if ($id -eq 'E' -and $period -eq 4) {
            $saleProceeds = [decimal]450
            $assetRemoval = $foundry + $fabSpend - $foundryDep + [decimal]1029.1 + [decimal]180 - 40 + ($closingWc - 40)
            $closingWc = [decimal]40
        }

        $researchReleased = $creditReceived = [decimal]0
        if ($period -ge 2) {
            $researchReleased = [Math]::Min($unspentResearch,$researchUseAnnual)
            $unspentResearch -= $researchReleased
        }
        if ($stage -ge 2 -and $period -eq $creditCollectionPeriod) {
            $creditReceived = $refundableCapexCredit
        }
        $otherInvestment = $plan.Other - $saleProceeds - $researchReleased - $creditReceived
        $capitalSpend = $plantSpend + $fabSpend
        if ($period -eq $horizon -and !$freeze) {
            $exitNopat = $operating - [Math]::Max([decimal]0,$operating) * $taxRate
            $capitalSpend = $exitNopat * $investmentRate + $depreciation - $deltaWc - $otherInvestment
            $plantSpend *= $capitalSpend / ($plan.PlantCapex + $plan.FabCapex)
            $fabSpend = $capitalSpend - $plantSpend
        }
        $netInvested = $capitalSpend - $depreciation + $deltaWc + $otherInvestment
        $newDebt = [Math]::Max(-$debt,$gearing*$netInvested)
        $interest = $debt * $debtRate
        $pretax = $operating - $interest
        $tax = [decimal]0
        if ($pretax -gt 0) {
            $lossAllowed = [Math]::Min([Math]::Min($availableNol,$annualNolLimit),$pretax*$taxableShare)
            $availableNol -= $lossAllowed
            $grossTax = $pretax * $taxRate - $lossAllowed * $federalRate
            $creditUsed = [Math]::Min([Math]::Min($creditBank,$annualCreditLimit),$grossTax/2)
            $creditBank -= $creditUsed
            $tax = $grossTax - $creditUsed
        } else {
            $availableNol -= $pretax * $lossEligibleShare
        }
        $nci = $revenue * [decimal]0.003
        $profit = $pretax - $tax - $nci
        $owner = $profit + $depreciation - $capitalSpend - $deltaWc - $otherInvestment + $newDebt
        $pvMultiplier *= 1 + $discount
        $pv = $owner / $pvMultiplier
        $presentFlows += $pv

        $ppe += $plantSpend - $openingPpeDep
        $foundry += $fabSpend - $foundryDep
        $sw += $plan.Other * $softwareFraction - $swDep
        $acquired -= $acqDep
        $otherBook += $plan.Other * (1 - $softwareFraction) - $researchReleased - $creditReceived
        if ($saleProceeds -ne 0) {
            $foundry = 0
            $gw -= [decimal]1029.1
            $acquired -= 180
            $otherBook += 40
        }
        $nwc = $closingWc
        $debt += $newDebt
        $equity += $profit - $owner - $assetRemoval + $saleProceeds
        $netOperating = $minimumCash + $nwc + $ppe + $foundry + $sw + $acquired + $gw + $otherBook - $openingPension
        if ([Math]::Abs($netOperating - $priorNetOperating - $netInvested + $assetRemoval - $saleProceeds) -gt [decimal]0.00000001) {
            throw "Operating balance roll-forward failed for $id period $period."
        }
        if ([Math]::Abs($netOperating - $equity - $debt) -gt [decimal]0.00000001) {
            throw "Financing balance check failed for $id period $period."
        }
        $priorNetOperating = $netOperating
        if ($period -eq $fadeYear[$id]) {
            $frozen = @{
                Ppe=$plantSpend/$revenue; Fab=$fabSpend/$revenue; Wc=$nwc/$revenue
                Da=$depreciation/$revenue; Ebit=$operating/$revenue
            }
        }
        $schedule.Add([pscustomobject]@{
            Period=$period; Date=$valuationDate.AddYears($period).ToString('yyyy-MM-dd'); Revenue=$revenue
            COGS=$plan.Cogs; RAndD=$plan.Rd; SGA=$plan.Sga; SBC=$plan.Sbc; EBIT=$operating
            DAndA=$depreciation; Capex=$capitalSpend; DeltaWC=$deltaWc; OtherInvestment=$otherInvestment
            ResearchPrepaidUsed=$researchReleased; CapexCreditCollected=$creditReceived
            NCI=$nci; CashTax=$tax; Interest=$interest; EarningsCommon=$profit
            Investment=$netInvested; NetBorrowing=$newDebt; OwnerCF=$owner; PV=$pv
            EndWC=$nwc; PPE=$ppe+$foundry; Intangibles=$sw+$acquired; Goodwill=$gw; OtherNet=$otherBook
            NetOperatingAssets=$netOperating; Debt=$debt; Equity=$equity
        })
    }

    $end = $schedule[-1]
    $terminalEbit = $end.EBIT * (1 + $growth)
    $terminalNopat = $terminalEbit - [Math]::Max([decimal]0,$terminalEbit) * $taxRate
    $terminalInterest = $end.Debt * $debtRate
    $terminalTax = [Math]::Max([decimal]0,$terminalEbit-$terminalInterest) * $taxRate
    $terminalNci = $end.NCI * (1 + $growth)
    $terminalNet = $terminalEbit - $terminalInterest - $terminalTax - $terminalNci
    $terminalInvestment = $growth / $newReturn * $terminalNopat
    $terminalBorrowing = $gearing * $terminalInvestment
    $terminalCash = $terminalNet - $terminalInvestment + $terminalBorrowing
    $terminalWorth = $terminalCash / ($discount - $growth)
    $terminalPv = $terminalWorth / $pvMultiplier
    $raw = ($presentFlows + $terminalPv + $excess) / $filedShares
    return [pscustomobject]@{
        Id=$id; Value=[Math]::Max([decimal]0,$raw); Raw=$raw; Periods=$schedule
        R=$newReturn; ReinvestmentRate=$investmentRate; TerminalNOPAT=$terminalNopat
        TerminalInterest=$terminalInterest; TerminalNI=$terminalNet; TerminalInvestment=$terminalInvestment
        TerminalBorrow=$terminalBorrowing; TerminalCash=$terminalCash; TerminalValue=$terminalWorth
        TerminalPV=$terminalPv; ExplicitPV=$presentFlows
    }
}

$probabilities = Sum-Decimal $pathWeights.Values
if ([Math]::Abs($probabilities - 1) -gt [decimal]0.000000001) { throw 'Probability sum.' }
foreach ($w in $pathWeights.Values) {
    if ($w -ge [decimal]0.10 -and $w % [decimal]0.05 -ne 0) { throw 'Probability step.' }
    if ($w % [decimal]0.01 -ne 0) { throw 'Probability precision.' }
}

'Filed working capital, invested capital, funded debt, shares, excess assets, r: {0:F3} / {1:F3} / {2:F3} / {3:F6} / {4:F3} / {5:P2}' -f $filedWc,$filedIc,$filedDebt,$filedShares,$filedExcess,$rateChecked
'Classified WC / opening December WC / invested capital / excess / L: {0:F3} / {1:F3} / {2:F3} / {3:F3} / {4:P8}' -f $cleanWc,($openingWc+$cleanWc-$filedWc),$cleanIc,$cleanExcess,($filedDebt/$cleanIc)
'P1 weights: {0:F11} / {1:F11}' -f $stubWeight,$nextWeight
'ID | Original | Raw original | Corrected | Raw corrected | Original pre-fade | Corrected -100bp | Corrected +100bp | Corrected no borrow | Corrected pre-fade'
$priorWeighted = $weightedAfterF1 = $weightedAfterF2 = $afterWeighted = $printedWeighted = [decimal]0
$finalRows = [System.Collections.Generic.List[object]]::new()
$names = @{A='Compute Platform';B='Competitive Compute';C='Specialty Foundry';E='Foundry Separation';D='Capital Restructuring'}
foreach ($id in $pathWeights.Keys) {
    $old = Simulate-Path $id $rateChecked 0 $true $false
    $f1 = Simulate-Path $id $rateChecked 1 $true $false
    $f2 = Simulate-Path $id $rateChecked 2 $true $false
    $recomputed = Simulate-Path $id $rateChecked 3 $true $false
    $oldLocked = Simulate-Path $id $rateChecked 0 $true $true
    $low = Simulate-Path $id ($rateChecked-[decimal]0.01) 3 $true $false
    $high = Simulate-Path $id ($rateChecked+[decimal]0.01) 3 $true $false
    $no = Simulate-Path $id $rateChecked 3 $false $false
    $locked = Simulate-Path $id $rateChecked 3 $true $true
    $priorWeighted += $pathWeights[$id]*$old.Value
    $weightedAfterF1 += $pathWeights[$id]*$f1.Value
    $weightedAfterF2 += $pathWeights[$id]*$f2.Value
    $afterWeighted += $pathWeights[$id]*$recomputed.Value
    $printed = [Math]::Round($recomputed.Value,2,[MidpointRounding]::AwayFromZero)
    $printedWeighted += $pathWeights[$id]*$printed
    $finalRows.Add([pscustomobject]@{name=$names[$id];probability=$pathWeights[$id];fair_value=$printed})
    '{0} | {1:F6} | {2:F6} | {3:F6} | {4:F6} | {5:F6} | {6:F6} | {7:F6} | {8:F6} | {9:F6}' -f $id,$old.Value,$old.Raw,$recomputed.Value,$recomputed.Raw,$oldLocked.Value,$low.Value,$high.Value,$no.Value,$locked.Value
    '{0} audit steps (F1, F2, F3), floored: {1:F6} / {2:F6} / {3:F6}; raw: {4:F6} / {5:F6} / {6:F6}' -f $id,$f1.Value,$f2.Value,$recomputed.Value,$f1.Raw,$f2.Raw,$recomputed.Raw
    if ($id -ne 'D') {
        $rows = $recomputed.Periods
        foreach ($n in 5,10) {
            $idx = 0
            if ($n -eq 10) { $idx = 1 }
            $gap = $rows[$n-1].Revenue / [decimal]$researchSize[$id][$idx] - 1
            if ([Math]::Abs($gap) -gt [decimal]0.25) { throw "Research-size threshold for $id period $n." }
        }
        '{0} P1/P2 revenue: {1:F5}/{2:F5}; common NI {3:F5}/{4:F5}; P5/P10 revenue {5:F5}/{6:F5}; original/corrected terminal investment {7:F5}/{8:F5}; terminal NOPAT {9:F5}' -f $id,$rows[0].Revenue,$rows[1].Revenue,$rows[0].EarningsCommon,$rows[1].EarningsCommon,$rows[4].Revenue,$rows[9].Revenue,$old.TerminalInvestment,$recomputed.TerminalInvestment,$recomputed.TerminalNOPAT
        '{0} explicit PV {1:F6}, terminal PV {2:F6}, terminal NI {3:F6}, terminal cash {4:F6}, terminal value {5:F6}, terminal borrow {6:F6}, terminal interest {7:F6}' -f $id,$recomputed.ExplicitPV,$recomputed.TerminalPV,$recomputed.TerminalNI,$recomputed.TerminalCash,$recomputed.TerminalValue,$recomputed.TerminalBorrow,$recomputed.TerminalInterest
        if ($WriteSchedules) {
            $rows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-changed-$id.csv") -Encoding UTF8 -NoTypeInformation
        }
    }
    if ($id -eq 'A') {
        $old.Periods[-1] | Format-List
        $recomputed.Periods[-1] | Format-List
        'A original vs corrected terminal capex basis and value: R {0:P2}/{1:P2}; NOPAT {2:F5}; NI {3:F5}/{4:F5}; borrow {5:F5}/{6:F5}; Cash {7:F5}/{8:F5}; TV {9:F5}/{10:F5}; PV TV {11:F5}/{12:F5}; explicit PV {13:F5}/{14:F5}' -f $old.R,$recomputed.R,$recomputed.TerminalNOPAT,$old.TerminalNI,$recomputed.TerminalNI,$old.TerminalBorrow,$recomputed.TerminalBorrow,$old.TerminalCash,$recomputed.TerminalCash,$old.TerminalValue,$recomputed.TerminalValue,$old.TerminalPV,$recomputed.TerminalPV,$old.ExplicitPV,$recomputed.ExplicitPV
        if ($WriteSchedules) { $recomputed.Periods[-1] | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-changed-period-A.csv') -Encoding UTF8 -NoTypeInformation }
    }
}
'Weighted original {0:F8}; corrected {1:F8}; movement {2:F8}; printed recomputation {3:F8}' -f $priorWeighted,$afterWeighted,($afterWeighted-$priorWeighted),$printedWeighted
'Weighted step effects F1/F2/F3: {0:F8}/{1:F8}/{2:F8}' -f ($weightedAfterF1-$priorWeighted),($weightedAfterF2-$weightedAfterF1),($afterWeighted-$weightedAfterF2)
if ([Math]::Round($afterWeighted,2) -ne [Math]::Round($printedWeighted,2)) { throw 'Cent-level weighted check failed.' }

$records = foreach ($entry in $finalRows) {
    $label = ConvertTo-Json -InputObject $entry.name -Compress
    '{{"name": {0}, "probability": {1:0.00}, "fair_value": {2:0.00}}}' -f $label,$entry.probability,$entry.fair_value
}
$json = '[' + [Environment]::NewLine + ($records -join (',' + [Environment]::NewLine)) + [Environment]::NewLine + ']'
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $finalRows.Count) { throw 'JSON length check.' }
for ($i = 0; $i -lt $parsed.Count; $i++) {
    $candidate = $parsed[$i]
    if ((@($candidate.PSObject.Properties | ForEach-Object Name) -join ',') -cne 'name,probability,fair_value' -or $candidate.name -cne $finalRows[$i].name -or
        [decimal]$candidate.probability -ne $finalRows[$i].probability -or
        [decimal]$candidate.fair_value -ne $finalRows[$i].fair_value) { throw "JSON schema/value check $i." }
}
$json
if ($WriteSchedules) { Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes-check.json') -Encoding UTF8 -Value $json }
