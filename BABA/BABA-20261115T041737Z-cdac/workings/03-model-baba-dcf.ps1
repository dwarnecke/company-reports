# Alibaba Group Holding Limited (BABA) model-stage DCF.
# Currency is RMB millions unless stated otherwise. Per-ADS values are US dollars.
# Period 1 ends 2027-11-14; periods 2-10 end on November 14 of each subsequent year.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$Value) { [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture) }
function R2([decimal]$Value) { [math]::Round([double]$Value, 2) }
function Pct([decimal]$Value) { [math]::Round([double](100 * $Value), 2) }

$sanity = (D '2') + (D '3')
if ($sanity -ne (D '5')) { throw 'Decimal arithmetic sanity check failed.' }
"Sanity check: 2 + 3 = $sanity"

# Common valuation inputs.
$treasury10y = D '0.0515'       # U.S. Treasury, 2026-11-13 nominal 10-year par yield.
$impliedErp = D '0.0441'        # Damodaran, 2026-11-01 TTM adjusted-payout implied ERP.
$r = $treasury10y + $impliedErp
$terminalGrowth = D '0.03'
$cnyPerUsd = D '6.6760'         # Federal Reserve H.10, 2026-11-06; latest release before valuation.
$adsMillions = D '2515.205947875'

# Research-stage separately valued assets. Restricted cash is not included.
$excessLiquidity = D '324505'
$investmentsOutsideLiquidity = D '254210'
$equityMethodInvestees = D '203207'
$excessAssets = $excessLiquidity + $investmentsOutsideLiquidity + $equityMethodInvestees

# Latest reported debt and operating capital at 2026-06-30.
$openingDebt = D '266530'
$reportedCommonEquity = D '1049038'
$reportedInvestedCapital = $reportedCommonEquity + $openingDebt - $excessAssets

# The August placement occurred after the latest balance sheet and before the valuation date.
# It is operating capital because the entire net amount is earmarked for compute/cloud investment.
$placementNetHkd = D '79700'
$placementDateCnyPerUsd = D '6.7225'
$placementDateHkdPerUsd = D '7.8384'
$placementRmb = $placementNetHkd / $placementDateHkdPerUsd * $placementDateCnyPerUsd
$openingInvestedCapital = $reportedInvestedCapital + $placementRmb
$leverage = $openingDebt / $openingInvestedCapital

# Operating balance-sheet components. Operating working capital includes the RMB150bn
# minimum cash balance, restricted/escrow cash and the placement capital, less current
# non-debt operating liabilities. Other operating capital is the balancing amount.
$minimumOperatingCash = D '150000'
$restrictedCash = D '42585'
$currentOperatingAssets = D '296572'
$currentOperatingLiabilities = (D '9204') + (D '412767') + (D '233') + (D '79439')
$openingWorkingCapital = $minimumOperatingCash + $restrictedCash + $placementRmb + $currentOperatingAssets - $currentOperatingLiabilities
$openingNetPpe = D '312497'
$openingOtherOperatingCapital = $openingInvestedCapital - $openingWorkingCapital - $openingNetPpe

# Latest quarter annualized segment revenue under the June-2026 reporting structure.
$baseSegments = [ordered]@{
    Commerce = D '823448'
    Cloud = D '193748'
    AiLabs = D '13352'
    Other = D '118344'
}
$baseGrossSegments = D '0'
foreach ($v in $baseSegments.Values) { $baseGrossSegments += $v }
$eliminationRate = (D '73080') / $baseGrossSegments
$baseRevenue = $baseGrossSegments * ((D '1') - $eliminationRate)
$latestQuarterRevenueRunRate = (D '268953') * (D '4')
$latestQuarterNormalizedOperatingIncomeRunRate = ((D '27329') - (D '2962') - (D '665')) * (D '4')
$latestQuarterNormalizedOperatingMargin = $latestQuarterNormalizedOperatingIncomeRunRate / $latestQuarterRevenueRunRate
$latestQuarterCapexRunRate = (D '67678') * (D '4')
$latestQuarterDaRunRate = ((D '11814') + (D '665')) * (D '4')
$latestQuarterRawTaxRate = (D '12798') / (D '22308')

# Common paths. Interest expense is charged on opening debt. The path reflects low-cost
# bank debt and convertibles today, followed by sustainable refinancing of maturing debt.
$interestRates = @('0.035','0.037','0.039','0.041','0.043','0.045','0.045','0.045','0.045','0.045') | ForEach-Object { D $_ }
$taxRate = D '0.22'

function New-Outcome {
    param(
        [string]$Id, [string]$Name, [decimal]$Probability,
        [string[]]$CommerceGrowth, [string[]]$CloudGrowth,
        [string[]]$AiLabsGrowth, [string[]]$OtherGrowth,
        [string[]]$OperatingMargin, [string[]]$DaRatio,
        [string[]]$CapexRatio, [string[]]$WcRatio, [string[]]$SbcRatio
    )
    [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability
        CommerceGrowth=@($CommerceGrowth | ForEach-Object { D $_ })
        CloudGrowth=@($CloudGrowth | ForEach-Object { D $_ })
        AiLabsGrowth=@($AiLabsGrowth | ForEach-Object { D $_ })
        OtherGrowth=@($OtherGrowth | ForEach-Object { D $_ })
        OperatingMargin=@($OperatingMargin | ForEach-Object { D $_ })
        DaRatio=@($DaRatio | ForEach-Object { D $_ })
        CapexRatio=@($CapexRatio | ForEach-Object { D $_ })
        WcRatio=@($WcRatio | ForEach-Object { D $_ })
        SbcRatio=@($SbcRatio | ForEach-Object { D $_ })
    }
}

$outcomes = @(
    New-Outcome 'O1' 'AI Flywheel' (D '0.24') `
        @('0.10','0.10','0.09','0.08','0.07','0.06','0.05','0.045','0.04','0.035') `
        @('0.47','0.45','0.42','0.38','0.30','0.22','0.15','0.10','0.07','0.05') `
        @('0.60','0.50','0.40','0.30','0.25','0.20','0.15','0.10','0.07','0.05') `
        @('0.03','0.04','0.04','0.04','0.04','0.04','0.04','0.035','0.035','0.035') `
        @('0.10','0.12','0.14','0.16','0.17','0.18','0.185','0.185','0.185','0.185') `
        @('0.06','0.07','0.08','0.08','0.075','0.07','0.065','0.06','0.06','0.06') `
        @('0.18','0.16','0.14','0.12','0.10','0.085','0.075','0.07','0.07','0.07') `
        @('0.015','0.015','0.015','0.013','0.012','0.011','0.01','0.01','0.01','0.01') `
        @('0.014','0.014','0.013','0.013','0.012','0.012','0.012','0.012','0.012','0.012')

    New-Outcome 'O2' 'Disciplined Core' (D '0.31') `
        @('0.06','0.06','0.06','0.055','0.05','0.045','0.04','0.038','0.035','0.033') `
        @('0.32','0.28','0.24','0.20','0.16','0.12','0.09','0.07','0.05','0.04') `
        @('0.30','0.25','0.20','0.15','0.12','0.10','0.08','0.06','0.05','0.04') `
        @('0.02','0.02','0.02','0.02','0.025','0.03','0.03','0.03','0.03','0.03') `
        @('0.09','0.11','0.125','0.14','0.15','0.155','0.157','0.158','0.158','0.158') `
        @('0.055','0.06','0.065','0.06','0.055','0.05','0.05','0.05','0.05','0.05') `
        @('0.13','0.11','0.09','0.08','0.07','0.065','0.065','0.065','0.065','0.065') `
        @('0.018','0.018','0.017','0.016','0.015','0.015','0.015','0.015','0.015','0.015') `
        @('0.014','0.014','0.013','0.013','0.012','0.012','0.012','0.012','0.012','0.012')

    New-Outcome 'O3' 'Investment Treadmill' (D '0.25') `
        @('0.07','0.07','0.06','0.06','0.05','0.05','0.045','0.04','0.035','0.032') `
        @('0.42','0.40','0.35','0.30','0.25','0.20','0.15','0.10','0.07','0.05') `
        @('0.45','0.40','0.35','0.30','0.25','0.20','0.15','0.10','0.07','0.05') `
        @('0.04','0.04','0.04','0.04','0.04','0.04','0.04','0.035','0.03','0.03') `
        @('0.075','0.09','0.10','0.11','0.12','0.125','0.125','0.125','0.125','0.125') `
        @('0.06','0.07','0.08','0.08','0.075','0.07','0.065','0.06','0.06','0.06') `
        @('0.18','0.18','0.16','0.14','0.125','0.115','0.11','0.11','0.11','0.11') `
        @('0.02','0.02','0.018','0.016','0.015','0.015','0.015','0.015','0.015','0.015') `
        @('0.014','0.014','0.013','0.013','0.012','0.012','0.012','0.012','0.012','0.012')

    New-Outcome 'O4' 'Cloud Overbuild' (D '0.12') `
        @('0.04','0.04','0.04','0.04','0.04','0.04','0.035','0.035','0.032','0.03') `
        @('0.15','0.05','-0.10','-0.05','0','0.05','0.07','0.06','0.05','0.04') `
        @('0.10','0','-0.10','-0.10','-0.05','0','0.05','0.05','0.04','0.03') `
        @('0','0','-0.02','-0.02','0','0.01','0.02','0.025','0.03','0.03') `
        @('0.05','0.04','0.02','0.03','0.05','0.07','0.08','0.085','0.085','0.085') `
        @('0.06','0.08','0.10','0.10','0.09','0.08','0.07','0.07','0.07','0.07') `
        @('0.16','0.13','0.08','0.05','0.06','0.07','0.08','0.09','0.095','0.095') `
        @('0.015','0.01','0','-0.005','0','0.005','0.01','0.01','0.01','0.01') `
        @('0.014','0.014','0.013','0.013','0.012','0.012','0.012','0.012','0.012','0.012')

    New-Outcome 'O5' 'Commerce Erosion' (D '0.08') `
        @('-0.05','-0.06','-0.05','-0.03','-0.01','0','0.01','0.02','0.025','0.03') `
        @('0.25','0.22','0.20','0.17','0.15','0.12','0.10','0.08','0.06','0.04') `
        @('0.15','0.12','0.10','0.08','0.07','0.06','0.05','0.04','0.04','0.03') `
        @('-0.03','-0.03','-0.02','-0.01','0','0.01','0.02','0.02','0.025','0.03') `
        @('0.03','0.02','0.02','0.03','0.04','0.05','0.055','0.06','0.06','0.06') `
        @('0.055','0.06','0.06','0.06','0.055','0.05','0.05','0.05','0.05','0.05') `
        @('0.12','0.10','0.08','0.06','0.05','0.05','0.055','0.06','0.065','0.07') `
        @('0','-0.01','-0.005','0','0.005','0.01','0.012','0.015','0.015','0.015') `
        @('0.014','0.014','0.013','0.013','0.012','0.012','0.012','0.012','0.012','0.012')
)

function Get-Terminal {
    param($Outcome, $Rows, [decimal]$DebtAtTen, [decimal]$InvestedCapitalAtTen, [bool]$ZeroBorrowing, [int]$RatioYearIndex = 9)
    $last = $Rows[9]
    $revenue = $last.Revenue * ((D '1') + $terminalGrowth)
    $opMargin = $Outcome.OperatingMargin[$RatioYearIndex]
    $daRatio = $Outcome.DaRatio[$RatioYearIndex]
    $capexRatio = $Outcome.CapexRatio[$RatioYearIndex]
    $wcRatio = $Outcome.WcRatio[$RatioYearIndex]
    $opIncome = $revenue * $opMargin
    $interest = $DebtAtTen * $interestRates[9]
    $pretax = $opIncome - $interest
    $tax = if ($pretax -gt 0) { $pretax * $taxRate } else { D '0' }
    $netIncome = $pretax - $tax
    $da = $revenue * $daRatio
    $capex = $revenue * $capexRatio
    $wcInvestment = $revenue * $wcRatio
    $netInvestment = $capex - $da + $wcInvestment
    $netBorrowing = if ($ZeroBorrowing) { D '0' } else { $leverage * $netInvestment }
    $ownerCash = $netIncome + $da - $capex - $wcInvestment + $netBorrowing
    $nopat = $opIncome * ((D '1') - $taxRate)
    $priorNopat = $last.OperatingIncome * ((D '1') - $taxRate)
    $reinvestmentRate = if ($nopat -ne 0) { $netInvestment / $nopat } else { D '0' }
    $ronicFromRate = if ($reinvestmentRate -ne 0) { $terminalGrowth / $reinvestmentRate } else { D '0' }
    $ronicFromBs = if ($netInvestment -ne 0) { ($nopat - $priorNopat) / $netInvestment } else { D '0' }
    $totalRoic = if ($InvestedCapitalAtTen -ne 0) { $nopat / $InvestedCapitalAtTen } else { D '0' }
    [pscustomobject]@{
        Revenue=$revenue; OperatingMargin=$opMargin; NetIncome=$netIncome; DAndA=$da; Capex=$capex
        WorkingCapitalInvestment=$wcInvestment; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing
        OwnerCash=$ownerCash; Nopat=$nopat; ReinvestmentRate=$reinvestmentRate
        RonicFromRate=$ronicFromRate; RonicFromBalanceSheet=$ronicFromBs; TotalRoic=$totalRoic
    }
}

function Get-ValuationAtRate {
    param($Rows, $Terminal, [decimal]$DiscountRate)
    [decimal]$factor = D '1'
    [decimal]$pvFlows = D '0'
    foreach ($row in $Rows) {
        $factor *= ((D '1') + $DiscountRate)
        $pvFlows += $row.OwnerCash / $factor
    }
    $terminalValue = $Terminal.OwnerCash / ($DiscountRate - $terminalGrowth)
    $pvTerminal = $terminalValue / $factor
    $equityValue = $pvFlows + $pvTerminal + $excessAssets
    $unflooredPerAdsUsd = ($equityValue / $adsMillions) / $cnyPerUsd
    [pscustomobject]@{
        PvFlows=$pvFlows; TerminalValue=$terminalValue; PvTerminal=$pvTerminal; EquityValue=$equityValue
        UnflooredPerAdsUsd=$unflooredPerAdsUsd
        PerAdsUsd=if ($unflooredPerAdsUsd -lt 0) { D '0' } else { $unflooredPerAdsUsd }
    }
}

function Invoke-OutcomeForecast {
    param($Outcome, [bool]$ZeroBorrowing = $false)
    $segmentRevenue = [ordered]@{}
    foreach ($key in $baseSegments.Keys) { $segmentRevenue[$key] = $baseSegments[$key] }
    [decimal]$debt = $openingDebt
    [decimal]$investedCapital = $openingInvestedCapital
    [decimal]$netPpe = $openingNetPpe
    [decimal]$workingCapital = $openingWorkingCapital
    [decimal]$discountFactor = D '1'
    $rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        $segmentRevenue.Commerce *= ((D '1') + $Outcome.CommerceGrowth[$i])
        $segmentRevenue.Cloud *= ((D '1') + $Outcome.CloudGrowth[$i])
        $segmentRevenue.AiLabs *= ((D '1') + $Outcome.AiLabsGrowth[$i])
        $segmentRevenue.Other *= ((D '1') + $Outcome.OtherGrowth[$i])
        [decimal]$grossRevenue = D '0'
        foreach ($value in $segmentRevenue.Values) { $grossRevenue += $value }
        $eliminations = -$grossRevenue * $eliminationRate
        $revenue = $grossRevenue + $eliminations
        $operatingIncome = $revenue * $Outcome.OperatingMargin[$i]
        $interest = $debt * $interestRates[$i]
        $pretaxIncome = $operatingIncome - $interest
        $tax = if ($pretaxIncome -gt 0) { $pretaxIncome * $taxRate } else { D '0' }
        $netIncome = $pretaxIncome - $tax
        $da = $revenue * $Outcome.DaRatio[$i]
        $capex = $revenue * $Outcome.CapexRatio[$i]
        $wcInvestment = $revenue * $Outcome.WcRatio[$i]
        $otherReinvestment = D '0'
        $netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        $netBorrowing = if ($ZeroBorrowing) { D '0' } else { $leverage * $netInvestment }
        $ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        $endingDebt = $debt + $netBorrowing
        $endingNetPpe = $netPpe + $capex - $da
        $endingWorkingCapital = $workingCapital + $wcInvestment
        $endingInvestedCapital = $investedCapital + $netInvestment
        $operatingEquity = $endingInvestedCapital - $endingDebt
        $discountFactor *= ((D '1') + $r)
        $pvOwnerCash = $ownerCash / $discountFactor
        $endDate = (Get-Date -Date '2027-11-14').AddYears($i).ToString('yyyy-MM-dd')
        $rows += [pscustomobject]@{
            Period=$i+1; EndDate=$endDate
            CommerceRevenue=$segmentRevenue.Commerce; CloudRevenue=$segmentRevenue.Cloud
            AiLabsRevenue=$segmentRevenue.AiLabs; OtherRevenue=$segmentRevenue.Other
            Eliminations=$eliminations; Revenue=$revenue; OperatingMargin=$Outcome.OperatingMargin[$i]
            OperatingIncome=$operatingIncome; Interest=$interest; Tax=$tax; NetIncome=$netIncome
            Sbc=$revenue*$Outcome.SbcRatio[$i]; DAndA=$da; Capex=$capex
            WorkingCapitalInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            EndingWorkingCapital=$endingWorkingCapital; EndingNetPpe=$endingNetPpe
            EndingOtherOperatingCapital=$openingOtherOperatingCapital
            EndingInvestedCapital=$endingInvestedCapital; EndingDebt=$endingDebt
            EndingOperatingEquity=$operatingEquity; Nopat=$operatingIncome*((D '1')-$taxRate)
            DiscountFactor=$discountFactor; PvOwnerCash=$pvOwnerCash
        }
        $debt = $endingDebt
        $netPpe = $endingNetPpe
        $workingCapital = $endingWorkingCapital
        $investedCapital = $endingInvestedCapital
    }

    $terminal = Get-Terminal $Outcome $rows $debt $investedCapital $ZeroBorrowing 9
    $valuation = Get-ValuationAtRate $rows $terminal $r
    $lowRate = Get-ValuationAtRate $rows $terminal ($r - (D '0.01'))
    $highRate = Get-ValuationAtRate $rows $terminal ($r + (D '0.01'))
    $preFadeTerminal = Get-Terminal $Outcome $rows $debt $investedCapital $ZeroBorrowing 4
    $preFadeValuation = Get-ValuationAtRate $rows $preFadeTerminal $r
    [pscustomobject]@{
        Rows=$rows; Terminal=$terminal; Valuation=$valuation; LowRate=$lowRate; HighRate=$highRate
        PreFadeTerminal=$preFadeTerminal; PreFadeValuation=$preFadeValuation
    }
}

"`nConstants"
"Treasury 10-year decimal|$treasury10y"
"Implied ERP decimal|$impliedErp"
"Equity hurdle r|$r"
"Terminal growth g|$terminalGrowth"
"CNY per USD|$cnyPerUsd"
"Diluted ADS millions|$adsMillions"
"Excess assets|$excessAssets"
"June reported invested capital|$reportedInvestedCapital"
"Placement proceeds converted to RMB|$(R2 $placementRmb)"
"Valuation-date opening invested capital|$(R2 $openingInvestedCapital)"
"Opening debt|$openingDebt"
"Common leverage L|$(Pct $leverage)%"
"Opening operating WC|$(R2 $openingWorkingCapital)"
"Opening net PPE|$openingNetPpe"
"Opening other operating capital|$(R2 $openingOtherOperatingCapital)"
"Latest-quarter annualized revenue|$(R2 $baseRevenue)"
"Latest-quarter normalized operating margin|$(Pct $latestQuarterNormalizedOperatingMargin)%"
"Latest-quarter capex run rate|$(R2 $latestQuarterCapexRunRate)"
"Latest-quarter D&A run rate|$(R2 $latestQuarterDaRunRate)"
"Latest-quarter raw effective tax rate|$(Pct $latestQuarterRawTaxRate)%"
"Period-1 current-quarter day fractions|47/92 remaining Dec-2026 quarter + three full quarters + 45/92 Dec-2027 quarter = 4.00 quarter-equivalents"
"`nCommon discount factors"
"P|End|Factor"
[decimal]$printedDiscountFactor = D '1'
for ($discountPeriod = 1; $discountPeriod -le 10; $discountPeriod++) {
    $printedDiscountFactor *= ((D '1') + $r)
    $printedEndDate = (Get-Date -Date '2027-11-14').AddYears($discountPeriod - 1).ToString('yyyy-MM-dd')
    "$discountPeriod|$printedEndDate|$printedDiscountFactor"
}

[decimal]$probabilitySum = D '0'
[decimal]$weightedValue = D '0'
[decimal]$weightedZeroBorrowValue = D '0'
[decimal]$weightedLowRateValue = D '0'
[decimal]$weightedHighRateValue = D '0'
[decimal]$weightedPreFadeValue = D '0'
$results = [ordered]@{}

foreach ($outcome in $outcomes) {
    $result = Invoke-OutcomeForecast $outcome $false
    $zeroBorrow = Invoke-OutcomeForecast $outcome $true
    $results[$outcome.Id] = [pscustomobject]@{ Outcome=$outcome; Main=$result; ZeroBorrow=$zeroBorrow }
    $probabilitySum += $outcome.Probability
    $weightedValue += $outcome.Probability * $result.Valuation.PerAdsUsd
    $weightedZeroBorrowValue += $outcome.Probability * $zeroBorrow.Valuation.PerAdsUsd
    $weightedLowRateValue += $outcome.Probability * $result.LowRate.PerAdsUsd
    $weightedHighRateValue += $outcome.Probability * $result.HighRate.PerAdsUsd
    $weightedPreFadeValue += $outcome.Probability * $result.PreFadeValuation.PerAdsUsd

    foreach ($row in $result.Rows) {
        $bridgeCheck = $row.NetIncome + $row.DAndA - $row.Capex - $row.WorkingCapitalInvestment - $row.OtherReinvestment + $row.NetBorrowing
        $bridgeDifference = $bridgeCheck - $row.OwnerCash
        if ($bridgeDifference -lt 0) { $bridgeDifference = -$bridgeDifference }
        if ($bridgeDifference -gt (D '0.000000001')) { throw "Owner-cash bridge failed for $($outcome.Id) P$($row.Period)" }
        $capitalCheck = $row.EndingWorkingCapital + $row.EndingNetPpe + $row.EndingOtherOperatingCapital
        $capitalDifference = $capitalCheck - $row.EndingInvestedCapital
        if ($capitalDifference -lt 0) { $capitalDifference = -$capitalDifference }
        if ($capitalDifference -gt (D '0.000000001')) { throw "Invested-capital roll-forward failed for $($outcome.Id) P$($row.Period)" }
    }

    "`n$($outcome.Id) $($outcome.Name) schedule"
    "P|End|Commerce|Cloud|AI Labs|Other|Elim|Revenue|Op margin %|Op income|Interest|Tax|NI common|SBC embedded|D&A|Capex|WC invest|Net invest|Net borrow|Owner cash|End WC|End net PPE|End IC|End debt|End op equity|PV owner cash"
    foreach ($row in $result.Rows) {
        "$($row.Period)|$($row.EndDate)|$(R2 $row.CommerceRevenue)|$(R2 $row.CloudRevenue)|$(R2 $row.AiLabsRevenue)|$(R2 $row.OtherRevenue)|$(R2 $row.Eliminations)|$(R2 $row.Revenue)|$(Pct $row.OperatingMargin)|$(R2 $row.OperatingIncome)|$(R2 $row.Interest)|$(R2 $row.Tax)|$(R2 $row.NetIncome)|$(R2 $row.Sbc)|$(R2 $row.DAndA)|$(R2 $row.Capex)|$(R2 $row.WorkingCapitalInvestment)|$(R2 $row.NetInvestment)|$(R2 $row.NetBorrowing)|$(R2 $row.OwnerCash)|$(R2 $row.EndingWorkingCapital)|$(R2 $row.EndingNetPpe)|$(R2 $row.EndingInvestedCapital)|$(R2 $row.EndingDebt)|$(R2 $row.EndingOperatingEquity)|$(R2 $row.PvOwnerCash)"
    }
    $t = $result.Terminal
    "Terminal|Revenue=$(R2 $t.Revenue)|Op margin %=$(Pct $t.OperatingMargin)|NI=$(R2 $t.NetIncome)|D&A=$(R2 $t.DAndA)|Capex=$(R2 $t.Capex)|WC=$(R2 $t.WorkingCapitalInvestment)|Net investment=$(R2 $t.NetInvestment)|Net borrowing=$(R2 $t.NetBorrowing)|Owner cash=$(R2 $t.OwnerCash)"
    "Terminal returns|Reinvestment rate %=$(Pct $t.ReinvestmentRate)|RONIC g/reinvestment %=$(Pct $t.RonicFromRate)|RONIC balance-sheet %=$(Pct $t.RonicFromBalanceSheet)|Total terminal ROIC %=$(Pct $t.TotalRoic)"
    "Valuation|PV explicit=$(R2 $result.Valuation.PvFlows)|Terminal value=$(R2 $result.Valuation.TerminalValue)|PV terminal=$(R2 $result.Valuation.PvTerminal)|Excess assets=$excessAssets|Equity value=$(R2 $result.Valuation.EquityValue)|USD/ADS=$(R2 $result.Valuation.PerAdsUsd)|Unfloored USD/ADS=$(R2 $result.Valuation.UnflooredPerAdsUsd)"
    "Sensitivities|r-100bp USD/ADS=$(R2 $result.LowRate.PerAdsUsd)|r+100bp USD/ADS=$(R2 $result.HighRate.PerAdsUsd)|Year-5 ratios held in terminal USD/ADS=$(R2 $result.PreFadeValuation.PerAdsUsd)|Zero net borrowing USD/ADS=$(R2 $zeroBorrow.Valuation.PerAdsUsd)"
}

"`nPeriod-1 reconciliation"
"ID|Revenue|vs run rate %|Op margin %|vs normalized run-rate %|Capex|vs run rate %|D&A|vs run rate %|Tax rate %"
foreach ($entry in $results.Values) {
    $o = $entry.Outcome; $p1 = $entry.Main.Rows[0]
    $revenueDelta = ($p1.Revenue / $latestQuarterRevenueRunRate) - (D '1')
    $marginDelta = ($p1.OperatingMargin / $latestQuarterNormalizedOperatingMargin) - (D '1')
    $capexDelta = ($p1.Capex / $latestQuarterCapexRunRate) - (D '1')
    $daDelta = ($p1.DAndA / $latestQuarterDaRunRate) - (D '1')
    "$($o.Id)|$(R2 $p1.Revenue)|$(Pct $revenueDelta)|$(Pct $p1.OperatingMargin)|$(Pct $marginDelta)|$(R2 $p1.Capex)|$(Pct $capexDelta)|$(R2 $p1.DAndA)|$(Pct $daDelta)|$(Pct $taxRate)"
}

"`nOutcome summary"
"ID|Name|Probability|USD/ADS|Zero-borrow USD/ADS|r-100bp|r+100bp|Pre-fade ratios|Terminal owner cash|Terminal reinvestment %|RONIC g/reinvestment %|RONIC BS %|Total ROIC %"
foreach ($entry in $results.Values) {
    $o = $entry.Outcome; $m = $entry.Main; $z = $entry.ZeroBorrow
    "$($o.Id)|$($o.Name)|$($o.Probability)|$(R2 $m.Valuation.PerAdsUsd)|$(R2 $z.Valuation.PerAdsUsd)|$(R2 $m.LowRate.PerAdsUsd)|$(R2 $m.HighRate.PerAdsUsd)|$(R2 $m.PreFadeValuation.PerAdsUsd)|$(R2 $m.Terminal.OwnerCash)|$(Pct $m.Terminal.ReinvestmentRate)|$(Pct $m.Terminal.RonicFromRate)|$(Pct $m.Terminal.RonicFromBalanceSheet)|$(Pct $m.Terminal.TotalRoic)"
}
"Probability sum|$probabilitySum"
"Probability-weighted USD/ADS|$(R2 $weightedValue)"
"Probability-weighted zero-borrow USD/ADS|$(R2 $weightedZeroBorrowValue)"
"Probability-weighted r-100bp USD/ADS|$(R2 $weightedLowRateValue)"
"Probability-weighted r+100bp USD/ADS|$(R2 $weightedHighRateValue)"
"Probability-weighted Year-5-ratios USD/ADS|$(R2 $weightedPreFadeValue)"
if ($probabilitySum -ne (D '1')) { throw "Probabilities do not sum to one: $probabilitySum" }
