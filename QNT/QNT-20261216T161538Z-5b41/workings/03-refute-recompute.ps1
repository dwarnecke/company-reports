[CmdletBinding()]
param([switch] $Detailed, [switch] $RunStages)

$ErrorActionPreference = 'Stop'
# Reuse only input declarations. None of the original model's functions or output is evaluated.
$source = [IO.File]::ReadAllText((Join-Path $PSScriptRoot '02-model-dcf.ps1'))
$inputStart = $source.IndexOf('$valuationDate =')
$inputEnd = $source.IndexOf('function Get-InterpolatedRow')
if ($inputStart -lt 0 -or $inputEnd -le $inputStart) { throw 'Missing input declarations' }
. ([scriptblock]::Create($source.Substring($inputStart, $inputEnd - $inputStart)))

# Source re-key from the September balance sheet, June/September statements,
# November cover, September awards rollforward, and November 5 guidance.
$septemberCash = [decimal]1936.114
$latestAssets = [decimal]3084.876
$latestEquity = [decimal]2919.836
$licensePrincipal = [decimal]55.345 + [decimal]4.607
$priorAccrual = [decimal]3.974
$legalClassA = [decimal]45555575
$externalUnits = [decimal]220260482
$equityAwards = [decimal](189452 + 5584728 + 122791)
$sharesMillions = ($legalClassA + $externalUnits + $equityAwards) / 1000000
$guidanceMid = ([decimal]31 + [decimal]34) / 2
$fyYtdRevenue = [decimal]22.285
$q3OperatingUse = [decimal]229.912 - [decimal]129.085
$q3Capex = [decimal]64.705 - [decimal]39.177
$q3Depreciation = [decimal]27.868 - [decimal]18.460 - [decimal]4.184
$q3WorkingAssets = [decimal]3.254 + [decimal]0.336 + [decimal]8.057 + [decimal]39.894
$q3WorkingLiabilities = [decimal]19.478 + [decimal]60.475 - $priorAccrual - [decimal]4.607 - [decimal]2.858
$boePoundsInDollars = [decimal]1.2841
$ukGroupAllowance = [decimal]5 * $boePoundsInDollars
$availableCommerceTranche = [decimal]56
$commerceUsePeriod = 2

function Discount-Denominator([decimal] $rate, [int] $years) {
    [decimal]$denominator = 1
    for ($j = 1; $j -le $years; $j++) { $denominator = $denominator * ([decimal]1 + $rate) }
    return $denominator
}

function Interpolate-Drivers($anchors, [int] $period) {
    $hi = $anchors[$anchors.Count - 1]
    $lo = $anchors[0]
    for ($i = $anchors.Count-1; $i -ge 0; $i--) {
        $candidate = $anchors[$i]
        if ($candidate[0] -lt $period) { $lo = $candidate; break }
        $hi = $candidate
        if ($candidate[0] -eq $period) { return ,([decimal[]]$candidate) }
    }
    if ($lo[0] -eq $hi[0]) { return ,([decimal[]]$lo) }
    $portion = [decimal]($period - $lo[0]) / ($hi[0] - $lo[0])
    $series = [decimal[]]::new($lo.Count)
    $series[0] = $period
    for ($k = 1; $k -lt $series.Count; $k++) {
        $series[$k] = [decimal]$lo[$k] * (1 - $portion) + [decimal]$hi[$k] * $portion
    }
    return ,$series
}

function Tax-And-Losses([decimal] $preTax, [decimal] $ukCarry, [decimal] $usCarry, [decimal] $allowance, [bool] $useLosses) {
    $ukEarnings = $settings.UkProfitShare * $preTax
    $usEarnings = $preTax - $ukEarnings
    $usCompositeRate = ($settings.EffectiveTax - $settings.UkProfitShare * $ukStatutory) / (1 - $settings.UkProfitShare)
    if ($useLosses -and $preTax -gt 0) {
        $ukCeiling = [math]::Min($allowance,$ukEarnings) + $ukLossLimit * [math]::Max([decimal]0, $ukEarnings - $allowance)
        $used = [math]::Min($ukCarry, $ukCeiling)
        $ukCarry -= $used
        $ukEarnings -= $used
        $used = [math]::Min($usCarry, $usLossLimit*$usEarnings)
        $usCarry -= $used
        $usEarnings -= $used
    }
    if ($useLosses -and $preTax -lt 0) {
        $ukCarry -= $ukEarnings
        $usCarry -= $usEarnings * $settings.UsLossCapture
    }
    return @{ Cash=[math]::Max($cashTaxFloor,$ukEarnings*$ukStatutory + $usEarnings*$usCompositeRate); UK=$ukCarry; US=$usCarry }
}

$cashDate = $valuationDate
$decEnd = [datetime]'2026-12-31'
$sepEnd = [datetime]'2026-09-30'
$quarterDays = ($decEnd - $sepEnd).Days
$elapsed = ($cashDate - $sepEnd).Days
$spentPart = [decimal]$elapsed / $quarterDays
$stubPart = [decimal]($decEnd - $cashDate).Days / $quarterDays
$nextPart = [decimal]($cashDate.AddYears(1) - $decEnd).Days / 365
$netOperatingCapital = $latestAssets - $septemberCash + $settings.MinimumCash - ($latestAssets - $latestEquity - $licensePrincipal - $priorAccrual)
$targetDebt = $licensePrincipal / $netOperatingCapital
$openingExcess = $septemberCash - ($q3OperatingUse + $q3Capex)*$spentPart - [decimal]40 - $settings.MinimumCash - $priorAccrual - $settings.DebtCoupon*$licensePrincipal*$elapsed/365

function Rebuild([string] $id, [decimal] $discountRate, [int] $stage, [string] $variant = 'Base') {
    $story = $outcomes[$id]
    if ($id -eq 'E') {
        $estate = [decimal]42 + [decimal]45 + [decimal]15 - [decimal]70 - [decimal]28 - $licensePrincipal
        $residual = $estate / (Discount-Denominator $discountRate 6)
        return [pscustomobject]@{ Value=[math]::Max([decimal]0,$residual)/$sharesMillions; Raw=$residual/$sharesMillions; Recovery=$estate; Rows=@() }
    }
    $fixedOperating = [decimal]100 + [decimal]771.506 + [decimal]30.171 - [decimal]31.995
    $netWc = $q3WorkingAssets - $q3WorkingLiabilities
    $leaseAsset = [decimal]11.546 - [decimal]1.444*$spentPart
    $equipment = [decimal]162.598 + ($q3Capex - $q3Depreciation)*$spentPart
    $intangible = [decimal]101.027 - [decimal]4.184*$spentPart
    $other = [decimal]20.373 + [decimal]40 - [decimal]0.605
    $debt = $licensePrincipal
    $bookEquity = $fixedOperating + $netWc + $leaseAsset + $equipment + $intangible + $other - $debt
    $lastCapacity = [decimal]8
    $ukLoss = [decimal]54.546 / [decimal]0.25
    $usLoss = [decimal]0
    $allowance = if ($stage -ge 1) { $ukGroupAllowance } else { [decimal]0 }
    $chart = [System.Collections.Generic.List[object]]::new()
    $investmentPv = [decimal]0
    $maxBalanceError = [decimal]0
    $annualReinvestment = [decimal]0

    for ($p = 1; $p -le $story.Periods; $p++) {
        $u = Interpolate-Drivers $volume[$id] $p
        $c = Interpolate-Drivers $costs[$id] $p
        $volumeFactor = [decimal]1
        if ($id -in @('A','B') -and $p -gt 10) {
            $ramp = [decimal][math]::Min($p-10,9) / 9
            $volumeFactor = 1 + $ramp * ($settings["${id}Volume"] - 1)
        }
        $systems = $u[1]*$u[2]*$volumeFactor
        $fixedAccess = $u[3]*$u[4]*$volumeFactor
        $metered = $u[5]*$u[6]*$volumeFactor
        $researchRevenue = $u[7]*$u[8]
        $serviceRevenue = $u[9]*$u[10]*$volumeFactor
        $researchCost = $c[5]
        $sellingCost = $c[6]
        $adminCost = $c[7]
        $recurringStock = $c[8]
        if ($p -eq 1) {
            $fixedAccess = $fixedAccess*$nextPart + [decimal]6.5*$stubPart
            $metered *= $nextPart
            $researchRevenue = $researchRevenue*$nextPart + ($guidanceMid - $fyYtdRevenue - [decimal]6.5)*$stubPart
            $serviceRevenue *= $nextPart
            $researchCost = $researchCost*$nextPart + [decimal]64*$stubPart
            $sellingCost = $sellingCost*$nextPart + [decimal]10.9*$stubPart
            $adminCost = $adminCost*$nextPart + [decimal]15*$stubPart
            $recurringStock = $recurringStock*$nextPart + [decimal]37.239*$stubPart
        }
        $technicalStaff = 1 + ($volumeFactor - 1)/2
        $researchCost *= $technicalStaff
        $sellingCost *= $technicalStaff
        $adminCost *= $technicalStaff
        $recurringStock *= $technicalStaff
        $access = $fixedAccess + $metered
        $revenue = $systems + $access + $researchRevenue + $serviceRevenue
        $deliveryCost = $systems*$c[1] + $access*$c[2] + $researchRevenue*$c[3] + $serviceRevenue*$c[4]
        $neededCapacity = ($u[5] + $u[3]*[decimal]0.07)*$volumeFactor
        $incrementalSystems = [math]::Max([decimal]0, $neededCapacity - $lastCapacity) * [decimal]0.60 / 4
        $capex = $c[9] + $incrementalSystems*$c[10] + $equipment*[decimal]0.11
        $software = $revenue*$c[11]
        $expenseDep = ($equipment + $capex/2)*[decimal]0.145
        $expenseAmort = ($intangible + $software/2)*[decimal]0.17
        $deprAmort = $expenseDep + $expenseAmort
        $workingAssets = $systems*[decimal]0.29 + $access*[decimal]0.12 + ($researchRevenue+$serviceRevenue)*[decimal]0.17 + $researchCost*[decimal]0.10
        $workingPayables = $systems*[decimal]0.17 + $access*[decimal]0.16 + ($researchRevenue+$serviceRevenue)*[decimal]0.14 + ($researchCost+$sellingCost+$adminCost)*[decimal]0.13
        $operating = $revenue - $deliveryCost - $researchCost - $sellingCost - $adminCost - $recurringStock - $deprAmort
        if ($variant -eq 'Hold' -and $p -gt $story.Prefade) {
            $anchor = $chart[$story.Prefade - 1]
            $multiple = $revenue/$anchor.Revenue
            $capex = $anchor.Capex*$multiple
            $deprAmort = $anchor.DA*$multiple
            $expenseAmort = [math]::Min($expenseAmort,$deprAmort)
            $expenseDep = $deprAmort-$expenseAmort
            $workingAssets = $anchor.WcAssets*$multiple
            $workingPayables = $anchor.WcLiab*$multiple
            $operating = $anchor.Ebit*$multiple
        }
        $receipt = [math]::Min($leaseAsset,[decimal]5.773)
        $newNetWc = $workingAssets - $workingPayables
        $workingInvestment = $newNetWc - $netWc - $receipt
        $vendorNoteAddition = if ($id -eq 'A' -and $p -eq 2) { [decimal]20 } else { [decimal]0 }
        $otherInvestment = $software + $vendorNoteAddition
        $annualReinvestment = $capex + $workingInvestment + $otherInvestment - $deprAmort
        $interest = $debt*[decimal]0.09
        $borrowed = if ($variant -eq 'NoBorrow') { [decimal]0 } else { [math]::Max(-$debt,$annualReinvestment*$targetDebt) }
        $preTax = $operating - $interest
        $tax = Tax-And-Losses $preTax $ukLoss $usLoss $allowance $true
        $ukLoss = $tax.UK
        $usLoss = $tax.US
        $incomeToCommon = $preTax - $tax.Cash
        $ownerFlow = $incomeToCommon + $deprAmort - $capex - $workingInvestment - $otherInvestment + $borrowed
        $periodPv = $ownerFlow / (Discount-Denominator $discountRate $p)
        $investmentPv += $periodPv

        $netWc = $newNetWc
        $equipment += $capex-$expenseDep
        $writeOff = [math]::Min($equipment,[decimal]$retirements[$id][$p])
        $equipment -= $writeOff
        $intangible += $software-$expenseAmort
        $other += $vendorNoteAddition
        $leaseAsset -= $receipt
        $debt += $borrowed
        $bookEquity += $incomeToCommon - $writeOff - $ownerFlow
        $netOperating = $fixedOperating + $netWc + $leaseAsset + $equipment + $intangible + $other
        $balanceError = [math]::Abs($netOperating-$debt-$bookEquity)
        $maxBalanceError = [math]::Max($maxBalanceError,$balanceError)
        $chart.Add([pscustomobject]@{ ID=$id; P=$p; Revenue=$revenue; DA=$deprAmort; Ebit=$operating
            Interest=$interest; Tax=$tax.Cash; NI=$incomeToCommon; Capex=$capex; WcAssets=$workingAssets; WcLiab=$workingPayables
            WcInvestment=$workingInvestment; OtherInvestment=$otherInvestment; Borrow=$borrowed; OwnerCF=$ownerFlow; PV=$periodPv
            NetOperating=$netOperating; Debt=$debt; Equity=$bookEquity; UkLoss=$ukLoss; UsLoss=$usLoss })
        $lastCapacity = $neededCapacity
    }

    $terminalEbit = $chart[-1].Ebit*(1+$settings.Growth)
    $terminalPretax = $terminalEbit - $debt*[decimal]0.09
    $normalizedTax = Tax-And-Losses $terminalPretax 0 0 0 $false
    $normalizedOperatingTax = Tax-And-Losses $terminalEbit 0 0 0 $false
    $terminalNopat = $terminalEbit - $normalizedOperatingTax.Cash
    $terminalNetInvest = $terminalNopat * $settings.Growth / $discountRate
    $terminalBorrow = if ($variant -eq 'NoBorrow') { [decimal]0 } else { [math]::Max(-$debt, $targetDebt*$terminalNetInvest) }
    $terminalOwner = $terminalPretax - $normalizedTax.Cash - $terminalNetInvest + $terminalBorrow
    $terminalPv = $terminalOwner / ($discountRate-$settings.Growth) / (Discount-Denominator $discountRate $story.Periods)
    $contractValue = if ($stage -ge 2) { $availableCommerceTranche / (Discount-Denominator $discountRate $commerceUsePeriod) } else { [decimal]0 }
    $equityValue = $openingExcess + $investmentPv + $terminalPv + $contractValue
    return [pscustomobject]@{ Value=[math]::Max([decimal]0,$equityValue)/$sharesMillions; Raw=$equityValue/$sharesMillions
        Rows=$chart; Nopat=$terminalNopat; TerminalInvest=$terminalNetInvest; TerminalCF=$terminalOwner; TerminalPV=$terminalPv
        ExplicitPV=$investmentPv; MaxBalanceError=$maxBalanceError; AwardPV=$contractValue }
}

$rate = [decimal]0.0484 + [decimal]0.0462
$known = [decimal]100 / (Discount-Denominator ([decimal]0.10) 2)
if ([decimal]::Round($known,6) -ne [decimal]82.644628) { throw 'Decimal check failed' }
$stages = if ($RunStages) { @(0,1,2) } else { @(2) }
Write-Output ('r={0}; dilution={1}; opening excess={2:F8}; L={3}; UK USD band={4}; days={5}/{6}/{7}' -f $rate,$sharesMillions,$openingExcess,$targetDebt,$ukGroupAllowance,$elapsed,($decEnd - $cashDate).Days,($cashDate.AddYears(1) - $decEnd).Days)
foreach ($stage in $stages) {
    $weighted = [decimal]0
    $probability = [decimal]0
    foreach ($id in $outcomes.Keys) {
        $s = Rebuild $id $rate $stage
        $weighted += $outcomes[$id].Probability*$s.Value
        $probability += $outcomes[$id].Probability
        $minus = Rebuild $id ($rate-[decimal]0.01) $stage
        $plus = Rebuild $id ($rate+[decimal]0.01) $stage
        $noDebt = Rebuild $id $rate $stage 'NoBorrow'
        $held = Rebuild $id $rate $stage 'Hold'
        Write-Output ('{0} | {1} | {2:F9} | {3:F9} | {4:F6} | {5:F6} | {6:F6} | {7:F6}' -f $stage,$id,$s.Value,$s.Raw,$minus.Value,$plus.Value,$noDebt.Value,$held.Value)
        if ($id -eq 'E') { continue }
        foreach ($checked in @($s,$minus,$plus,$noDebt,$held)) {
            if ($checked.MaxBalanceError -gt [decimal]0.000000001) { throw "Unbalanced $id" }
        }
        Write-Output ('{0} | {1} | revenue P1/P2/P5/P10={2:F6}/{3:F6}/{4:F6}/{5:F6} | EBIT/CF P1={6:F6}/{7:F6} | explicit/terminal/award PV={8:F6}/{9:F6}/{10:F6} | terminal NOPAT/invest/CF={11:F6}/{12:F6}/{13:F6} | balance error={14}' -f $stage,$id,$s.Rows[0].Revenue,$s.Rows[1].Revenue,$s.Rows[4].Revenue,$s.Rows[9].Revenue,$s.Rows[0].Ebit,$s.Rows[0].OwnerCF,$s.ExplicitPV,$s.TerminalPV,$s.AwardPV,$s.Nopat,$s.TerminalInvest,$s.TerminalCF,$s.MaxBalanceError)
        if ($Detailed) { $s.Rows | ConvertTo-Csv -NoTypeInformation }
    }
    if ([math]::Abs($probability-1) -gt [decimal]0.000000001) { throw 'Invalid probability total' }
    Write-Output ('{0} | weighted={1:F10}; probabilities={2}' -f $stage,$weighted,$probability)
}
