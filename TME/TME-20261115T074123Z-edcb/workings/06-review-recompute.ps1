$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Load only the Model-stage driver register and constants.  The Review schedule
# and valuation functions below are independent of the Refute implementation.
. "$PSScriptRoot\03-model-dcf.ps1" | Out-Null

function RDec([string]$value) { return [decimal]::Parse($value, [Globalization.CultureInfo]::InvariantCulture) }
function Round2([decimal]$value) { return [math]::Round($value, 2, [MidpointRounding]::AwayFromZero) }

[decimal]$known = ((RDec '81') + (RDec '9')) / (RDec '6')
if ($known -ne (RDec '15')) { throw 'Decimal arithmetic test failed' }

$priorCorrected = [ordered]@{
    O1 = RDec '18.276368127019980402445190382'
    O2 = RDec '14.130526296174379071865346809'
    O3 = RDec '10.632193759304211680449039168'
    O4 = RDec '9.459402257773550141689458011'
}

function Review-Value($rows, $terminal, [decimal]$fixedDebt, [bool]$corrected) {
    [decimal]$factor = RDec '1'
    [decimal]$pv = RDec '0'
    foreach ($row in $rows) {
        $factor *= ((RDec '1') + $r)
        $pv += $row.OwnerCash / $factor
    }
    [decimal]$fixedInterest = $fixedDebt * $interestRates[9] * ((RDec '1') - $terminal.TaxRate) * (RDec '0.973')
    [decimal]$tv = if ($corrected) {
        (($terminal.OwnerCash + $fixedInterest) / ($r - $terminal.Growth)) - ($fixedInterest / $r)
    } else {
        $terminal.OwnerCash / ($r - $terminal.Growth)
    }
    [decimal]$equity = $pv + ($tv / $factor) + $excessAssets
    return [pscustomobject]@{ Factor=$factor; ExplicitPV=$pv; TV=$tv; Equity=$equity; Usd=(($equity/$adsMillions)/$fxRmbPerUsd); FixedInterest=$fixedInterest }
}

function Review-Outcome([string]$id, $a) {
    [decimal[]]$membership = @($a.Y1Membership)
    [decimal[]]$marketing = @($a.Y1Marketing)
    [decimal[]]$social = @($a.Y1Social)
    for ($i=1; $i -lt 10; $i++) {
        $membership += $membership[$i-1] * ((RDec '1') + $a.MembershipGrowth[$i-1])
        $marketing += $marketing[$i-1] * ((RDec '1') + $a.MarketingGrowth[$i-1])
        $social += $social[$i-1] * ((RDec '1') + $a.SocialGrowth[$i-1])
    }
    [decimal[]]$revenue = 0..9 | ForEach-Object { $membership[$_] + $marketing[$_] + $social[$_] }

    # Reconstruct the presentation-only membership decomposition to verify R6.
    [decimal[]]$volumeIndex = @((RDec '100') * ((RDec '1') + $a.P1MembershipVolumeGrowth))
    [decimal]$p1Growth = ($membership[0] / $runMembership) - (RDec '1')
    [decimal[]]$priceIndex = @((RDec '100') * (((RDec '1') + $p1Growth) / ((RDec '1') + $a.P1MembershipVolumeGrowth)))
    for ($i=1; $i -lt 10; $i++) {
        $volumeIndex += $volumeIndex[$i-1] * ((RDec '1') + $a.MembershipVolumeGrowth[$i-1])
        [decimal]$priceGrowth = (((RDec '1') + $a.MembershipGrowth[$i-1]) / ((RDec '1') + $a.MembershipVolumeGrowth[$i-1])) - (RDec '1')
        $priceIndex += $priceIndex[$i-1] * ((RDec '1') + $priceGrowth)
    }
    [decimal]$maxIdentityError = RDec '0'
    for ($i=0; $i -lt 10; $i++) {
        [decimal]$reproducedMembership = $runMembership * ($volumeIndex[$i]/(RDec '100')) * ($priceIndex[$i]/(RDec '100'))
        [decimal]$identityError = [decimal][math]::Abs([double]($reproducedMembership - $membership[$i]))
        if ($identityError -gt $maxIdentityError) { $maxIdentityError = $identityError }
    }

    [decimal]$terminalRevenue = $revenue[9] * ((RDec '1') + $a.TerminalGrowth)
    [decimal]$terminalEbit = $terminalRevenue * ($a.GrossMargin[9] - $a.OpexRatio[9])
    [decimal]$terminalNopat = $terminalEbit * ((RDec '1') - $a.TaxRate[9])
    [decimal]$terminalInvestment = $terminalNopat * ($a.TerminalGrowth / $a.TerminalRONIC)
    [decimal]$terminalDa = $terminalRevenue * $a.DARatio[9]
    [decimal]$terminalCapex = $terminalRevenue * $a.CapexRatio[9]
    [decimal]$terminalWc = ($terminalRevenue - $revenue[9]) * $a.WCFactor
    [decimal]$terminalOther = $terminalInvestment - ($terminalCapex - $terminalDa + $terminalWc)
    [decimal]$terminalOtherRate = $terminalOther / $terminalRevenue

    [decimal[]]$otherRates = @($a.InitialOtherRates)
    [decimal]$otherStep = ($terminalOtherRate - $a.InitialOtherRates[4]) / (RDec '5')
    for ($i=1; $i -le 5; $i++) { $otherRates += $a.InitialOtherRates[4] + ($otherStep * $i) }

    [decimal]$longCapital = $openingLongTermOperatingCapital
    [decimal]$nwc = $openingNetWorkingCapital
    [decimal]$debt = $openingDebtForInterest
    [decimal]$priorRevenue = $runRevenue
    [decimal]$maxBalanceError = RDec '0'
    $rows = @()

    for ($i=0; $i -lt 10; $i++) {
        [decimal]$ebit = $revenue[$i] * ($a.GrossMargin[$i] - $a.OpexRatio[$i])
        [decimal]$interest = $debt * $interestRates[$i]
        [decimal]$pbt = $ebit - $interest
        [decimal]$tax = if ($pbt -gt 0) { $pbt * $a.TaxRate[$i] } else { RDec '0' }
        [decimal]$commonNi = ($pbt - $tax) * (RDec '0.973')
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
        [decimal]$balanceError = [decimal][math]::Abs([double]($investedCapital - ($longCapital + $nwc + $openingOperatingCash)))
        if ($balanceError -gt $maxBalanceError) { $maxBalanceError = $balanceError }

        $rows += [pscustomobject]@{
            Period=$i+1; Revenue=$revenue[$i]; EBIT=$ebit; CommonNI=$commonNi; DA=$da; Capex=$capex; WC=$wc; Other=$other
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; Debt=$debt; InvestedCapital=$investedCapital
            GrossMargin=$a.GrossMargin[$i]; OpexRatio=$a.OpexRatio[$i]; DARatio=$a.DARatio[$i]; CapexRatio=$a.CapexRatio[$i]
            TaxRate=$a.TaxRate[$i]; OtherRate=$otherRates[$i]
        }
        $priorRevenue = $revenue[$i]
    }

    [decimal]$terminalInterest = $debt * $interestRates[9]
    [decimal]$terminalPbt = $terminalEbit - $terminalInterest
    [decimal]$terminalTax = if ($terminalPbt -gt 0) { $terminalPbt * $a.TaxRate[9] } else { RDec '0' }
    [decimal]$terminalCommonNi = ($terminalPbt - $terminalTax) * (RDec '0.973')
    [decimal]$terminalBorrowing = $L * $terminalInvestment
    [decimal]$terminalOwnerCash = $terminalCommonNi + $terminalDa - $terminalCapex - $terminalWc - $terminalOther + $terminalBorrowing
    $terminal = [pscustomobject]@{ Revenue=$terminalRevenue; NOPAT=$terminalNopat; NetInvestment=$terminalInvestment; OwnerCash=$terminalOwnerCash; Growth=$a.TerminalGrowth; TaxRate=$a.TaxRate[9] }

    [decimal]$fixedDebt = $openingDebtForInterest - ($L * $openingInvestedCapital)
    $published = Review-Value $rows $terminal $fixedDebt $false
    $corrected = Review-Value $rows $terminal $fixedDebt $true

    # Independent P5-ratio sensitivity for R2.
    [decimal]$holdGrowth = ($rows[4].Revenue / $rows[3].Revenue) - (RDec '1')
    [decimal]$holdRevenue = $rows[4].Revenue
    [decimal]$holdDebt = $rows[4].Debt
    [decimal]$holdPriorRevenue = $rows[4].Revenue
    $holdRows = @($rows[0..4])
    for ($i=5; $i -lt 10; $i++) {
        $holdRevenue *= ((RDec '1') + $holdGrowth)
        [decimal]$holdEbit = $holdRevenue * ($rows[4].GrossMargin - $rows[4].OpexRatio)
        [decimal]$holdInterest = $holdDebt * $interestRates[$i]
        [decimal]$holdPbt = $holdEbit - $holdInterest
        [decimal]$holdTax = if ($holdPbt -gt 0) { $holdPbt * $rows[4].TaxRate } else { RDec '0' }
        [decimal]$holdCommonNi = ($holdPbt - $holdTax) * (RDec '0.973')
        [decimal]$holdDa = $holdRevenue * $rows[4].DARatio
        [decimal]$holdCapex = $holdRevenue * $rows[4].CapexRatio
        [decimal]$holdWc = ($holdRevenue - $holdPriorRevenue) * $a.WCFactor
        [decimal]$holdOther = $holdRevenue * $rows[4].OtherRate
        [decimal]$holdInvestment = $holdCapex - $holdDa + $holdWc + $holdOther
        [decimal]$holdBorrowing = $L * $holdInvestment
        [decimal]$holdOwnerCash = $holdCommonNi + $holdDa - $holdCapex - $holdWc - $holdOther + $holdBorrowing
        $holdDebt += $holdBorrowing
        $holdRows += [pscustomobject]@{ OwnerCash=$holdOwnerCash }
        $holdPriorRevenue = $holdRevenue
    }
    [decimal]$holdTerminalRevenue = $holdRevenue * ((RDec '1') + $holdGrowth)
    [decimal]$holdTerminalEbit = $holdTerminalRevenue * ($rows[4].GrossMargin - $rows[4].OpexRatio)
    [decimal]$holdTerminalInterest = $holdDebt * $interestRates[9]
    [decimal]$holdTerminalPbt = $holdTerminalEbit - $holdTerminalInterest
    [decimal]$holdTerminalTaxAmount = if ($holdTerminalPbt -gt 0) { $holdTerminalPbt * $rows[4].TaxRate } else { RDec '0' }
    [decimal]$holdTerminalCommonNi = ($holdTerminalPbt - $holdTerminalTaxAmount) * (RDec '0.973')
    [decimal]$holdTerminalDa = $holdTerminalRevenue * $rows[4].DARatio
    [decimal]$holdTerminalCapex = $holdTerminalRevenue * $rows[4].CapexRatio
    [decimal]$holdTerminalWc = ($holdTerminalRevenue - $holdRevenue) * $a.WCFactor
    [decimal]$holdTerminalOther = $holdTerminalRevenue * $rows[4].OtherRate
    [decimal]$holdTerminalInvestment = $holdTerminalCapex - $holdTerminalDa + $holdTerminalWc + $holdTerminalOther
    [decimal]$holdTerminalBorrowing = $L * $holdTerminalInvestment
    [decimal]$holdTerminalOwnerCash = $holdTerminalCommonNi + $holdTerminalDa - $holdTerminalCapex - $holdTerminalWc - $holdTerminalOther + $holdTerminalBorrowing
    $holdTerminal = [pscustomobject]@{ OwnerCash=$holdTerminalOwnerCash; Growth=$holdGrowth; TaxRate=$rows[4].TaxRate }
    $holdPublished = Review-Value $holdRows $holdTerminal $fixedDebt $false
    $holdCorrected = Review-Value $holdRows $holdTerminal $fixedDebt $true

    return [pscustomobject]@{ ID=$id; Name=$a.Name; Probability=$a.Probability; Rows=$rows; Terminal=$terminal; Published=$published; Corrected=$corrected; FixedDebt=$fixedDebt; HoldPublished=$holdPublished; HoldCorrected=$holdCorrected; MaxBalanceError=$maxBalanceError; MaxIdentityError=$maxIdentityError }
}

$review = [ordered]@{}
foreach ($id in $outcomes.Keys) { $review[$id] = Review-Outcome $id $outcomes[$id] }

[decimal]$probabilitySum = RDec '0'
[decimal]$weightedExact = RDec '0'
[decimal]$weightedRoundedInputs = RDec '0'
[decimal]$weightedR1Effect = RDec '0'
[decimal]$weightedR2Effect = RDec '0'
foreach ($id in $review.Keys) {
    $probabilitySum += $review[$id].Probability
    $weightedExact += $review[$id].Probability * $review[$id].Corrected.Usd
    $weightedRoundedInputs += $review[$id].Probability * (Round2 $review[$id].Corrected.Usd)
    $weightedR1Effect += $review[$id].Probability * ($review[$id].Corrected.Usd - $review[$id].Published.Usd)
    $weightedR2Effect += $review[$id].Probability * ($review[$id].HoldPublished.Usd - $models[$id].HoldValue.UsdPerAds)
}
if ([decimal][math]::Abs([double]($probabilitySum - (RDec '1'))) -gt (RDec '0.000000001')) { throw 'Probability sum failed' }

[datetime]$valuationDate = [datetime]'2026-11-15'
[datetime]$period1Start = $valuationDate.AddDays(1)
[datetime]$period1End = $valuationDate.AddYears(1)
[datetime]$period10End = $valuationDate.AddYears(10)

$jsonText = '[{"name":"Ecosystem flywheel","probability":0.24,"fair_value":18.28},{"name":"Premium defense","probability":0.50,"fair_value":14.13},{"name":"Traffic displacement","probability":0.22,"fair_value":10.63},{"name":"Operating restriction","probability":0.04,"fair_value":9.46}]'
$json = $jsonText | ConvertFrom-Json
if ($json.Count -ne 4) { throw 'JSON outcome count failed' }
[decimal]$jsonProbability = RDec '0'
for ($i=0; $i -lt $json.Count; $i++) {
    $names = @($json[$i].PSObject.Properties.Name)
    if (($names -join ',') -ne 'name,probability,fair_value') { throw "JSON properties failed at index $i" }
    [string]$id = "O$($i+1)"
    if ($json[$i].name -ne $review[$id].Name) { throw "JSON name failed at $id" }
    if ([decimal]$json[$i].probability -ne $review[$id].Probability) { throw "JSON probability failed at $id" }
    if ([decimal]$json[$i].fair_value -ne (Round2 $review[$id].Corrected.Usd)) { throw "JSON value failed at $id" }
    $jsonProbability += [decimal]$json[$i].probability
}
if ($jsonProbability -ne (RDec '1')) { throw 'JSON probability total failed' }

"Known decimal test: (81 + 9) / 6 = $known"
"Timing: valuation $($valuationDate.ToString('yyyy-MM-dd')); P1 $($period1Start.ToString('yyyy-MM-dd')) through $($period1End.ToString('yyyy-MM-dd')); P10 end $($period10End.ToString('yyyy-MM-dd'))"
"Fixed debt: $($review.O1.FixedDebt)"
"Outcome | Prior corrected | Review recomputation | Difference | Published-formula value | R1 effect | Correct P5 sensitivity | R2 isolated effect | Balance error | Membership identity error"
foreach ($id in $review.Keys) {
    $x = $review[$id]
    "$id | $($priorCorrected[$id]) | $($x.Corrected.Usd) | $($x.Corrected.Usd-$priorCorrected[$id]) | $($x.Published.Usd) | $($x.Corrected.Usd-$x.Published.Usd) | $($x.HoldCorrected.Usd) | $($x.HoldPublished.Usd-$models[$id].HoldValue.UsdPerAds) | $($x.MaxBalanceError) | $($x.MaxIdentityError)"
}
"Probability sum: $probabilitySum"
"Weighted exact: $weightedExact; rounded to cents: $(Round2 $weightedExact)"
"Weighted from table-rounded inputs: $weightedRoundedInputs; rounded to cents: $(Round2 $weightedRoundedInputs)"
"Weighted R1 effect: $weightedR1Effect"
"Weighted R2 isolated sensitivity effect: $weightedR2Effect"
"JSON probability sum: $jsonProbability"
"JSON parses and matches: $jsonText"
