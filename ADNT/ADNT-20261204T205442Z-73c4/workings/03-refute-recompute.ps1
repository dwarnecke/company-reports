param([switch]$ShowYears)
$ErrorActionPreference = 'Stop'

# Read the declared operating drivers only. No forecast or valuation functions from the model are executed.
$priorPath = Join-Path $PSScriptRoot '02-model-dcf.ps1'
$priorText = Get-Content -Raw -LiteralPath $priorPath
$start = $priorText.IndexOf('# Rates and dates.')
$stop = $priorText.IndexOf('if (([decimal]1.05')
if ($start -lt 0 -or $stop -le $start) { throw 'Cannot locate the prior-model input declarations.' }
. ([scriptblock]::Create($priorText.Substring($start, $stop - $start)))

# Re-entered from the published observations, company filings and explicit model conventions.
[decimal]$auditR = [decimal]0.0508 + [decimal]0.0462
[decimal]$auditG = 0.025
[decimal]$auditShares = ([decimal]74790776 + [decimal]1300000) / [decimal]1000000
[decimal]$auditCash = [decimal]886 - 25 - 1 - 32
[decimal]$auditExcess = $auditCash - 350 - 100
[decimal]$auditDebt = [decimal]2383 - 25
[decimal]$auditCapital = [decimal]2352 + 1927 + 88 - (886 - 350 - 100) - 20
[decimal]$auditLeverage = [decimal]2383 / $auditCapital
[decimal]$baseTaxFraction = 0.00565
[decimal]$taxOnPositiveIncome = 0.145
[decimal]$eliminate = [decimal]91 / 15259
$date = [datetime]'2026-12-04'
[decimal]$daysFY28 = ($date.AddYears(1) - [datetime]'2027-09-30').Days
[decimal]$remainingFY27 = [decimal]365 - $daysFY28
[decimal]$fy27Net = (1 - $eliminate) * ($fy27Sales[0] + $fy27Sales[1] + $fy27Sales[2])
[decimal]$filingCore = [decimal]1975 + 690 + (495 - 241) - 2654 - 404 - (656 - 88)
[decimal]$filingOther = [decimal]986 - 199 - 267 - (639 - (267 - 88))
$marketSeries = @($americasMarket, $emeaMarket, $asiaMarket)
$matStart = [decimal[]](-0.001, -0.0005, 0.002)
$adminStart = [decimal[]](0.0277, 0.0390, 0.0375)
$loadStart = [decimal[]](0.98, 0.94, 1.02)

if (([decimal]100 / ([decimal]1.05 * [decimal]1.05)) -ne ([decimal]100 / [decimal]1.1025)) {
    throw 'Known discount check failed.'
}

function WeightedInput([decimal]$A, [decimal]$B, [decimal]$Progress) {
    return (1 - $Progress) * $A + $Progress * $B
}

function AuditTax([decimal]$Sales, [decimal]$Earnings, [decimal]$FiniteBenefit) {
    [decimal]$taxable = if ($Earnings -gt 0) { $Earnings } else { 0 }
    return $Sales * $baseTaxFraction + $taxable * $taxOnPositiveIncome - $FiniteBenefit
}

function Rebuild($C, [decimal]$Discount, [bool]$FlatDebt, [bool]$ConstantRatios) {
    [decimal]$debtBook = $auditDebt
    [decimal]$ppeBook = 1405
    [decimal]$intangibleBook = 282
    [decimal]$affiliateBook = 276
    [decimal]$pensionDue = 96
    [decimal]$coreBook = $filingCore + 16
    [decimal]$launchBook = 452
    [decimal]$operatingCash = 450
    [decimal]$preferredAndMinority = 381
    [decimal]$oldAssets = $ppeBook + $intangibleBook + 1808 + $affiliateBook + $filingOther - $pensionDue + $coreBook + $launchBook + $operatingCash
    [decimal]$commonBook = $oldAssets - $debtBook - $preferredAndMinority
    [decimal]$discountFactor = 1
    [decimal]$valueOfYears = 0
    [decimal]$lastRevenue = $fy27Net
    $out = [System.Collections.Generic.List[object]]::new()

    for ($i = 0; $i -lt 10; $i++) {
        [decimal]$industryFactor = $industryCycle[$i]
        [decimal]$regionalRevenue = 0
        [decimal]$cashContribution = 0
        [decimal]$depreciation = 0
        [decimal]$minoritySales = 0
        $regionSales = [decimal[]]::new(3)
        for ($j = 0; $j -lt 3; $j++) {
            $h = $history[$j]
            [decimal]$openingUnits = ($fy27Sales[$j] * $remainingFY27 / $fy27Prices[$j] + $fy28OpeningAnnualized[$j] * $daysFY28 / $fy28OpeningPrices[$j]) / 365
            [decimal]$openingSales = ($fy27Sales[$j] * $remainingFY27 + $fy28OpeningAnnualized[$j] * $daysFY28) / 365
            [decimal]$openingShare = $openingUnits / $marketSeries[$j][0]
            [decimal]$openingContent = $openingSales / $openingUnits
            if ($i -le 4) {
                [decimal]$progress = $firstTransition[$i]
                [decimal]$share = WeightedInput $openingShare $C.Share5[$j] $progress
                [decimal]$content = WeightedInput $openingContent $C.Price5[$j] $progress
                [decimal]$mat = WeightedInput $matStart[$j] $C.Material5[$j] $progress
                [decimal]$loading = WeightedInput $loadStart[$j] $C.LaborReset5[$j] $progress
                [decimal]$functionCost = WeightedInput $adminStart[$j] $C.Admin5[$j] $progress
            } else {
                [decimal]$progress = $C.SharePath[$i-5]
                [decimal]$priceProgress = $latePriceTransition[$i-5]
                [decimal]$share = WeightedInput $C.Share5[$j] $C.Share10[$j] $progress
                [decimal]$content = WeightedInput $C.Price5[$j] $C.Price10[$j] $priceProgress
                [decimal]$mat = WeightedInput $C.Material5[$j] $C.Material10[$j] $priceProgress
                [decimal]$loading = WeightedInput $C.LaborReset5[$j] $C.LaborReset10[$j] $progress
                [decimal]$functionCost = WeightedInput $C.Admin5[$j] $C.Admin10[$j] $progress
            }
            [decimal]$salesAtProgramMix = $marketSeries[$j][$i] * $share * $platformMixCycle[$i] * $content
            [decimal]$realizedSales = $salesAtProgramMix * $industryFactor
            [decimal]$surcharge = (1 - $industryFactor) / 100
            [decimal]$variableCost = $h.Materials / $h.Sales + $mat + $h.Labor / $h.Sales * (1 - $h.FixedLabor) + $functionCost + [decimal]1.5 * $surcharge
            [decimal]$fixedCost = $h.FixedLabor * $loading * $h.Labor * $fixedIndex[$i]
            $regionalRevenue += $realizedSales
            $cashContribution += (1 - $variableCost) * $realizedSales - $fixedCost
            $depreciation += ($realizedSales + $salesAtProgramMix) * $h.Dep / (2 * $h.Sales)
            $regionSales[$j] = $realizedSales
            if ($j -ne 1) { $minoritySales += $realizedSales }
        }

        [decimal]$sales = (1 - $eliminate) * $regionalRevenue
        [decimal]$affiliate = $C.Affiliate[$i]
        [decimal]$corporate = 90 * $fixedIndex[$i] + [decimal]0.002 * [math]::Max([decimal]0, $sales - 15168)
        [decimal]$sbc = [decimal]0.0023 * $sales
        [decimal]$amort = [math]::Min($intangibleBook, $acquiredAmortization[$i])
        [decimal]$da = $depreciation + $amort
        [decimal]$ebit = $cashContribution - $corporate - $sbc - $da - $C.Restruct[$i]
        [decimal]$capex = $sales * $C.Capex[$i]
        [decimal]$closeCore = $sales * $C.CoreWC[$i]
        [decimal]$closeLaunch = $sales * $C.Launch[$i]
        if ($ConstantRatios -and $i -gt 4) {
            $pre = $out[4]
            [decimal]$relative = $sales / $pre.Revenue
            $ebit = $relative * $pre.EBIT
            $capex = $relative * $pre.Capex
            $da = $relative * $pre.DA
            $amort = [math]::Min($intangibleBook, $relative * $pre.Amort)
            $depreciation = $da - $amort
            $closeCore = $relative * $pre.Core
            $closeLaunch = $relative * $pre.Launch
        }
        [decimal]$interest = $debtBook * $C.Interest[$i]
        [decimal]$tax = AuditTax $sales ($ebit - $interest) $sharedTaxShield[$i]
        [decimal]$minority = $minoritySales * [decimal]0.0078 * $platformMixCycle[$i]
        [decimal]$commonIncome = $ebit + $affiliate - $interest - $tax - $minority
        [decimal]$affiliateReinvestment = 4 + (1 - $sharedAffiliatePayout[$i]) * $affiliate
        [decimal]$cashClose = 100 + 350 * $sales / $fy27Net
        [decimal]$pensionCash = [math]::Min([decimal]12, $pensionDue)
        [decimal]$workingInvestment = $closeCore - $coreBook + $closeLaunch - $launchBook
        [decimal]$otherInvestment = $affiliateReinvestment + $pensionCash + $cashClose - $operatingCash
        [decimal]$capitalDeployment = $capex + $workingInvestment + $otherInvestment - $da
        [decimal]$debtFlow = if ($FlatDebt) { 0 } else { $capitalDeployment * $auditLeverage }
        [decimal]$cashToOwner = $commonIncome + $da - $capex - $workingInvestment - $otherInvestment + $debtFlow
        $discountFactor /= 1 + $Discount
        $valueOfYears += $discountFactor * $cashToOwner

        $ppeBook += $capex - $depreciation
        $intangibleBook -= $amort
        $affiliateBook += $affiliateReinvestment
        $pensionDue -= $pensionCash
        $debtBook += $debtFlow
        $commonBook += $commonIncome - $cashToOwner
        $coreBook = $closeCore
        $launchBook = $closeLaunch
        $operatingCash = $cashClose
        [decimal]$newAssets = $ppeBook + $intangibleBook + 1808 + $affiliateBook + $filingOther - $pensionDue + $coreBook + $launchBook + $operatingCash
        [decimal]$netAssetChange = $newAssets - $oldAssets
        [decimal]$balanceGap = $newAssets - ($debtBook + $preferredAndMinority + $commonBook)
        if ([math]::Abs($balanceGap) -gt [decimal]0.000000000001 -or [math]::Abs($netAssetChange - $capitalDeployment) -gt [decimal]0.000000000001) {
            throw "Asset or funding identity failed for $($C.ID) period $($i + 1)."
        }
        $oldAssets = $newAssets
        $out.Add([pscustomobject]@{ ID=$C.ID; P=$i+1; End=$date.AddYears($i+1).ToString('yyyy-MM-dd'); Revenue=$sales;
            America=$regionSales[0]; EMEA=$regionSales[1]; Asia=$regionSales[2]; EBITDA=$cashContribution-$corporate+$affiliate;
            EBIT=$ebit; Growth=$sales/$lastRevenue-1; Affiliate=$affiliate; Minority=$minority; Interest=$interest; Tax=$tax;
            CommonIncome=$commonIncome; Amort=$amort; DA=$da; Capex=$capex; Core=$coreBook; Launch=$launchBook; WC=$workingInvestment;
            OtherInvestment=$otherInvestment; NewDebt=$debtFlow; Debt=$debtBook; CommonBook=$commonBook;
            Assets=$newAssets; FCFE=$cashToOwner; BalanceGap=$balanceGap; DiscountFactor=$discountFactor })
        $lastRevenue = $sales
    }
    $last = $out[9]
    [decimal]$termRevenue = $last.Revenue * (1 + $auditG)
    [decimal]$termOperating = (1 + $auditG) * $last.EBIT
    [decimal]$termAffiliate = $last.Affiliate * (1 + $auditG)
    [decimal]$termMinority = (1 + $auditG) * $last.Minority
    [decimal]$termInterest = $debtBook * $C.Interest[9]
    [decimal]$termNopat = $termOperating + $termAffiliate - (AuditTax $termRevenue $termOperating 0)
    [decimal]$termNI = $termOperating + $termAffiliate - $termMinority - $termInterest - (AuditTax $termRevenue ($termOperating - $termInterest) 0)
    [decimal]$termInvest = $termNopat / $Discount * $auditG
    [decimal]$termFinancing = if ($FlatDebt) { 0 } else { $auditLeverage * $termInvest }
    [decimal]$termValue = ($termNI + $termFinancing - $termInvest) / ($Discount - $auditG)
    [decimal]$raw = ($valueOfYears + $discountFactor * $termValue + $auditExcess) / $auditShares
    [decimal]$price = [math]::Max([decimal]0, $raw)
    return [pscustomobject]@{ ID=$C.ID; Name=$C.Name; Probability=$C.Probability; Price=$price; Raw=$raw;
        PVYears=$valueOfYears; PVTerminal=$discountFactor*$termValue; NOPAT=$termNopat; TermInvestment=$termInvest;
        TermNI=$termNI; TermOwnerCash=$termNI+$termFinancing-$termInvest; P5=$out[4].Revenue; P10=$last.Revenue;
        P5Gap=$out[4].Revenue/$C.P5Target-1; P10Gap=$last.Revenue/$C.P10Target-1; Years=$out.ToArray() }
}

# The distress waterfall is independently reconstructed from the FYE assets and stated haircuts.
[decimal]$distressSale = [decimal]400 + [decimal]1975 * [decimal]0.75 + [decimal]690 * [decimal]0.40 + [decimal]1401 * [decimal]0.45 + [decimal]267 * [decimal]0.65 + ([decimal]495 + 986) * [decimal]0.20
[decimal]$distressClaims = $auditDebt + [decimal]2654 * [decimal]0.65 + 150
[decimal]$distressRaw = ($distressSale - $distressClaims) / $auditShares
[decimal]$distressPrice = [math]::Max([decimal]0, $distressRaw)

$result = foreach ($c in $cases) { Rebuild $c $auditR $false $false }
$display = foreach ($case in $result) {
    [pscustomobject]@{ ID=$case.ID; Name=$case.Name; Probability=$case.Probability; Value=[math]::Round($case.Price, 2, 'AwayFromZero'); Raw=$case.Raw }
}
$display += [pscustomobject]@{ ID='D'; Name='Funding Failure'; Probability=[decimal]0.05; Value=$distressPrice; Raw=$distressRaw }
[decimal]$auditUnrounded = 0
[decimal]$auditPrinted = 0
[decimal]$sum = 0
foreach ($row in $display) {
    $auditPrinted += $row.Probability * $row.Value
    $sum += $row.Probability
    if ($row.Probability -ge [decimal]0.10 -and ($row.Probability % [decimal]0.05) -ne 0) { throw 'Probability step mismatch.' }
    if (($row.Probability % [decimal]0.01) -ne 0) { throw 'Probability step mismatch.' }
}
foreach ($row in $result) { $auditUnrounded += $row.Price * $row.Probability }
if ([math]::Abs($sum - 1) -gt [decimal]0.000000001) { throw 'Incorrect outcome probability total.' }

# Cross-check independently reconstructed annual results against the prior schedules only after rebuilding.
$schedule = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.csv')
$savedValues = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv')
$oldSensitivity = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-sensitivities.csv')
$paired = @{ Sales='Revenue'; AM='America'; EU='EMEA'; AS='Asia'; AdjustedEBITDA='EBITDA'; EBIT='EBIT'; AffiliateIncome='Affiliate';
    NCI='Minority'; Interest='Interest'; Tax='Tax'; CommonNI='CommonIncome'; DA='DA'; Capex='Capex'; CoreWC='Core'; Launch='Launch';
    WCInvestment='WC'; OtherInvestment='OtherInvestment'; NetBorrowing='NewDebt'; Debt='Debt'; CommonEquity='CommonBook';
    NetOperatingAssets='Assets'; OwnerCash='FCFE' }
[decimal]$maxDiff = 0
foreach ($case in $result) {
    foreach ($new in $case.Years) {
        $old = $schedule | Where-Object { $_.ID -eq $new.ID -and [int]$_.P -eq $new.P }
        foreach ($key in $paired.Keys) {
            [decimal]$difference = [math]::Abs([decimal]$old.$key - [decimal]$new.($paired[$key]))
            $maxDiff = [math]::Max($maxDiff, $difference)
            if ($difference -gt [decimal]0.000000000001) { throw "Prior schedule differs in $($new.ID) P$($new.P) $key by $difference." }
        }
    }
    $saved = $savedValues | Where-Object ID -eq $case.ID
    if ([math]::Abs([decimal]$saved.RawPerShare - $case.Raw) -gt [decimal]0.000000000001) { throw 'Raw equity value differs.' }
}

$sensitivity = foreach ($c in $cases) {
    $low = Rebuild $c ($auditR - [decimal]0.01) $false $false
    $high = Rebuild $c ($auditR + [decimal]0.01) $false $false
    $none = Rebuild $c $auditR $true $false
    $hold = Rebuild $c $auditR $false $true
    $old = $oldSensitivity | Where-Object ID -eq $c.ID
    foreach ($comparison in @(@($low.Price, $old.Minus100bp), @($high.Price, $old.Plus100bp), @($none.Price, $old.NoNewBorrow), @($hold.Price, $old.HoldPreFadeRatios))) {
        if ([math]::Abs([decimal]$comparison[0] - [decimal]$comparison[1]) -gt [decimal]0.000000000001) { throw 'Sensitivity differs.' }
    }
    [pscustomobject]@{ ID=$c.ID; LowRate=$low.Price; HighRate=$high.Price; NoBorrow=$none.Price; HoldP5=$hold.Price }
}

$result | ForEach-Object { $_.Years } | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-independent-years.csv')
$result | Select-Object * -ExcludeProperty Years | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-independent-values.csv')
$display | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-checked-outcomes.csv')
$sensitivity | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-independent-sensitivities.csv')

[pscustomobject]@{ Rate=$auditR; NominalGrowth=$auditG; DebtShare=$auditLeverage; Shares=$auditShares; ExcessAssets=$auditExcess;
    ProbabilityTotal=$sum; DiscountP10=$result[0].Years[9].DiscountFactor; MaximumAnnualDifference=$maxDiff;
    PrivateUnroundedWeighted=$auditUnrounded; WeightedFromPrintedRows=$auditPrinted; RequiredHeadline=[math]::Round($auditPrinted,2,'AwayFromZero');
    DistressAssets=$distressSale; DistressClaims=$distressClaims; DistressDeficit=$distressSale-$distressClaims } | Format-List
$display | Format-Table -AutoSize
$result | Select-Object ID,P5,P10,NOPAT,TermInvestment,PVYears,PVTerminal | Format-Table -AutoSize
if ($ShowYears) { $result | ForEach-Object { $_.Years } | Select-Object ID,P,Revenue,EBIT,CommonIncome,FCFE,Debt,Assets,BalanceGap | Format-Table -AutoSize }
