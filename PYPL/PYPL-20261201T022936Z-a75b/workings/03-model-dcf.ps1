$ErrorActionPreference = 'Stop'

# USD millions except per-share prices, basis points, rates and million shares.
# References: Treasury 11/30/26, Damodaran 11/01/26, PayPal Q3 2026 10-Q and earnings slides 9, 12–15.
$valuationDate = [datetime]'2026-11-30'
$treasury = 0.0493d
$erp = 0.0441d
$dilutedShares = 839.658298d
$probabilities = [ordered]@{ A = 0.30d; B = 0.35d; C = 0.10d; D = 0.20d; E = 0.04d; F = 0.01d }
$reported = @{
    Revenue9M = 25619d; Tpv9M = 1437541d; Tm9M = 11660d; Capex9M = 600d; Buybacks9M = 4553d
    BusinessCorporatePortfolio = 13337d; StrategicMarketable = 126d; StrategicPrivate = 1602d
    AccountsReceivable = 716d; OtherCurrentAssets = 1824d; AccountsPayable = 152d; OtherCurrentLiabilities = 4281d
    OtherLongAssets = 3461d; OtherLongLiabilities = 3310d; Ppe = 1705d; Intangibles = 154d; Goodwill = 10968d
    CustomerAssets = 38424d; CustomerLiabilities = 40924d; LoansForSale = 3687d; LoansForInvestment = 5618d
    CurrentDebt = 2533d; LongDebt = 10939d; FinanceLeaseCurrent = 5d; FinanceLeaseLong = 6d
    Assets = 81622d; Liabilities = 62139d; Equity = 19483d
    OctoberMaturity = 1250d; CashSbcAddback9M = 767d; AwardTaxWithholding9M = 238d
}
$minCash = 3500d
$trappedCash = 2000d
$marketableStrategicRecovery = 1.00d
$privateStrategicRecovery = 0.80d
$operatingCashYield = 0.03d
$memoSbcRatio = 0.0315d # Included in operating expenses; never added to forecast owner cash flow.
$decemberQ4Share = 0.36d
$decemberFiscalShare = 0.095d
$forecastTax = 0.205d
$historicalBenchmark = @{
    PayPalEbit=6065d; PayPalTax=1059d; PayPalPretax=6292d; PayPalCapital2024=31487d; PayPalCapital2025=31839d
    VisaEbit=28110d; VisaTaxRate=.16d; VisaCapital2025=63130d; VisaCapital2026=58537d
    HistoricalPretaxTtm=5704d; HistoricalCashTaxFY25=1099d; HistoricalCashTax9M26=420d; HistoricalCashTax9M25=1033d
}
$q4 = @{
    Tpv = @(137000d, 232000d, 138000d); TakeBp = @(320d, 137d, 20d); CostBp = @(98d, 121d, 10d)
    Float = 280d; Credit = 350d; Services = 250d; Loss = 390d
    Opex = @(460d, 570d, 850d, 520d, 90d); Da = 240d; WcInvestment = 120d; CreditInvestment = 180d
    Tax = 0.195d; InterestRate = 0.042d; FYCapex = 1000d; FYBuybacks = 6000d
}
$fy26Mix9M = @(0.276d, 0.450d, 0.274d)
$fy26Float9M = 844d
$fy26Ovas9M = 2575d
$fy26Credit9M = 1050d
$closePeriod = 2
$saleDiscountToPrecedent = 0.10d
$saleExpense = 450d
$worldpayEV = 24250d
$worldpayTaxAsset = 1550d
$worldpayOperatingIncome = 233.2d
$worldpayDA = 1627.8d
$distressPeriod = 3
$windDownCosts = 600d
$distressRecovery = @{
    CorporatePortfolio = .85d; Strategic = .40d; CustomerAssets = .99d; LoansForSale = .72d
    LoansForInvestment = .55d; AccountsReceivable = .65d; OtherCurrentAssets = .20d
    Ppe = .35d; Intangibles = .10d; OtherLongAssets = .15d; Goodwill = 0d
}
# Fiscal growth rates in percent. Channel order is branded online, PSP, P2P and other consumer.
# The three ratio points are FY2027, FY2031 and FY2036; interpolation is linear between points.
# Opex order: support, marketing, technology, G&A, other recurring including financing-sale and restructuring costs.
$cases = [ordered]@{
    A = @{
        G=.03d; R=.14d; WcFactor=1.00d
        Brand=3.5d,6d,7d,6.5d,5.5d,4.5d,4d,3.5d,3d,3d
        Psp=7.5d,7d,6.5d,6d,5d,4.5d,4d,3.5d,3d,3d
        Other=7d,7d,6.5d,5.5d,5d,4.5d,4d,3.5d,3d,3d
        Float=.5d,2d,3d,3.5d,4d,4d,3.5d,3d,3d,3d
        Loan=4d,5d,5d,4d,4d,3.5d,3.5d,3d,3d,3d
        Service=7d,7d,7d,6d,5d,4.5d,4d,3.5d,3d,3d
        Take1=318d,135d,21d; Take5=323d,132d,25d; Take10=319d,129d,24d
        Cost1=98d,120d,10.5d; Cost5=97d,116d,12d; Cost10=98d,114d,12d
        Op1=5.25d,7d,9.60d,5.80d,1.00d; Op5=4.55d,6.50d,8.50d,5.20d,.70d; Op10=4.60d,6.60d,8.70d,5.30d,.65d
        Loss=8d,7.7d,7.5d; CreditYieldFactor=1.01d,1.08d,1.10d
        Capex=2.95d,2.75d,2.65d; DA=2.8d,2.55d,2.45d; DebtRate=4.2d,4.65d,4.9d
    }
    B = @{
        G=.03d; R=.12d; WcFactor=1.05d
        Brand=1d,.5d,.8d,1.2d,1.5d,2d,2.2d,2.5d,2.5d,3d
        Psp=8.5d,9d,8.5d,7.6d,6.5d,5.5d,4.5d,4d,3.5d,3d
        Other=6d,6d,5.5d,5d,4.5d,4d,3.5d,3.2d,3d,3d
        Float=0d,1.5d,2d,2.5d,3d,3d,3d,3d,3d,3d
        Loan=1d,1d,1.5d,2d,2d,2d,2.5d,3d,3d,3d
        Service=12d,15d,16d,15d,13d,11d,9d,7d,5d,3d
        Take1=312d,135d,20d; Take5=295d,131d,23d; Take10=280d,128d,22d
        Cost1=98d,120d,10.5d; Cost5=95d,114d,11.5d; Cost10=94d,112d,11d
        Op1=5.25d,6.8d,9.7d,5.8d,1d; Op5=4.7d,6.3d,9d,5.15d,.70d; Op10=4.75d,6.3d,9.1d,5.15d,.65d
        Loss=7.9d,7.3d,7.2d; CreditYieldFactor=1.02d,1.08d,1.12d
        Capex=3.0d,2.75d,2.60d; DA=2.8d,2.55d,2.45d; DebtRate=4.2d,4.75d,5.0d
    }
    C = @{
        G=.03d; R=.115d; WcFactor=.95d
        Brand=1d,.5d,.8d,1.2d,1.5d,2d,2.5d,2.5d,3d,3d
        Psp=7.5d,6.5d,6d,5d,4.5d,4d,3.5d,3.3d,3d,3d
        Other=9d,10d,11d,10d,8.5d,7d,6d,5d,4d,3d
        Float=4d,5d,6d,6d,6d,5d,4d,3.5d,3d,3d
        Loan=8d,13d,13d,11d,9d,7d,5d,4d,3.5d,3d
        Service=8d,9d,10d,9d,8d,7d,6d,5d,4d,3d
        Take1=312d,135d,22d; Take5=295d,131d,31d; Take10=282d,127d,32d
        Cost1=98d,120d,11d; Cost5=96d,116d,15d; Cost10=95d,114d,15d
        Op1=5.3d,6.95d,9.8d,5.8d,1.05d; Op5=5d,6.75d,9.25d,5.25d,1.05d; Op10=5.05d,6.7d,9.35d,5.3d,.95d
        Loss=8.4d,9.4d,8.8d; CreditYieldFactor=1.02d,1.10d,1.12d
        Capex=3.1d,2.90d,2.70d; DA=2.8d,2.65d,2.50d; DebtRate=4.2d,4.90d,5.15d
    }
    D = @{
        G=.02d; R=0d; WcFactor=.85d
        Brand=0d,-2.5d,-3.5d,-2.5d,-1.5d,0d,.8d,1.5d,2d,2d
        Psp=7d,6d,5d,4.5d,3.8d,3.2d,2.8d,2.5d,2d,2d
        Other=6d,5d,4d,3.5d,3d,2.5d,2d,2d,2d,2d
        Float=-3d,-2d,0d,1d,1.5d,2d,2d,2d,2d,2d
        Loan=-2d,-5d,-7d,-5d,-2d,0d,1d,1.5d,2d,2d
        Service=2d,1d,1d,1d,1d,1.5d,1.5d,2d,2d,2d
        Take1=305d,134d,19d; Take5=275d,125d,18d; Take10=265d,120d,18d
        Cost1=99d,121d,11d; Cost5=96d,115d,10.5d; Cost10=95d,112d,10.5d
        Op1=5.35d,6.75d,9.50d,5.90d,1.10d; Op5=5.1d,6.25d,9d,5.5d,.9d; Op10=5.05d,6.15d,8.95d,5.45d,.8d
        Loss=8.5d,9d,8.5d; CreditYieldFactor=.98d,.95d,.95d
        Capex=2.8d,2.45d,2.35d; DA=2.8d,2.55d,2.35d; DebtRate=4.2d,5.35d,5.6d
    }
}

function Sum-Decimal([decimal[]]$Amounts) {
    $total = 0d
    foreach ($amount in $Amounts) { $total += $amount }
    $total
}
function Get-Discount([decimal]$Rate, [int]$Period) {
    $factor = 1d
    $annualFactor = 1d / (1d + $Rate)
    for ($i = 0; $i -lt $Period; $i++) { $factor *= $annualFactor }
    $factor
}
function Get-Fade([decimal]$Start, [decimal]$Middle, [decimal]$End, [int]$Period) {
    if ($Period -le 5) { return $Start + ($Middle - $Start) * ($Period - 1d) / 4d }
    $Middle + ($End - $Middle) * ($Period - 5d) / 5d
}
function Get-Pair([decimal]$Previous, [decimal]$Current, [decimal]$Share) {
    $Previous * $Share + $Current * (1d - $decemberFiscalShare)
}
function Assert-Near([decimal]$Left, [decimal]$Right, [string]$Label) {
    if ([math]::Abs([decimal]($Left - $Right)) -gt 0.00000001d) { throw "$Label failed: $Left vs $Right" }
}

Assert-Near (120d * (Get-Discount 0.20d 1)) 100d 'Known discounted cash flow'
Assert-Near (Sum-Decimal @($probabilities.Values)) 1d 'Probability sum'
$r = $treasury + $erp
$cashRequired = $minCash + $trappedCash
$reportedDebt = $reported.CurrentDebt + $reported.LongDebt + $reported.FinanceLeaseCurrent + $reported.FinanceLeaseLong
$reportedTradeWc = $reported.AccountsReceivable + $reported.OtherCurrentAssets - $reported.AccountsPayable - $reported.OtherCurrentLiabilities + $reported.FinanceLeaseCurrent
$reportedNetCredit = $reported.LoansForSale + $reported.LoansForInvestment + $reported.CustomerAssets - $reported.CustomerLiabilities
$reportedFixed = $reported.Ppe + $reported.Intangibles
$otherOperating = $reported.OtherLongAssets - $reported.OtherLongLiabilities + $reported.FinanceLeaseLong
$goodwillAndOther = $reported.Goodwill + $otherOperating
$reportedInvested = $cashRequired + $reportedTradeWc + $reportedNetCredit + $reportedFixed + $goodwillAndOther
Assert-Near $reportedInvested ($reported.Equity + $reportedDebt - ($reported.BusinessCorporatePortfolio - $cashRequired) - $reported.StrategicMarketable - $reported.StrategicPrivate) 'September capitalization'
$L = $reportedDebt / $reportedInvested
$totalStrategicFair = $reported.StrategicMarketable * $marketableStrategicRecovery + $reported.StrategicPrivate * $privateStrategicRecovery

$q4Transaction = 0d
$q4ProcessingCost = 0d
for ($channel = 0; $channel -lt 3; $channel++) {
    $q4Transaction += $q4.Tpv[$channel] * $q4.TakeBp[$channel] / 10000d
    $q4ProcessingCost += $q4.Tpv[$channel] * $q4.CostBp[$channel] / 10000d
}
$q4Revenue = $q4Transaction + $q4.Float + $q4.Credit + $q4.Services
$q4Margin = $q4Revenue - $q4ProcessingCost - $q4.Loss
$q4Opex = Sum-Decimal $q4.Opex
$q4Ebit = $q4Margin - $q4Opex
$q4Capex = $q4.FYCapex - $reported.Capex9M
$openingDebt = $reportedDebt - $reported.OctoberMaturity
$q4CoreNi = ($q4Ebit + $cashRequired * $operatingCashYield / 4d - $openingDebt * $q4.InterestRate / 4d) * (1d - $q4.Tax)
$preValShare = 1d - $decemberQ4Share
$preValOperatingCash = $preValShare * ($q4CoreNi + $q4.Da - $q4Capex - $q4.WcInvestment - $q4.CreditInvestment + ($reported.CashSbcAddback9M - $reported.AwardTaxWithholding9M) / 3d)
$preValRepurchases = $preValShare * ($q4.FYBuybacks - $reported.Buybacks9M)
$openingCorporatePortfolio = $reported.BusinessCorporatePortfolio - $reported.OctoberMaturity + $preValOperatingCash - $preValRepurchases
$excess = $openingCorporatePortfolio - $cashRequired + $totalStrategicFair
$openingTradeWc = $reportedTradeWc + $preValShare * $q4.WcInvestment
$openingCredit = $reportedNetCredit + $preValShare * $q4.CreditInvestment
$openingFixed = $reportedFixed + $preValShare * ($q4Capex - $q4.Da)
$openingInvested = $cashRequired + $openingTradeWc + $openingCredit + $openingFixed + $goodwillAndOther
$openingEquity = $openingInvested - $openingDebt
$fy26Revenue = $reported.Revenue9M + $q4Revenue
$fy26Credit = $reportedNetCredit + $q4.CreditInvestment
$fy26CreditRevenue = $fy26Credit9M + $q4.Credit
$fy26Services = $fy26Ovas9M - $fy26Credit9M - $fy26Float9M + $q4.Services
$worldpayMultiple = ($worldpayEV - $worldpayTaxAsset) / ($worldpayOperatingIncome + $worldpayDA)
$saleMultiple = $worldpayMultiple * (1d - $saleDiscountToPrecedent)
$fAssetProceeds = $reported.BusinessCorporatePortfolio * $distressRecovery.CorporatePortfolio +
    ($reported.StrategicMarketable + $reported.StrategicPrivate) * $distressRecovery.Strategic +
    $reported.CustomerAssets * $distressRecovery.CustomerAssets + $reported.LoansForSale * $distressRecovery.LoansForSale +
    $reported.LoansForInvestment * $distressRecovery.LoansForInvestment + $reported.AccountsReceivable * $distressRecovery.AccountsReceivable +
    $reported.OtherCurrentAssets * $distressRecovery.OtherCurrentAssets + $reported.Ppe * $distressRecovery.Ppe +
    $reported.Intangibles * $distressRecovery.Intangibles + $reported.OtherLongAssets * $distressRecovery.OtherLongAssets +
    $reported.Goodwill * $distressRecovery.Goodwill
$fRawRecovery = $fAssetProceeds - $reported.Liabilities - $windDownCosts

function Get-FiscalForecast($Case) {
    $volume = @(for ($k = 0; $k -lt 3; $k++) { $reported.Tpv9M * $fy26Mix9M[$k] + $q4.Tpv[$k] })
    $floatRevenue = $fy26Float9M + $q4.Float
    $services = $fy26Services
    $netCredit = $fy26Credit
    for ($y = 1; $y -le 10; $y++) {
        $j = $y - 1
        $growth = @($Case.Brand[$j], $Case.Psp[$j], $Case.Other[$j])
        $volume = @(for ($k = 0; $k -lt 3; $k++) { $volume[$k] * (1d + $growth[$k] / 100d) })
        $channelRevenue = @(
            for ($k = 0; $k -lt 3; $k++) {
                $volume[$k] * (Get-Fade $Case.Take1[$k] $Case.Take5[$k] $Case.Take10[$k] $y) / 10000d
            }
        )
        $channelCost = @(
            for ($k = 0; $k -lt 3; $k++) {
                $volume[$k] * (Get-Fade $Case.Cost1[$k] $Case.Cost5[$k] $Case.Cost10[$k] $y) / 10000d
            }
        )
        $floatRevenue *= 1d + $Case.Float[$j] / 100d
        $services *= 1d + $Case.Service[$j] / 100d
        $priorCredit = $netCredit
        $netCredit *= 1d + $Case.Loan[$j] / 100d
        $creditIncome = $fy26CreditRevenue * ($priorCredit + $netCredit) / (2d * $fy26Credit) *
            (Get-Fade $Case.CreditYieldFactor[0] $Case.CreditYieldFactor[1] $Case.CreditYieldFactor[2] $y)
        $revenue = (Sum-Decimal $channelRevenue) + $floatRevenue + $services + $creditIncome
        $expense = @(for ($k = 0; $k -lt 5; $k++) { $revenue * (Get-Fade $Case.Op1[$k] $Case.Op5[$k] $Case.Op10[$k] $y) / 100d })
        [pscustomobject]@{
            Volume=$volume; ChannelRevenue=$channelRevenue; ChannelCost=$channelCost; Float=$floatRevenue; Services=$services
            CreditIncome=$creditIncome; NetCredit=$netCredit; Opex=$expense; Revenue=$revenue
            Loss=(Sum-Decimal $volume) * (Get-Fade $Case.Loss[0] $Case.Loss[1] $Case.Loss[2] $y) / 10000d
            DA=$revenue * (Get-Fade $Case.DA[0] $Case.DA[1] $Case.DA[2] $y) / 100d
            Capex=$revenue * (Get-Fade $Case.Capex[0] $Case.Capex[1] $Case.Capex[2] $y) / 100d
        }
    }
}
$stub = [pscustomobject]@{
    Volume=$q4.Tpv; ChannelRevenue=@(for ($k=0; $k -lt 3; $k++) { $q4.Tpv[$k] * $q4.TakeBp[$k] / 10000d })
    ChannelCost=@(for ($k=0; $k -lt 3; $k++) { $q4.Tpv[$k] * $q4.CostBp[$k] / 10000d })
    Float=$q4.Float; Services=$q4.Services; CreditIncome=$q4.Credit; NetCredit=$fy26Credit; Opex=$q4.Opex
    Revenue=$q4Revenue; Loss=$q4.Loss; DA=$q4.Da; Capex=$q4Capex
}

function Get-OperatingValue($Case, [decimal]$DiscountRate, [bool]$NoNewDebt, [bool]$HoldRatios) {
    $fiscal = @(Get-FiscalForecast $Case)
    $previous = $stub
    $cash = $cashRequired
    $tradeWc = $openingTradeWc
    $credit = $openingCredit
    $fixed = $openingFixed
    $invested = $openingInvested
    $debt = $openingDebt
    $equity = $openingEquity
    $pv = 0d
    $oldRevenue = $fy26Revenue
    $rows = @(
        for ($y = 1; $y -le 10; $y++) {
            $current = $fiscal[$y - 1]
            $weight = $decemberFiscalShare
            $yearTax = $forecastTax
            if ($y -eq 1) {
                $weight = $decemberQ4Share
                $yearTax = (11d * $forecastTax + $q4.Tax) / 12d
            }
            $volume = @(for ($k=0; $k -lt 3; $k++) { Get-Pair $previous.Volume[$k] $current.Volume[$k] $weight })
            $sales = @(for ($k=0; $k -lt 3; $k++) { Get-Pair $previous.ChannelRevenue[$k] $current.ChannelRevenue[$k] $weight })
            $cost = @(for ($k=0; $k -lt 3; $k++) { Get-Pair $previous.ChannelCost[$k] $current.ChannelCost[$k] $weight })
            $operatingExpenses = @(for ($k=0; $k -lt 5; $k++) { Get-Pair $previous.Opex[$k] $current.Opex[$k] $weight })
            $float = Get-Pair $previous.Float $current.Float $weight
            $creditIncome = Get-Pair $previous.CreditIncome $current.CreditIncome $weight
            $otherServices = Get-Pair $previous.Services $current.Services $weight
            $revenue = (Sum-Decimal $sales) + $float + $creditIncome + $otherServices
            $loss = Get-Pair $previous.Loss $current.Loss $weight
            $gross = $revenue - (Sum-Decimal $cost) - $loss
            $opex = Sum-Decimal $operatingExpenses
            $ebit = $gross - $opex
            $capex = Get-Pair $previous.Capex $current.Capex $weight
            $da = Get-Pair $previous.DA $current.DA $weight
            $yearEndCash = $cashRequired * $revenue / $fy26Revenue
            $wcFactor = Get-Fade 1d ((1d + $Case.WcFactor) / 2d) $Case.WcFactor $y
            $yearEndTradeWc = $openingTradeWc * $wcFactor * $revenue / $fy26Revenue
            $yearEndCredit = $previous.NetCredit * $decemberFiscalShare + $current.NetCredit * (1d - $decemberFiscalShare)
            if ($HoldRatios -and $y -gt 5) {
                $ebit = $revenue * $preFadeMargin
                $opex = $gross - $ebit
                $capex = $revenue * $preFadeCapex
                $da = $revenue * $preFadeDa
                $yearEndTradeWc = $revenue * $preFadeTradeWc
                $yearEndCash = $revenue * $preFadeCash
            }
            if ($y -eq 5) {
                $preFadeMargin = $ebit / $revenue
                $preFadeCapex = $capex / $revenue
                $preFadeDa = $da / $revenue
                $preFadeTradeWc = $yearEndTradeWc / $revenue
                $preFadeCash = $yearEndCash / $revenue
            }
            $debtRate = (Get-Fade $Case.DebtRate[0] $Case.DebtRate[1] $Case.DebtRate[2] $y) / 100d
            $interest = $debt * $debtRate
            $operatingInterest = $cash * $operatingCashYield
            $pretax = $ebit + $operatingInterest - $interest
            $tax = $pretax * $yearTax
            $ni = $pretax - $tax
            $wcInvestment = $yearEndCash + $yearEndTradeWc - $cash - $tradeWc
            $creditInvestment = $yearEndCredit - $credit
            $netInvestment = $capex - $da + $wcInvestment + $creditInvestment
            $borrow = 0d
            if (!$NoNewDebt) { $borrow = $L * $netInvestment }
            $fcfe = $ni - $netInvestment + $borrow
            $yearEndFixed = $fixed + $capex - $da
            $yearEndInvested = $yearEndCash + $yearEndTradeWc + $yearEndCredit + $yearEndFixed + $goodwillAndOther
            $yearEndDebt = $debt + $borrow
            $yearEndEquity = $equity + $ni - $fcfe
            Assert-Near $yearEndInvested ($invested + $netInvestment) "Year $y operating roll"
            Assert-Near $yearEndInvested ($yearEndDebt + $yearEndEquity) "Year $y balance sheet"
            if ($yearEndFixed -lt 0d -or $yearEndDebt -lt 0d) { throw "Negative fixed capital or debt in year $y" }
            $pvThis = $fcfe * (Get-Discount $DiscountRate $y)
            $pv += $pvThis
            [pscustomobject]@{
                Y=$y; Date=$valuationDate.AddYears($y); Tpv=$volume; Sales=$sales; Float=$float; CreditIncome=$creditIncome
                OtherServices=$otherServices; Revenue=$revenue; Growth=$revenue / $oldRevenue - 1d
                DirectCosts=$cost; Loss=$loss; Gross=$gross; Overhead=$operatingExpenses; Opex=$opex; Ebit=$ebit
                Margin=$ebit / $revenue; Interest=$interest; CashInterest=$operatingInterest; DebtRate=$debtRate; Tax=$tax; Ni=$ni
                SbcMemo=$revenue * $memoSbcRatio
                DA=$da; Capex=$capex; WcInvestment=$wcInvestment; OtherReinvestment=$creditInvestment
                NetInvestment=$netInvestment; Borrow=$borrow; Fcfe=$fcfe; Pv=$pvThis
                Cash=$yearEndCash; TradeWc=$yearEndTradeWc; Credit=$yearEndCredit; Fixed=$yearEndFixed
                GoodwillAndOther=$goodwillAndOther; Invested=$yearEndInvested; Debt=$yearEndDebt; Equity=$yearEndEquity
            }
            $previous = $current
            $cash = $yearEndCash
            $tradeWc = $yearEndTradeWc
            $credit = $yearEndCredit
            $fixed = $yearEndFixed
            $invested = $yearEndInvested
            $debt = $yearEndDebt
            $equity = $yearEndEquity
            $oldRevenue = $revenue
        }
    )
    $last = $rows[-1]
    $g = $Case.G
    $return = $Case.R
    if ($return -eq 0d) { $return = $DiscountRate }
    if ($g -ge $DiscountRate -or [math]::Abs([decimal]($last.Growth - $g)) -gt .02d) { throw 'Terminal growth check failed' }
    $terminalRevenue = $last.Revenue * (1d + $g)
    $terminalEbit = $last.Margin * $terminalRevenue
    $terminalDa = $last.DA * (1d + $g)
    $terminalCapex = $last.Capex * (1d + $g)
    $terminalWc = ($last.Cash + $last.TradeWc) * $g
    $terminalNopat = $terminalEbit * (1d - $forecastTax)
    $terminalInterest = $last.Debt * $last.DebtRate
    $terminalCashInterest = $last.Cash * $operatingCashYield
    $terminalNi = ($terminalEbit + $terminalCashInterest - $terminalInterest) * (1d - $forecastTax)
    $terminalInvestment = $g / $return * $terminalNopat
    $terminalOther = $terminalInvestment - ($terminalCapex - $terminalDa + $terminalWc)
    $terminalBorrow = 0d
    if (!$NoNewDebt) { $terminalBorrow = $L * $terminalInvestment }
    $terminalCf = $terminalNi - $terminalInvestment + $terminalBorrow
    $terminalValue = $terminalCf / ($DiscountRate - $g)
    $pvOfTerminal = $terminalValue * (Get-Discount $DiscountRate 10)
    $raw = ($pv + $pvOfTerminal + $excess) / $dilutedShares
    [pscustomobject]@{
        Rows=$rows; G=$g; R=$return; Pv=$pv; Margin=$last.Margin; ReinvestShare=$g / $return
        TerminalRevenue=$terminalRevenue; TerminalEbit=$terminalEbit; TerminalDa=$terminalDa; TerminalCapex=$terminalCapex
        TerminalWc=$terminalWc; TerminalNopat=$terminalNopat; TerminalInterest=$terminalInterest; TerminalCashInterest=$terminalCashInterest
        TerminalNi=$terminalNi; TerminalOther=$terminalOther; TerminalReinvestment=$terminalInvestment; TerminalBorrow=$terminalBorrow
        TerminalCf=$terminalCf; TerminalValue=$terminalValue; PvTerminal=$pvOfTerminal; Raw=$raw; Value=[math]::Max(0d,$raw)
    }
}

function Get-SaleValue([decimal]$DiscountRate, [bool]$NoNewDebt) {
    $interim = (Get-OperatingValue $cases.B $DiscountRate $NoNewDebt $false).Rows | Select-Object -First $closePeriod
    $closing = $interim[-1]
    $closingEbitda = $closing.Ebit + $closing.DA
    $ev = $saleMultiple * $closingEbitda
    $closingEquity = $ev - $closing.Debt - $saleExpense
    $pvInterim = Sum-Decimal @($interim.Pv)
    $pvDeal = $closingEquity * (Get-Discount $DiscountRate $closePeriod)
    $raw = ($pvInterim + $pvDeal + $excess) / $dilutedShares
    [pscustomobject]@{
        Days=$closing.Date; ClosingDebt=$closing.Debt; EBITDA=$closingEbitda; EV=$ev; Equity=$closingEquity
        Rows=$interim; PvInterim=$pvInterim; PvDeal=$pvDeal; Raw=$raw; Value=[math]::Max(0d,$raw)
    }
}

function Get-DistressValue([decimal]$DiscountRate) {
    $raw = $fRawRecovery * (Get-Discount $DiscountRate $distressPeriod) / $dilutedShares
    [pscustomobject]@{ Raw=$raw; Value=[math]::Max(0d,$raw) }
}

# Full-precision outputs for reuse. Format-Table has no role in the calculations.
$opening = [pscustomobject]@{
    R=$r; DebtShare=$L; Shares=$dilutedShares; Excess=$excess; ReportedDebt=$reportedDebt; ReportedInvested=$reportedInvested
    ReportedTradeWc=$reportedTradeWc; ReportedNetCredit=$reportedNetCredit; OtherOp=$otherOperating
    Q4Revenue=$q4Revenue; Q4TM=$q4Margin; Q4EBIT=$q4Ebit; Q4NI=$q4CoreNi; Q4Capex=$q4Capex
    FY26Revenue=$fy26Revenue; FY26TM=$reported.Tm9M + $q4Margin; FY26CreditRevenue=$fy26CreditRevenue; FY26Services=$fy26Services
    PreValCash=$preValOperatingCash; PreValRepurchases=$preValRepurchases; OpeningCorpPortfolio=$openingCorporatePortfolio
    OpeningCash=$cashRequired; OpeningTradeWc=$openingTradeWc; OpeningCredit=$openingCredit; OpeningFixed=$openingFixed
    GoodwillAndOther=$goodwillAndOther; OpeningInvested=$openingInvested; OpeningDebt=$openingDebt; OpeningEquity=$openingEquity
    StrategicFair=$totalStrategicFair; WorldpayMultiple=$worldpayMultiple; SaleMultiple=$saleMultiple
    DistressAssets=$fAssetProceeds; DistressClaims=$reported.Liabilities; DistressWindDown=$windDownCosts; DistressRawRecovery=$fRawRecovery
    PayPalFY2025GrossBookRoc=$historicalBenchmark.PayPalEbit * (1d - $historicalBenchmark.PayPalTax / $historicalBenchmark.PayPalPretax) /
        (($historicalBenchmark.PayPalCapital2024 + $historicalBenchmark.PayPalCapital2025) / 2d)
    VisaFY2026GrossBookRoc=$historicalBenchmark.VisaEbit * (1d - $historicalBenchmark.VisaTaxRate) /
        (($historicalBenchmark.VisaCapital2025 + $historicalBenchmark.VisaCapital2026) / 2d)
    TrailingCashTaxRate=($historicalBenchmark.HistoricalCashTaxFY25 + $historicalBenchmark.HistoricalCashTax9M26 - $historicalBenchmark.HistoricalCashTax9M25) / $historicalBenchmark.HistoricalPretaxTtm
}
$result = [ordered]@{}
$sensitivity = [ordered]@{}
foreach ($id in $cases.Keys) {
    $case = $cases[$id]
    $result[$id] = Get-OperatingValue $case $r $false $false
    $sensitivity[$id] = [pscustomobject]@{
        Lower=(Get-OperatingValue $case ($r - .01d) $false $false).Value
        Higher=(Get-OperatingValue $case ($r + .01d) $false $false).Value
        NoBorrow=(Get-OperatingValue $case $r $true $false).Value
        HoldRatios=(Get-OperatingValue $case $r $false $true).Value
    }
}
$result['E'] = Get-SaleValue $r $false
$result['F'] = Get-DistressValue $r
$sensitivity['E'] = [pscustomobject]@{
    Lower=(Get-SaleValue ($r - .01d) $false).Value; Higher=(Get-SaleValue ($r + .01d) $false).Value
    NoBorrow=(Get-SaleValue $r $true).Value; HoldRatios=$null
}
$sensitivity['F'] = [pscustomobject]@{
    Lower=(Get-DistressValue ($r - .01d)).Value; Higher=(Get-DistressValue ($r + .01d)).Value; NoBorrow=$null; HoldRatios=$null
}
$weighted = Sum-Decimal @(foreach ($id in $result.Keys) { $probabilities[$id] * $result[$id].Value })
$cTerminalYear = $result.C.Rows[-1]
$bTerminalYear = $result.B.Rows[-1]
$consumerGrossDifference = $cTerminalYear.Sales[2] - $cTerminalYear.DirectCosts[2] + $cTerminalYear.CreditIncome + $cTerminalYear.Float - $cTerminalYear.Loss -
    ($bTerminalYear.Sales[2] - $bTerminalYear.DirectCosts[2] + $bTerminalYear.CreditIncome + $bTerminalYear.Float - $bTerminalYear.Loss)
$peakLeverage = [ordered]@{}
foreach ($id in $cases.Keys) {
    $peakLeverage[$id] = 0d
    foreach ($row in $result[$id].Rows) {
        $peakLeverage[$id] = [math]::Max($peakLeverage[$id], $row.Debt / ($row.Ebit + $row.DA))
    }
}

[pscustomobject]@{
    Opening=$opening; Outcomes=$result; Sensitivities=$sensitivity; Weighted=$weighted; PeakSimpleLeverage=$peakLeverage
    Year10IncrementalConsumerGrossInC=$consumerGrossDifference
} | ConvertTo-Json -Depth 9
