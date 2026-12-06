$ErrorActionPreference = 'Stop'

# Albemarle final-review calculations. Monetary amounts are USD millions,
# shares are millions and all model arithmetic is decimal. The model-stage
# driver arrays are imported, but all cash-flow, discounting and terminal-value
# calculations below are independently reimplemented.

function D6([string]$x) { [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }
function F6([decimal]$x, [int]$n = 6) { $x.ToString("0.$(('0' * $n))", [Globalization.CultureInfo]::InvariantCulture) }
function Abs6([decimal]$x) { if ($x -lt 0) { -$x } else { $x } }
function Factor6([decimal]$rate6, [int]$period6) {
    $factor6 = D6 '1'
    if ($period6 -gt 0) { 1..$period6 | ForEach-Object { $factor6 *= ((D6 '1') + $rate6) } }
    $factor6
}

# Required arithmetic smoke test.
$smoke6 = (D6 '1') + ((D6 '2') / (D6 '4'))
if ($smoke6 -ne (D6 '1.5')) { throw 'Decimal arithmetic failed' }

# Import driver arrays only and suppress the model report.
$ignored6 = . "$PSScriptRoot\03-model-dcf.ps1"

# Independently stated final inputs.
$rate6 = (D6 '0.0515') + (D6 '0.0441')
$shares6 = D6 '137.136849'
$probability6 = [ordered]@{ O1=D6 '0.47'; O2=D6 '0.24'; O3=D6 '0.21'; O4=D6 '0.07'; O5=D6 '0.01' }
$openingDebt6 = D6 '1881.352'
$bookEquity6 = D6 '10820.029'
$cash6 = D6 '1845.999'
$publicEquity6 = D6 '22.209'
$privateEquity6 = D6 '4.564'
$openingIC6 = $bookEquity6 + $openingDebt6 - $cash6 - $publicEquity6 - $privateEquity6
$debtShare6 = $openingDebt6 / $openingIC6
$openingNwc6 = (D6 '606.375') + (D6 '145.065') + (D6 '1392.595') + (D6 '242.729') - (D6 '684.046') - (D6 '330.110') - (D6 '530.903') - (D6 '124.260')
$openingLong6 = $openingIC6 - $openingNwc6
$originalExcess6 = D6 '1372.772'
$commonDividend6 = D6 '48.383'
$finalExcess6 = $originalExcess6 - $commonDividend6
$preferredQuarter6 = D6 '41.683'

function Invoke-ReviewPath($scenario6, [decimal]$nciRate6, [int]$preferredCount6, [decimal]$excess6) {
    $debt6 = $openingDebt6
    $nwc6 = $openingNwc6
    $long6 = $openingLong6
    $rows6 = @()
    $pvExplicit6 = D6 '0'
    $discount6 = D6 '1'

    for ($i6=0; $i6 -lt 10; $i6++) {
        $period6 = $i6 + 1
        $energyRevenue6 = $scenario6.Volume[$i6] * $scenario6.Price[$i6]
        $revenue6 = $energyRevenue6 + $scenario6.SpecialtiesRevenue[$i6] + $scenario6.OtherRevenue[$i6]
        $ebitda6 = ($energyRevenue6 * $scenario6.EnergyMargin[$i6]) + ($scenario6.SpecialtiesRevenue[$i6] * $scenario6.SpecialtiesMargin[$i6]) + $scenario6.CorporateEBITDA[$i6]
        $da6 = $scenario6.DA[$i6]
        $ebit6 = $ebitda6 - $da6
        $interest6 = $debt6 * $scenario6.DebtRate[$i6]
        $pretax6 = $ebit6 - $interest6
        $tax6 = if ($pretax6 -gt 0) { $pretax6 * $scenario6.TaxRate[$i6] } else { D6 '0' }
        $nci6 = $scenario6.SpecialtiesRevenue[$i6] * $nciRate6
        $preferred6 = if ($period6 -eq 1) { $preferredQuarter6 * (D6 "$preferredCount6") } else { D6 '0' }
        $commonNI6 = $pretax6 - $tax6 - $nci6 - $preferred6
        $closingNwc6 = $revenue6 * $scenario6.NwcRatio[$i6]
        $wcInvestment6 = $closingNwc6 - $nwc6
        $other6 = $scenario6.OtherReinvestment[$i6]
        if ($period6 -eq 10) {
            $targetInvestment6 = ($long6 + $nwc6) * $scenario6.G
            $capex6 = $da6 + $targetInvestment6 - $wcInvestment6 - $other6
        } else {
            $capex6 = $scenario6.Capex[$i6]
        }
        $netInvestment6 = $capex6 - $da6 + $wcInvestment6 + $other6
        $netBorrowing6 = $debtShare6 * $netInvestment6
        $ownerCash6 = $commonNI6 + $da6 - $capex6 - $wcInvestment6 - $other6 + $netBorrowing6
        $long6 += $capex6 - $da6 + $other6
        $closingIC6 = $long6 + $closingNwc6
        $closingDebt6 = $debt6 + $netBorrowing6
        $discount6 *= ((D6 '1') + $rate6)
        $pvExplicit6 += $ownerCash6 / $discount6
        $rows6 += [pscustomobject]@{
            Period=$period6; Revenue=$revenue6; EBITDA=$ebitda6; DA=$da6; EBIT=$ebit6; Interest=$interest6; Tax=$tax6
            NCI=$nci6; Preferred=$preferred6; CommonNI=$commonNI6; Capex=$capex6; NWC=$closingNwc6; WCInvestment=$wcInvestment6
            Other=$other6; NetInvestment=$netInvestment6; NetBorrowing=$netBorrowing6; OwnerCash=$ownerCash6; Debt=$closingDebt6
            IC=$closingIC6; LongLived=$long6; DiscountFactor=$discount6
        }
        $debt6 = $closingDebt6
        $nwc6 = $closingNwc6
    }

    $last6 = $rows6[-1]
    $tailDebt6 = $last6.Debt
    $tailIC6 = $last6.IC
    $tailRevenue6 = $last6.Revenue
    $tailNwc6 = $last6.NWC
    $marginStart6 = $last6.EBITDA / $last6.Revenue
    $daRatio6 = $last6.DA / $last6.Revenue
    $nciRatio6 = $last6.NCI / $last6.Revenue
    $taxRate6 = $scenario6.TaxRate[9]
    $tailPvAtTen6 = D6 '0'
    $terminalDetail6 = $null

    if ($scenario6.ExplicitSalarTail) {
        $tailDiscount6 = D6 '1'
        for ($k6=1; $k6 -le 8; $k6++) {
            $portion6 = (D6 "$k6") / (D6 '8')
            $tailRevenue6 *= ((D6 '1') + $scenario6.G)
            $margin6 = $marginStart6 + (($scenario6.Post2044Margin - $marginStart6) * $portion6)
            $da6 = $tailRevenue6 * $daRatio6
            $ebitda6 = $tailRevenue6 * $margin6
            $ebit6 = $ebitda6 - $da6
            $openingTailIC6 = $tailIC6
            $netInvestment6 = $openingTailIC6 * $scenario6.G
            $tailIC6 += $netInvestment6
            $closingNwc6 = $tailRevenue6 * $scenario6.NwcRatio[9]
            $wcInvestment6 = $closingNwc6 - $tailNwc6
            $capex6 = $da6 + $netInvestment6 - $wcInvestment6
            $netBorrowing6 = $debtShare6 * $netInvestment6
            $interest6 = $tailDebt6 * $scenario6.DebtRate[9]
            $pretax6 = $ebit6 - $interest6
            $tax6 = if ($pretax6 -gt 0) { $pretax6 * $taxRate6 } else { D6 '0' }
            $nci6 = $tailRevenue6 * $nciRatio6
            $commonNI6 = $pretax6 - $tax6 - $nci6
            $ownerCash6 = $commonNI6 + $da6 - $capex6 - $wcInvestment6 + $netBorrowing6
            $tailDiscount6 *= ((D6 '1') + $rate6)
            $tailPvAtTen6 += $ownerCash6 / $tailDiscount6
            $tailDebt6 += $netBorrowing6
            $tailNwc6 = $closingNwc6
            if ($k6 -eq 8) {
                $terminalDetail6 = [pscustomobject]@{ Revenue=$tailRevenue6; EBITDA=$ebitda6; DA=$da6; Capex=$capex6; WCInvestment=$wcInvestment6; NetInvestment=$netInvestment6; OwnerCash=$ownerCash6; NOPAT=$ebit6*((D6 '1')-$taxRate6); OpeningIC=$openingTailIC6 }
            }
        }
        $terminalAt18_6 = ($terminalDetail6.OwnerCash * ((D6 '1') + $scenario6.G)) / ($rate6 - $scenario6.G)
        $tailPvAtTen6 += $terminalAt18_6 / $tailDiscount6
    } else {
        $tailRevenue6 *= ((D6 '1') + $scenario6.G)
        $da6 = $tailRevenue6 * $daRatio6
        $ebitda6 = $tailRevenue6 * $marginStart6
        $ebit6 = $ebitda6 - $da6
        $openingTailIC6 = $tailIC6
        $netInvestment6 = $openingTailIC6 * $scenario6.G
        $tailIC6 += $netInvestment6
        $closingNwc6 = $tailRevenue6 * $scenario6.NwcRatio[9]
        $wcInvestment6 = $closingNwc6 - $tailNwc6
        $capex6 = $da6 + $netInvestment6 - $wcInvestment6
        $netBorrowing6 = $debtShare6 * $netInvestment6
        $interest6 = $tailDebt6 * $scenario6.DebtRate[9]
        $pretax6 = $ebit6 - $interest6
        $tax6 = if ($pretax6 -gt 0) { $pretax6 * $taxRate6 } else { D6 '0' }
        $nci6 = $tailRevenue6 * $nciRatio6
        $commonNI6 = $pretax6 - $tax6 - $nci6
        $ownerCash6 = $commonNI6 + $da6 - $capex6 - $wcInvestment6 + $netBorrowing6
        $tailPvAtTen6 = $ownerCash6 / ($rate6 - $scenario6.G)
        $terminalDetail6 = [pscustomobject]@{ Revenue=$tailRevenue6; EBITDA=$ebitda6; DA=$da6; Capex=$capex6; WCInvestment=$wcInvestment6; NetInvestment=$netInvestment6; OwnerCash=$ownerCash6; NOPAT=$ebit6*((D6 '1')-$taxRate6); OpeningIC=$openingTailIC6 }
    }

    $pvTerminal6 = $tailPvAtTen6 / (Factor6 $rate6 10)
    $equity6 = $pvExplicit6 + $pvTerminal6 + $excess6
    [pscustomobject]@{ Rows=$rows6; PVExplicit=$pvExplicit6; PVTerminal=$pvTerminal6; Equity=$equity6; PerShare=$equity6/$shares6; Terminal=$terminalDetail6 }
}

$review6 = [ordered]@{}
foreach ($scenario6 in $scenarios) {
    $review6[$scenario6.ID] = [pscustomobject]@{
        Original=Invoke-ReviewPath $scenario6 (D6 '0.045') 1 $originalExcess6
        NciFixed=Invoke-ReviewPath $scenario6 (D6 '0') 1 $originalExcess6
        Final=Invoke-ReviewPath $scenario6 (D6 '0') 2 $finalExcess6
    }
}

# O5: one preferred dividend was already represented in the stated NI path;
# add the omitted December claim and use valuation-date excess cash.
$o5OwnerCash6 = @(((D6 '-520')-$preferredQuarter6),(D6 '-610'),(D6 '-550'))
$o5Pv6 = D6 '0'
for ($i6=0; $i6 -lt $o5OwnerCash6.Count; $i6++) { $o5Pv6 += $o5OwnerCash6[$i6] / (Factor6 $rate6 ($i6+1)) }
$o5Unfloored6 = $finalExcess6 + $o5Pv6
$o5Value6 = if ($o5Unfloored6 -gt 0) { $o5Unfloored6/$shares6 } else { D6 '0' }

$declaredRounded6 = [ordered]@{ O1=D6 '100.54'; O2=D6 '274.73'; O3=D6 '24.70'; O4=D6 '37.36'; O5=D6 '0.00' }
$weightedFull6 = D6 '0'
$weightedRounded6 = D6 '0'
$probabilityTotal6 = D6 '0'
foreach ($id6 in @('O1','O2','O3','O4')) {
    $weightedFull6 += $probability6[$id6] * $review6[$id6].Final.PerShare
    $weightedRounded6 += $probability6[$id6] * $declaredRounded6[$id6]
    $probabilityTotal6 += $probability6[$id6]
}
$weightedFull6 += $probability6.O5 * $o5Value6
$weightedRounded6 += $probability6.O5 * $declaredRounded6.O5
$probabilityTotal6 += $probability6.O5

# Reproduce applied finding effects.
$weightedR1_6 = D6 '0'
$weightedR2_6 = D6 '0'
foreach ($id6 in @('O1','O2','O3','O4')) {
    $weightedR1_6 += $probability6[$id6] * ($review6[$id6].NciFixed.PerShare-$review6[$id6].Original.PerShare)
    $weightedR2_6 += $probability6[$id6] * ($review6[$id6].Final.PerShare-$review6[$id6].NciFixed.PerShare)
}

# Validate the final JSON form, keys and numbers.
$jsonText6 = @'
[
  {"name": "Disciplined brownfields", "probability": 0.47, "fair_value": 100.54},
  {"name": "Resource squeeze", "probability": 0.24, "fair_value": 274.73},
  {"name": "Supply saturation", "probability": 0.21, "fair_value": 24.70},
  {"name": "License erosion", "probability": 0.07, "fair_value": 37.36},
  {"name": "Funding break", "probability": 0.01, "fair_value": 0.00}
]
'@
$json6 = $jsonText6 | ConvertFrom-Json
if ($json6.Count -ne 5) { throw 'JSON outcome count failed' }
$requiredKeys6 = @('name','probability','fair_value')
for ($i6=0; $i6 -lt $json6.Count; $i6++) {
    $keys6 = @($json6[$i6].PSObject.Properties.Name)
    if ($keys6.Count -ne 3) { throw "JSON key count failed at $i6" }
    foreach ($key6 in $requiredKeys6) { if ($key6 -notin $keys6) { throw "JSON key $key6 missing at $i6" } }
}
$jsonProbability6 = D6 '0'; $jsonWeighted6 = D6 '0'
foreach ($item6 in $json6) {
    $p6 = D6 ($item6.probability.ToString([Globalization.CultureInfo]::InvariantCulture))
    $v6 = D6 ($item6.fair_value.ToString([Globalization.CultureInfo]::InvariantCulture))
    $jsonProbability6 += $p6
    $jsonWeighted6 += $p6 * $v6
}

"Decimal smoke test: 1 + 2 / 4 = $(F6 $smoke6 3) PASS"
"Corrected excess assets: $(F6 $originalExcess6 3) - $(F6 $commonDividend6 3) = $(F6 $finalExcess6 3)"
"Period-1 preferred dividends: 2 x $(F6 $preferredQuarter6 3) = $(F6 ($preferredQuarter6*(D6 '2')) 3)"
"Probability total: $(F6 $probabilityTotal6 9)"
""
"ID | original | NCI fixed | final | R1 effect | R2 effect | declared rounded | rounding difference"
foreach ($id6 in @('O1','O2','O3','O4')) {
    $x6 = $review6[$id6]
    "$id6 | $(F6 $x6.Original.PerShare 6) | $(F6 $x6.NciFixed.PerShare 6) | $(F6 $x6.Final.PerShare 6) | $(F6 ($x6.NciFixed.PerShare-$x6.Original.PerShare) 6) | $(F6 ($x6.Final.PerShare-$x6.NciFixed.PerShare) 6) | $(F6 $declaredRounded6[$id6] 2) | $(F6 ($x6.Final.PerShare-$declaredRounded6[$id6]) 6)"
}
"O5 | final floor $(F6 $o5Value6 6) | unfloored/share $(F6 ($o5Unfloored6/$shares6) 6) | declared $(F6 $declaredRounded6.O5 2)"
"Weighted R1 effect $(F6 $weightedR1_6 6); weighted R2 effect $(F6 $weightedR2_6 6)"
"Weighted full precision $(F6 $weightedFull6 6); weighted rounded-table inputs $(F6 $weightedRounded6 6)"
""
"ID | P1 revenue | P1 common NI | P1 owner cash | PV explicit | PV terminal | terminal revenue | terminal owner cash"
foreach ($id6 in @('O1','O2','O3','O4')) {
    $x6 = $review6[$id6].Final
    "$id6 | $(F6 $x6.Rows[0].Revenue 3) | $(F6 $x6.Rows[0].CommonNI 3) | $(F6 $x6.Rows[0].OwnerCash 3) | $(F6 $x6.PVExplicit 3) | $(F6 $x6.PVTerminal 3) | $(F6 $x6.Terminal.Revenue 3) | $(F6 $x6.Terminal.OwnerCash 3)"
}
""
"JSON parse PASS; keys exact; probability $(F6 $jsonProbability6 9); weighted from JSON $(F6 $jsonWeighted6 6)"
