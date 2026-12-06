$ErrorActionPreference = 'Stop'

# Monetary inputs are RMB millions except per-user amounts and noted USD inputs.
# Annual inputs are FY2023, FY2024, FY2025. Interim inputs are 9M2025, 9M2026.
$valuationDate = '2026-11-30'
[decimal]$cnyPerUsd = 6.6527d
[decimal]$ordinaryPerAds = 2

# TME FY2025 Form 20-F pp. F-4, F-10, notes 5, 7, 8, 11 and 29.
# TME Q3 2026 Form 6-K Exhibit 99.1 pp. 7-11.
$lines = @(
    @{ Name = 'Revenue'; Annual = 27752,28401,32902; Interim = 24261,25769 }
    @{ Name = 'Music-related revenue'; Annual = 17325,21742,26726; Interim = 19627,21801 }
    @{ Name = 'Social entertainment and other revenue'; Annual = 10427,6659,6176; Interim = 4634,3968 }
    @{ Name = 'Music subscription / membership revenue'; Annual = 12096,15227,17660; Interim = 13282,14345 }
    @{ Name = 'Gross profit'; Annual = 9795,12025,14535; Interim = 10673,11318 }
    @{ Name = 'Operating expenses'; Annual = 5018,4676,4857; Interim = 3610,4038 }
    @{ Name = 'Reported operating profit'; Annual = 6059,8710,13364; Interim = 10524,8402 }
    @{ Name = 'Interest income included in operating profit'; Annual = 1052,1196,1054; Interim = 796,731 }
    @{ Name = 'Other gains included in operating profit'; Annual = 230,165,2632; Interim = 2665,391 }
    @{ Name = 'Profit before tax'; Annual = 6045,8712,13277; Interim = 10505,8311 }
    @{ Name = 'Income tax expense'; Annual = 825,1603,1924; Interim = 1438,1402 }
    @{ Name = 'Consolidated net income'; Annual = 5220,7109,11353; Interim = 9067,6909 }
    @{ Name = 'Net income attributable to equity holders'; Annual = 4920,6644,11056; Interim = 8853,6716 }
    @{ Name = 'Operating cash flow as filed'; Annual = 7337,10275,10231; Interim = 7840,10396 }
    @{ Name = 'Net cash used in investing as filed'; Annual = 1863,6818,10227; Interim = 5098,6230 }
    @{ Name = 'D&A'; Annual = 1004,978,1375; Interim = (119 + 906),(133 + 1140) }
    @{ Name = 'SBC expense'; Annual = 670,596,669; Interim = 508,552 }
    @{ Name = 'Acquisition-related amortization'; Annual = 445,440,386; Interim = 291,471 }
    @{ Name = 'PP&E purchases'; Annual = 165,319,305; Interim = $null }
    @{ Name = 'Land use rights purchases'; Annual = 543,0,0; Interim = $null }
    @{ Name = 'Cash purchases of intangible assets'; Annual = 456,713,883; Interim = $null }
    @{ Name = 'Net cash paid for business combinations'; Annual = 9,34,1056; Interim = $null }
    @{ Name = 'Equity-method investment purchases'; Annual = 15,234,1841; Interim = $null }
    @{ Name = 'FVTPL investment purchases'; Annual = 10,22,39; Interim = $null }
    @{ Name = 'FVOCI investment purchases'; Annual = 0,0,1244; Interim = $null }
    @{ Name = 'Cash paid to acquire non-controlling interests'; Annual = 23,21,0; Interim = $null }
    @{ Name = 'Expensed research and development'; Annual = 2525,2280,2317; Interim = $null }
)

$workingCapitalCashChanges = @(
    ,@( -204, 7, 85, 52, 846 )
    ,@( -539, -15, 72, 1845, 193 )
    ,@( -355, -17, -416, -783, 538 )
)

# Detailed cash investment disclosures from the June 2026 IAS 34 interim filing.
$halfYear = @(
    @{ Name = 'PP&E purchases'; H1 = 131,193 }
    @{ Name = 'Cash purchases of intangible assets'; H1 = 427,239 }
    @{ Name = 'Net cash paid for business combinations'; H1 = 1053,7415 }
    @{ Name = 'Equity-method investment purchases'; H1 = 1819,70 }
    @{ Name = 'FVTPL investment purchases'; H1 = 3,229 }
    @{ Name = 'FVOCI investment purchases'; H1 = 1230,0 }
    @{ Name = 'Cash paid to acquire non-controlling interests'; H1 = 0,9 }
    @{ Name = 'Expensed research and development'; H1 = 1140,1180 }
)

# Ordered oldest to newest. Other current asset and liability rows contain mixed items.
$sepBalances = @(
    @{ AR = 3682; Inventory = 57; AP = 6619; DeferredRevenue = 3408; OtherAssets = 3843; OtherLiabilities = 3269 }
    @{ AR = 3659; Inventory = 96; AP = 7098; DeferredRevenue = 4844; OtherAssets = 4132; OtherLiabilities = 4232 }
)
$yearEnd2024 = @{ Cash = 13164; ShortTermDeposits = 13999; LongTermDeposits = 10419; Notes = 5726 }
$yearEnd2025 = @{ Cash = 8470; ShortTermDeposits = 15763; LongTermDeposits = 13810; Notes = 3497 }
$sep2026 = @{ Cash = 22633; ShortTermDeposits = 12719; LongTermDeposits = 16140; Notes = 10034; ShortTermLoans = 5855; LongTermLoans = 5878; Leases = 329; FVOCI = 18608; EquityMethod = 2759; OtherInvestments = 1074; NCI = 2839 }
$junBankMaturities = [ordered]@{ 'Short-term loans' = 5973; 'Long-term loans due within one year' = 24; 'Long-term loans due in 1-2 years' = 214; 'Long-term loans due in 2-5 years' = 1650; 'Long-term loans due after 5 years' = 5278 }

$annualOrdinaryDiluted = 3168386031,3130861720,3108803728
[decimal]$q3BasicOrdinary = 3138478643
[decimal]$q3DilutedOrdinary = 3159867702
[decimal]$q3AdsRepurchased = 34700000
[decimal]$closingOrdinaryIssued = 153795303
[decimal]$anniversaryOrdinary = 2203466

$annualMusicUsers = 589,570,547
$annualPayingUsers = 100.9,117.6,125.1
$annualARPPU = 10.0,10.8,11.8
$q4ARPPU = 11.1,11.9
$q3Data = @(
    @{ Period = 'Q3 2025'; Revenue = 8463; Music = 6969; Membership = 4564; MarketingConsumption = 2405; Social = 1494; GrossProfit = 3682; Opex = 1311; OperatingProfit = 2710 }
    @{ Period = 'Q3 2026'; Revenue = 8941; Music = 7682; Membership = 4985; MarketingConsumption = 2697; Social = 1259; GrossProfit = 3823; Opex = 1532; OperatingProfit = 2720 }
)

$otherFiledCny = [ordered]@{
    'FY25 UMG gain' = 2373
    'FY25 service costs' = 11349
    'FY25 minimum royalty commitments' = 2591
    'FY25 minimum royalty commitments within one year' = 2288
    'FY25 construction commitments' = 605
    'June 2026 minimum royalty commitments' = 3152
    'June 2026 minimum royalty commitments within one year' = 2512
    'June 2026 construction commitments' = 440
    'FY25 copyright book additions' = 960
    'FY25 other intangible book additions' = 12
    'FY25 copyright litigation damages sought' = 187.1d
    'H1 2025 cash income taxes' = 917
    'H1 2026 cash income taxes' = 387
    'FY25 direct Tencent-related music revenue' = 324
    'FY25 music revenue from company and Tencent associates' = 501
    'Ximalaya total consideration, approximate' = 14000
    'Ximalaya cash consideration, approximate' = 8600
    'Ximalaya identifiable net assets, approximate' = 4700
    'Ximalaya goodwill, approximate' = 9200
    'Ximalaya reported revenue May 18 to June 30' = 407
    'Ximalaya consideration to Tencent subsidiaries' = 1071
    'June Ximalaya consideration liabilities' = 324
    'June Ximalaya founder share remeasurement' = 28
    'NetEase online music FY25' = 5994.4
    'NetEase subscriptions FY24' = 4459.0
    'NetEase subscriptions FY25' = 5052.7
    'NetEase online music H1 2025' = 2967.3
    'NetEase online music H1 2026' = 3067.4
}

function Convert-Usd([decimal]$Cny) {
    [decimal]::Round(($Cny / $cnyPerUsd), 2)
}

if (([decimal]100 / [decimal]4) -ne [decimal]25) { throw 'Decimal division check failed.' }
if ((Convert-Usd 665.27) -ne [decimal]100) { throw 'Rate conversion check failed.' }

function Write-Values([string]$Name, [object[]]$Amounts) {
    $cny = $Amounts | ForEach-Object { if ($null -eq $_) { 'ND' } else { ([decimal]$_).ToString('0.##') } }
    $usd = $Amounts | ForEach-Object { if ($null -eq $_) { 'ND' } else { (Convert-Usd $_).ToString('0.00') } }
    '{0} | {1} | {2}' -f $Name, ($cny -join ' / '), ($usd -join ' / ')
}

$series = @{}
foreach ($line in $lines) {
    $latest = $null
    if ($null -ne $line.Interim) {
        $latest = [decimal]$line.Annual[2] + [decimal]$line.Interim[1] - [decimal]$line.Interim[0]
    }
    $series[$line.Name] = @($latest, [decimal]$line.Annual[2], [decimal]$line.Annual[1], [decimal]$line.Annual[0])
}

$wcInvestment = foreach ($period in $workingCapitalCashChanges) {
    [decimal]$cashImpact = 0
    foreach ($entry in $period) { $cashImpact += [decimal]$entry }
    -$cashImpact
}
$series['Cash working-capital investment'] = @($null, $wcInvestment[2], $wcInvestment[1], $wcInvestment[0])
foreach ($i in 0..3) {
    if ($series['Reported operating profit'][$i] - $series['Interest income included in operating profit'][$i] - $series['Other gains included in operating profit'][$i] -ne $series['Gross profit'][$i] - $series['Operating expenses'][$i]) {
        throw 'Operating profit reconciliation failed.'
    }
}

$series['Cash organic capex including intangibles and land'] = @($null) + @(
    foreach ($i in 1..3) {
        $series['PP&E purchases'][$i] + $series['Cash purchases of intangible assets'][$i] + $series['Land use rights purchases'][$i]
    }
)
$series['Operating profit before interest and other gains'] = @(
    foreach ($i in 0..3) { $series['Gross profit'][$i] - $series['Operating expenses'][$i] }
)
$series['Operating profit before interest, other gains and acquisition amortization'] = @(
    foreach ($i in 0..3) { $series['Operating profit before interest and other gains'][$i] + $series['Acquisition-related amortization'][$i] }
)
$series['Operating EBITDA after SBC'] = @(
    foreach ($i in 0..3) { $series['Operating profit before interest and other gains'][$i] + $series['D&A'][$i] }
)

"Valuation date $valuationDate | CNY per USD $cnyPerUsd"
'Line | RMB m (LTM, FY25, FY24, FY23) | USD m (same order)'
foreach ($line in $lines) { Write-Values $line.Name $series[$line.Name] }
foreach ($name in @('Cash working-capital investment', 'Cash organic capex including intangibles and land', 'Operating profit before interest and other gains', 'Operating profit before interest, other gains and acquisition amortization', 'Operating EBITDA after SBC')) {
    Write-Values $name $series[$name]
}
foreach ($i in 0..3) {
    $revenue = $series['Revenue'][$i]
    $grossMargin = [decimal]100 * $series['Gross profit'][$i] / $revenue
    $operatingMargin = [decimal]100 * $series['Operating profit before interest and other gains'][$i] / $revenue
    $taxRate = [decimal]100 * $series['Income tax expense'][$i] / $series['Profit before tax'][$i]
    'Gross margin / operating margin before interest and gains / effective tax: {0:F2}% / {1:F2}% / {2:F2}%' -f $grossMargin,$operatingMargin,$taxRate
}

'Line | RMB m (H1 2025, H1 2026, LTM June 2026) | USD m (same order)'
foreach ($line in $halfYear) {
    $juneLtm = $series[$line.Name][1] + [decimal]$line.H1[1] - [decimal]$line.H1[0]
    Write-Values $line.Name @($line.H1[0], $line.H1[1], $juneLtm)
}

$narrowNwc = foreach ($balance in $sepBalances) {
    [decimal]$balance.AR + [decimal]$balance.Inventory - [decimal]$balance.AP - [decimal]$balance.DeferredRevenue
}
$broadNwc = foreach ($i in 0..1) {
    $narrowNwc[$i] + [decimal]$sepBalances[$i].OtherAssets - [decimal]$sepBalances[$i].OtherLiabilities
}
'Line | RMB m (Sep25, Sep26, change) | USD m (same order)'
Write-Values 'Narrow balance-sheet working capital' @($narrowNwc[0],$narrowNwc[1],($narrowNwc[1] - $narrowNwc[0]))
Write-Values 'Broad balance-sheet working capital' @($broadNwc[0],$broadNwc[1],($broadNwc[1] - $broadNwc[0]))

'Line | RMB m | USD m'
$liquidAssets = [decimal]$sep2026.Cash + [decimal]$sep2026.ShortTermDeposits + [decimal]$sep2026.LongTermDeposits
$bankLoans = [decimal]$sep2026.ShortTermLoans + [decimal]$sep2026.LongTermLoans
$grossDebt = [decimal]$sep2026.Notes + $bankLoans
foreach ($name in $sep2026.Keys | Sort-Object) { Write-Values "September 2026 $name" @($sep2026[$name]) }
Write-Values 'September 2026 liquid assets / debt / net cash before leases' @($liquidAssets,$grossDebt,($liquidAssets - $grossDebt))
foreach ($name in $junBankMaturities.Keys) { Write-Values "June 2026 $name" @($junBankMaturities[$name]) }
foreach ($balance in @($yearEnd2024,$yearEnd2025)) {
    Write-Values 'Year-end liquid assets / gross notes' @(([decimal]$balance.Cash + [decimal]$balance.ShortTermDeposits + [decimal]$balance.LongTermDeposits),$balance.Notes)
}

'Annual diluted ADS equivalents (FY23, FY24, FY25): ' + (($annualOrdinaryDiluted | ForEach-Object { [decimal]$_ / $ordinaryPerAds }) -join ' / ')
'Q3 2026 weighted basic / diluted ADS equivalents: {0} / {1}' -f ($q3BasicOrdinary / $ordinaryPerAds),($q3DilutedOrdinary / $ordinaryPerAds)
'Q3 ADS repurchases: ' + $q3AdsRepurchased
'Merger closing shares / first anniversary shares, ADS equivalents: {0} / {1}' -f ($closingOrdinaryIssued / $ordinaryPerAds),($anniversaryOrdinary / $ordinaryPerAds)

foreach ($i in 0..2) {
    $payingRatio = [decimal]100 * [decimal]$annualPayingUsers[$i] / [decimal]$annualMusicUsers[$i]
    'FY{0} music MAUs / payers / paid ratio / monthly ARPPU USD: {1}m / {2}m / {3:F2}% / {4:F2}' -f (23 + $i),$annualMusicUsers[$i],$annualPayingUsers[$i],$payingRatio,(Convert-Usd $annualARPPU[$i])
}
Write-Values 'Q4 2024 and Q4 2025 monthly music ARPPU' $q4ARPPU
$volumeContribution = ([decimal]$annualPayingUsers[2] - [decimal]$annualPayingUsers[1]) * $series['Music subscription / membership revenue'][2] / [decimal]$annualPayingUsers[1]
$yieldContribution = $series['Music subscription / membership revenue'][1] - $series['Music subscription / membership revenue'][2] - $volumeContribution
Write-Values 'FY25 subscription revenue change from payer volume / spend and mix' @($volumeContribution,$yieldContribution)

foreach ($quarter in $q3Data) {
    $name = $quarter.Period
    $coreOperatingProfit = [decimal]$quarter.GrossProfit - [decimal]$quarter.Opex
    Write-Values "$name revenue / music / membership / marketing and consumption / social / gross profit / core operating profit" @($quarter.Revenue,$quarter.Music,$quarter.Membership,$quarter.MarketingConsumption,$quarter.Social,$quarter.GrossProfit,$coreOperatingProfit)
    'Gross margin / operating margin before interest and other gains: {0:F2}% / {1:F2}%' -f ([decimal]100 * [decimal]$quarter.GrossProfit / [decimal]$quarter.Revenue),([decimal]100 * $coreOperatingProfit / [decimal]$quarter.Revenue)
}

foreach ($name in $otherFiledCny.Keys) { Write-Values $name @($otherFiledCny[$name]) }


