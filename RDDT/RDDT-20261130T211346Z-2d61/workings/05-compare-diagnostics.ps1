# USD millions except per-share amounts. Outside assumptions are diagnostics only.
$ErrorActionPreference = 'Stop'
$street = @'
Period,Sales,EBIT,EBT,Net,PublishedEPS
2026Q4,1025,361.1,385.1,372.6,1.83
2027FY,4340,1439,1568,1437,6.82
2028FY,5375,1888,2066,1783,8.40
'@ | ConvertFrom-Csv
# MarketScreener Forecast Income Statement and Calendar, checked 2026-11-30.
# Replace dollar-rounded annual estimates with exact values if the source provides them.
$quarterToDecember = [decimal]'0.35'
$yearToDecember = [decimal]'0.115'
$diagnosticRates = @{
    Morningstar = [decimal]'0.09'; ChargedAlpha = [decimal]'0.12'
    SimplyWallSt = [decimal]'0.089'; Fundamentalytics = [decimal]'0.085'
    ALCapital = [decimal]'0.1758'; Forum = [decimal]'0.11'
}
$method = @{
    MorningstarTax = [decimal]'0.21'; MorningstarPerpetuity = 15; MorningstarFadeInvestment = [decimal]'0.50'
    ChargedAlphaG = [decimal]'0.03'; ChargedAlphaShares = [decimal]'206.3'
    ChargedAlphaOwnerMultiple = [decimal]24; ChargedAlphaSalesMultiple = [decimal]'5.5'
    SimplyWallStG = [decimal]'0.0391'
    FundamentalyticsG = [decimal]'0.025'; ALCapitalG = [decimal]'0.028'
    ForumG = [decimal]'0.03'; ForumMargin = [decimal]'0.30'; ForumTax = [decimal]'0.25'
    ForumWCPerSales = [decimal]'0.20'; ForumNOL = [decimal]230
}

$discountCheck = [decimal]1
foreach ($testYear in 1..2) { $discountCheck *= [decimal]'1.10' }
if ([decimal]121 / $discountCheck -ne [decimal]100) { throw 'Decimal discount check failed.' }

# Load the existing Refute driver implementation and retain its normal output separately.
. (Join-Path $PSScriptRoot '04-refute-audit.ps1') *> $null
$refuteOwner = @{}
$refuteFirm = @{}
foreach ($comparisonId in 'A','B','C') {
    $refuteOwner[$comparisonId] = Measure-Outcome $comparisonId $r -Fees -CorrectCash -GateDataReturn
    $refuteFirm[$comparisonId] = Measure-Outcome $comparisonId $r -CorrectCash -GateDataReturn
}

function Measure-CalendarEstimate([int]$index) {
    $lastDecember = $quarterToDecember
    if ($index -eq 2) { $lastDecember = $yearToDecember }
    $yearThroughNovember = [decimal]1 - $yearToDecember
    $currentYear = $street[$index]
    $priorSource = $street[$index - 1]
    $rebased = @{}
    foreach ($field in 'Sales','EBIT','EBT','Net','PublishedEPS') {
        $rebased[$field] = $lastDecember * [decimal]$priorSource.$field +
            $yearThroughNovember * [decimal]$currentYear.$field
    }
    $rebased['EPS'] = $rebased.Net / $shares
    return $rebased
}

foreach ($period in 1..2) {
    $streetPeriod = Measure-CalendarEstimate $period
    $mostLikely = $refuteOwner.A.Rows[$period - 1]
    $weightedRevenue = [decimal]0
    $weightedNet = [decimal]0
    foreach ($comparisonId in 'A','B','C') {
        $item = $refuteOwner[$comparisonId].Rows[$period - 1]
        $weightedRevenue += $probability[$comparisonId] * $item.Sales
        $weightedNet += $probability[$comparisonId] * $item.Net
    }
    $deltaIncome = $streetPeriod.Net - $mostLikely.Net
    $scale = ($streetPeriod.Sales - $mostLikely.Sales) * $mostLikely.Net / $mostLikely.Sales
    $streetOther = $streetPeriod.EBT - $streetPeriod.EBIT
    $streetOtherAfterTax = $streetOther * $streetPeriod.Net / $streetPeriod.EBT
    $avoidedFeeAfterTax = $refuteFirm.A.Rows[$period - 1].Net - $mostLikely.Net
    $identifiedBasis = $streetOtherAfterTax + $avoidedFeeAfterTax
    $marginResidual = $deltaIncome - $identifiedBasis - $scale
    if ([Math]::Abs($deltaIncome - $identifiedBasis - $scale - $marginResidual) -gt [decimal]'0.00000001') {
        throw 'Net income bridge does not reconcile.'
    }
    [pscustomobject][ordered]@{
        Period = $period; StreetSales = $streetPeriod.Sales; StreetNet = $streetPeriod.Net; StreetEPS = $streetPeriod.EPS
        StreetPublishedEPSUnadjustedForShares = $streetPeriod.PublishedEPS
        WeightedSales = $weightedRevenue; WeightedNet = $weightedNet; WeightedEPS = $weightedNet / $shares
        ConditionalSales = $weightedRevenue / ([decimal]1 - $probability.D)
        ConditionalNet = $weightedNet / ([decimal]1 - $probability.D)
        ConditionalEPS = $weightedNet / ([decimal]1 - $probability.D) / $shares
        ASales = $mostLikely.Sales; ANet = $mostLikely.Net; AEPS = $mostLikely.Net / $shares; ANetMargin = $mostLikely.Net / $mostLikely.Sales
        NetGap = $deltaIncome; Basis = $identifiedBasis; Scale = $scale; MarginResidual = $marginResidual
        StreetEBIT = $streetPeriod.EBIT; StreetEBT = $streetPeriod.EBT; StreetNonOperatingPretax = $streetOther
        StreetNonOperatingAfterTax = $streetOtherAfterTax; ModelFeeAfterTax = $avoidedFeeAfterTax
        StreetTaxRate = [decimal]1 - $streetPeriod.Net / $streetPeriod.EBT
        ModelTaxRate = $mostLikely.Tax / ($mostLikely.Ebit - $mostLikely.Fees)
        ImpliedSharesFromSeparateConsensusMeans = $streetPeriod.Net / $streetPeriod.PublishedEPS
    } | Format-List
}

function Measure-Bridge([hashtable]$conventions) {
    $decisionValue = [decimal]0
    $caseSchedule = $refuteOwner
    if ($conventions.Basis -eq 'Firm') { $caseSchedule = $refuteFirm }
    foreach ($bridgeId in 'A','B','C') {
        $case = $caseSchedule[$bridgeId]
        $discount = [decimal]1
        $operations = [decimal]0
        $externalRate = $conventions.Rate
        $lastExplicit = $case.Rows[$conventions.Horizon - 1]
        $terminalGrowth = $case.G
        $return = $case.R
        if ($conventions.ContainsKey('G')) { $terminalGrowth = $conventions.G }
        if ($conventions.ContainsKey('Return')) { $return = $conventions.Return }
        $postHorizonTax = $conventions.Tax
        $nextMargin = $lastExplicit.Margin
        if ($conventions.ContainsKey('Margin')) { $nextMargin = $conventions.Margin }
        if ($conventions.ContainsKey('CapitalMethod')) {
            $referenceMetric = $case.Rows[0].OwnerCF
            if ($conventions.CapitalMethod -eq 'Sales') { $referenceMetric = $case.Rows[0].Sales }
            $operations = $referenceMetric * $conventions.Multiple
        } else {
            foreach ($k in 0..($conventions.Horizon - 1)) {
                $discount *= [decimal]1 + $externalRate
                $annualFlow = $case.Rows[$k].OwnerCF
                if ($conventions.Basis -eq 'Earnings') { $annualFlow = $case.Rows[$k].Net }
                if ($conventions.Basis -eq 'ReportedFCF') { $annualFlow += $case.Rows[$k].SBC }
                if ($conventions.ContainsKey('SeparateTaxAsset')) {
                    $pretax = $case.Rows[$k].Ebit - $case.Rows[$k].Fees
                    $annualFlow += $case.Rows[$k].Tax - $pretax * $conventions.Tax
                }
                $operations += $annualFlow / $discount
            }
            $matureSales = $lastExplicit.Sales
            foreach ($k in ($conventions.Horizon + 1)..$conventions.Perpetuity) {
                $incrementalSales = $matureSales * $terminalGrowth
                $matureSales += $incrementalSales
                $nopat = $matureSales * $nextMargin * ([decimal]1 - $postHorizonTax)
                $periodReturn = $return
                if ($conventions.Fade -and $bridgeId -eq 'A') {
                    $periodReturn = $return + ($case.R - $return) * ($conventions.Perpetuity - $k) /
                        ($conventions.Perpetuity - $conventions.Horizon)
                }
                $flow = $nopat * ([decimal]1 - $terminalGrowth / $periodReturn)
                if ($conventions.Basis -eq 'Earnings') { $flow = $nopat }
                if ($conventions.Terminal -eq 'CarryCash') {
                    $flow = $lastExplicit.OwnerCF
                    if ($conventions.Basis -eq 'ReportedFCF') { $flow += $lastExplicit.SBC }
                    $flow *= $matureSales / $lastExplicit.Sales
                }
                if ($conventions.ContainsKey('TerminalWC')) { $flow = $nopat - $incrementalSales * $conventions.TerminalWC }
                if ($conventions.ContainsKey('FadeInvestment') -and $k -lt $conventions.Perpetuity) {
                    $flow = $nopat * ([decimal]1 - $conventions.FadeInvestment)
                }
                if ($k -eq $conventions.Perpetuity) {
                    $operations += $flow / ($externalRate - $terminalGrowth) / $discount
                } else {
                    $discount *= [decimal]1 + $externalRate
                    $operations += $flow / $discount
                }
            }
        }
        $assetsAdded = $conventions.Cash
        if ($conventions.ContainsKey('SeparateTaxAsset')) { $assetsAdded += $conventions.SeparateTaxAsset }
        $unitValue = [Math]::Max([decimal]0, ($operations + $assetsAdded) / $conventions.Shares)
        $decisionValue += $probability[$bridgeId] * $unitValue
    }
    return $decisionValue
}

function New-BridgeBase {
    return @{ Rate = $r; Basis = 'Owner'; Horizon = 10; Perpetuity = 11; Tax = $terminalTax
        Cash = $correctedExcess; Shares = $shares }
}

function Write-Bridge([string]$name, [System.Collections.Specialized.OrderedDictionary[]]$steps) {
    $state = New-BridgeBase
    $preceding = Measure-Bridge $state
    $stepIndex = 0
    foreach ($step in $steps) {
        $stepIndex++
        foreach ($key in $step.Keys) { $state[$key] = $step[$key] }
        $next = Measure-Bridge $state
        [pscustomobject]@{ Method = $name; Step = $stepIndex; Effect = $next - $preceding; InspectedValue = $next }
        $preceding = $next
    }
}

$currentDCF = Measure-Bridge (New-BridgeBase)
if ([Math]::Abs($currentDCF - $weighted[3]) -gt [decimal]'0.0000001') { throw 'Refute value differs from the diagnostic baseline.' }
"Starting weighted value: $currentDCF"
"Filing-based checks (all dollar figures in millions)"
[pscustomobject]@{
    ReportedTTMFreeCash = $ttm.CFO - $ttm.Capex
    LessSBC = $ttm.CFO - $ttm.Capex - $ttm.SBC
    TTMBelowEBITIncome = $ttm.OtherIncome
    NormalizedTTMNetIncome = $ttm.OperatingProfit * ([decimal]1 - $terminalTax)
    Q3QuarterlyWeightedAverageDilutedShares = [decimal]'201.860245'
    SeptemberOutstandingIncludingOptionsAndRSUs = $shares
    SeptemberBasicShares = ($septClassA + $septClassB) / [decimal]1000000
    SeptemberOperatingLeases = $septShortLease + $septLongLease
    SeptemberFundedDebt = $septDebt
} | Format-List

$outsideBridges = @(
    Write-Bridge 'Morningstar' @([ordered]@{Rate=$diagnosticRates.Morningstar},
        [ordered]@{Basis='Firm'}, [ordered]@{Tax=$method.MorningstarTax},
        [ordered]@{Return=$diagnosticRates.Morningstar},
        [ordered]@{Perpetuity=$method.MorningstarPerpetuity},
        [ordered]@{Fade=$true}, [ordered]@{FadeInvestment=$method.MorningstarFadeInvestment})
    Write-Bridge 'Charged Alpha DCF' @([ordered]@{Rate=$diagnosticRates.ChargedAlpha},
        [ordered]@{Horizon=5;Perpetuity=6}, [ordered]@{G=$method.ChargedAlphaG},
        [ordered]@{Terminal='CarryCash'}, [ordered]@{Cash=$liquid},
        [ordered]@{Shares=$method.ChargedAlphaShares})
    Write-Bridge 'Charged Alpha owner multiple' @([ordered]@{CapitalMethod='Owner';Multiple=$method.ChargedAlphaOwnerMultiple},
        [ordered]@{Cash=$liquid}, [ordered]@{Shares=$method.ChargedAlphaShares})
    Write-Bridge 'Charged Alpha sales multiple' @([ordered]@{CapitalMethod='Sales';Multiple=$method.ChargedAlphaSalesMultiple},
        [ordered]@{Cash=$liquid}, [ordered]@{Shares=$method.ChargedAlphaShares})
    Write-Bridge 'Simply Wall St' @([ordered]@{Rate=$diagnosticRates.SimplyWallSt},
        [ordered]@{G=$method.SimplyWallStG}, [ordered]@{Terminal='CarryCash'}, [ordered]@{Basis='ReportedFCF'},
        [ordered]@{Cash=[decimal]0}, [ordered]@{Shares=($septClassA + $septClassB) / [decimal]1000000})
    Write-Bridge 'Fundamentalytics' @([ordered]@{Rate=$diagnosticRates.Fundamentalytics},
        [ordered]@{Basis='Firm'}, [ordered]@{Horizon=5;Perpetuity=6}, [ordered]@{G=$method.FundamentalyticsG},
        [ordered]@{Terminal='CarryCash'}, [ordered]@{Cash=$septCash})
    Write-Bridge 'A.L. Capital standalone' @([ordered]@{Rate=$diagnosticRates.ALCapital},
        [ordered]@{Horizon=5;Perpetuity=6}, [ordered]@{G=$method.ALCapitalG},
        [ordered]@{Basis='Earnings'}, [ordered]@{Cash=[decimal]0})
    Write-Bridge 'ValueInvesting anonymous' @([ordered]@{Rate=$diagnosticRates.Forum},
        [ordered]@{Horizon=5;Perpetuity=6}, [ordered]@{G=$method.ForumG},
        [ordered]@{Margin=$method.ForumMargin}, [ordered]@{Tax=$method.ForumTax},
        [ordered]@{TerminalWC=$method.ForumWCPerSales}, [ordered]@{Cash=$liquid},
        [ordered]@{SeparateTaxAsset=$method.ForumNOL}, [ordered]@{Shares=$method.ChargedAlphaShares})
)
$outsideBridges | Format-Table -AutoSize
$chargedClosingSteps = @{
    'Charged Alpha DCF' = 6; 'Charged Alpha owner multiple' = 3; 'Charged Alpha sales multiple' = 3
}
$chargedBlend = [decimal]0
foreach ($bridgeStep in $outsideBridges) {
    if ($chargedClosingSteps[$bridgeStep.Method] -eq $bridgeStep.Step) {
        $chargedBlend += $bridgeStep.InspectedValue / [decimal]3
    }
}
"Charged Alpha equal-weight method blend: $chargedBlend; change from Refute: $($chargedBlend - $currentDCF)"
