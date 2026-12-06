[CmdletBinding()]
param([switch]$WriteTables)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Inputs are USD billions and billion shares, except EPS and fractional rates.
# Refute's corrected shareholder claims, cash and financing convention.
$asOf = [datetime]'2026-11-30'
$shareCount = [decimal]14.231063709
$issuerDonation = [decimal]0.008
$echoConsiderationShares = [decimal]0.2618
$combinedLegacyInterest = [decimal]0.8156869306356455936099489968
$spaceExcess = [decimal]67.79202165888
$teslaExcess = [decimal]35.32491153816
$openingSpaceDebt = [decimal]38.844
$teslaMinorityAnnual = [decimal]0.10
$normalizedTaxRate = [decimal]0.23
$baseRate = [decimal]0.0934

# MarketScreener financials, fiscal December annual estimates and quarterly estimates
# retrieved November 30, 2026. EPS is the vendor's original, separately averaged series.
$annualRevenue = @{2026=[decimal]49.063; 2027=[decimal]181.863; 2028=[decimal]335.808}
$annualIncome = @{2026=[decimal]4.023; 2027=[decimal]55.449; 2028=[decimal]125.272}
$annualPublishedEPS = @{2026=[decimal]0.3129; 2027=[decimal]4.235; 2028=[decimal]9.843}
$quarterRevenue = @{
    2026=[decimal[]](22.760)
    2027=[decimal[]](33.478,41.251,50.565,57.869)
    2028=[decimal[]](55.367,70.609,84.980)
}
$quarterIncome = @{
    2026=[decimal[]](5.025)
    2027=[decimal[]](10.918,14.126,17.976,22.828)
    2028=[decimal[]](22.961,31.474,43.304)
}
# Filed Q3 disclosures used to illustrate observable historical accounting basis.
$q3AsFiledRevenue = [decimal]14.575
$q3GAAPNetIncome = [decimal]4.404
$q3SecuritiesInterestIncome = [decimal]0.873
$q3OtherIncome = [decimal]1.025
$q3TaxBenefit = [decimal]0.390
$q3DilutedShares = [decimal]12.475
$issuedSharesOctober15 = ([decimal]8246541218+5334522491)/1000000000

# Published outside method conventions only. These never feed the corrected model.
$morningstarJuneWACC = [decimal]0.093
$damodaranInitialWACC = [decimal]0.0837
$damodaranTerminalWACC = [decimal]0.0825
$damodaranTerminalR = [decimal]0.15
$damodaranTerminalGrowth = [decimal]0.0456
$damodaranCount = [decimal]13.30195
$damodaranTax = [decimal[]](0.10,0.10,0.10,0.10,0.10,0.13,0.16,0.19,0.22,0.25)
$morganEquityRate = [decimal]0.121
$morganWACC = [decimal]0.113
$morganTargetDate = [datetime]'2027-09-30'
$morganLastExplicitYear = 2040
$reportShareCount = [decimal]13.58

function Total-Decimal([object[]]$values) {
    $total = [decimal]0
    foreach ($value in $values) { $total += [decimal]$value }
    $total
}
function Cumulative-Factors([decimal[]]$rates) {
    $factor = [decimal]1
    $factor
    foreach ($rate in $rates) {
        $factor *= 1+$rate
        $factor
    }
}
function Product-Factor([decimal]$factor, [int]$periods) {
    $product = [decimal]1
    for ($i=0; $i -lt $periods; $i++) { $product *= $factor }
    $product
}
function Equivalent-MonthlyFactor([decimal]$rate) {
    $low = [decimal]1
    $high = $low+$rate
    for ($i=0; $i -lt 72; $i++) {
        $guess = ($low+$high)/2
        if ((Product-Factor $guess 12) -gt 1+$rate) { $high = $guess } else { $low = $guess }
    }
    ($low+$high)/2
}
function Round-Text([decimal]$value,[int]$places=2) {
    $value.ToString("F$places",[cultureinfo]::InvariantCulture)
}

$discountCheck = @(Cumulative-Factors @([decimal]0.10,[decimal]0.10))
if (([decimal]121/$discountCheck[2]) -ne 100) { throw 'Known decimal discount calculation failed.' }
$monthlyCheck = Equivalent-MonthlyFactor $morganEquityRate
if ([math]::Abs((Product-Factor $monthlyCheck 12) - (1+$morganEquityRate)) -gt [decimal]0.00000000000001) {
    throw 'Monthly discount factor did not reconcile to the effective annual rate.'
}

$refuteValues = Import-Csv (Join-Path $PSScriptRoot '04-refute-valuations.csv')
$refuteAnnual = @(Import-Csv (Join-Path $PSScriptRoot '04-refute-schedules.csv') | Where-Object Scenario -eq 'Base')
$refuteMetrics = Import-Csv (Join-Path $PSScriptRoot '04-refute-metrics.csv')
$operatingIds = @('A','B','C','D','E','F')
$probability = @{}
$annual = @{}
$metric = @{}
foreach ($row in $refuteValues) { $probability[$row.ID] = [decimal]$row.Probability }
foreach ($id in $operatingIds) { $annual[$id] = @($refuteAnnual | Where-Object ID -eq $id | Sort-Object {[int]$_.Period}) }
foreach ($row in $refuteMetrics) { $metric[$row.ID] = $row }
$pTotal = Total-Decimal @($refuteValues | ForEach-Object { [decimal]$_.Probability })
if ($pTotal -ne 1) { throw 'Outcome probabilities do not sum to one.' }
$referenceValue = Total-Decimal @($refuteValues | ForEach-Object { [decimal]$_.Probability * [decimal]$_.Base })
$baseOldOwnerFraction = $shareCount/($shareCount+$issuerDonation)
$echoFraction = $echoConsiderationShares/($shareCount+$issuerDonation+$echoConsiderationShares)
$operatingProbability = 1-$probability.G

$consensus = [System.Collections.Generic.List[object]]::new()
$gaps = [System.Collections.Generic.List[object]]::new()
foreach ($period in 1..2) {
    $year = 2026+$period
    $currentDecRevenue = if ($year -eq 2027) { $quarterRevenue[2027][3]/3 } else { $annualRevenue[2028]/12 }
    $currentDecIncome = if ($year -eq 2027) { $quarterIncome[2027][3]/3 } else { $annualIncome[2028]/12 }
    $precedingDecRevenue = $quarterRevenue[$year-1][-1]/3
    $precedingDecIncome = $quarterIncome[$year-1][-1]/3
    $outsideSales = $annualRevenue[$year] + $precedingDecRevenue - $currentDecRevenue
    $outsideIncome = $annualIncome[$year] + $precedingDecIncome - $currentDecIncome

    $a = $annual.A[$period-1]
    $aRevenue = [decimal]$a.Sales
    $aIncome = [decimal]$a.NI
    $scopeWeightedIncome = [decimal]0
    $scopeWeightedSales = [decimal]0
    $wholeGroupIncome = [decimal]0
    $noMergerWeightedIncome = [decimal]0
    $noMergerWeightedSales = [decimal]0
    foreach ($id in $operatingIds) {
        $row = if ($id -eq 'F' -and $period -eq 1) { $a } else { $annual[$id][$period-1] }
        $currentCommon = [decimal]$row.NI
        $wholeGroupIncome += $probability[$id]*$currentCommon
        if ($id -eq 'F' -and $period -eq 2) { $currentCommon *= $combinedLegacyInterest }
        $scopeWeightedIncome += $probability[$id]*$currentCommon
        $scopeWeightedSales += $probability[$id]*[decimal]$row.Sales
        if ($id -ne 'F') {
            $noMergerWeightedIncome += $probability[$id]*[decimal]$row.NI
            $noMergerWeightedSales += $probability[$id]*[decimal]$row.Sales
        }
    }
    $weightedSales = $scopeWeightedSales/$operatingProbability
    $weightedIncome = $scopeWeightedIncome/$operatingProbability
    $independenceProbability = $operatingProbability-$probability.F
    $standaloneSales = $noMergerWeightedSales/$independenceProbability
    $standaloneIncome = $noMergerWeightedIncome/$independenceProbability
    foreach ($observation in @(
        @{Series='MarketScreener, calendar- and share-rebased'; Sales=$outsideSales; Income=$outsideIncome}
        @{Series='Probability-weighted, conditional on A-F'; Sales=$weightedSales; Income=$weightedIncome}
        @{Series='Probability-weighted, standalone A-E'; Sales=$standaloneSales; Income=$standaloneIncome}
        @{Series='A - most likely'; Sales=$aRevenue; Income=$aIncome}
    )) {
        $consensus.Add([pscustomobject]@{
            Period=$period; Series=$observation.Series; Revenue=$observation.Sales
            Income=$observation.Income; EPS=($observation.Income/$shareCount)
        })
    }
    $difference = $outsideIncome-$aIncome
    $scale = ($outsideSales-$aRevenue)*$aIncome/$aRevenue
    $gaps.Add([pscustomobject]@{
        Period=$period; Gap=$difference; Scale=$scale; BasisPlusMargin=($difference-$scale)
        AMargin=($aIncome/$aRevenue); ConsensusMargin=($outsideIncome/$outsideSales)
        WeightedIncomeBeforeFClaim=($wholeGroupIncome/$operatingProbability)
    })
}

function Value-Bridge([string]$basis,[decimal[]]$annualRates,[decimal]$terminalRate,
    [decimal[]]$taxRates,[decimal]$terminalR,[decimal]$terminalGrowth,[decimal]$displayShares,
    [int]$explicitExtension = 0) {
    $discount = @(Cumulative-Factors $annualRates)
    $portfolio = [decimal]0
    foreach ($id in $operatingIds) {
        $g = if ($terminalGrowth -gt 0) { $terminalGrowth } else { [decimal]$metric[$id].g }
        $rNew = if ($terminalR -gt 0) { $terminalR } else { [decimal]$metric[$id].R }
        $cash = $spaceExcess
        $claimDebt = [decimal]0
        if ($basis -eq 'Firm') { $claimDebt = $openingSpaceDebt }
        if ($id -eq 'F') {
            $cash += $teslaExcess
            if ($basis -eq 'Firm') { $claimDebt = [decimal]$annual.F[0].Debt }
        }
        $annualCash = [decimal]0
        $pvP1 = [decimal]0
        for ($i=0; $i -lt 10; $i++) {
            $line = $annual[$id][$i]
            $amount = [decimal]$line.FCFE
            if ($basis -eq 'Firm') {
                $amount = [decimal]$line.EBIT*(1-$taxRates[$i])-[decimal]$line.NetInvestment
                if ($id -eq 'F') { $amount -= $teslaMinorityAnnual }
            }
            $contribution = $amount/$discount[$i+1]
            if ($i -eq 0) { $pvP1 = $contribution }
            $annualCash += $contribution
        }
        $terminalCF = [decimal]$metric[$id].P11FCFE
        if ($basis -eq 'Firm') {
            $terminalNOPAT = [decimal]$annual[$id][9].EBIT*(1+$g)*(1-$taxRates[-1])
            $terminalCF = $terminalNOPAT*(1-$g/$rNew)
            if ($id -eq 'F') { $terminalCF -= $teslaMinorityAnnual*(1+$g) }
        }
        if ($terminalRate -le $g) { throw "Terminal discount rate must exceed growth for $id." }
        $additionalCashPV = [decimal]0
        $terminalBase = [decimal]1
        for ($i=1; $i -le $explicitExtension; $i++) {
            $terminalBase *= 1+$terminalRate
            $additionalCashPV += $terminalCF/$terminalBase
            $terminalCF *= 1+$g
        }
        $terminalPV = ($additionalCashPV+$terminalCF/($terminalRate-$g)/$terminalBase)/$discount[10]
        if ($id -eq 'F') {
            $parentPreClose = [decimal]$annual.A[0].FCFE/$discount[1]*$baseOldOwnerFraction
            $continuation = $annualCash-$pvP1+$terminalPV+($cash-$claimDebt)/$discount[1]
            $equity = $parentPreClose + $combinedLegacyInterest*$continuation
        } else {
            $closingDebt = if ($basis -eq 'Firm') { [decimal]$annual[$id][0].Debt } else { [decimal]0 }
            $continuation = $annualCash-$pvP1+$terminalPV+($cash-$closingDebt)/$discount[1]
            $claim = [math]::Max([decimal]0,$continuation)*$echoFraction
            $equity = ($annualCash+$terminalPV+$cash-$claimDebt-$claim)*$baseOldOwnerFraction
        }
        $portfolio += $probability[$id]*[math]::Max([decimal]0,$equity)/$displayShares
    }
    $portfolio
}

$originalRates = [decimal[]](@($baseRate)*10)
$originalEnterpriseTaxes = [decimal[]](@($normalizedTaxRate)*10)
$reproduced = Value-Bridge Owner $originalRates $baseRate $originalEnterpriseTaxes 0 0 $shareCount
if ([math]::Abs($referenceValue-$reproduced) -gt [decimal]0.00000001) {
    throw "Bridge opening value failed to reproduce Refute, $reproduced versus $referenceValue."
}
$bridge = [System.Collections.Generic.List[object]]::new()
function Record-Step([string]$method,[string]$step,[decimal]$prior,[decimal]$after) {
    $bridge.Add([pscustomobject]@{Method=$method; Convention=$step; From=$prior; To=$after; Effect=($after-$prior)})
}

$enterpriseBase = Value-Bridge Firm $originalRates $baseRate $originalEnterpriseTaxes 0 0 $shareCount
$morningstarRateSeries = [decimal[]](@($morningstarJuneWACC)*10)
$morningstarRateValue = Value-Bridge Firm $morningstarRateSeries $morningstarJuneWACC $originalEnterpriseTaxes 0 0 $shareCount
$morningstarNoSpread = Value-Bridge Firm $morningstarRateSeries $morningstarJuneWACC $originalEnterpriseTaxes $morningstarJuneWACC 0 $shareCount
Record-Step 'Morningstar June 2026' 'Enterprise cash flow, including net debt bridge' $reproduced $enterpriseBase
Record-Step 'Morningstar June 2026' 'Enterprise discount rate 9.30%' $enterpriseBase $morningstarRateValue
Record-Step 'Morningstar June 2026' 'Perpetuity R=WACC at P11 as an immediate-fade diagnostic' $morningstarRateValue $morningstarNoSpread

$damodaranRates = [decimal[]]@(foreach ($year in 1..10) {
    if ($year -le 5) { $damodaranInitialWACC } else {
        $damodaranInitialWACC+($damodaranTerminalWACC-$damodaranInitialWACC)*[decimal]($year-5)/5
    }
})
$dRate = Value-Bridge Firm $damodaranRates $damodaranTerminalWACC $originalEnterpriseTaxes 0 0 $shareCount
$dTax = Value-Bridge Firm $damodaranRates $damodaranTerminalWACC $damodaranTax 0 0 $shareCount
$dR = Value-Bridge Firm $damodaranRates $damodaranTerminalWACC $damodaranTax $damodaranTerminalR 0 $shareCount
$dGrowth = Value-Bridge Firm $damodaranRates $damodaranTerminalWACC $damodaranTax $damodaranTerminalR $damodaranTerminalGrowth $shareCount
$dShares = Value-Bridge Firm $damodaranRates $damodaranTerminalWACC $damodaranTax $damodaranTerminalR $damodaranTerminalGrowth $damodaranCount
Record-Step 'Damodaran June 2026' 'Enterprise cash flow, including net debt bridge' $reproduced $enterpriseBase
Record-Step 'Damodaran June 2026' 'Enterprise discount rate schedule 8.37% to 8.25%' $enterpriseBase $dRate
Record-Step 'Damodaran June 2026' 'Unlevered tax schedule 10% to 25%' $dRate $dTax
Record-Step 'Damodaran June 2026' 'Terminal return on new investment 15%' $dTax $dR
Record-Step 'Damodaran June 2026' 'Terminal nominal growth 4.56%' $dR $dGrowth
Record-Step 'Damodaran June 2026' 'Divide legacy equity claim by 13.30195bn shares' $dGrowth $dShares

$morganRates = [decimal[]](@($morganEquityRate)*10)
$msEquity = Value-Bridge Owner $morganRates $morganEquityRate $originalEnterpriseTaxes 0 0 $shareCount
$morganMonths = ($morganTargetDate.Year-$asOf.Year)*12+($morganTargetDate.Month-$asOf.Month)
$msHorizon = $msEquity*(Product-Factor $monthlyCheck $morganMonths)
Record-Step 'Morgan Stanley report as quoted' 'Cost of equity 12.10%, hold owner cash flows fixed' $reproduced $msEquity
Record-Step 'Morgan Stanley report as quoted' 'Carry to September 30, 2027, before model P1 cash' $msEquity $msHorizon
$morganFirmRates = [decimal[]](@($morganWACC)*10)
$msFirm = Value-Bridge Firm $morganFirmRates $morganWACC $originalEnterpriseTaxes 0 0 $shareCount
$msExtension = $morganLastExplicitYear-($asOf.Year+10)
$msFirmExtended = Value-Bridge Firm $morganFirmRates $morganWACC $originalEnterpriseTaxes 0 0 $shareCount $msExtension
if ([math]::Abs($msFirmExtended-$msFirm) -gt [decimal]0.00000001) {
    throw 'The unchanged perpetuity split does not reconcile.'
}
Record-Step 'Morgan Stanley enterprise cross-check' 'Enterprise cash flow, including net debt bridge' $reproduced $enterpriseBase
Record-Step 'Morgan Stanley enterprise cross-check' 'Enterprise discount rate 11.30%' $enterpriseBase $msFirm
Record-Step 'Morgan Stanley enterprise cross-check' 'Make 2037-2040 steady-state cash flows explicit' $msFirm $msFirmExtended

$reportDenominator = Value-Bridge Owner $originalRates $baseRate $originalEnterpriseTaxes 0 0 $reportShareCount
Record-Step 'Beating the Bull EV / revenue illustration' 'Divide legacy equity claim by 13.58bn issued shares' $reproduced $reportDenominator

$quartersFY27Revenue = Total-Decimal $quarterRevenue[2027]
$quartersFY27NI = Total-Decimal $quarterIncome[2027]
$quarterOnlyP1Revenue = $quarterRevenue[2026][0]/3+$quartersFY27Revenue-$quarterRevenue[2027][3]/3
$quarterOnlyP1NI = $quarterIncome[2026][0]/3+$quartersFY27NI-$quarterIncome[2027][3]/3
$residualQ428Revenue = $annualRevenue[2028]-(Total-Decimal $quarterRevenue[2028])
$residualQ428NI = $annualIncome[2028]-(Total-Decimal $quarterIncome[2028])
$residualP2Revenue = $annualRevenue[2028]+$quarterRevenue[2027][3]/3-$residualQ428Revenue/3
$residualP2NI = $annualIncome[2028]+$quarterIncome[2027][3]/3-$residualQ428NI/3

'Comparison diagnostics. Corrected portfolio and sensitivities remain in 04-refute-valuations.csv.'
"Weighted model value $(Round-Text $referenceValue 8); EPS denominator $(Round-Text $shareCount 9) billion; total probability $pTotal."
$consensus | ForEach-Object { "P$($_.Period) | $($_.Series) | $(Round-Text $_.Revenue) | $(Round-Text $_.Income) | $(Round-Text $_.EPS)" }
$gaps | ForEach-Object { "P$($_.Period) | gap $(Round-Text $_.Gap) | scale $(Round-Text $_.Scale) | basis plus margin $(Round-Text $_.BasisPlusMargin) | A margin $(Round-Text ($_.AMargin*100))% | consensus margin $(Round-Text ($_.ConsensusMargin*100))%" }
$bridge | ForEach-Object { "$($_.Method) | $($_.Convention) | effect $(Round-Text $_.Effect) | running $(Round-Text $_.To)" }
"Quarter-only P1 revenues and NI $(Round-Text $quarterOnlyP1Revenue) / $(Round-Text $quarterOnlyP1NI)."
"Residual-quarter P2 revenues and NI $(Round-Text $residualP2Revenue) / $(Round-Text $residualP2NI)."
"FY27 quarterly less annual revenues and NI $(Round-Text ($quartersFY27Revenue-$annualRevenue[2027])) / $(Round-Text ($quartersFY27NI-$annualIncome[2027]))."
"Outside implied annual shares from separately averaged series $(Round-Text ($annualIncome[2027]/$annualPublishedEPS[2027]) 3) / $(Round-Text ($annualIncome[2028]/$annualPublishedEPS[2028]) 3)."
"SpaceX issued count $(Round-Text $issuedSharesOctober15 9) billion; Q3 diluted average $q3DilutedShares billion; Q3 interest income $q3SecuritiesInterestIncome, other income $q3OtherIncome and tax benefit $q3TaxBenefit on NI $q3GAAPNetIncome and revenue $q3AsFiledRevenue."

if ($WriteTables) {
    $consensus | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '05-compare-consensus.csv') -NoTypeInformation
    $gaps | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '05-compare-gaps.csv') -NoTypeInformation
    $bridge | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '05-compare-bridge.csv') -NoTypeInformation
}
