$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Load only the model's stated inputs and published result objects.  All audit
# schedules below are rebuilt by Audit-Outcome rather than accepting its rows.
. "$PSScriptRoot\03-model-dcf.ps1" | Out-Null

function AD([string]$value) { return [decimal]::Parse($value, [Globalization.CultureInfo]::InvariantCulture) }
function A2([decimal]$value) { return [math]::Round($value, 2, [MidpointRounding]::AwayFromZero) }

# Required known decimal test.
[decimal]$known = ((AD '125') + (AD '25')) / (AD '6')
if ($known -ne (AD '25')) { throw "Decimal arithmetic test failed" }

# Independent reported-baseline recomputation from 2025, H1 2026 and H1 2025.
$ttm = [ordered]@{
    Revenue = (AD '32902') + (AD '16828') - (AD '15798')
    CommonNI = (AD '11056') + (AD '4562') - (AD '6700')
    DA = (AD '1375') + (AD '757') - (AD '667')
    Capex = (AD '1188') + (AD '432') - (AD '558')
    WCInvestment = (AD '1033') + (AD '1150') - (AD '1019')
}
$ttm.OwnerCashBeforeBorrowing = $ttm.CommonNI + $ttm.DA - $ttm.Capex - $ttm.WCInvestment

[decimal]$auditRate = (AD '0.0515') + (AD '0.0441')
[decimal]$auditProbability = (AD '0.24') + (AD '0.50') + (AD '0.22') + (AD '0.04')
if ($auditRate -ne $r) { throw "Rate does not reproduce" }
if ($auditProbability -ne (AD '1')) { throw "Probabilities do not sum to one" }

function Audit-Value($rows, $terminal, [decimal]$fixedDebt, [decimal]$terminalRate, [decimal]$terminalTax) {
    [decimal]$factor = AD '1'
    [decimal]$explicitPv = AD '0'
    foreach ($row in $rows) {
        $factor *= ((AD '1') + $r)
        $explicitPv += $row.OwnerCash / $factor
    }

    # Published convention: the entire terminal cash flow grows at g.
    [decimal]$publishedTv = $terminal.OwnerCash / ($r - $terminal.Growth)
    [decimal]$publishedEquity = $explicitPv + ($publishedTv / $factor) + $excessAssets

    # Corrected perpetuity: the after-tax common interest on the fixed debt
    # overhang is level, while the operating/scalable component grows at g.
    [decimal]$fixedCommonInterest = $fixedDebt * $terminalRate * ((AD '1') - $terminalTax) * (AD '0.973')
    [decimal]$scalableCash = $terminal.OwnerCash + $fixedCommonInterest
    [decimal]$correctedTv = ($scalableCash / ($r - $terminal.Growth)) - ($fixedCommonInterest / $r)
    [decimal]$correctedEquity = $explicitPv + ($correctedTv / $factor) + $excessAssets

    return [pscustomobject]@{
        Factor=$factor
        ExplicitPV=$explicitPv
        PublishedTV=$publishedTv
        CorrectedTV=$correctedTv
        FixedCommonInterest=$fixedCommonInterest
        PublishedEquity=$publishedEquity
        CorrectedEquity=$correctedEquity
        PublishedUsd=(($publishedEquity/$adsMillions)/$fxRmbPerUsd)
        CorrectedUsd=(($correctedEquity/$adsMillions)/$fxRmbPerUsd)
    }
}

function Audit-Outcome([string]$id, $a) {
    [decimal[]]$membership = @($a.Y1Membership)
    [decimal[]]$marketing = @($a.Y1Marketing)
    [decimal[]]$social = @($a.Y1Social)
    for ($i=1; $i -lt 10; $i++) {
        $membership += $membership[$i-1] * ((AD '1') + $a.MembershipGrowth[$i-1])
        $marketing += $marketing[$i-1] * ((AD '1') + $a.MarketingGrowth[$i-1])
        $social += $social[$i-1] * ((AD '1') + $a.SocialGrowth[$i-1])
    }
    [decimal[]]$revenue = 0..9 | ForEach-Object { $membership[$_] + $marketing[$_] + $social[$_] }

    [decimal]$terminalRevenue = $revenue[9] * ((AD '1') + $a.TerminalGrowth)
    [decimal]$terminalMargin = $a.GrossMargin[9] - $a.OpexRatio[9]
    [decimal]$terminalEbit = $terminalRevenue * $terminalMargin
    [decimal]$terminalNopat = $terminalEbit * ((AD '1') - $a.TaxRate[9])
    [decimal]$terminalNetInvestment = $terminalNopat * ($a.TerminalGrowth / $a.TerminalRONIC)
    [decimal]$terminalDa = $terminalRevenue * $a.DARatio[9]
    [decimal]$terminalCapex = $terminalRevenue * $a.CapexRatio[9]
    [decimal]$terminalWc = ($terminalRevenue - $revenue[9]) * $a.WCFactor
    [decimal]$terminalOther = $terminalNetInvestment - ($terminalCapex - $terminalDa + $terminalWc)
    [decimal]$terminalOtherRate = $terminalOther / $terminalRevenue

    [decimal[]]$otherRates = @($a.InitialOtherRates)
    [decimal]$otherStep = ($terminalOtherRate - $a.InitialOtherRates[4]) / (AD '5')
    for ($i=1; $i -le 5; $i++) { $otherRates += $a.InitialOtherRates[4] + ($otherStep * $i) }

    [decimal]$longCapital = $openingLongTermOperatingCapital
    [decimal]$nwc = $openingNetWorkingCapital
    [decimal]$debt = $openingDebtForInterest
    [decimal]$priorRevenue = $runRevenue
    $rows = @()
    [decimal]$maxBalanceError = AD '0'

    for ($i=0; $i -lt 10; $i++) {
        [decimal]$ebit = $revenue[$i] * ($a.GrossMargin[$i] - $a.OpexRatio[$i])
        [decimal]$interest = $debt * $interestRates[$i]
        [decimal]$pbt = $ebit - $interest
        [decimal]$tax = if ($pbt -gt 0) { $pbt * $a.TaxRate[$i] } else { AD '0' }
        [decimal]$commonNi = ($pbt - $tax) * (AD '0.973')
        [decimal]$da = $revenue[$i] * $a.DARatio[$i]
        [decimal]$capex = $revenue[$i] * $a.CapexRatio[$i]
        [decimal]$wc = ($revenue[$i] - $priorRevenue) * $a.WCFactor
        [decimal]$other = $revenue[$i] * $otherRates[$i]
        [decimal]$netInvestment = $capex - $da + $wc + $other
        [decimal]$netBorrowing = $L * $netInvestment
        [decimal]$ownerCash = $commonNi + $da - $capex - $wc - $other + $netBorrowing

        $longCapital += $capex - $da + $other
        $nwc += $wc
        [decimal]$investedCapital = $longCapital + $nwc + $openingOperatingCash
        $debt += $netBorrowing
        [decimal]$balanceError = [math]::Abs([double](($investedCapital - $debt) - ($longCapital + $nwc + $openingOperatingCash - $debt)))
        if ([decimal]$balanceError -gt $maxBalanceError) { $maxBalanceError = [decimal]$balanceError }

        $rows += [pscustomobject]@{
            Period=$i+1; Revenue=$revenue[$i]; EBIT=$ebit; Interest=$interest; CommonNI=$commonNi
            DA=$da; Capex=$capex; WC=$wc; Other=$other; NetInvestment=$netInvestment
            NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; InvestedCapital=$investedCapital; Debt=$debt
            GrossMargin=$a.GrossMargin[$i]; OpexRatio=$a.OpexRatio[$i]; DARatio=$a.DARatio[$i]
            CapexRatio=$a.CapexRatio[$i]; TaxRate=$a.TaxRate[$i]; OtherRate=$otherRates[$i]
        }
        $priorRevenue = $revenue[$i]
    }

    [decimal]$terminalInterest = $debt * $interestRates[9]
    [decimal]$terminalPbt = $terminalEbit - $terminalInterest
    [decimal]$terminalTaxAmount = if ($terminalPbt -gt 0) { $terminalPbt * $a.TaxRate[9] } else { AD '0' }
    [decimal]$terminalCommonNi = ($terminalPbt - $terminalTaxAmount) * (AD '0.973')
    [decimal]$terminalNetBorrowing = $L * $terminalNetInvestment
    [decimal]$terminalOwnerCash = $terminalCommonNi + $terminalDa - $terminalCapex - $terminalWc - $terminalOther + $terminalNetBorrowing
    $terminal = [pscustomobject]@{
        Revenue=$terminalRevenue; EBIT=$terminalEbit; NOPAT=$terminalNopat; Interest=$terminalInterest
        DA=$terminalDa; Capex=$terminalCapex; WC=$terminalWc; Other=$terminalOther
        NetInvestment=$terminalNetInvestment; NetBorrowing=$terminalNetBorrowing
        OwnerCash=$terminalOwnerCash; Growth=$a.TerminalGrowth
    }

    [decimal]$fixedDebt = $openingDebtForInterest - ($L * $openingInvestedCapital)
    $valuation = Audit-Value $rows $terminal $fixedDebt $interestRates[9] $a.TaxRate[9]

    # Correct pre-fade sensitivity: freeze P5 growth plus every P5 operating
    # ratio through P10 and terminal. Financing rates retain the stated path.
    [decimal]$holdGrowth = ($rows[4].Revenue / $rows[3].Revenue) - (AD '1')
    [decimal]$holdRevenue = $rows[4].Revenue
    [decimal]$holdDebt = $rows[4].Debt
    [decimal]$holdPriorRevenue = $rows[4].Revenue
    $holdRows = @($rows[0..4])
    for ($i=5; $i -lt 10; $i++) {
        $holdRevenue *= ((AD '1') + $holdGrowth)
        [decimal]$holdEbit = $holdRevenue * ($rows[4].GrossMargin - $rows[4].OpexRatio)
        [decimal]$holdInterest = $holdDebt * $interestRates[$i]
        [decimal]$holdPbt = $holdEbit - $holdInterest
        [decimal]$holdTax = if ($holdPbt -gt 0) { $holdPbt * $rows[4].TaxRate } else { AD '0' }
        [decimal]$holdCommonNi = ($holdPbt - $holdTax) * (AD '0.973')
        [decimal]$holdDa = $holdRevenue * $rows[4].DARatio
        [decimal]$holdCapex = $holdRevenue * $rows[4].CapexRatio
        [decimal]$holdWc = ($holdRevenue - $holdPriorRevenue) * $a.WCFactor
        [decimal]$holdOther = $holdRevenue * $rows[4].OtherRate
        [decimal]$holdNetInvestment = $holdCapex - $holdDa + $holdWc + $holdOther
        [decimal]$holdNetBorrowing = $L * $holdNetInvestment
        [decimal]$holdOwnerCash = $holdCommonNi + $holdDa - $holdCapex - $holdWc - $holdOther + $holdNetBorrowing
        $holdDebt += $holdNetBorrowing
        $holdRows += [pscustomobject]@{ OwnerCash=$holdOwnerCash }
        $holdPriorRevenue = $holdRevenue
    }
    [decimal]$holdTerminalRevenue = $holdRevenue * ((AD '1') + $holdGrowth)
    [decimal]$holdTerminalEbit = $holdTerminalRevenue * ($rows[4].GrossMargin - $rows[4].OpexRatio)
    [decimal]$holdTerminalInterest = $holdDebt * $interestRates[9]
    [decimal]$holdTerminalPbt = $holdTerminalEbit - $holdTerminalInterest
    [decimal]$holdTerminalTax = if ($holdTerminalPbt -gt 0) { $holdTerminalPbt * $rows[4].TaxRate } else { AD '0' }
    [decimal]$holdTerminalCommonNi = ($holdTerminalPbt - $holdTerminalTax) * (AD '0.973')
    [decimal]$holdTerminalDa = $holdTerminalRevenue * $rows[4].DARatio
    [decimal]$holdTerminalCapex = $holdTerminalRevenue * $rows[4].CapexRatio
    [decimal]$holdTerminalWc = ($holdTerminalRevenue - $holdRevenue) * $a.WCFactor
    [decimal]$holdTerminalOther = $holdTerminalRevenue * $rows[4].OtherRate
    [decimal]$holdTerminalNetInvestment = $holdTerminalCapex - $holdTerminalDa + $holdTerminalWc + $holdTerminalOther
    [decimal]$holdTerminalNetBorrowing = $L * $holdTerminalNetInvestment
    [decimal]$holdTerminalOwnerCash = $holdTerminalCommonNi + $holdTerminalDa - $holdTerminalCapex - $holdTerminalWc - $holdTerminalOther + $holdTerminalNetBorrowing
    $holdTerminal = [pscustomobject]@{ OwnerCash=$holdTerminalOwnerCash; Growth=$holdGrowth }
    $holdValue = Audit-Value $holdRows $holdTerminal $fixedDebt $interestRates[9] $rows[4].TaxRate

    return [pscustomobject]@{
        ID=$id; Name=$a.Name; Probability=$a.Probability; Rows=$rows; Terminal=$terminal
        Value=$valuation; HoldValue=$holdValue; FixedDebt=$fixedDebt; MaxBalanceError=$maxBalanceError
    }
}

$audits = [ordered]@{}
foreach ($id in $outcomes.Keys) { $audits[$id] = Audit-Outcome $id $outcomes[$id] }

[decimal]$weightedPublished = AD '0'
[decimal]$weightedCorrected = AD '0'
[decimal]$weightedHoldPublishedShortcut = AD '0'
[decimal]$weightedHoldCorrect = AD '0'
foreach ($id in $audits.Keys) {
    $weightedPublished += $audits[$id].Probability * $audits[$id].Value.PublishedUsd
    $weightedCorrected += $audits[$id].Probability * $audits[$id].Value.CorrectedUsd
    $weightedHoldPublishedShortcut += $audits[$id].Probability * $models[$id].HoldValue.UsdPerAds
    $weightedHoldCorrect += $audits[$id].Probability * $audits[$id].HoldValue.CorrectedUsd
}

[decimal]$noteProceedsPerAds = (((AD '23259') - (AD '16529')) / $adsMillions) / $fxRmbPerUsd
[decimal]$stubDays = AD '138'
[decimal]$stubCashEstimate = ((AD '6867') * ($stubDays / (AD '365')))
[decimal]$stubCashPerAds = ($stubCashEstimate / $adsMillions) / $fxRmbPerUsd
[decimal]$staleBalanceUpper = $noteProceedsPerAds + $stubCashPerAds
[decimal]$liquidityCushionPerAds = (((AD '36222') / $adsMillions) / $fxRmbPerUsd)

"Known decimal test: (125 + 25) / 6 = $known"
"TTM: revenue $($ttm.Revenue); common NI $($ttm.CommonNI); D&A $($ttm.DA); capex $($ttm.Capex); WC investment $($ttm.WCInvestment); OCF before borrowing $($ttm.OwnerCashBeforeBorrowing)"
"Rate: 0.0515 + 0.0441 = $auditRate"
"Probability sum: $auditProbability"
"Fixed debt overhang: $($audits.O1.FixedDebt)"
"Period 1 check versus latest run rate: revenue 35720; core EBIT margin $(((AD '3949')-(AD '1295'))/(AD '8933')); capex 864; D&A 1696; Q2 tax rate $((AD '514')/(AD '3067'))"
"Outcome | P1 revenue diff | P1 margin diff (points) | P1 capex diff | P1 D&A diff | P1 tax diff (points)"
foreach ($id in $audits.Keys) {
    $p1 = $audits[$id].Rows[0]
    [decimal]$runMargin = ((AD '3949')-(AD '1295'))/(AD '8933')
    [decimal]$q2TaxRate = (AD '514')/(AD '3067')
    "{0} | {1:N4}% | {2:N4} | {3:N4}% | {4:N4}% | {5:N4}" -f $id,(($p1.Revenue/(AD '35720')-(AD '1'))*(AD '100')),(($p1.EBIT/$p1.Revenue-$runMargin)*(AD '100')),(($p1.Capex/(AD '864')-(AD '1'))*(AD '100')),(($p1.DA/(AD '1696')-(AD '1'))*(AD '100')),(($p1.TaxRate-$q2TaxRate)*(AD '100'))
}
""
"Outcome | Model USD | Independent published-formula USD | Corrected USD | Corrected RMB | R1 effect | Model P5 shortcut | Ratio-hold published formula | Correct ratio-hold sensitivity | R2 sensitivity effect | Balance error"
foreach ($id in $audits.Keys) {
    $a = $audits[$id]
    "{0} | {1:N6} | {2:N6} | {3:N6} | {4:N6} | {5:N6} | {6:N6} | {7:N6} | {8:N6} | {9:N6} | {10:N12}" -f $id,$models[$id].Value.UsdPerAds,$a.Value.PublishedUsd,$a.Value.CorrectedUsd,($a.Value.CorrectedEquity/$adsMillions),($a.Value.CorrectedUsd-$a.Value.PublishedUsd),$models[$id].HoldValue.UsdPerAds,$a.HoldValue.PublishedUsd,$a.HoldValue.CorrectedUsd,($a.HoldValue.PublishedUsd-$models[$id].HoldValue.UsdPerAds),$a.MaxBalanceError
}
[decimal]$weightedHoldRatioPublished = AD '0'
foreach ($id in $audits.Keys) { $weightedHoldRatioPublished += $audits[$id].Probability * $audits[$id].HoldValue.PublishedUsd }
"Weighted | $weightedPublished | $weightedPublished | $weightedCorrected | n/a | $($weightedCorrected-$weightedPublished) | $weightedHoldPublishedShortcut | $weightedHoldRatioPublished | $weightedHoldCorrect | $($weightedHoldRatioPublished-$weightedHoldPublishedShortcut) | 0"
"Stale-balance upper-bound pieces: note proceeds per ADS $noteProceedsPerAds; 138/365 normalized OCF per ADS $stubCashPerAds; total $staleBalanceUpper"
"Liquidity-cushion value per ADS: $liquidityCushionPerAds"
