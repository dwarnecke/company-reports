$ErrorActionPreference = 'Stop'

# USD millions unless noted. Annual inputs are LAR 2025 Form 20-F, Item 18.
# Nine-month inputs are LAR 2026 Q3 Form 6-K Exhibit 99.1, pp. 2–4 and Note 7.
# Each row runs FY25, FY24, FY23, 9M26, 9M25.
$history = [ordered]@{
    ParentOperatingSubtotal = @('-77.478','-60.369','-36.346','22.500','-78.529')
    ParentOperatingExEquity = @('-37.456','-31.961','-51.014','-28.576','-25.107')
    ParentNet = @('-76.880','-15.240','1288.369','21.723','-75.744')
    ParentNetAttributable = @('-75.449','-15.234','1288.369','23.268','-75.711')
    ParentDA = @('0.489','0.758','1.067','0.260','0.262')
    ParentCashPPE = @('0','0.971','5.291','0','0')
    ParentWorkingCapitalInvestment = @('1.270','-8.235','2.362','0.832','4.980')
    ParentSBC = @('15.055','7.229','8.399','13.183','11.792')
    ParentCashFlow = @('-29.956','-21.810','-58.969','-22.627','-27.760')
    ExarRevenue = @('271.467','197.685','34.521','526.797','179.942')
    ExarOperatingIncome = @('1.379','-2.124','-0.368','280.969','-13.677')
    ExarNet = @('-38.761','-32.835','129.543','113.061','-69.951')
    ExarCostOfSalesDA = @('54.252','20.196',$null,'47.7','38.9')
    ExarFinanceCost = @('138.595','36.189','0','77.324','109.513')
}
$exarInterest = [decimal]'0.448'
$ppgInterest = [decimal]'0.33'
$marketTonnes = [decimal]4000000
$troughPrice = [decimal]8000
$salePrice5 = [decimal]10000
$salePrice10 = [decimal]14000
$scenarios = @(
    @{ ID = 'A'; Probability = '0.40'; Exar5 = 48000; Exar10 = 78000; PPG10 = 0 },
    @{ ID = 'B'; Probability = '0.25'; Exar5 = 48000; Exar10 = 78000; PPG10 = 47000 },
    @{ ID = 'C'; Probability = '0.25'; Exar5 = 48000; Exar10 = 48000; PPG10 = 0 },
    @{ ID = 'D'; Probability = '0.07'; Exar5 = 24000; Exar10 = 24000; PPG10 = 0 },
    @{ ID = 'E'; Probability = '0.03'; Exar5 = $null; Exar10 = $null; PPG10 = $null }
)
$lastCash = [decimal]'312.332'
$debtRepurchaseCash = [decimal]'198.400'
$repurchaseAccruedInterest = [decimal]'0.943'
$laterExarReceipt = [decimal]'13.692'
$remainingLegacyPrincipal = [decimal]'58.750'
$gflPrincipal = [decimal]180
$gflConversionPrice = [decimal]'12.50'
$legacyConversionPerThousand = [decimal]'52.6019'
$reportedDilutedShares = [decimal]'173.1'
$facilitySize = [decimal]220
$facilityDrawApprox = [decimal]86
$stage1HistoricalCapital = [decimal]979

if ([decimal]'1.2' * [decimal]'1.2' -ne [decimal]'1.44') {
    throw 'Decimal arithmetic check failed.'
}

$ltm = @{}
foreach ($line in $history.Keys) {
    $values = $history[$line]
    $ltm[$line] = [decimal]$values[0] + [decimal]$values[3] - [decimal]$values[4]
    "{0}: LTM {1:N3}; FY25 {2}; FY24 {3}; FY23 {4}" -f $line, $ltm[$line], $values[0], $values[1], $values[2]
}

$probabilityTotal = [decimal]0
foreach ($scenario in $scenarios) {
    $probabilityTotal += [decimal]$scenario.Probability
    if ($null -eq $scenario.Exar5) { continue }
    $tonnes5 = [decimal]$scenario.Exar5 * $exarInterest
    $tonnes10 = [decimal]$scenario.Exar10 * $exarInterest + [decimal]$scenario.PPG10 * $ppgInterest
    '{0}: P4 trough revenue ${1:N3}m; P5 tonnes {2:N0}; P5 revenue ${3:N3}m; P10 tonnes {4:N0}; P10 revenue ${5:N3}m; P10 market share {6:P3}' -f $scenario.ID, ($tonnes5 * $troughPrice / 1000000), $tonnes5, ($tonnes5 * $salePrice5 / 1000000), $tonnes10, ($tonnes10 * $salePrice10 / 1000000), ($tonnes10 / $marketTonnes)
}
if ($probabilityTotal -ne [decimal]1) { throw "Probability sum is $probabilityTotal." }
"Probability sum: $probabilityTotal"

$cashBridge = $lastCash - $debtRepurchaseCash - $repurchaseAccruedInterest + $laterExarReceipt
$gflShares = $gflPrincipal / $gflConversionPrice
$legacyShares = $remainingLegacyPrincipal * $legacyConversionPerThousand / 1000
'Disclosed-movements cash ${0:N3}m; after legacy principal ${1:N3}m' -f $cashBridge, ($cashBridge - $remainingLegacyPrincipal)
'Conditional conversion shares (millions): GFL {0:N3}; legacy {1:N3}; total with awards {2:N3}' -f $gflShares, $legacyShares, ($reportedDilutedShares + $gflShares + $legacyShares)
'Exar new facilities approximate unutilized ${0:N0}m' -f ($facilitySize - $facilityDrawApprox)
'Exar LTM operating margin {0:P2}; operating income / reported finance costs {1:N2}x; pre-tax operating return on original construction capital {2:P1}' -f ($ltm.ExarOperatingIncome / $ltm.ExarRevenue), ($ltm.ExarOperatingIncome / $ltm.ExarFinanceCost), ($ltm.ExarOperatingIncome / $stage1HistoricalCapital)

# SQM's reported volumes and approximate market shares imply market volumes.
# Use USGS US carbonate price benchmarks as price proxies, not global realized prices.
$cycles = @(
    @{ Period='2018-20'; PeakVolume='45100'; PeakShare='0.17'; PeakPrice='16000'; EndVolume='64600'; EndShare='0.19'; EndPrice='8400'; PeakSQM='734.8'; EndSQM='383.4' },
    @{ Period='2022-25'; PeakVolume='156800'; PeakShare='0.20'; PeakPrice='63700'; EndVolume='233100'; EndShare='0.14'; EndPrice='9000'; PeakSQM='8152.9'; EndSQM='2288.2' }
)
foreach ($cycle in $cycles) {
    $peakVolume = [decimal]$cycle.PeakVolume / [decimal]$cycle.PeakShare
    $endVolume = [decimal]$cycle.EndVolume / [decimal]$cycle.EndShare
    $peakRevenue = $peakVolume * [decimal]$cycle.PeakPrice / 1000000000
    $endRevenue = $endVolume * [decimal]$cycle.EndPrice / 1000000000
    '{0}: volume {1:N0} to {2:N0} t; revenue proxy ${3:N2}bn to ${4:N2}bn ({5:P1}); SQM revenue change {6:P1}' -f $cycle.Period, $peakVolume, $endVolume, $peakRevenue, $endRevenue, ($endRevenue / $peakRevenue - 1), ([decimal]$cycle.EndSQM / [decimal]$cycle.PeakSQM - 1)
}
