$ErrorActionPreference = 'Stop'
# USD millions and millions of shares, except discount/growth and per-share values.
$reviewedModel = Join-Path $PSScriptRoot '04-refute-recompute.ps1'
$ids = @('A','B','C','D')
$probability = @{ A = [decimal]'.30'; B = [decimal]'.50'; C = [decimal]'.15'; D = [decimal]'.04'; E = [decimal]'.01' }
$growth = @{ A = [decimal]'.03'; B = [decimal]'.025'; C = [decimal]'.02'; D = [decimal]'.0225' }
$terminalReturn = @{ A = [decimal]'.155'; B = [decimal]'.125'; C = [decimal]'.0934'; D = [decimal]'.115' }
$initialDiscount = [decimal]'.0934'
$valuationShares = [decimal]'406.316147'
$carryingDebt = [decimal]9055
$cashTaxTerminal = [decimal]'.215'

# MarketScreener quarterly and annual tables, observed 2026-11-30.
$outsideQ426 = [decimal[]]@('2172','455.6')
$outsideFY27 = [decimal[]]@('9319','2402')
$outsideFY28 = [decimal[]]@('9630','2536')
$outsideQ427 = [decimal[]]@('2182','461.8')
$outsideNine27 = [decimal[]]@(
    ([decimal]2237+[decimal]2447+[decimal]2410), ([decimal]'573.5'+[decimal]'713.2'+[decimal]'592.9'))
$outsideNine28 = [decimal[]]@(
    ([decimal]2318+[decimal]2539+[decimal]2495), ([decimal]571+[decimal]722+[decimal]583))
# Zoetis filings and guidance, used solely for basis and attribution comparisons.
$asReportedNine26 = [decimal]1883
$asAdjustedNine26 = [decimal]2147
$fy26GaapMidpoint = [decimal]2320
$fy26AdjustedMidpoint = [decimal]2620
$outsideJuneCarryingDebt = [decimal]9048
$outsideJuneCash = [decimal]1476
$outsideJuneInvestments = [decimal]200
$septemberNotes = [decimal]9049
$septemberCash = [decimal]1333
$septemberInvestments = [decimal]200
$restrictedCash = [decimal]2
$latestRecastQ4Revenue = [decimal]2259
$latestRecastQ4NetIncome = [decimal]534
$oldQ4Revenue = [decimal]2387
$oldQ4NetIncome = [decimal]603
$latestNineRevenue = [decimal]7121
$filed2025Revenue = [decimal]9467
$filed2025NetIncome = [decimal]2673
$alignedNine25Revenue = [decimal]7094
$alignedNine25NetIncome = [decimal]2049

# Outside conventions for isolated diagnostics.
$mstarFadeLower = 10
$mstarFadeUpper = 15
$mchDiscount = [decimal]'.08'
$mchHorizon = 5
$mchNetDebt = [decimal]7372
$mchShares = [decimal]421
$mchMultiple = [decimal]11
$mchGordon = [decimal]'.025'
$swsDiscount = [decimal]'.0745'
$swsGovernmentBenchmark = [decimal]'.0391'
$communityDiscount = [decimal]'.0711'

function Add ([decimal[]]$Amounts) {
    $total = [decimal]0
    foreach ($n in $Amounts) { $total += $n }
    $total
}
function Format-Amounts ([decimal[]]$Amounts) {
    ($Amounts | ForEach-Object {
        $_.ToString('F9',[Globalization.CultureInfo]::InvariantCulture)
    }) -join '|'
}
$known = [decimal]1
foreach ($period in 1..2) { $known *= [decimal]'1.10' }
if ([decimal]121/$known -ne [decimal]100) { throw 'Decimal check' }
if ((Add @($probability.Values)) -ne 1) { throw 'Incorrect outcome probabilities' }

$report = & $reviewedModel -Detail
$model = @{}
$terminal = @{}
foreach ($id in $ids) { $model[$id] = [Collections.Generic.List[string]]::new() }
$startWeighted = [decimal]0
foreach ($line in $report) {
    $parts = $line.Split('|')
    if ($parts[0] -eq 'Year') { $model[$parts[1]].Add($line.Split('|',3)[2]) }
    if ($parts[0] -eq 'Terminal') {
        $terminal[$parts[1]] = [decimal[]]$parts[2..($parts.Count-1)]
    }
    if ($parts[0] -eq 'Weighted') { $startWeighted = [decimal]$parts[2] }
    if ($parts[0] -eq 'Constants') {
        $excess = [decimal]$parts[3]
        $leverageShare = [decimal]$parts[2]
    }
}
foreach ($id in $ids) {
    $model[$id] = @($model[$id] | ConvertFrom-Csv)
    if ($model[$id].Count -ne 10) { throw "Missing $id annual model observations" }
}
$goingConcernProbability = Add @($ids | ForEach-Object { $probability[$_] })
$p1 = [decimal[]]@(0,0)
$p2 = [decimal[]]@(0,0)
$p1Annual = [decimal[]]@(0,0)
$q428Implied = [decimal[]]@(0,0)
for ($i=0; $i -lt 2; $i++) {
    $q428Implied[$i] = $outsideFY28[$i]-$outsideNine28[$i]
    $p1[$i] = $outsideQ426[$i]/3+$outsideNine27[$i]+$outsideQ427[$i]*2/3
    $p2[$i] = $outsideQ427[$i]/3+$outsideNine28[$i]+$q428Implied[$i]*2/3
    $p1Annual[$i] = $outsideQ426[$i]/3+$outsideFY27[$i]-$outsideQ427[$i]/3
}
"Raw|Q428 inferred|$(Format-Amounts $q428Implied)"
"Raw|FY27 annual less quarters|$(Format-Amounts @(($outsideFY27[0]-$outsideNine27[0]-$outsideQ427[0]),($outsideFY27[1]-$outsideNine27[1]-$outsideQ427[1])))"
"Raw|P1 annual sensitivity|$(Format-Amounts @($p1Annual[0],$p1Annual[1],($p1Annual[1]/$valuationShares)))"
$decemberBasisReference = (($fy26AdjustedMidpoint-$asAdjustedNine26)-
    ($fy26GaapMidpoint-$asReportedNine26))/3
"Raw|December company adjusted-to-GAAP reference|$(Format-Amounts @($decemberBasisReference))"
"Raw|TTM aligned and original-Q4 splice|$(Format-Amounts @(($latestNineRevenue+$latestRecastQ4Revenue),($asReportedNine26+$latestRecastQ4NetIncome),($latestNineRevenue+$oldQ4Revenue),($asReportedNine26+$oldQ4NetIncome)))"
"Raw|Mixed filed annual and aligned 9M comparator|$(Format-Amounts @(($filed2025Revenue+$latestNineRevenue-$alignedNine25Revenue),($filed2025NetIncome+$asReportedNine26-$alignedNine25NetIncome)))"
"Raw|June and September net debt headline|$(Format-Amounts @(($outsideJuneCarryingDebt-$outsideJuneCash-$outsideJuneInvestments),($septemberNotes-$septemberCash-$septemberInvestments+$restrictedCash)))"

foreach ($period in 1..2) {
    $idx = $period - 1
    $rebased = $p1
    if ($period -eq 2) { $rebased = $p2 }
    $revenue = [decimal]0
    $earnings = [decimal]0
    foreach ($id in $ids) {
        $revenue += [decimal]$model[$id][$idx].Sales*$probability[$id]
        $earnings += [decimal]$model[$id][$idx].NI*$probability[$id]
    }
    $revenue /= $goingConcernProbability
    $earnings /= $goingConcernProbability
    $b = $model.B[$idx]
    $bsales = [decimal]$b.Sales
    $bearnings = [decimal]$b.NI
    $gap = $rebased[1] - $bearnings
    $scale = ($rebased[0] - $bsales)*$bearnings/$bsales
    "Consensus|$period|MarketScreener rebased|$(Format-Amounts @($rebased[0],$rebased[1],($rebased[1]/$valuationShares)))"
    "Consensus|$period|Conditional model|$(Format-Amounts @($revenue,$earnings,($earnings/$valuationShares)))"
    "Consensus|$period|Outcome B|$(Format-Amounts @($bsales,$bearnings,($bearnings/$valuationShares)))"
    "Gap|$period|$(Format-Amounts @($gap,$scale,($gap-$scale)))"
}

function Firm-Cash ($Row,[bool]$OmitOtherInvestment) {
    $taxRate = [decimal]$Row.Tax/([decimal]$Row.EBIT-[decimal]$Row.Interest)
    $workingInvestment = [decimal]$Row.Capex-[decimal]$Row.DandA+[decimal]$Row.ChangeWC
    if (!$OmitOtherInvestment) { $workingInvestment += [decimal]$Row.Other }
    [decimal]$Row.EBIT*(1-$taxRate)-$workingInvestment
}

function Get-DiagnosticValue {
    param(
        [decimal]$Discount = $initialDiscount,
        [int]$Horizon = 10,
        [switch]$Firm,
        [switch]$OmitOtherInvestment,
        [decimal]$UniformGrowth = -1,
        [switch]$MarketReturn,
        [switch]$RollFinalCash,
        [decimal]$ExitMultiple = 0,
        [int]$ExplicitFadeYears = 0,
        [decimal]$CommonShares = $valuationShares,
        [decimal]$NetDebtOverride = -1,
        [switch]$OmitExcess
    )

    $weighted = [decimal]0
    foreach ($id in $ids) {
        $rows = $model[$id]
        $factor = [decimal]1
        $pv = [decimal]0
        $endCash = [decimal]0
        foreach ($year in 1..$Horizon) {
            $row = $rows[$year - 1]
            $endCash = [decimal]$row.Owner
            if ($Firm) { $endCash = Firm-Cash $row $OmitOtherInvestment.IsPresent }
            $factor *= 1+$Discount
            $pv += $endCash/$factor
        }
        $g = $growth[$id]
        if ($UniformGrowth -ge 0) { $g = $UniformGrowth }
        if ($Discount -le $g) { throw 'Invalid terminal spread' }
        $return = $terminalReturn[$id]
        if ($MarketReturn) { $return = $Discount }
        if ($ExitMultiple -gt 0) {
            $terminalValue = $ExitMultiple*$endCash
        }
        elseif ($RollFinalCash) {
            $terminalValue = $endCash*(1+$g)/($Discount-$g)
        }
        else {
            $nopat = [decimal]$rows[$Horizon-1].EBIT*(1-$cashTaxTerminal)
            if ($ExplicitFadeYears -gt 0) {
                $moatYears = $ExplicitFadeYears
                if ($terminalReturn[$id] -eq $initialDiscount) { $moatYears = 1 }
                foreach ($j in 1..$moatYears) {
                    $nopat *= 1+$g
                    $fade = [decimal]$j/[decimal]$moatYears
                    $stepReturn = $terminalReturn[$id] + $fade*($Discount-$terminalReturn[$id])
                    $factor *= 1+$Discount
                    $pv += $nopat*(1-$g/$stepReturn)/$factor
                }
            }
            $nextNopat = $nopat*(1+$g)
            $reinvestment = $nextNopat*$g/$return
            $creditForOwners = [decimal]0
            if (!$Firm) {
                $afterTaxInterest = $terminal[$id][2]-$terminal[$id][3]
                $creditForOwners = $leverageShare*$reinvestment-$afterTaxInterest
            }
            $terminalValue = ($nextNopat-$reinvestment+$creditForOwners)/($Discount-$g)
        }

        $equityAdjustment = $excess
        if ($OmitExcess) { $equityAdjustment = [decimal]0 }
        if ($Firm) { $equityAdjustment -= $carryingDebt }
        if ($NetDebtOverride -ge 0) { $equityAdjustment = -$NetDebtOverride }
        $commonValue = [Math]::Max([decimal]0,($pv+$terminalValue/$factor+$equityAdjustment)/$CommonShares)
        $weighted += $probability[$id]*$commonValue
    }
    $weighted
}
function Bridge-Row ([string]$Label,[decimal]$Before,[decimal]$After) {
    "Bridge|$Label|$(Format-Amounts @($Before,$After,($After-$Before)))"
}
$checkOwner = Get-DiagnosticValue
if ([Math]::Abs($checkOwner-$startWeighted) -gt [decimal]'.000001') { throw 'Corrected owner DCF failed to reproduce' }
$firmBasis = Get-DiagnosticValue -Firm
Bridge-Row 'Morningstar firm basis' $startWeighted $firmBasis
$terminalMarket = Get-DiagnosticValue -Firm -MarketReturn
Bridge-Row 'Morningstar terminal market return' $firmBasis $terminalMarket
$lowFade = Get-DiagnosticValue -Firm -MarketReturn -ExplicitFadeYears $mstarFadeLower
$highFade = Get-DiagnosticValue -Firm -MarketReturn -ExplicitFadeYears $mstarFadeUpper
Bridge-Row 'Morningstar finite fade ten' $terminalMarket $lowFade
Bridge-Row 'Morningstar finite fade fifteen' $terminalMarket $highFade

Bridge-Row 'MCH firm basis' $startWeighted $firmBasis
$mchRate = Get-DiagnosticValue -Firm -Discount $mchDiscount
Bridge-Row 'MCH discount' $firmBasis $mchRate
$mchFive = Get-DiagnosticValue -Firm -Discount $mchDiscount -Horizon $mchHorizon
Bridge-Row 'MCH horizon' $mchRate $mchFive
$mchSimple = Get-DiagnosticValue -Firm -OmitOtherInvestment -Discount $mchDiscount -Horizon $mchHorizon
Bridge-Row 'MCH other investment omitted from explicit cash flow' $mchFive $mchSimple
$mchExit = Get-DiagnosticValue -Firm -OmitOtherInvestment -Discount $mchDiscount -Horizon $mchHorizon -ExitMultiple $mchMultiple
Bridge-Row 'MCH exit terminal' $mchSimple $mchExit
$mchDebt = Get-DiagnosticValue -Firm -OmitOtherInvestment -Discount $mchDiscount -Horizon $mchHorizon -ExitMultiple $mchMultiple -NetDebtOverride $mchNetDebt
Bridge-Row 'MCH June net debt' $mchExit $mchDebt
$mchDenom = Get-DiagnosticValue -Firm -OmitOtherInvestment -Discount $mchDiscount -Horizon $mchHorizon -ExitMultiple $mchMultiple -NetDebtOverride $mchNetDebt -CommonShares $mchShares
Bridge-Row 'MCH denominator' $mchDebt $mchDenom
$mchG = Get-DiagnosticValue -Firm -OmitOtherInvestment -Discount $mchDiscount -Horizon $mchHorizon -UniformGrowth $mchGordon
Bridge-Row 'MCH Gordon branch: terminal growth' $mchSimple $mchG
$mchGDebt = Get-DiagnosticValue -Firm -OmitOtherInvestment -Discount $mchDiscount -Horizon $mchHorizon -UniformGrowth $mchGordon -NetDebtOverride $mchNetDebt
Bridge-Row 'MCH Gordon branch: June net debt' $mchG $mchGDebt
$mchGDenom = Get-DiagnosticValue -Firm -OmitOtherInvestment -Discount $mchDiscount -Horizon $mchHorizon -UniformGrowth $mchGordon -NetDebtOverride $mchNetDebt -CommonShares $mchShares
Bridge-Row 'MCH Gordon branch: denominator' $mchGDebt $mchGDenom

$swsRate = Get-DiagnosticValue -Discount $swsDiscount
Bridge-Row 'Simply Wall St cost of equity' $startWeighted $swsRate
$swsG = Get-DiagnosticValue -Discount $swsDiscount -UniformGrowth $swsGovernmentBenchmark
Bridge-Row 'Simply Wall St terminal growth' $swsRate $swsG
$swsCash = Get-DiagnosticValue -Discount $swsDiscount -UniformGrowth $swsGovernmentBenchmark -RollFinalCash
Bridge-Row 'Simply Wall St terminal FCFE basis' $swsG $swsCash
$swsExcess = Get-DiagnosticValue -Discount $swsDiscount -UniformGrowth $swsGovernmentBenchmark -RollFinalCash -OmitExcess
Bridge-Row 'Simply Wall St excess cash presentation' $swsCash $swsExcess
$communityRate = Get-DiagnosticValue -Discount $communityDiscount
Bridge-Row 'Community published discount only' $startWeighted $communityRate
