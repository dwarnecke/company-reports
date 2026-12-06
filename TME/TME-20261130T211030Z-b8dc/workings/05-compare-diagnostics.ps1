# November 30, 2026. USD millions except per ADS, ratios and raw filed/consensus RMB.
$ErrorActionPreference = 'Stop'
# MarketScreener NYSE Valuation Ratios, FY2026–28. Q4 and 9M blocks from
# its HK calendar. The annual series controls if separately compiled rows differ.
$street = @{
    2026 = @{ Sales=35190d; Profit=8972d; EPS=5.666d; Q4Sales=9398d; Q4Profit=2178d }
    2027 = @{ Sales=37849d; Profit=9423d; EPS=5.974d; Q4Sales=10255d; Q4Profit=2565d }
    2028 = @{ Sales=40325d; Profit=10417d; EPS=6.684d; SalesFirstThree=@(9036d,10277d,10186d) }
}
$frcRate = 0.10d
$frcGrowth = 0.03d
$frcHorizon = 5
$frcShares = 1580d
# Filing captions for market-data input checks. Short liquidity excludes term deposits over one year.
$septemberBank = 5878d+5855d
$septemberNotes = 10034d
$septemberLeases = 206d+123d
$septemberShortLiquid = 22633d+12719d+55d
$septemberDepositsLong = 16140d
$septemberCurrentAssets = 43294d
$septemberAllLiabilities = 41776d
$glsEarningsCapRate = 0.09d
$refuteRecoveryPeriod = 3
$juneIssued = 3301604303d
$q3ReportedCommon = 2154d
$q3AdjustedCommon = 2450d
$q3Adjustments = @(225d,213d,-61d,-68d)
$broker2027 = @(613.4d,724.4d,10026.7d,11118.5d)
$viRate = 0.093d
$viGrowth = 0.005d
$viHorizon = 5
$uobMultiple = 10d
$moonMultiple = 12d
$moonRetirement = 0.05d
$moonYears = 3
$going = @('A','B','C')
$localProb = @{ A=0.50d; B=0.15d; C=0.30d; D=0.05d }

function Discount-Factor([decimal]$RateInput,[int]$Years) {
    $factor = 1d
    for ($period=1; $period -le $Years; $period++) { $factor *= 1d+$RateInput }
    $factor
}

if ((Discount-Factor 0.10d 2) -ne 1.21d -or (121d/(Discount-Factor 0.10d 2)) -ne 100d) {
    throw 'Two-period discount validation failed.'
}
'Discount check: 121 / 1.21 = 100'
. (Join-Path $PSScriptRoot '04-refute-audit.ps1') | Out-Null
$baseCases = @{}
foreach ($id in $going) { $baseCases[$id] = Replay-Case $id 3 $rate $false $false }
if ((Add-All @($localProb.Values)) -ne 1d) { throw 'Probability check failed' }
$baseWeighted = $dPrice*$localProb.D
foreach ($id in $going) { $baseWeighted += $baseCases[$id].Price*$localProb[$id] }

'Primary and broker basis checks (USD millions, except issued ADS equivalent)'
foreach ($caption in @('Revenue','Operating','Net','Common','CFO','Core','DepositInterest','OtherGains','SBC')) {
    Print-Line @('TTM',$caption,$baseline[$caption],($baseline[$caption]/$fx))
}
Print-Line @('September financial debt ex leases / including leases',(($septemberBank+$septemberNotes)/$fx),(($septemberBank+$septemberNotes+$septemberLeases)/$fx))
Print-Line @('September current / total liquid balances',($septemberShortLiquid/$fx),(($septemberShortLiquid+$septemberDepositsLong)/$fx))
Print-Line @('June issued ADS equivalents million',($juneIssued/2d/1000000d))
Print-Line @('Q3 IFRS / non-IFRS common / difference',($q3ReportedCommon/$fx),($q3AdjustedCommon/$fx),(($q3AdjustedCommon-$q3ReportedCommon)/$fx))
Print-Line @('Q3 consolidated non-IFRS adjustments',($q3Adjustments | ForEach-Object {$_/$fx}))
Print-Line @('FY27 UOB other income / net interest / reported net / adjusted net',($broker2027 | ForEach-Object {$_/$fx}))
Print-Line @('FY25 cash capex incl intangibles',((Add-All $annualCashCapex.FY25)/$fx))
Print-Line @('Reported music mix, FY25 / TTM',($flows.Music[0]/[decimal]$flows.Revenue[0]),($baseline.Music/$baseline.Revenue))

$street[2028].Q4Sales = $street[2028].Sales - (Add-All $street[2028].SalesFirstThree)
$street[2028].Q4Profit = $street[2028].Profit * $street[2027].Q4Profit / $street[2027].Profit
'Annual source check | fiscal year | sales USDm | net income USDm | original EPS in USD | implied ADS m'
foreach ($year in 2026..2028) {
    $est = $street[$year]
    Print-Line @($year,($est.Sales/$fx),($est.Profit/$fx),($est.EPS/$fx),($est.Profit/$est.EPS))
}
'December proxy basis | year | Q4 sales USDm | Q4 NI USDm'
foreach ($year in 2026..2028) {
    Print-Line @($year,($street[$year].Q4Sales/$fx),($street[$year].Q4Profit/$fx))
}

function Print-Earnings([int]$Period,[string]$Series,[decimal]$Sales,[decimal]$Profit) {
    Print-Line @($Period,$Series,($Sales/$fx),($Profit/$fx),($Profit/$fx/$shareMillions))
}

'Consensus | period | series | revenue USDm | net income USDm | EPS USD'
foreach ($period in 1..2) {
    $old = $street[(2025+$period)]
    $new = $street[(2026+$period)]
    $cSales = $new.Sales+($old.Q4Sales-$new.Q4Sales)/3d
    $cProfit = $new.Profit+($old.Q4Profit-$new.Q4Profit)/3d
    $weightedRevenue = 0d
    $weightedProfit = 0d
    foreach ($id in $going) {
        $row = $baseCases[$id].Rows[$period-1]
        $weightedRevenue += $row.Revenue*$localProb[$id]
        $weightedProfit += $row.Common*$localProb[$id]
    }
    $aRow = $baseCases.A.Rows[$period-1]
    $goingWeight = 1d-$localProb.D
    Print-Earnings $period 'Street' $cSales $cProfit
    Print-Earnings $period 'Weighted including D at zero' $weightedRevenue $weightedProfit
    Print-Earnings $period 'Weighted conditional on going concern' ($weightedRevenue/$goingWeight) ($weightedProfit/$goingWeight)
    Print-Earnings $period 'A' $aRow.Revenue $aRow.Common
    $scaleGap = ($cSales-$aRow.Revenue)*$aRow.Common/$aRow.Revenue
    $profitGap = $cProfit-$aRow.Common
    Print-Line @($period,'Street minus A net income gap / scale / joint basis and margin USDm',($profitGap/$fx),($scaleGap/$fx),(($profitGap-$scaleGap)/$fx),($aRow.Common/$aRow.Revenue))
}

function Get-DCFDiagnostic(
    [decimal]$Discount,[int]$Horizon,[decimal]$GrowthOverride,[decimal]$Shares,
    [bool]$Unlevered,[bool]$EqualTerminalReturn,[decimal]$AssetsOverride=-1d
) {
    $weighted = $dPrice*$localProb.D
    foreach ($id in $going) {
        $case = $baseCases[$id]
        $growth = $case.G
        if ($GrowthOverride -ge 0d) { $growth = $GrowthOverride }
        $terminalReturn = $case.R
        if ($EqualTerminalReturn) { $terminalReturn = $Discount }

        $factor = 1d
        $present = 0d
        foreach ($row in $case.Rows | Select-Object -First $Horizon) {
            $cash = $row.Owner
            if ($Unlevered) { $cash = $row.NOPAT*(1d-$minority)-$row.Invest }
            $factor *= 1d+$Discount
            $present += $cash/$factor
        }
        $last = $case.Rows[$Horizon-1]
        $taxRate = 1d-$last.NOPAT/$last.EBIT
        $caseRates = @(Rates-For $id $Horizon)
        $terminalNOPAT = $last.NOPAT*(1d+$growth)
        $invest = $terminalNOPAT*$growth/$terminalReturn
        $terminalCommon = ($terminalNOPAT-$last.Debt*$caseRates[19]*(1d-$taxRate))*(1d-$minority)
        $terminalCash = $terminalCommon-$invest+$debtFraction*$invest
        $openingAssets = $nonOpValue
        if ($AssetsOverride -ge 0d) { $openingAssets = $AssetsOverride }
        if ($Unlevered) {
            $terminalCash = $terminalNOPAT*(1d-$minority)-$invest
            $openingAssets -= $novFunded
        }
        $total = $present + $terminalCash/($Discount-$growth)/$factor + $openingAssets
        if ($total -gt 0d) { $weighted += $localProb[$id]*$total/$fx/$Shares }
    }
    $weighted
}

function Get-PEDiagnostic(
    [decimal]$Multiple,[int]$Period,[decimal]$Assets,[decimal]$Shares
) {
    $weighted = $dPrice*$localProb.D
    foreach ($id in $going) {
        $rows = $baseCases[$id].Rows
        $profit = $rows[$Period-1].Common + ($rows[$Period].Common-$rows[$Period-1].Common)/12d
        $weighted += $localProb[$id]*($profit*$Multiple+$Assets)/$fx/$Shares
    }
    $weighted
}

function Print-Bridge([string]$Label,[decimal]$Previous,[decimal]$Current) {
    Print-Line @($Label,($Current-$Previous),$Current)
}

$anchor = Get-DCFDiagnostic $rate 10 (-1d) $shareMillions $false $false
if ([Math]::Abs($anchor-$baseWeighted) -gt 0.000000001d) { throw 'DCF bridge does not reproduce Refute' }
Print-Line @('Base weighted USD per ADS',$anchor)
'Bridges | step | change per ADS | resulting diagnostic per ADS'

$frc1 = Get-DCFDiagnostic $frcRate 10 (-1d) $shareMillions $false $false
$frc2 = Get-DCFDiagnostic $frcRate $frcHorizon (-1d) $shareMillions $false $false
$frc3 = Get-DCFDiagnostic $frcRate $frcHorizon $frcGrowth $shareMillions $false $false
$frc4 = Get-DCFDiagnostic $frcRate $frcHorizon $frcGrowth $frcShares $false $false
$frc5 = Get-DCFDiagnostic $frcRate $frcHorizon $frcGrowth $frcShares $false $false $septemberShortLiquid
Print-Bridge 'FRC discount' $anchor $frc1
Print-Bridge 'FRC horizon' $frc1 $frc2
Print-Bridge 'FRC perpetual growth' $frc2 $frc3
Print-Bridge 'FRC shares (rounded published figure)' $frc3 $frc4
Print-Bridge 'FRC gross short-liquidity asset scope illustration' $frc4 $frc5

$ms1 = Get-DCFDiagnostic $rate 10 (-1d) $shareMillions $true $false
$ms2 = Get-DCFDiagnostic $rate 10 (-1d) $shareMillions $true $true
Print-Bridge 'Morningstar unlevered proxy at same numerical rate' $anchor $ms1
Print-Bridge 'Morningstar terminal return equals numerical cost of capital' $ms1 $ms2

$vi1 = Get-DCFDiagnostic $viRate 10 (-1d) $shareMillions $true $false
$vi2 = Get-DCFDiagnostic $viRate $viHorizon (-1d) $shareMillions $true $false
$vi3 = Get-DCFDiagnostic $viRate $viHorizon $viGrowth $shareMillions $true $false
Print-Bridge 'ValueInvesting.io unlevered cash proxy at same numerical rate' $anchor $ms1
Print-Bridge 'ValueInvesting.io discount from 9.34% to 9.3%' $ms1 $vi1
Print-Bridge 'ValueInvesting.io horizon' $vi1 $vi2
Print-Bridge 'ValueInvesting.io perpetual growth' $vi2 $vi3

$uob1 = Get-PEDiagnostic $uobMultiple 1 $nonOpValue $shareMillions
$uob2 = Get-PEDiagnostic $uobMultiple 1 0d $shareMillions
Print-Bridge 'UOB 10x FY27 common earnings proxy, excess assets still added' $anchor $uob1
Print-Bridge 'UOB no separate addition for excess assets' $uob1 $uob2

$moon1 = Get-PEDiagnostic $moonMultiple 3 $nonOpValue $shareMillions
$moon2 = Get-PEDiagnostic $moonMultiple 3 0d $shareMillions
$moonDiluted = $shareMillions*((Discount-Factor (-$moonRetirement) $moonYears))
$moon3 = Get-PEDiagnostic $moonMultiple 3 0d $moonDiluted
Print-Bridge 'Moon 12x FY29 common earnings proxy, excess assets still added' $anchor $moon1
Print-Bridge 'Moon no separate addition for excess assets' $moon1 $moon2
Print-Bridge 'Moon alternate 5% annual share retirement, denominator only' $moon2 $moon3
Print-Line @('Moon denominator after 3 retirements in millions',$moonDiluted)

$glsBookRecovery = ($septemberCurrentAssets-$septemberAllLiabilities)/$fx/$shareMillions
$glsRecoveryAtThree = $glsBookRecovery/(Discount-Factor $rate $refuteRecoveryPeriod)
$glsStress1 = $anchor+$localProb.D*($glsRecoveryAtThree-$dPrice)
$glsStress2 = $anchor+$localProb.D*($glsBookRecovery-$dPrice)
Print-Line @('GLS book claim before run timing, USD per ADS',$glsBookRecovery)
Print-Bridge 'GLS D-only book claim, keeping period-3 timing' $anchor $glsStress1
Print-Bridge 'GLS D-only immediate book claim' $glsStress1 $glsStress2

$glsEarningsPower = $baseline.Common/$fx/$shareMillions/$glsEarningsCapRate
$glsWeightedEarningsPower = $glsEarningsPower*(1d-$localProb.D)+$dPrice*$localProb.D
Print-Line @('GLS trailing reported earnings power per ADS, going concerns',$glsEarningsPower)
Print-Bridge 'GLS 9% capitalization of filed trailing common EPS; no asset addition' $anchor $glsWeightedEarningsPower

