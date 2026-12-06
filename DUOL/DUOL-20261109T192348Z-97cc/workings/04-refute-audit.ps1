# Duolingo refute-stage independent recomputation
# Units: USD millions except shares (millions), per-share values, indices and rates.
# Inputs are independently transcribed from the filed figures and the model-stage
# assumption register. This script does not import or execute the model-stage script.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$x) { [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }
function A([string]$x) { @($x.Split(',') | ForEach-Object { D $_.Trim() }) }
function F([decimal]$x, [int]$n = 6) { [math]::Round($x, $n).ToString("F$n", [Globalization.CultureInfo]::InvariantCulture) }

# Required arithmetic smoke test.
$smoke = (D '10') / (D '4')
if ($smoke -ne (D '2.5')) { throw 'Decimal arithmetic smoke test failed.' }
Write-Output "SMOKE_TEST=$smoke"

# Common valuation inputs.
$treasury = D '0.0486'
$erp = D '0.0441'
$r = $treasury + $erp
$shares = D '50.778260'
$excessAssets = D '1331.197'
$cashInvestmentFairValue = D '1482.597'
$ttmInterest = D '47.664'
$taxRate = D '0.24'
$afterTaxOperatingInterest = $ttmInterest * ((D '1') - $excessAssets / $cashInvestmentFairValue) * ((D '1') - $taxRate)

if ($r -ne (D '0.0927')) { throw "Rate check failed: $r" }
Write-Output "RATE: $treasury + $erp = $r"
Write-Output "OPERATING_INTEREST: TTM interest $ttmInterest x non-excess share $(F ((D '1')-$excessAssets/$cashInvestmentFairValue) 9) x after-tax share 0.76 = $(F $afterTaxOperatingInterest 9)"
Write-Output "OPERATING_INTEREST_VALUE: constant perpetuity $(F $afterTaxOperatingInterest 9) / $r = $(F ($afterTaxOperatingInterest/$r) 9)"

# Independent TTM bridge. The earlier stage used only the six current operating
# lines. The 10-K/10-Q also report an identifiable noncurrent-assets-and-liabilities
# cash-flow line, which belongs in working capital/other operating reinvestment.
$fy = @{ Revenue=D '1037.589'; NI=D '414.065'; DA=D '14.391'; Capex=D '27.399'; CurrentWCCash=D '52.997'; NoncurrentWCCash=D '-4.031'; OtherReinvestment=D '0' }
$cy = @{ Revenue=D '899.428'; NI=D '103.783'; DA=D '12.718'; Capex=D '26.719'; CurrentWCCash=D '62.040'; NoncurrentWCCash=D '4.722'; OtherReinvestment=D '5.006' }
$py = @{ Revenue=D '754.721'; NI=D '372.111'; DA=D '10.583'; Capex=D '13.853'; CurrentWCCash=D '39.133'; NoncurrentWCCash=D '-1.513'; OtherReinvestment=D '0' }

$ttmRevenue = $fy.Revenue + $cy.Revenue - $py.Revenue
$ttmNI = $fy.NI + $cy.NI - $py.NI
$ttmDA = $fy.DA + $cy.DA - $py.DA
$ttmCapex = $fy.Capex + $cy.Capex - $py.Capex
$ttmCurrentWCCash = $fy.CurrentWCCash + $cy.CurrentWCCash - $py.CurrentWCCash
$ttmNoncurrentWCCash = $fy.NoncurrentWCCash + $cy.NoncurrentWCCash - $py.NoncurrentWCCash
$ttmTotalWCCash = $ttmCurrentWCCash + $ttmNoncurrentWCCash
$ttmWCInvestment = -$ttmTotalWCCash
$ttmOtherReinvestment = $fy.OtherReinvestment + $cy.OtherReinvestment - $py.OtherReinvestment
$ttmOwnerCash = $ttmNI + $ttmDA - $ttmCapex - $ttmWCInvestment - $ttmOtherReinvestment
$afterTaxExcessInterest = $ttmInterest * ($excessAssets / $cashInvestmentFairValue) * ((D '1') - $taxRate)
$ttmOwnerCashExcessAdjusted = $ttmOwnerCash - $afterTaxExcessInterest
Write-Output "TTM: revenue=$(F $ttmRevenue 3); NI=$(F $ttmNI 3); DA=$(F $ttmDA 3); capex=$(F $ttmCapex 3); current_WC_cash=$(F $ttmCurrentWCCash 3); noncurrent_WC_cash=$(F $ttmNoncurrentWCCash 3); total_WC_investment=$(F $ttmWCInvestment 3); owner_cash=$(F $ttmOwnerCash 3); excess_adjusted=$(F $ttmOwnerCashExcessAdjusted 3)"
$q3PerformanceBonus = D '11.4'
$afterTaxBonusNormalization = $q3PerformanceBonus * ((D '1') - $taxRate)
Write-Output "MISSED_ONE_OFF: Q3 performance bonus=$(F $q3PerformanceBonus 3); after-tax normalization at 24%=$(F $afterTaxBonusNormalization 3); DCF_effect=0 because modeled schedules did not use normalized TTM owner cash mechanically"
$historyWc = @(
    [pscustomobject]@{Year=2021;Revenue=D '250.772';Current=D '25.410';Noncurrent=D '0.365'},
    [pscustomobject]@{Year=2022;Revenue=D '369.495';Current=D '35.546';Noncurrent=D '-1.006'},
    [pscustomobject]@{Year=2023;Revenue=D '531.109';Current=D '35.162';Noncurrent=D '-0.264'},
    [pscustomobject]@{Year=2024;Revenue=D '748.024';Current=D '70.758';Noncurrent=D '5.163'},
    [pscustomobject]@{Year=2025;Revenue=D '1037.589';Current=D '52.997';Noncurrent=D '-4.031'}
)
foreach ($x in $historyWc) {
    $cashEffect=$x.Current+$x.Noncurrent
    $investment=-$cashEffect
    Write-Output "WC_HISTORY $($x.Year): current_cash=$(F $x.Current 3); noncurrent_cash=$(F $x.Noncurrent 3); corrected_investment=$(F $investment 3); ratio=$(F ($investment/$x.Revenue) 6)"
}

# Opening operating balance-sheet inputs, independently transcribed.
$operatingCash0 = D '150.000'
$nwc0 = D '-320.017'
$netFixed0 = D '79.236'
$otherOperatingNet0 = D '33.906'
$ic0 = $operatingCash0 + $nwc0 + $netFixed0 + $otherOperatingNet0
$debt0 = D '0'
$L = D '0'
if ($ic0 -ne (D '-56.875')) { throw "Opening IC check failed: $ic0" }

# Period-one timing inputs.
$q4RevenueGuide = D '322'
$fy2026RevenueGuide = D '1221'
$q4FutureDays = D '52'
$q4Days = D '92'
$fy2027FutureDays = D '313'
$fy2027Days = D '365'

# Only inputs that mathematically determine owner cash and DCF value are repeated
# here. Gross margin and functional expense splits were also checked separately:
# operating income is the total-revenue x operating-margin control total.
$configs = [ordered]@{
    O1 = @{ Name='Learning platform'; P=D '0.230'; FY27=D '0.18'; G=D '0.030'; Growth=A '0.18,0.16,0.14,0.12,0.10,0.08,0.07,0.06,0.05,0.045'; Op=A '0.140,0.170,0.200,0.220,0.240,0.260,0.275,0.290,0.300,0.310'; DA=A '0.014,0.015,0.016,0.017,0.018,0.019,0.020,0.021,0.022,0.024'; Capex=A '0.038,0.042,0.045,0.047,0.048,0.048,0.047,0.046,0.044,0.043'; NWC=A '-0.270,-0.268,-0.265,-0.262,-0.258,-0.254,-0.250,-0.247,-0.243,-0.240'; Platform=A '0.010,0.030,0.050,0.080,0.100,0.120,0.140,0.160,0.180,0.200'; Paid=A '0.16,0.15,0.14,0.13,0.12,0.10,0.09,0.08,0.07,0.06'; Book=A '0.17,0.16,0.15,0.14,0.13,0.11,0.10,0.09,0.08,0.07'; Engage=A '0.18,0.17,0.15,0.13,0.11,0.09,0.08,0.07,0.06,0.05'; Internal=A '0,0,0,0,0,0,0,0,0,0'; External=A '0,0,0,0,0,0,0,0,0,0' }
    O2 = @{ Name='Language compounder'; P=D '0.390'; FY27=D '0.15'; G=D '0.030'; Growth=A '0.15,0.13,0.12,0.10,0.09,0.08,0.07,0.06,0.05,0.04'; Op=A '0.135,0.160,0.180,0.195,0.210,0.220,0.230,0.240,0.250,0.260'; DA=A '0.014,0.015,0.016,0.017,0.018,0.019,0.020,0.021,0.022,0.022'; Capex=A '0.036,0.038,0.040,0.041,0.041,0.041,0.041,0.040,0.040,0.040'; NWC=A '-0.270,-0.269,-0.268,-0.266,-0.264,-0.261,-0.258,-0.255,-0.252,-0.250'; Platform=A '0.003,0.005,0.008,0.010,0.012,0.015,0.018,0.020,0.022,0.025'; Paid=A '0.14,0.13,0.12,0.11,0.10,0.07,0.07,0.065,0.06,0.06'; Book=A '0.15,0.13,0.12,0.11,0.10,0.07,0.068,0.065,0.062,0.06'; Engage=A '0.16,0.14,0.13,0.11,0.10,0.08,0.07,0.06,0.05,0.04'; Internal=A '0,0,0,0,0,0,0,0,0,0'; External=A '0,0,0,0,0,0,0,0,0,0' }
    O3 = @{ Name='Mature utility'; P=D '0.250'; FY27=D '0.10'; G=D '0.025'; Growth=A '0.10,0.08,0.07,0.06,0.05,0.045,0.040,0.035,0.0325,0.030'; Op=A '0.125,0.140,0.150,0.160,0.170,0.180,0.185,0.190,0.195,0.200'; DA=A '0.014,0.015,0.016,0.017,0.018,0.019,0.020,0.020,0.020,0.020'; Capex=A '0.034,0.036,0.038,0.040,0.040,0.040,0.040,0.040,0.040,0.040'; NWC=A '-0.265,-0.260,-0.255,-0.250,-0.245,-0.240,-0.235,-0.230,-0.225,-0.220'; Platform=A '0.003,0.004,0.005,0.006,0.007,0.009,0.010,0.012,0.014,0.015'; Paid=A '0.09,0.08,0.07,0.06,0.05,0.04,0.035,0.03,0.025,0.02'; Book=A '0.09,0.08,0.07,0.06,0.05,0.04,0.035,0.03,0.025,0.02'; Engage=A '0.10,0.09,0.08,0.07,0.06,0.05,0.04,0.035,0.03,0.025'; Internal=A '0,0,0,0,0,0,0,0,0,0'; External=A '0,0,0,0,0,0,0,0,0,0' }
    O4 = @{ Name='AI substitution'; P=D '0.075'; FY27=D '0.08'; G=D '0.015'; Growth=A '0.08,0.03,-0.02,-0.04,-0.04,-0.02,0,0.01,0.02,0.025'; Op=A '0.135,0.080,0.040,0.020,0.020,0.025,0.030,0.040,0.055,0.070'; DA=A '0.014,0.015,0.016,0.017,0.018,0.018,0.018,0.018,0.019,0.019'; Capex=A '0.035,0.035,0.034,0.033,0.032,0.031,0.030,0.030,0.030,0.030'; NWC=A '-0.250,-0.235,-0.215,-0.195,-0.180,-0.165,-0.150,-0.135,-0.120,-0.100'; Platform=A '0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002'; Paid=A '0.06,-0.03,-0.06,-0.07,-0.06,-0.03,-0.01,0.01,0.02,0.025'; Book=A '0.06,-0.02,-0.05,-0.06,-0.05,-0.03,-0.01,0.01,0.02,0.025'; Engage=A '0.05,-0.01,-0.04,-0.05,-0.04,-0.02,0,0.01,0.02,0.025'; Internal=A '0,0,0,0,0,0,0,0,0,0'; External=A '0,1,1,1,1,1,1,1,1,1' }
    O5 = @{ Name='Trust fracture'; P=D '0.050'; FY27=D '0.05'; G=D '0.020'; Growth=A '0.05,-0.02,-0.06,-0.06,-0.04,-0.01,0.01,0.02,0.025,0.030'; Op=A '0.120,0.080,0.050,0.060,0.070,0.080,0.090,0.095,0.100,0.105'; DA=A '0.014,0.015,0.016,0.017,0.018,0.018,0.019,0.019,0.020,0.020'; Capex=A '0.036,0.036,0.035,0.034,0.033,0.033,0.033,0.033,0.033,0.033'; NWC=A '-0.245,-0.220,-0.185,-0.150,-0.125,-0.110,-0.105,-0.105,-0.108,-0.110'; Platform=A '0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002'; Paid=A '0.03,-0.05,-0.08,-0.07,-0.04,-0.01,0.01,0.02,0.025,0.03'; Book=A '0.04,-0.04,-0.07,-0.06,-0.03,-0.01,0.01,0.02,0.025,0.03'; Engage=A '0.05,-0.04,-0.07,-0.06,-0.03,-0.01,0.01,0.02,0.025,0.03'; Internal=A '0,1,1,1,1,1,1,1,1,1'; External=A '0,0,0,0,0,0,0,0,0,0' }
}

function Build-Audit([hashtable]$c, [bool]$holdP5) {
    $revenue = $q4RevenueGuide * $q4FutureDays / $q4Days + $fy2026RevenueGuide * ((D '1') + $c.FY27) * $fy2027FutureDays / $fy2027Days
    $openingNwc = $nwc0
    $netFixed = $netFixed0
    $df = D '1'
    $pv = D '0'
    $rows = @()
    $maxICError = D '0'
    $openingIC = $ic0
    for ($i = 0; $i -lt 10; $i++) {
        if ($i -gt 0) { $revenue = $revenue * ((D '1') + $c.Growth[$i]) }
        $j = if ($holdP5 -and $i -ge 5) { 4 } else { $i }
        $opIncome = $revenue * $c.Op[$j]
        $bookTax = if ($opIncome -gt 0) { $opIncome * $taxRate } else { D '0' }
        $netIncome = $opIncome - $bookTax
        $da = $revenue * $c.DA[$j]
        $capex = $revenue * $c.Capex[$j]
        $endingNwc = $revenue * $c.NWC[$j]
        $wcInvestment = $endingNwc - $openingNwc
        $netInvestment = $capex - $da + $wcInvestment
        $ownerCash = $netIncome + $da - $capex - $wcInvestment
        $netFixed = $netFixed + $capex - $da
        $endingIC = $operatingCash0 + $endingNwc + $netFixed + $otherOperatingNet0
        $icError = [math]::Abs([decimal](($endingIC - $openingIC) - $netInvestment))
        if ($icError -gt $maxICError) { $maxICError = $icError }
        $df = $df * ((D '1') + $r)
        $periodPV = $ownerCash / $df
        $pv += $periodPV
        $rows += [pscustomobject]@{ Period=$i+1; Revenue=$revenue; OpIncome=$opIncome; NetIncome=$netIncome; DA=$da; Capex=$capex; NWC=$endingNwc; WCInvestment=$wcInvestment; OwnerCash=$ownerCash; DF=$df; PV=$periodPV; IC=$endingIC; NetFixed=$netFixed }
        $openingNwc = $endingNwc
        $openingIC = $endingIC
    }
    if ($maxICError -gt (D '0.000000001')) { throw "Operating balance-sheet roll error: $maxICError" }
    $last = $rows[9]
    $terminalJ = if ($holdP5) { 4 } else { 9 }
    $terminalRevenue = $last.Revenue * ((D '1') + $c.G)
    $terminalOpIncome = $terminalRevenue * $c.Op[$terminalJ]
    $terminalNetIncome = $terminalOpIncome * ((D '1') - $taxRate)
    $terminalDA = $terminalRevenue * $c.DA[$terminalJ]
    $terminalCapex = $terminalRevenue * $c.Capex[$terminalJ]
    $terminalNwc = $terminalRevenue * $c.NWC[$terminalJ]
    $terminalWCInvestment = $terminalNwc - $last.NWC
    $terminalOwnerCash = $terminalNetIncome + $terminalDA - $terminalCapex - $terminalWCInvestment
    $terminalValue = $terminalOwnerCash / ($r - $c.G)
    $pvTerminal = $terminalValue / $last.DF
    $operatingValue = $pv + $pvTerminal
    $modelPerShare = ($operatingValue + $excessAssets) / $shares
    # Corrected treatment: required operating cash stays $150m, so its after-tax
    # interest is a level perpetuity, not a growing perpetuity. Its present value
    # is therefore after-tax interest / r.
    $correctedOperatingValue = $operatingValue + $afterTaxOperatingInterest / $r
    $correctedPerShare = ($correctedOperatingValue + $excessAssets) / $shares
    $terminalNetInvestment = $terminalCapex - $terminalDA + $terminalWCInvestment
    $terminalRonic = $c.G / ($terminalNetInvestment / $terminalNetIncome)
    [pscustomobject]@{ Rows=$rows; ExplicitPV=$pv; PVTerminal=$pvTerminal; OperatingValue=$operatingValue; ModelPerShare=$modelPerShare; CorrectedPerShare=$correctedPerShare; TerminalValue=$terminalValue; TerminalOwnerCash=$terminalOwnerCash; TerminalRONIC=$terminalRonic; MaxICError=$maxICError }
}

$reported = @{ O1=D '167.51'; O2=D '135.98'; O3=D '84.86'; O4=D '34.06'; O5=D '39.10'; O6=D '0' }
$results = [ordered]@{}
$weightedModel = D '0'
$weightedCorrected = D '0'
$probabilitySum = D '0'
foreach ($id in $configs.Keys) {
    $base = Build-Audit $configs[$id] $false
    $prefade = Build-Audit $configs[$id] $true
    $results[$id] = $base
    $probabilitySum += $configs[$id].P
    $weightedModel += $configs[$id].P * $base.ModelPerShare
    $weightedCorrected += $configs[$id].P * $base.CorrectedPerShare
    $p1 = $base.Rows[0]
    $p10 = $base.Rows[9]
    Write-Output ("{0}: reported={1}; independent_model={2}; corrected={3}; signed_effect={4}; P1_revenue={5}; P1_op_margin={6}; P1_capex={7}; P1_DA={8}; P10_revenue={9}; P10_OCF={10}; DF10={11}; explicit_PV={12}; terminal_OCF={13}; terminal_value={14}; terminal_PV={15}; terminal_RONIC={16}; P5_hold={17}; max_IC_roll_error={18}" -f $id,(F $reported[$id] 2),(F $base.ModelPerShare 9),(F $base.CorrectedPerShare 9),(F ($base.CorrectedPerShare-$base.ModelPerShare) 9),(F $p1.Revenue 3),(F ($p1.OpIncome/$p1.Revenue) 6),(F $p1.Capex 3),(F $p1.DA 3),(F $p10.Revenue 3),(F $p10.OwnerCash 3),(F $p10.DF 9),(F $base.ExplicitPV 3),(F $base.TerminalOwnerCash 3),(F $base.TerminalValue 3),(F $base.PVTerminal 3),(F $base.TerminalRONIC 6),(F $prefade.ModelPerShare 9),(F $base.MaxICError 12))
}
$o6p = D '0.005'
$probabilitySum += $o6p
if ($probabilitySum -ne (D '1')) { throw "Probability sum failed: $probabilitySum" }
Write-Output "O6: reported=0.00; independent_model=0.000000000; corrected=0.000000000"
Write-Output "WEIGHTED: model=$(F $weightedModel 9); corrected=$(F $weightedCorrected 9); effect=$(F ($weightedCorrected-$weightedModel) 9); probability_sum=$(F $probabilitySum 9)"

# Partition-rule calculations. Ordered assignment preserves exclusivity. O4's
# filed rule requires core-language usage, but the model provides only aggregate
# engagement; that variable gap is printed explicitly rather than silently passed.
foreach ($id in $configs.Keys) {
    $c = $configs[$id]
    $platformPassAt = 0
    for ($i=1; $i -lt 10; $i++) {
        if ($c.Platform[$i-1] -ge (D '0.10') -and $c.Platform[$i] -ge (D '0.10')) { $platformPassAt=$i+1; break }
    }
    $bookIndexP5=D '100'; $paidIndexP5=D '100'
    for ($i=0; $i -lt 5; $i++) { $bookIndexP5 *= ((D '1')+$c.Book[$i]); $paidIndexP5 *= ((D '1')+$c.Paid[$i]) }
    $bookIndexP10=$bookIndexP5
    for ($i=5; $i -lt 10; $i++) { $bookIndexP10 *= ((D '1')+$c.Book[$i]) }
    $thresholdP15=D '1'; $thresholdP610=D '1'
    1..5 | ForEach-Object { $thresholdP15 *= (D '1.10'); $thresholdP610 *= (D '1.06') }
    $o2p15 = ($bookIndexP5 -ge (D '100') * $thresholdP15) -and ($paidIndexP5 -gt (D '100'))
    $o2p610 = (($bookIndexP10/$bookIndexP5) -ge $thresholdP610)
    $impairmentPassAt=0
    for ($i=1; $i -lt 10; $i++) {
        $down = $c.Paid[$i-1] -lt 0 -and $c.Paid[$i] -lt 0 -and $c.Book[$i-1] -lt 0 -and $c.Book[$i] -lt 0 -and $c.Engage[$i-1] -lt 0 -and $c.Engage[$i] -lt 0
        $cause = if ($id -eq 'O4') { $c.External[$i] -eq 1 } elseif ($id -eq 'O5') { $c.Internal[$i] -eq 1 } else { $false }
        if ($down -and $cause) { $impairmentPassAt=$i+1; break }
    }
    Write-Output "$id PARTITION: impairment_pass_period=$impairmentPassAt; platform_pass_period=$platformPassAt; O2_P1_5=$([int]$o2p15); O2_P6_10=$([int]$o2p610)"
}
Write-Output 'O4_VARIABLE_GAP: core-language usage was required by the partition rule but was not forecast; aggregate engagement was substituted.'

# Period-one comparator checks from the filed Q3 results and current guidance.
$q3AnnualRevenue = (D '309.007') * (D '4')
$q3AdjustedOpMargin = (D '153.184') / $q3AnnualRevenue
$q3AnnualCapex = D '56.416'
$q3AnnualDA = D '17.120'
foreach ($id in $configs.Keys) {
    $p1=$results[$id].Rows[0]
    Write-Output ("{0} P1_DEVIATION: revenue_vs_runrate={1}; opmargin_vs_runrate={2}; capex_vs_runrate={3}; DA_vs_runrate={4}" -f $id,(F ($p1.Revenue/$q3AnnualRevenue-(D '1')) 6),(F (($p1.OpIncome/$p1.Revenue)/$q3AdjustedOpMargin-(D '1')) 6),(F ($p1.Capex/$q3AnnualCapex-(D '1')) 6),(F ($p1.DA/$q3AnnualDA-(D '1')) 6))
}
