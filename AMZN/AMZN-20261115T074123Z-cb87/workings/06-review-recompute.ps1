Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# AMZN final review: independent reconstruction from the published drivers.
# USD millions except per-share values. No prior model script is imported.
if (([decimal]1 + [decimal]2) -ne [decimal]3) { throw 'Decimal arithmetic control failed.' }
function D([string]$x) { [decimal]::Parse($x,[Globalization.CultureInfo]::InvariantCulture) }
function V([string]$x) { @($x.Split(',') | ForEach-Object { D $_ }) }
function DiscountFactor([decimal]$rate,[int]$period) {
    $factor = [decimal]1
    1..$period | ForEach-Object { $factor *= ([decimal]1 + $rate) }
    $factor
}

$rate = (D '0.0515') + (D '0.0441')
$terminalGrowth = D '0.035'
$taxRate = D '0.21'
$shareCount = D '10945.138'
$debtShare = (D '205488') / (D '476768')
$interestRates = V '0.033,0.035,0.037,0.039,0.041,0.043,0.044,0.045,0.045,0.045'
$fiscal2026 = @{ NA=D '475505'; INTL=D '176450'; AWS=D '175614' }
$q4Guide = @{ NA=D '142333'; INTL=D '51356'; AWS=D '49811' }
$openingDebt = (D '205488') + $debtShare * (((D '220000')-(D '175670'))/(D '2') - (D '20949')/(D '2') + ((D '243500')/(D '2')*(D '0.005')))
$normalExcessAssets = D '342321'
$o5ExcessAssets = (D '47726') + (D '294595')*(D '0.5')

function New-Outcome($id,$name,$probability,$ng,$ig,$ag,$nm,$im,$am,$capex,$da,$wc,$other,$assets) {
    [pscustomobject]@{
        Id=$id; Name=$name; Probability=D $probability
        NG=V $ng; IG=V $ig; AG=V $ag; NM=V $nm; IM=V $im; AM=V $am
        Capex=V $capex; DA=V $da; WC=V $wc; Other=V $other; Assets=[decimal]$assets
    }
}

$outcomes = @(
    New-Outcome 'O1' 'AI platform scale' '0.30' `
      '0.10,0.09,0.08,0.08,0.07,0.07,0.06,0.06,0.055,0.05' '0.11,0.10,0.09,0.08,0.08,0.07,0.065,0.06,0.055,0.05' '0.42,0.40,0.28,0.22,0.18,0.15,0.12,0.09,0.07,0.055' `
      '0.085,0.090,0.095,0.100,0.105,0.108,0.110,0.112,0.114,0.115' '0.040,0.047,0.054,0.061,0.067,0.072,0.076,0.079,0.082,0.085' '0.370,0.360,0.360,0.365,0.370,0.375,0.375,0.375,0.375,0.375' `
      '0.280,0.260,0.230,0.200,0.160,0.150,0.140,0.130,0.120,0.110' '0.110,0.120,0.130,0.135,0.130,0.125,0.120,0.110,0.105,0.100' '0.020,0.018,0.016,0.015,0.015,0.013,0.012,0.011,0.010,0.010' '0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005' $normalExcessAssets
    New-Outcome 'O2' 'Capacity digestion' '0.35' `
      '0.08,0.08,0.07,0.07,0.065,0.06,0.055,0.05,0.048,0.045' '0.09,0.09,0.08,0.075,0.07,0.065,0.06,0.055,0.05,0.045' '0.32,0.27,0.22,0.18,0.15,0.12,0.10,0.08,0.06,0.05' `
      '0.083,0.087,0.092,0.096,0.100,0.103,0.105,0.106,0.107,0.108' '0.038,0.042,0.048,0.053,0.058,0.062,0.065,0.068,0.070,0.072' '0.360,0.350,0.345,0.340,0.335,0.330,0.330,0.330,0.330,0.330' `
      '0.270,0.250,0.220,0.180,0.150,0.140,0.130,0.120,0.110,0.100' '0.110,0.120,0.125,0.125,0.120,0.110,0.105,0.100,0.095,0.090' '0.020,0.018,0.015,0.012,0.010,0.010,0.009,0.009,0.008,0.008' '0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005' $normalExcessAssets
    New-Outcome 'O3' 'Cloud commoditization' '0.15' `
      '0.07,0.065,0.06,0.055,0.05,0.048,0.045,0.042,0.040,0.038' '0.07,0.065,0.06,0.055,0.05,0.048,0.045,0.042,0.040,0.038' '0.18,0.14,0.10,0.08,0.07,0.06,0.05,0.045,0.04,0.038' `
      '0.080,0.082,0.083,0.085,0.085,0.085,0.085,0.085,0.085,0.085' '0.035,0.038,0.042,0.046,0.050,0.052,0.053,0.054,0.055,0.055' '0.340,0.320,0.300,0.280,0.270,0.265,0.260,0.260,0.260,0.260' `
      '0.250,0.220,0.180,0.140,0.110,0.100,0.095,0.090,0.087,0.085' '0.110,0.115,0.120,0.110,0.100,0.090,0.085,0.080,0.080,0.080' '0.015,0.012,0.010,0.008,0.006,0.006,0.005,0.005,0.005,0.005' '0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005' $normalExcessAssets
    New-Outcome 'O4' 'Regulatory unbundling' '0.12' `
      '0.03,0.03,0.03,0.03,0.032,0.035,0.035,0.035,0.035,0.035' '0.04,0.04,0.035,0.035,0.035,0.035,0.035,0.035,0.035,0.035' '0.18,0.15,0.12,0.09,0.07,0.05,0.04,0.035,0.035,0.035' `
      '0.065,0.060,0.055,0.050,0.050,0.050,0.050,0.050,0.050,0.050' '0.025,0.025,0.025,0.025,0.027,0.028,0.029,0.030,0.030,0.030' '0.340,0.330,0.320,0.310,0.300,0.300,0.300,0.300,0.300,0.300' `
      '0.240,0.200,0.160,0.120,0.095,0.090,0.087,0.084,0.082,0.080' '0.105,0.110,0.105,0.100,0.090,0.085,0.080,0.078,0.076,0.075' '0.012,0.010,0.008,0.006,0.005,0.005,0.005,0.005,0.005,0.005' '0.010,0.008,0.006,0.005,0.005,0.005,0.005,0.005,0.005,0.005' $normalExcessAssets
    New-Outcome 'O5' 'Counterparty rupture' '0.08' `
      '0.05,0.05,0.055,0.055,0.05,0.048,0.045,0.042,0.040,0.038' '0.04,0.045,0.05,0.05,0.05,0.048,0.045,0.042,0.040,0.038' '-0.15,0.00,0.08,0.10,0.08,0.07,0.06,0.05,0.045,0.04' `
      '0.055,0.060,0.065,0.070,0.075,0.078,0.080,0.082,0.084,0.085' '0.005,0.015,0.025,0.035,0.040,0.043,0.045,0.047,0.049,0.050' '0.100,0.150,0.200,0.240,0.260,0.270,0.280,0.280,0.280,0.280' `
      '0.220,0.200,0.180,0.150,0.130,0.120,0.110,0.100,0.095,0.090' '0.120,0.130,0.130,0.120,0.110,0.105,0.100,0.095,0.090,0.085' '0.000,0.005,0.007,0.007,0.006,0.006,0.005,0.005,0.005,0.005' '0.020,0.015,0.010,0.0075,0.005,0.005,0.005,0.005,0.005,0.005' $o5ExcessAssets
)

function Build-FiscalSeries([decimal]$start,[decimal[]]$growth) {
    $series = @($start)
    foreach ($growthRate in $growth) { $series += $series[-1] * ([decimal]1 + $growthRate) }
    $series
}

function Calculate-Outcome([object]$outcome,[bool]$calendarPeriods,[bool]$fixTerminalWc,[bool]$fixO3Return) {
    $naFiscal = Build-FiscalSeries $fiscal2026.NA $outcome.NG
    $intlFiscal = Build-FiscalSeries $fiscal2026.INTL $outcome.IG
    $awsFiscal = Build-FiscalSeries $fiscal2026.AWS $outcome.AG
    $na = $q4Guide.NA/(D '2') + $naFiscal[1]*((D '319')/(D '365'))
    $intl = $q4Guide.INTL/(D '2') + $intlFiscal[1]*((D '319')/(D '365'))
    $aws = $q4Guide.AWS/(D '2') + $awsFiscal[1]*((D '319')/(D '365'))
    $debt = $openingDebt
    $rows = @()
    foreach ($index in 0..9) {
        if ($index -gt 0) {
            if ($calendarPeriods) {
                $na = $naFiscal[$index]*((D '46')/(D '365')) + $naFiscal[$index+1]*((D '319')/(D '365'))
                $intl = $intlFiscal[$index]*((D '46')/(D '365')) + $intlFiscal[$index+1]*((D '319')/(D '365'))
                $aws = $awsFiscal[$index]*((D '46')/(D '365')) + $awsFiscal[$index+1]*((D '319')/(D '365'))
            } else {
                $na *= ([decimal]1 + $outcome.NG[$index])
                $intl *= ([decimal]1 + $outcome.IG[$index])
                $aws *= ([decimal]1 + $outcome.AG[$index])
            }
        }
        $revenue = $na + $intl + $aws
        $operatingIncome = $na*$outcome.NM[$index] + $intl*$outcome.IM[$index] + $aws*$outcome.AM[$index]
        $pretax = $operatingIncome - $debt*$interestRates[$index]
        $netIncome = if ($pretax -gt 0) { $pretax*([decimal]1-$taxRate) } else { $pretax }
        $da = $revenue*$outcome.DA[$index]
        $capex = $revenue*$outcome.Capex[$index]
        $wc = $revenue*$outcome.WC[$index]
        $other = $revenue*$outcome.Other[$index]
        $netInvestment = $capex-$da+$wc+$other
        $netBorrowing = $debtShare*$netInvestment
        $ownerCash = $netIncome-$netInvestment+$netBorrowing
        $rows += [pscustomobject]@{ Period=$index+1; NA=$na; INTL=$intl; AWS=$aws; Revenue=$revenue; OI=$operatingIncome; NI=$netIncome; DAndA=$da; Capex=$capex; WC=$wc; Other=$other; NetInvestment=$netInvestment; Borrowing=$netBorrowing; Cash=$ownerCash; OpeningDebt=$debt }
        $debt += $netBorrowing
    }

    $last = $rows[-1]
    $prior = $rows[-2]
    $terminalNA = $last.NA*([decimal]1+$terminalGrowth)
    $terminalIntl = $last.INTL*([decimal]1+$terminalGrowth)
    $terminalAWS = $last.AWS*([decimal]1+$terminalGrowth)
    $terminalRevenue = $terminalNA+$terminalIntl+$terminalAWS
    $terminalOI = $terminalNA*$outcome.NM[9]+$terminalIntl*$outcome.IM[9]+$terminalAWS*$outcome.AM[9]
    $terminalPretax = $terminalOI-$debt*$interestRates[9]
    $terminalNI = if ($terminalPretax -gt 0) { $terminalPretax*([decimal]1-$taxRate) } else { $terminalPretax }
    $terminalDA = $terminalRevenue*$outcome.DA[9]
    $terminalCapex = $terminalRevenue*$outcome.Capex[9]
    $terminalWC = $terminalRevenue*$outcome.WC[9]
    if ($fixTerminalWc) { $terminalWC = $last.WC*(($terminalRevenue-$last.Revenue)/($last.Revenue-$prior.Revenue)) }
    $terminalOther = $terminalRevenue*$outcome.Other[9]
    $terminalNetInvestment = $terminalCapex-$terminalDA+$terminalWC+$terminalOther
    $terminalNopatIncrease = ($terminalOI-$last.OI)*([decimal]1-$taxRate)
    if ($fixO3Return -and $outcome.Id -eq 'O3') {
        $awsNopatIncrease = (($terminalAWS-$last.AWS)*$outcome.AM[9])*([decimal]1-$taxRate)
        $preFixReturn = $terminalNopatIncrease/$terminalNetInvestment
        $retailNopatIncrease = $terminalNopatIncrease-$awsNopatIncrease
        $terminalNetInvestment = $retailNopatIncrease/$preFixReturn + $awsNopatIncrease/$rate
        $terminalOther = $terminalNetInvestment-$terminalCapex+$terminalDA-$terminalWC
    }
    $terminalCash = $terminalNI-([decimal]1-$debtShare)*$terminalNetInvestment
    $explicitPv = [decimal]0
    foreach ($row in $rows) { $explicitPv += $row.Cash/(DiscountFactor $rate $row.Period) }
    $terminalValue = $terminalCash/($rate-$terminalGrowth)
    $terminalPv = $terminalValue/(DiscountFactor $rate 10)
    $equityValue = $explicitPv+$terminalPv+$outcome.Assets
    [pscustomobject]@{ Id=$outcome.Id; Name=$outcome.Name; Probability=$outcome.Probability; Rows=$rows; ExplicitPv=$explicitPv; TerminalRevenue=$terminalRevenue; TerminalWC=$terminalWC; TerminalOther=$terminalOther; TerminalNetInvestment=$terminalNetInvestment; TerminalCash=$terminalCash; TerminalValue=$terminalValue; TerminalPv=$terminalPv; EquityValue=$equityValue; PerShare=$equityValue/$shareCount }
}

function New-PreFadeOutcome([object]$outcome) {
    $copy = $outcome.PSObject.Copy()
    foreach ($propertyName in @('NG','IG','AG','NM','IM','AM','Capex','DA','WC','Other')) {
        $series = @($outcome.$propertyName)
        foreach ($index in 5..9) { $series[$index] = $series[4] }
        $copy.$propertyName = $series
    }
    $copy
}

$expected = @{ O1=D '348.26'; O2=D '243.05'; O3=D '135.73'; O4=D '124.57'; O5=D '96.14' }
$recomputed = @()
$weightedFullPrecision = [decimal]0
$weightedRoundedTable = [decimal]0
$weightedBase = [decimal]0
$weightedR1 = [decimal]0
$weightedR2 = [decimal]0
$weightedFinal = [decimal]0
$weightedPreFade = [decimal]0
foreach ($outcome in $outcomes) {
    $base = Calculate-Outcome $outcome $false $false $false
    $afterR1 = Calculate-Outcome $outcome $true $false $false
    $afterR2 = Calculate-Outcome $outcome $true $true $false
    $final = Calculate-Outcome $outcome $true $true $true
    $preFade = Calculate-Outcome (New-PreFadeOutcome $outcome) $true $true $true
    $recomputed += $final
    $weightedFullPrecision += $outcome.Probability*$final.PerShare
    $weightedRoundedTable += $outcome.Probability*$expected[$outcome.Id]
    $weightedBase += $outcome.Probability*$base.PerShare
    $weightedR1 += $outcome.Probability*$afterR1.PerShare
    $weightedR2 += $outcome.Probability*$afterR2.PerShare
    $weightedFinal += $outcome.Probability*$final.PerShare
    $weightedPreFade += $outcome.Probability*$preFade.PerShare
    $rounded = [decimal]::Round($final.PerShare,2,[MidpointRounding]::AwayFromZero)
    Write-Output ("OUTCOME|{0}|Base={1}|AfterR1={2}|R1Effect={3}|AfterR2={4}|R2Effect={5}|Final={6}|R3Effect={7}|Expected={8}|RoundedMatch={9}|ExplicitPV={10}|TerminalCash={11}|TerminalValue={12}|TerminalPV={13}|Equity={14}|PreFadeFull={15}" -f `
        $outcome.Id,$base.PerShare,$afterR1.PerShare,($afterR1.PerShare-$base.PerShare),$afterR2.PerShare,($afterR2.PerShare-$afterR1.PerShare),$final.PerShare,($final.PerShare-$afterR2.PerShare),$expected[$outcome.Id],($rounded -eq $expected[$outcome.Id]),$final.ExplicitPv,$final.TerminalCash,$final.TerminalValue,$final.TerminalPv,$final.EquityValue,$preFade.PerShare)
}

$probabilityTotal = [decimal]0
foreach ($outcome in $outcomes) { $probabilityTotal += $outcome.Probability }
$probabilityOk = [math]::Abs([double]($probabilityTotal-[decimal]1)) -le 1e-9
$weightedFullRounded = [decimal]::Round($weightedFullPrecision,2,[MidpointRounding]::AwayFromZero)
$weightedTableRounded = [decimal]::Round($weightedRoundedTable,2,[MidpointRounding]::AwayFromZero)
Write-Output ("TOTAL|Probability={0}|ProbabilityWithin1e-9={1}|WeightedFull={2}|WeightedFullRounded={3}|WeightedFromRoundedTable={4}|WeightedTableRounded={5}" -f `
    $probabilityTotal,$probabilityOk,$weightedFullPrecision,$weightedFullRounded,$weightedRoundedTable,$weightedTableRounded)
Write-Output ("FINDINGS|Base={0}|AfterR1={1}|R1Effect={2}|AfterR2={3}|R2Effect={4}|Final={5}|R3Effect={6}|PreFadeFull={7}" -f `
    $weightedBase,$weightedR1,($weightedR1-$weightedBase),$weightedR2,($weightedR2-$weightedR1),$weightedFinal,($weightedFinal-$weightedR2),$weightedPreFade)

$json = @'
[
  {"name": "AI platform scale", "probability": 0.30, "fair_value": 348.26},
  {"name": "Capacity digestion", "probability": 0.35, "fair_value": 243.05},
  {"name": "Cloud commoditization", "probability": 0.15, "fair_value": 135.73},
  {"name": "Regulatory unbundling", "probability": 0.12, "fair_value": 124.57},
  {"name": "Counterparty rupture", "probability": 0.08, "fair_value": 96.14}
]
'@
$parsedRaw = ConvertFrom-Json -InputObject $json
$parsed = @($parsedRaw)
$jsonCount = $parsedRaw.Count
$jsonShapeOk = $jsonCount -eq 5
$jsonMatches = $jsonCount -eq $outcomes.Count
foreach ($index in 0..($jsonCount-1)) {
    $properties = @($parsedRaw[$index].PSObject.Properties.Name)
    $jsonShapeOk = $jsonShapeOk -and $properties.Count -eq 3 -and $properties[0] -eq 'name' -and $properties[1] -eq 'probability' -and $properties[2] -eq 'fair_value'
    $jsonMatches = $jsonMatches -and $parsedRaw[$index].name -eq $outcomes[$index].Name -and ([decimal]$parsedRaw[$index].probability) -eq $outcomes[$index].Probability -and ([decimal]$parsedRaw[$index].fair_value) -eq $expected[$outcomes[$index].Id]
}
Write-Output ("JSON|Parses=True|Objects={0}|ExactShape={1}|MatchesTable={2}" -f $jsonCount,$jsonShapeOk,$jsonMatches)
