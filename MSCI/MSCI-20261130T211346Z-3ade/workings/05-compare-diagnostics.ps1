$ErrorActionPreference = 'Stop'

# MarketScreener, MSCI Calendar, Quarterly results and Annual results, read 2026-11-30.
# Rows are estimated revenue, net income, EBIT and pretax income in USD millions.
# FY28 Q4 is a residual. FY26 and FY27 annual EBIT and pretax are unused.
$outside = [ordered]@{
    Q426 = @(914d, 353d, 511d, 436d)
    Q127 = @(930d, 357d, 507d, 434d)
    Q227 = @(946d, 379d, 538d, 464d)
    Q327 = @(968d, 389d, 553d, 478d)
    Q427 = @(989d, 393d, 556d, 484d)
    Q128 = @(1012d, 404d, 568d, 497d)
    Q228 = @(1030d, 422d, 590d, 519d)
    Q328 = @(1055d, 433d, 603d, 533d)
    FY26 = @(3526d, 1455d, 1960d, 1675d)
    FY27 = @(3846d, 1525d, 2173d, 1881d)
    FY28 = @(4178d, 1703d, 2392d, 2101d)
}
# Filing inputs for annual-only check and potential earnings-basis differences.
$fy25 = @(3134.459d, 1202.305d)
$ytd25 = @(2311.9d, 917.6d)
$ytd26 = @(2609.8d, 1099.0d)
$q425DiscreteTaxExpense = 38.124d
$q126DiscreteTaxBenefit = 88d
$deferredDebtFeeAmortization = 7.5d
# Filed trailing amounts from FY2025 plus 9M2026 less 9M2025.
$ttmCfo = 1614.846d
$ttmCapex = 160.161d
$ttmSbc = 126.143d
$cashInterest = @(173.312d, 220.9d, 121.7d)
$ttmInterestExpense = 278.489d
$ttmCashTaxes = 308.768d
$ttmBookTaxes = 239.551d
$ttmPretax = 1623.256d
# Outside discount/terminal conventions and an illustrative Morningstar transition.
$morganWacc = 0.079d
$morganGrowth = 0.03d
$independentWacc = 0.085d
$independentGrowth = 0.025d
$independentYears = 5
$mchExitMultiple = 25d
$mchNetDebt = 6200d  # published at $0.1bn precision
$moatFadeYears = 10
$expectedStage4Value = 378.756611d

. (Join-Path $PSScriptRoot '04-refute-rebuild.ps1') | Out-Null

if ((Get-CheckPv 121d 0.10d 2) -ne 100d -or (Get-Total $probability.Values) -ne 1d) {
    throw 'Decimal discounting or weights check failed.'
}
$base = $expected.Corrected
if ([math]::Abs($base - $expectedStage4Value) -gt 0.000001d) {
    throw 'The opening value does not match the refute-stage value.'
}
$ids = @('W1', 'W2', 'W3', 'W4')
$goingWeight = Get-Total ($ids | ForEach-Object { $probability[$_] })

'Measure|Consensus P1|Consensus P2|Annual-only P1|Annual-only P2|FY28 Q4 residual|FY27 annual less quarterly'
$calendar = @{}
for ($metric = 0; $metric -lt 4; $metric++) {
    $nine27 = $outside.Q127[$metric] + $outside.Q227[$metric] + $outside.Q327[$metric]
    $nine28 = $outside.Q128[$metric] + $outside.Q228[$metric] + $outside.Q328[$metric]
    $q428 = $outside.FY28[$metric] - $nine28
    $calendar[$metric] = @(
        $outside.Q426[$metric]/3d + $nine27 + 2d*$outside.Q427[$metric]/3d
        $outside.Q427[$metric]/3d + $nine28 + 2d*$q428/3d
    )
    if ($metric -ge 2) { continue }
    $annualSeason = ($fy25[$metric] - $ytd25[$metric]) / $fy25[$metric]
    if ($metric -eq 1) {
        $annualSeason = ($fy25[1] - $ytd25[1] + $q425DiscreteTaxExpense)/($fy25[1]+$q425DiscreteTaxExpense)
    }
    $annualDec = $annualSeason/3d
    $annualP1 = ($outside.FY26[$metric]-$ytd26[$metric])/3d+(1d-$annualDec)*$outside.FY27[$metric]
    $annualP2 = $annualDec*$outside.FY27[$metric]+(1d-$annualDec)*$outside.FY28[$metric]
    $fy27Difference = $outside.FY27[$metric] - $nine27 - $outside.Q427[$metric]
    '{0}|{1:F4}|{2:F4}|{3:F4}|{4:F4}|{5:F4}|{6:F4}' -f @(('Revenue','Net income')[$metric],$calendar[$metric][0],$calendar[$metric][1],$annualP1,$annualP2,$q428,$fy27Difference)
}

'Period|Series|Revenue|Net income|EPS'
for ($i = 0; $i -lt 2; $i++) {
    $period = $i+1
    $consensusRev = $calendar[0][$i]
    $consensusNi = $calendar[1][$i]
    $contributionRev = 0d
    $contributionNi = 0d
    foreach ($id in $ids) {
        $row = $outcomeAudit[$id].Corrected.Rows[$i]
        $contributionRev += $probability[$id]*$row.Revenue
        $contributionNi += $probability[$id]*$row.NI
        '{0}|{1}|{2:F4}|{3:F4}|{4:F4}' -f $period,$id,$row.Revenue,$row.NI,($row.NI/$shareCount)
    }
    '{0}|Conditional going-concern weighted|{1:F4}|{2:F4}|{3:F4}' -f $period,($contributionRev/$goingWeight),($contributionNi/$goingWeight),($contributionNi/($goingWeight*$shareCount))
    '{0}|W1-W4 contribution only|{1:F4}|{2:F4}|{3:F4}' -f $period,$contributionRev,$contributionNi,($contributionNi/$shareCount)
    '{0}|Rebased consensus|{1:F4}|{2:F4}|{3:F4}' -f $period,$consensusRev,$consensusNi,($consensusNi/$shareCount)
    $likely = $outcomeAudit.W1.Corrected.Rows[$i]
    $gap = $consensusNi-$likely.NI
    $scale = ($consensusRev-$likely.Revenue)*($likely.NI/$likely.Revenue)
    $visibleBasis = -$deferredDebtFeeAmortization
    $residual = $gap-$scale-$visibleBasis
    if ([math]::Abs($gap-($visibleBasis+$scale+$residual)) -gt 0.0000000001d) { throw 'Gap check failed.' }
    'Gap P{0} (consensus less W1) {1:F4}; identified W1 GAAP-basis proxy {2:F4}; scale {3:F4}; margin and unobserved basis {4:F4}; after-scale residual before basis proxy {5:F4}' -f $period,$gap,$visibleBasis,$scale,$residual,($gap-$scale)
    $consensusEbit = $calendar[2][$i]
    $consensusPretax = $calendar[3][$i]
    $likelyGaapPretax = $likely.NI+$likely.Tax-$deferredDebtFeeAmortization
    'P{0} cross-check; consensus EBIT {1:F4}, margin {2:P2}, pretax {3:F4}, implied tax rate {4:P2}; W1 EBIT {5:F4}, margin {6:P2}, GAAP-like pretax {7:F4}, operating tax rate including credits {8:P2}' -f $period,$consensusEbit,($consensusEbit/$consensusRev),$consensusPretax,(1d-$consensusNi/$consensusPretax),$likely.EBIT,$likely.Margin,$likelyGaapPretax,($likely.Tax/$likelyGaapPretax)
}

$ttmCashInterest = $cashInterest[0]+$cashInterest[1]-$cashInterest[2]
$cfoAfterCapex = $ttmCfo-$ttmCapex
$cashTaxRatio = $ttmCashTaxes/$ttmPretax
$bookTaxRatio = $ttmBookTaxes/$ttmPretax
'CFO less capex {0:F3}; cash interest {1:F3}; CFO less capex and SBC, plus cash interest after cash tax {2:F3}, after book tax {3:F3}; using book interest after book tax {4:F3}; cash interest addback with zero tax {5:F3}; discrete Q1 benefit excluded through 9M subtraction {6:F3}' -f $cfoAfterCapex,$ttmCashInterest,($cfoAfterCapex-$ttmSbc+$ttmCashInterest*(1d-$cashTaxRatio)),($cfoAfterCapex-$ttmSbc+$ttmCashInterest*(1d-$bookTaxRatio)),($cfoAfterCapex-$ttmSbc+$ttmInterestExpense*(1d-$bookTaxRatio)),($cfoAfterCapex-$ttmSbc+$ttmCashInterest),$q126DiscreteTaxBenefit

$operatingDrivers = @{}
foreach ($id in $ids) { $operatingDrivers[$id] = @(Get-OperatingProjection $id) }
$financeClaims = $principal+$sellerCurrent+$sellerLong

function Measure-FirmDiagnostic([hashtable]$convention) {
    $weighted = 0d
    foreach ($id in $ids) {
        $rows = $outcomeAudit[$id].Corrected.Rows
        $drivers = $operatingDrivers[$id]
        $horizon = $convention.Years
        $discount = $convention.Discount
        $growth = $terminalGrowth[$id]
        if ($convention.ContainsKey('Growth')) { $growth = $convention.Growth }
        $returnOnNewCapital = if ($id -eq 'W3') { $r } else { $moatR }
        $firmPv = 0d
        for ($n = 0; $n -lt $horizon; $n++) {
            $row = $rows[$n]
            $taxCredit = if ($row.P -le 5) { $annualTaxAttr[$id] } else { 0d }
            $annualFirmCash = $row.EBIT*(1d-$drivers[$n].Rate) + $taxCredit - $row.Investment
            $firmPv += Get-CheckPv $annualFirmCash $discount $row.P
        }
        $last = $rows[$horizon-1]
        $normalNopat = $last.EBIT*(1d-$drivers[$horizon-1].Rate)
        $lastFirmCash = $normalNopat-$last.Investment
        $netClaims = $financeClaims-$excess
        if ($convention.ContainsKey('NetClaims')) { $netClaims = $convention.NetClaims }
        if ($convention.ContainsKey('Fade')) {
            for ($step = 1; $step -le $convention.Fade; $step++) {
                $normalNopat *= 1d+$growth
                $interimReturn = $returnOnNewCapital+($discount-$returnOnNewCapital)*$step/$convention.Fade
                $firmPv += Get-CheckPv ($normalNopat*(1d-$growth/$interimReturn)) $discount ($horizon+$step)
            }
            $horizon += $convention.Fade
            $returnOnNewCapital = $discount
        }

        if ($convention.ContainsKey('Exit')) {
            $terminal = $lastFirmCash*$convention.Exit
        } elseif ($convention.ContainsKey('DirectCashGrowth')) {
            $terminal = $lastFirmCash*(1d+$growth)/($discount-$growth)
        } else {
            $terminal = $normalNopat*(1d+$growth)*(1d-$growth/$returnOnNewCapital)/($discount-$growth)
        }
        $equity = $firmPv+(Get-CheckPv $terminal $discount $horizon)-$netClaims
        $weighted += $probability[$id]*[math]::Max(0d,$equity/$shareCount)
    }
    return $weighted
}

$bridges = [ordered]@{
    Morningstar = @(
        @{ Step='FCFF and subtract net financing claims'; Years=10; Discount=$r }
        @{ Step='Illustrative ten-year return fade to cost of capital'; Years=10; Discount=$r; Fade=$moatFadeYears }
    )
    MorganStanley = @(
        @{ Step='FCFF and subtract net financing claims'; Years=10; Discount=$r }
        @{ Step='Discount at 7.9% firm WACC'; Years=10; Discount=$morganWacc }
        @{ Step='Set all terminal growth rates at 3%'; Years=10; Discount=$morganWacc; Growth=$morganGrowth }
    )
    Fundamentalytics = @(
        @{ Step='FCFF and subtract net financing claims'; Years=10; Discount=$r }
        @{ Step='Discount at 8.5% firm rate'; Years=10; Discount=$independentWacc }
        @{ Step='Shorten explicit forecast to five years'; Years=$independentYears; Discount=$independentWacc }
        @{ Step='Set all terminal growth rates at 2.5%'; Years=$independentYears; Discount=$independentWacc; Growth=$independentGrowth }
        @{ Step='Grow normalized final-year firm cash as one series'; Years=$independentYears; Discount=$independentWacc; Growth=$independentGrowth; DirectCashGrowth=$true }
    )
    MCHExit = @(
        @{ Step='FCFF and subtract net financing claims'; Years=10; Discount=$r }
        @{ Step='Discount at 8.5% firm WACC'; Years=10; Discount=$independentWacc }
        @{ Step='Shorten explicit forecast to five years'; Years=$independentYears; Discount=$independentWacc }
        @{ Step='Use 25 times normalized fifth-year firm cash'; Years=$independentYears; Discount=$independentWacc; Exit=$mchExitMultiple }
        @{ Step='Use published rounded net debt'; Years=$independentYears; Discount=$independentWacc; Exit=$mchExitMultiple; NetClaims=$mchNetDebt }
    )
    MCHGordon = @(
        @{ Step='FCFF and subtract net financing claims'; Years=10; Discount=$r }
        @{ Step='Discount at 8.5% firm WACC'; Years=10; Discount=$independentWacc }
        @{ Step='Shorten explicit forecast to five years'; Years=$independentYears; Discount=$independentWacc }
        @{ Step='Set all terminal growth rates at 2.5%'; Years=$independentYears; Discount=$independentWacc; Growth=$independentGrowth }
        @{ Step='Grow normalized final-year firm cash as one series'; Years=$independentYears; Discount=$independentWacc; Growth=$independentGrowth; DirectCashGrowth=$true }
        @{ Step='Use published rounded net debt'; Years=$independentYears; Discount=$independentWacc; Growth=$independentGrowth; DirectCashGrowth=$true; NetClaims=$mchNetDebt }
    )
}

'Outside method|Step|Weighted value|Signed effect'
foreach ($method in $bridges.Keys) {
    $prior = $base
    foreach ($step in $bridges[$method]) {
        $value = Measure-FirmDiagnostic $step
        '{0}|{1}|{2:F6}|{3:+0.000000;-0.000000;0.000000}' -f $method,$step.Step,$value,($value-$prior)
        $prior = $value
    }
}
'Opening owner cash flow value {0:F6}; firm diagnostic net claims {1:F4}; original share count {2:F4}; modeled going-concern earnings probability coverage {3:P0}' -f $base,($financeClaims-$excess),$shareCount,$goingWeight
