$ErrorActionPreference = 'Stop'

# MSCI weigh-stage outcome sizing. USD millions except percentages.
# TTM segment revenue is FY2025 + 9M2026 - 9M2025. Outcome growth rates and
# owner-cash bridge percentages are subjective judgments stated in the report;
# this script makes their arithmetic and the probability sum reproducible.

$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic test failed' }

function D([string]$x) { return [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }
function F([decimal]$x, [int]$digits = 3) { return $x.ToString("N$digits", [Globalization.CultureInfo]::InvariantCulture) }
function Grow([decimal]$amount, [decimal]$rate, [int]$years) {
    $factor = D '1'
    1..$years | ForEach-Object { $factor = $factor * ((D '1') + $rate) }
    return $amount * $factor
}

$baseSegments = [ordered]@{
    Index = (D '1786.808') + (D '1539.9') - (D '1307.7')
    Analytics = (D '714.397') + (D '570.4') - (D '532.1')
    SustainabilityClimate = (D '353.915') + (D '277.5') - (D '263.6')
    PrivateAssets = (D '279.339') + (D '222.0') - (D '208.5')
}
$baseRevenue = ($baseSegments.Values | Measure-Object -Sum).Sum

# Phase 1 is years 1-5; phase 2 is years 6-10. Rates are annual decimals.
$outcomes = @(
    [pscustomobject]@{
        ID='O1'; Name='Integrated Platform'; Probability=D('0.24')
        P1=[ordered]@{Index=D('0.08');Analytics=D('0.10');SustainabilityClimate=D('0.07');PrivateAssets=D('0.13')}
        P2=[ordered]@{Index=D('0.06');Analytics=D('0.08');SustainabilityClimate=D('0.06');PrivateAssets=D('0.10')}
        Owner5=[ordered]@{NI=D('40.0');DA=D('5.5');PropertyCapex=D('1.2');WC=D('1.0');Software=D('4.3');OtherReinvestment=D('1.0');NetBorrowing=D('0.0')}
        Owner10=[ordered]@{NI=D('42.0');DA=D('5.0');PropertyCapex=D('1.1');WC=D('1.0');Software=D('4.0');OtherReinvestment=D('0.7');NetBorrowing=D('0.0')}
    },
    [pscustomobject]@{
        ID='O2'; Name='Index Compounding'; Probability=D('0.50')
        P1=[ordered]@{Index=D('0.06');Analytics=D('0.05');SustainabilityClimate=D('0.02');PrivateAssets=D('0.07')}
        P2=[ordered]@{Index=D('0.05');Analytics=D('0.04');SustainabilityClimate=D('0.03');PrivateAssets=D('0.06')}
        Owner5=[ordered]@{NI=D('38.5');DA=D('5.5');PropertyCapex=D('1.2');WC=D('0.8');Software=D('4.0');OtherReinvestment=D('1.0');NetBorrowing=D('0.0')}
        Owner10=[ordered]@{NI=D('39.0');DA=D('5.0');PropertyCapex=D('1.1');WC=D('0.7');Software=D('3.7');OtherReinvestment=D('0.8');NetBorrowing=D('0.0')}
    },
    [pscustomobject]@{
        ID='O3'; Name='Workflow Squeeze'; Probability=D('0.20')
        P1=[ordered]@{Index=D('0.04');Analytics=D('0.00');SustainabilityClimate=D('-0.02');PrivateAssets=D('0.03')}
        P2=[ordered]@{Index=D('0.03');Analytics=D('-0.01');SustainabilityClimate=D('-0.01');PrivateAssets=D('0.02')}
        Owner5=[ordered]@{NI=D('30.0');DA=D('6.0');PropertyCapex=D('1.1');WC=D('0.3');Software=D('4.0');OtherReinvestment=D('0.0');NetBorrowing=D('-4.0')}
        Owner10=[ordered]@{NI=D('32.0');DA=D('5.5');PropertyCapex=D('1.0');WC=D('0.3');Software=D('3.5');OtherReinvestment=D('0.0');NetBorrowing=D('-1.5')}
    },
    [pscustomobject]@{
        ID='O4'; Name='Benchmark Break'; Probability=D('0.05')
        P1=[ordered]@{Index=D('0.03');Analytics=D('0.01');SustainabilityClimate=D('-0.02');PrivateAssets=D('0.02')}
        # Years 6-8 use these rates; years 9-10 are explicit below.
        P2=[ordered]@{Index=D('0.02');Analytics=D('0.00');SustainabilityClimate=D('-0.01');PrivateAssets=D('0.01')}
        Owner5=[ordered]@{NI=D('30.0');DA=D('5.5');PropertyCapex=D('1.0');WC=D('0.3');Software=D('3.0');OtherReinvestment=D('0.0');NetBorrowing=D('-4.0')}
        Owner10=[ordered]@{NI=D('18.0');DA=D('5.5');PropertyCapex=D('0.8');WC=D('-0.5');Software=D('2.5');OtherReinvestment=D('0.0');NetBorrowing=D('-4.0')}
    },
    [pscustomobject]@{
        ID='O5'; Name='Capital Distress'; Probability=D('0.01')
        P1=$null; P2=$null
        Owner5=[ordered]@{NI=D('5.0');DA=D('6.0');PropertyCapex=D('0.8');WC=D('-3.0');Software=D('1.0');OtherReinvestment=D('0.0');NetBorrowing=D('-25.0')}
        Owner10=[ordered]@{NI=D('15.0');DA=D('6.0');PropertyCapex=D('1.0');WC=D('0.5');Software=D('2.0');OtherReinvestment=D('0.0');NetBorrowing=D('0.0')}
    }
)

function OwnerMargin($b) {
    if ($null -eq $b) { return $null }
    return $b.NI + $b.DA - $b.PropertyCapex - $b.WC - $b.Software - $b.OtherReinvestment + $b.NetBorrowing
}

"Decimal arithmetic test: 2 + 3 = $known"
"TTM segment baseline"
foreach ($k in $baseSegments.Keys) { "$k = $(F $baseSegments[$k])" }
"Total = $(F $baseRevenue)"

"`nOUTCOME SIZING"
foreach ($o in $outcomes) {
    if ($o.ID -eq 'O5') {
        # Years 1-3 initially follow O2's segment rates, followed by a 20% and
        # 10% revenue contraction in years 4 and 5; the reorganized business
        # then recovers 2% annually. This sizes the operating company only;
        # the model stage must separately value the legacy equity recovery.
        $o2 = $outcomes | Where-Object ID -eq 'O2'
        $preStress3 = D '0'
        foreach ($k in $baseSegments.Keys) { $preStress3 += Grow $baseSegments[$k] $o2.P1[$k] 3 }
        $rev5 = $preStress3 * (D '0.80') * (D '0.90')
        $rev10 = Grow $rev5 (D '0.02') 5
        "$($o.ID) $($o.Name): probability $(F ($o.Probability * 100) 1)%; revenue Y5 $(F $rev5), reorganized-company Y10 $(F $rev10); stress-year owner-cash margin $(F (OwnerMargin $o.Owner5) 1)%, reorganized-company Y10 $(F (OwnerMargin $o.Owner10) 1)%"
        continue
    }
    $year5 = [ordered]@{}
    $year10 = [ordered]@{}
    foreach ($k in $baseSegments.Keys) {
        $year5[$k] = Grow $baseSegments[$k] $o.P1[$k] 5
        if ($o.ID -eq 'O4') {
            $y8 = Grow $year5[$k] $o.P2[$k] 3
            $shock9 = switch ($k) { 'Index' {D('-0.15')} 'Analytics' {D('-0.05')} 'SustainabilityClimate' {D('-0.05')} 'PrivateAssets' {D('-0.03')} }
            $shock10 = switch ($k) { 'Index' {D('-0.10')} 'Analytics' {D('-0.03')} 'SustainabilityClimate' {D('-0.03')} 'PrivateAssets' {D('-0.02')} }
            $year10[$k] = $y8 * ((D '1') + $shock9) * ((D '1') + $shock10)
        } else {
            $year10[$k] = Grow $year5[$k] $o.P2[$k] 5
        }
    }
    $rev5 = ($year5.Values | Measure-Object -Sum).Sum
    $rev10 = ($year10.Values | Measure-Object -Sum).Sum
    $cagr5 = ([math]::Pow([double]($rev5 / $baseRevenue), (1.0/5.0)) - 1) * 100
    $cagr10 = ([math]::Pow([double]($rev10 / $baseRevenue), (1.0/10.0)) - 1) * 100
    "$($o.ID) $($o.Name): probability $(F ($o.Probability * 100) 1)%; revenue Y5 $(F $rev5), Y10 $(F $rev10); CAGR Y1-5 $($cagr5.ToString('N2'))%, Y1-10 $($cagr10.ToString('N2'))%; owner-cash margin Y5 $(F (OwnerMargin $o.Owner5) 1)%, Y10 $(F (OwnerMargin $o.Owner10) 1)%"
}

$probabilitySum = ($outcomes | Measure-Object Probability -Sum).Sum
"`nProbability sum = $(F $probabilitySum 9)"
if ($probabilitySum -ne (D '1')) { throw "Probabilities do not sum to 1: $probabilitySum" }

# Starting owner-cash margin after removing only the identified net $50m TTM
# restructuring tax benefit; all other acquisition reinvestment remains included.
$ttmRevenue = D('3432.359')
$ttmOwnerCashBeforeBorrowing = D('1180.713')
$normalizedOwnerCash = $ttmOwnerCashBeforeBorrowing - (D '50.0')
"Starting owner cash before borrowing = $(F $ttmOwnerCashBeforeBorrowing) ($(F (($ttmOwnerCashBeforeBorrowing / $ttmRevenue) * 100) 2)%)"
"Starting owner cash after 50m tax normalization = $(F $normalizedOwnerCash) ($(F (($normalizedOwnerCash / $ttmRevenue) * 100) 2)%)"

$debtPrincipal = D '6760.0'
$reportedDebtToAdjustedEbitda = D '3.2'
$covenantMaximum = D '4.25'
$approxCurrentAdjustedEbitda = $debtPrincipal / $reportedDebtToAdjustedEbitda
$covenantEbitdaFloor = $debtPrincipal / $covenantMaximum
$declineToCovenant = (D '1') - ($covenantEbitdaFloor / $approxCurrentAdjustedEbitda)
"Approximate adjusted EBITDA implied by 3.2x debt ratio = $(F $approxCurrentAdjustedEbitda)"
"Adjusted EBITDA at 4.25x covenant with unchanged debt = $(F $covenantEbitdaFloor)"
"Approximate EBITDA decline to covenant = $(F ($declineToCovenant * 100) 2)%"
