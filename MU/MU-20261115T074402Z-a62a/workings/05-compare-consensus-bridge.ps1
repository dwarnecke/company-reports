# Micron Technology (MU) compare-stage consensus alignment and outside-method bridge.
# All dollar figures are USD millions except per-share amounts. Rates are decimals.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Required known-answer decimal test.
[decimal]$known = ([decimal]100 + [decimal]20 - [decimal]5) / [decimal]5
if ($known -ne [decimal]23) { throw 'Decimal arithmetic test failed' }

# Load the corrected Refute-stage schedules and constants without reproducing its report output.
. .\04-refute-recompute.ps1 *> $null

# Visible Alpha consensus compiled October 8, 2026, as printed by S&P Global.
# The source labels these as revenue, net income, and diluted EPS to common.
[decimal]$consQ1FY27Revenue = 61979
[decimal]$consQ1FY27NetIncome = 43676
[decimal]$consQ1FY27EPS = 38.04
[decimal]$consFY27Revenue = 277375
[decimal]$consFY27NetIncome = 196010
[decimal]$consFY27EPS = 171.87
[decimal]$consFY28Revenue = 326897
[decimal]$consFY28NetIncome = 228575
[decimal]$consFY28EPS = 203.93

# Rebase fiscal-year consensus to the model's November 15-to-November 15 periods.
# Use the model's exact 18/91 and 74/91 boundary-quarter convention. No published
# Q1 FY2028 or Q1 FY2029 GAAP consensus was accessible, so Q1 FY2028 is the FY2028
# annual average quarter and Q1 FY2029 is held flat at that same amount.
[decimal]$quarterDays = 91
[decimal]$remainingQ1Days = 18
[decimal]$nextQ1Days = 74
[decimal]$consQ1FY28Revenue = $consFY28Revenue / 4
[decimal]$consQ1FY28NetIncome = $consFY28NetIncome / 4
[decimal]$consQ1FY29Revenue = $consQ1FY28Revenue
[decimal]$consQ1FY29NetIncome = $consQ1FY28NetIncome

[decimal]$consP1Revenue = ($remainingQ1Days / $quarterDays) * $consQ1FY27Revenue +
    ($consFY27Revenue - $consQ1FY27Revenue) +
    ($nextQ1Days / $quarterDays) * $consQ1FY28Revenue
[decimal]$consP1NetIncome = ($remainingQ1Days / $quarterDays) * $consQ1FY27NetIncome +
    ($consFY27NetIncome - $consQ1FY27NetIncome) +
    ($nextQ1Days / $quarterDays) * $consQ1FY28NetIncome
[decimal]$consP1EPS = $consP1NetIncome / $shares

[decimal]$consP2Revenue = ($remainingQ1Days / $quarterDays) * $consQ1FY28Revenue +
    ($consFY28Revenue - $consQ1FY28Revenue) +
    ($nextQ1Days / $quarterDays) * $consQ1FY29Revenue
[decimal]$consP2NetIncome = ($remainingQ1Days / $quarterDays) * $consQ1FY28NetIncome +
    ($consFY28NetIncome - $consQ1FY28NetIncome) +
    ($nextQ1Days / $quarterDays) * $consQ1FY29NetIncome
[decimal]$consP2EPS = $consP2NetIncome / $shares

# Probability-weighted schedules and highest-probability outcome O2.
$modelCompare = @()
foreach ($periodIndex in 0,1) {
    [decimal]$weightedRevenue = 0
    [decimal]$weightedNetIncome = 0
    foreach ($item in $corrected) {
        $weightedRevenue += [decimal]$item.Probability * [decimal]$item.Rows[$periodIndex].Revenue
        $weightedNetIncome += [decimal]$item.Probability * [decimal]$item.Rows[$periodIndex].NetIncome
    }
    $o2 = $corrected | Where-Object ID -eq 'O2'
    $modelCompare += [pscustomobject]@{
        Period = $periodIndex + 1
        WeightedRevenue = $weightedRevenue
        WeightedNetIncome = $weightedNetIncome
        WeightedEPS = $weightedNetIncome / $shares
        O2Revenue = [decimal]$o2.Rows[$periodIndex].Revenue
        O2NetIncome = [decimal]$o2.Rows[$periodIndex].NetIncome
        O2EPS = [decimal]$o2.Rows[$periodIndex].NetIncome / $shares
    }
}

# Gap convention: consensus minus O2. Basis estimates non-operating income that
# consensus GAAP net income includes while the owner-cash forecast excludes income
# on excess assets. The latest reported quarter is annualized and taxed at O2's rate.
[decimal]$q4InterestIncome = 575
[decimal]$q4OtherNonOperating = -88
[decimal]$q4EquityMethodIncome = 46
$gapRows = @()
foreach ($periodIndex in 0,1) {
    [decimal]$consRevenue = if ($periodIndex -eq 0) { $consP1Revenue } else { $consP2Revenue }
    [decimal]$consNI = if ($periodIndex -eq 0) { $consP1NetIncome } else { $consP2NetIncome }
    [decimal]$o2Revenue = $modelCompare[$periodIndex].O2Revenue
    [decimal]$o2NI = $modelCompare[$periodIndex].O2NetIncome
    [decimal]$o2Margin = $o2NI / $o2Revenue
    [decimal]$basis = 4 * ($q4InterestIncome + $q4OtherNonOperating + $q4EquityMethodIncome) *
        (1 - [decimal]$outcomes[1].TaxRate[$periodIndex])
    [decimal]$scale = ($consRevenue - $o2Revenue) * $o2Margin
    [decimal]$gap = $consNI - $o2NI
    [decimal]$margin = $gap - $basis - $scale
    $gapRows += [pscustomobject]@{
        Period=$periodIndex+1; Gap=$gap; Basis=$basis; Scale=$scale; Margin=$margin
        Check=$basis+$scale+$margin-$gap; O2NetMargin=$o2Margin
    }
}

function Get-DiscountFactors([decimal]$rate) {
    $factors = @()
    [decimal]$factor = 1
    1..10 | ForEach-Object {
        $factor = $factor * (1 + $rate)
        $factors += $factor
    }
    return ,$factors
}

function Get-PerShareAtRate($item, [decimal]$rate) {
    $factors = Get-DiscountFactors $rate
    [decimal]$pvCash = 0
    for ($i=0; $i -lt 10; $i++) {
        $pvCash += [decimal]$item.Rows[$i].OwnerCash / [decimal]$factors[$i]
    }
    [decimal]$pvTerminal = ([decimal]$item.TerminalOwnerCash / ($rate - $g)) / [decimal]$factors[9]
    return ($pvCash + $pvTerminal + [decimal]$item.ExcessAssets) / $shares
}

function Get-NoMoatTerminalPerShare($item) {
    # Fade only above-hurdle terminal incremental returns to r; do not improve O4's
    # below-hurdle economics. Preserve the explicit P1-P10 cash flows and 3% growth.
    if ([decimal]$item.TerminalRONIC -le $r) { return [decimal]$item.PerShare }
    [decimal]$terminalNOPAT = [decimal]$item.TerminalNetInvestment / [decimal]$item.TerminalReinvestmentRate
    [decimal]$terminalNI = [decimal]$item.TerminalOwnerCash + (1 - $L) * [decimal]$item.TerminalNetInvestment
    [decimal]$noMoatNetInvestment = $terminalNOPAT * $g / $r
    [decimal]$noMoatOwnerCash = $terminalNI - (1 - $L) * $noMoatNetInvestment
    $factors = Get-DiscountFactors $r
    [decimal]$pvTerminal = ($noMoatOwnerCash / ($r - $g)) / [decimal]$factors[9]
    return ([decimal]$item.PVCash + $pvTerminal + [decimal]$item.ExcessAssets) / $shares
}

[decimal]$morningstarCostEquity = 0.097
[decimal]$morningstarShares = 1129
$bridgeRows = @()
[decimal]$weightedPrimary = 0
[decimal]$weightedRate = 0
[decimal]$weightedNoMoat = 0
[decimal]$weightedShare = 0
foreach ($item in $corrected) {
    [decimal]$atRate = Get-PerShareAtRate $item $morningstarCostEquity
    [decimal]$atNoMoat = Get-NoMoatTerminalPerShare $item
    [decimal]$atShares = [decimal]$item.Equity / $morningstarShares
    $weightedPrimary += [decimal]$item.Probability * [decimal]$item.PerShare
    $weightedRate += [decimal]$item.Probability * $atRate
    $weightedNoMoat += [decimal]$item.Probability * $atNoMoat
    $weightedShare += [decimal]$item.Probability * $atShares
    $bridgeRows += [pscustomobject]@{
        ID=$item.ID; Primary=[decimal]$item.PerShare
        AtMorningstarCostEquity=$atRate; RateEffect=$atRate-[decimal]$item.PerShare
        AtNoMoatTerminal=$atNoMoat; NoMoatEffect=$atNoMoat-[decimal]$item.PerShare
        AtMorningstarShares=$atShares; ShareEffect=$atShares-[decimal]$item.PerShare
    }
}

"Known test: $known"
"Consensus rebase"
[pscustomobject]@{Period=1;Revenue=$consP1Revenue;NetIncome=$consP1NetIncome;EPS=$consP1EPS}|Format-List
[pscustomobject]@{Period=2;Revenue=$consP2Revenue;NetIncome=$consP2NetIncome;EPS=$consP2EPS}|Format-List
"Model comparison"
$modelCompare|Format-List
"Gap decomposition: consensus minus O2"
$gapRows|Format-List
"Outside-method bridge by outcome"
$bridgeRows|Format-Table -AutoSize
"Weighted bridge"
[pscustomobject]@{
    Primary=$weightedPrimary
    AtMorningstarCostEquity=$weightedRate
    RateEffect=$weightedRate-$weightedPrimary
    AtSameHorizon=$weightedPrimary
    HorizonEffect=0
    AtNoMoatTerminal=$weightedNoMoat
    NoMoatEffect=$weightedNoMoat-$weightedPrimary
    AtMorningstarShares=$weightedShare
    ShareEffect=$weightedShare-$weightedPrimary
}|Format-List
