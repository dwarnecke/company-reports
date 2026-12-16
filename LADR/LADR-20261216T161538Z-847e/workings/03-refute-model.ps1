param(
    [ValidateSet('Base','RDown','RUp','NoBorrow','PreFade')][string]$Mode = 'Base',
    [string]$Assumption = '',
    [decimal]$Value,
    [switch]$Screen,
    [switch]$Schedules,
    [ValidateSet('None','Property','All')][string]$Corrections = 'All'
)
$ErrorActionPreference = 'Stop'

# USD millions unless otherwise marked. 2026-12-15 Treasury and 2026-12-01 Damodaran.
$Treasury = .0484d
$ERP = .0462d
$Shares = 125.992003d
$Excess = 0d
$DeclaredDividendPerShare = .23d
$Date = [datetime]'2026-12-16'
$BaseG = .03d
$Filed = @{
    Cash=41.776d; Restricted=21.432d; Loan=2907.960d; Conduit=26.847d; Securities=2276.280d
    Property=658.607d; Venture=40.606d; OtherAsset=71.170d; OtherOperatingLiability=206.185d
    DividendPayable=31.447d; Unsettled=109.981d; LoanRepo=107.508d; SecRepo=874.839d
    PropertyDebt=374.677d; Corporate=2989.414d; Common=1463.135d; NCI=-2.527d; Total=6044.678d
    CorporateFace=3003.904d; PropertyDebtFace=373.511d
}
$Stub = @{ LoanChange=75d; SecChange=-30d; SecRepoChange=48d; CashEarnings=11d }
$Probabilities = [ordered]@{ A=.55d; B=.20d; C=.20d; D=.05d }
$Defaults = [ordered]@{
    LoanYield=0d; FundingCost=0d; SecuritiesYield=0d; LoanProduction=1d; CreditLoss=1d
    Overhead=1d; PropertyRent=1d; PropertyCost=0d; Maintenance=1d; AssetDebt=1d
    WorkingCapital=1d; ExitGain=.18d; TRSTax=.26d; G=$BaseG; DefaultLoanRecovery=.70d
}
# Each range uses a concrete driver, with evidence in the accompanying assumptions and ranking file.
$Ranges = [ordered]@{
    LoanYield = @(-.0045d,.0040d)
    FundingCost = @(-.0035d,.0065d)
    SecuritiesYield = @(-.0050d,.0035d)
    LoanProduction = @(.88d,1.12d)
    CreditLoss = @(.60d,1.70d)
    Overhead = @(.89d,1.14d)
    PropertyRent = @(.93d,1.05d)
    PropertyCost = @(-.045d,.055d)
    Maintenance = @(.65d,1.45d)
    AssetDebt = @(.78d,1.20d)
    WorkingCapital = @(.50d,1.60d)
    ExitGain = @(.05d,.34d)
    TRSTax = @(.21d,.30d)
    G = @(.022d,.038d)
    DefaultLoanRecovery = @(.60d,.80d)
}
# Column definitions for the ten case rows follow. Closing loan is an originator capacity anchor.
# Loan pay, yield and losses are percentages of opening/average net loan. ABS yield is on average carrying value.
# Property capacity is millions of square feet, including the tenant-paid net-lease space.
# Period 1 run rates are used from Jan 1 to Dec 16, 2027. The 15-day 2026 stub has its own inputs.
$Columns = 'LoanAnchor','LoanPay','LoanYield','LoanLoss','SecEnd','SecYield','ConduitSales','NetArea','OtherArea','OtherOccupancy','RentIndex','OtherCost','CashPay','SBC','GNA','PropertyBuy','PropertySell','Foreclosure','CoverageWC','CorpRate','LoanPledge','SecPledge','PropertyPledge','TRSIncome'
$Plan = @{
    A = @(
        '3400 30 7.25 .32 2100 5.35 100 2.60 2.53 .94 1.025 .60 39 22 20 34 15 12 0 5.66 .042 .41 .56 16'
        '3700 32 7.10 .37 2010 5.20 120 2.62 2.54 .94 1.050 .60 41 22 21 32 15 12 0 5.61 .056 .41 .56 16'
        '3390 25 6.90 .70 2040 5.00 55 2.62 2.54 .91 1.061 .64 39 21 22 12 17 28 18 5.76 .071 .40 .54 15'
        '3150 22 6.85 1.05 2150 4.85 50 2.59 2.49 .88 1.065 .67 37 20 22 11 17 34 26 5.91 .068 .37 .53 14'
        '3610 31 7.00 .65 2100 4.95 105 2.59 2.48 .90 1.082 .64 40 21 23 26 19 19 13 5.73 .064 .40 .54 16'
        '3880 32 7.10 .45 1940 5.02 135 2.59 2.48 .92 1.108 .60 42 22 24 39 19 11 4 5.52 .063 .41 .55 17'
        '4080 33 7.06 .40 1870 5.00 138 2.57 2.46 .93 1.134 .59 43 22 24 43 19 9 0 5.42 .063 .41 .55 18'
        '4270 33 7.02 .42 1800 4.98 140 2.55 2.44 .93 1.161 .60 44 22 25 45 20 8 0 5.35 .064 .41 .55 18'
        '4450 34 6.98 .45 1750 4.96 143 2.53 2.42 .93 1.188 .61 45 23 25 47 20 8 0 5.30 .064 .41 .55 19'
        '4620 34 6.95 .48 1730 4.95 145 2.51 2.40 .93 1.215 .62 46 23 26 49 21 8 0 5.28 .064 .41 .55 19'
    )
    B = @(
        '3650 30 7.35 .32 1960 5.35 145 2.60 2.53 .94 1.025 .60 40 22 20 34 15 12 0 5.62 .052 .43 .56 16'
        '4250 34 7.35 .38 1730 5.20 200 2.62 2.54 .94 1.050 .60 43 23 22 34 17 12 0 5.56 .076 .44 .56 17'
        '4140 27 7.15 .69 1690 5.00 95 2.62 2.54 .91 1.061 .64 41 22 23 14 18 28 19 5.65 .090 .42 .55 16'
        '4100 25 7.10 .96 1660 4.85 95 2.61 2.50 .89 1.065 .66 41 22 24 13 18 32 29 5.73 .093 .40 .54 16'
        '4840 34 7.25 .60 1530 4.95 195 2.61 2.50 .91 1.084 .63 45 24 25 29 20 20 13 5.59 .093 .43 .55 18'
        '5470 35 7.32 .43 1410 5.02 238 2.61 2.50 .93 1.110 .59 48 25 26 40 20 13 5 5.44 .094 .44 .55 20'
        '6040 35 7.26 .38 1330 5.00 254 2.59 2.48 .94 1.137 .58 51 26 27 44 21 10 0 5.35 .094 .44 .55 21'
        '6510 36 7.20 .40 1280 4.98 267 2.57 2.46 .94 1.164 .59 54 27 28 47 22 9 0 5.29 .094 .44 .55 22'
        '6850 36 7.14 .43 1250 4.96 279 2.55 2.44 .94 1.192 .60 56 28 29 49 23 9 0 5.24 .094 .44 .55 22'
        '7130 36 7.08 .45 1240 4.95 287 2.53 2.42 .94 1.220 .61 58 29 30 51 23 9 0 5.22 .094 .44 .55 23'
    )
    C = @(
        '2700 32 7.10 .65 1960 5.35 60 2.52 2.48 .92 1.020 .63 38 21 20 17 39 24 7 5.89 .05 .47 .56 15'
        '2400 31 6.90 .88 1760 5.20 50 2.41 2.37 .90 1.038 .66 35 20 20 12 41 32 15 6.24 .07 .48 .56 14'
        '2060 27 6.70 1.32 1640 5.00 35 2.30 2.27 .87 1.047 .70 33 18 20 10 38 40 27 6.75 .08 .46 .54 12'
        '1780 23 6.65 1.75 1640 4.85 30 2.21 2.20 .84 1.050 .73 32 17 20 8 35 40 39 7.12 .08 .44 .53 10'
        '1890 28 6.85 1.03 1740 4.95 42 2.17 2.16 .88 1.063 .68 32 17 20 11 29 26 23 6.88 .08 .44 .53 11'
        '1970 29 6.97 .71 1820 5.02 50 2.14 2.14 .89 1.087 .65 32 17 20 14 24 18 13 6.60 .076 .43 .53 12'
        '2050 30 6.95 .60 1880 5.00 55 2.11 2.10 .90 1.112 .64 33 17 20 22 20 13 6 6.39 .072 .43 .53 13'
        '2140 30 6.92 .57 1920 4.98 58 2.09 2.06 .91 1.138 .64 34 18 21 25 19 10 2 6.24 .070 .43 .53 13'
        '2220 31 6.89 .54 1960 4.96 60 2.07 2.02 .91 1.165 .64 35 18 21 29 18 9 0 6.10 .068 .43 .53 14'
        '2300 31 6.86 .53 2000 4.95 62 2.05 2.00 .91 1.193 .64 36 18 22 31 18 9 0 6.02 .066 .43 .53 14'
    )
}
$Short2026 = '2997 30 7.35 .36 2241.280 5.45 45 2.615 2.531 .94 1.00 .62 42 23 20 29 14 10 0 5.34 .036 .410 .56 16'
$Maint = .0145d
$PropertyDA = .049d
$ConduitMargin = .018d
$OrdinaryLoanFee = .0018d
$SecCreditLoss = .0007d
$OriginationCost = .0027d
$LoanServiceCost = .0014d
$SecDirectCost = .0008d
$NetLeaseCost = .12d
$NetRentPerFt = 15d
$OtherRentPerFt = 25.5d
$OccupancyChange = 0d
$OtherCostChange = 0d
$ExternalConduitScale = @{ A=1d; B=1d; C=1d }
$ShortConduitOverride = $null
if ($Corrections -ne 'None') {
    # Q3 Supplement S-13 in-place NOI and stated normal occupancy, with Q3 GAAP cost.
    $netGross = 30.1d / (1d - $NetLeaseCost)
    $diversifiedGross = (30.1d + 29.0d + 4d * 14.748d) - $netGross
    $NetRentPerFt = $netGross / 2.614829d
    $OtherRentPerFt = $diversifiedGross / (2.530614d * .80d)
    $OccupancyChange = .80d - .94d
    $OtherCostChange = (1d - 29.0d / $diversifiedGross) - .62d
}
if ($Corrections -eq 'All') {
    # 10-Q Note 3 and 2025 10-K held-for-sale sales, excluding own-property financing.
    $ShortConduitOverride = 26.231d
    $ExternalConduitScale.A = ((26.231d + 66.847d) / 2d) / 100d
    $ExternalConduitScale.B = 66.847d / 145d
    $ExternalConduitScale.C = 26.231d / 60d
}
$MinCashGrowth = .025d
$TaxShieldFirstYear = .15d
$Default = @{ Period=3; SecRecovery=.87d; PropertyRecovery=.62d; VentureRecovery=.35d; OtherRecovery=.35d; Costs=145d }
$RefinancingUpdate2027 = .0010d
$SecuritiesUpdate2027 = .0015d
$RunoffDebtShareLimit = .49d
$RunoffPaydownFraction = .90d
$RunoffSaleDiscount = .25d
$PropertyDebtRates = .0627d,.0618d,.0609d,.0600d,.0595d,.0590d,.0590d,.0590d,.0590d,.0590d
$CycleOriginations = 95,100,70,48,63,76,88,97,103,106
$CycleRealPrices = 98,100,91,82,77,81,87,93,97,100

function Confirm-Close([decimal]$A,[decimal]$B,[string]$Description) {
    if ([math]::Abs([decimal]($A - $B)) -gt .00000001d) { throw "$Description does not reconcile: $A vs $B" }
}
Confirm-Close (100d / (1.10d * 1.10d)) 82.64462809917355371900826446d 'Known two-period PV'
Confirm-Close (41.776d + 21.432d) 63.208d 'Cash check'
$latestAssetDebt = $Filed.LoanRepo + $Filed.SecRepo + $Filed.PropertyDebt
$latestCapital = $Filed.Corporate + $Filed.Common + $Filed.NCI
$L = $Filed.Corporate / $latestCapital
Confirm-Close ($Filed.Total - $latestAssetDebt - $Filed.OtherOperatingLiability - $Filed.DividendPayable) $latestCapital 'Filed invested capital'

$opening = @{
    Cash=$Filed.Cash; Restricted=$Filed.Restricted; Loan=$Filed.Loan + $Stub.LoanChange
    Conduit=$Filed.Conduit; Securities=$Filed.Securities + $Stub.SecChange; Property=$Filed.Property; Venture=$Filed.Venture
    LoanRepo=$Filed.LoanRepo; SecRepo=$Filed.SecRepo + $Stub.SecRepoChange; PropertyDebt=$Filed.PropertyDebt
    OtherLiab=$Filed.OtherOperatingLiability - $Filed.Unsettled; WC=$Filed.OtherAsset - ($Filed.OtherOperatingLiability - $Filed.Unsettled)
    Corporate=$Filed.Corporate + $Filed.DividendPayable + $Filed.Unsettled + $Stub.LoanChange + $Stub.SecChange - $Stub.SecRepoChange - $Stub.CashEarnings
    TotalEquity=$Filed.Common + $Filed.NCI + $Stub.CashEarnings
}

function New-PlanRow([string]$Row) {
    $values = $Row.Split(' ')
    if ($values.Count -ne $Columns.Count) { throw "Incorrect plan column count in $Row" }
    $result = @{}
    for ($col=0; $col -lt $Columns.Count; $col++) { $result[$Columns[$col]] = [decimal]$values[$col] }
    return $result
}

function Get-Capital($State) {
    return ($State.Cash + $State.Restricted + $State.Loan + $State.Conduit + $State.Securities + $State.Property + $State.Venture + $State.WC - $State.LoanRepo - $State.SecRepo - $State.PropertyDebt)
}
Confirm-Close (Get-Capital $opening) ($opening.Corporate + $opening.TotalEquity) 'Valuation-day invested capital'

function Get-ForecastSlice($Start,$InputRow,$Inputs,[decimal]$Fraction,[decimal]$DebtOpening,[decimal]$BaseAnchorOpening,[int]$Period,[string]$Outcome,[string]$RunMode,$Frozen) {
    $forecast = @{}
    # Reverse the baseline balance anchors into compatible originations using separate payoff,
    # loss and foreclosure assumptions, then roll actual scenario production and credit into loans.
    $baseAverage = ($BaseAnchorOpening + $InputRow.LoanAnchor) / 2d
    $fundings = $InputRow.LoanAnchor - $BaseAnchorOpening + $BaseAnchorOpening * $InputRow.LoanPay / 100d * $Fraction + $baseAverage * $InputRow.LoanLoss / 100d * $Fraction + $InputRow.Foreclosure * $Fraction
    if ($Period -ge 2) { $fundings *= $Inputs.LoanProduction }
    $payoffs = $Start.Loan * $InputRow.LoanPay / 100d * $Fraction
    $foreclosure = $InputRow.Foreclosure * $Fraction
    $loanLossRate = $InputRow.LoanLoss / 100d * $Fraction * $Inputs.CreditLoss
    $forecast.Loan = ($Start.Loan + $fundings - $payoffs - $foreclosure - $Start.Loan * $loanLossRate / 2d) / (1d + $loanLossRate / 2d)
    $averageLoans = ($Start.Loan + $forecast.Loan) / 2d
    $loanLoss = $averageLoans * $loanLossRate
    $forecast.Securities = $InputRow.SecEnd
    $averageSec = ($Start.Securities + $forecast.Securities) / 2d
    $secLoss = $averageSec * $SecCreditLoss * $Fraction
    $conduitSales = $InputRow.ConduitSales * $Fraction
    $forecast.Conduit = $Start.Conduit + (($InputRow.ConduitSales / 6d + 10d) - $Start.Conduit) * $Fraction
    $loanInterest = $averageLoans * ($InputRow.LoanYield / 100d + $Inputs.LoanYield) * $Fraction
    $loanFees = $averageLoans * $OrdinaryLoanFee * $Fraction + $conduitSales * $ConduitMargin + ($Start.Conduit + $forecast.Conduit) / 2d * .048d * $Fraction
    $secIncome = $averageSec * ($InputRow.SecYield / 100d + $Inputs.SecuritiesYield) * $Fraction
    $netRent = $InputRow.NetArea * $NetRentPerFt * $InputRow.RentIndex * $Inputs.PropertyRent * $Fraction
    $otherRent = $InputRow.OtherArea * ($InputRow.OtherOccupancy + $OccupancyChange) * $OtherRentPerFt * $InputRow.RentIndex * $Inputs.PropertyRent * $Fraction
    $rents = $netRent + $otherRent
    $propertyCost = $netRent * $NetLeaseCost + $otherRent * ($InputRow.OtherCost + $OtherCostChange + $Inputs.PropertyCost)
    $forecast.Cash = $Start.Cash * (1d + $MinCashGrowth * $Fraction)
    $cashIncome = ($Start.Cash + $forecast.Cash) / 2d * .038d * $Fraction
    $salesBasis = $InputRow.PropertySell * $Fraction
    $propertyExitMarkup = $Inputs.ExitGain
    if ($Outcome -eq 'C' -and $Period -ge 2 -and $Period -le 5) { $propertyExitMarkup -= $RunoffSaleDiscount }
    $propertyGain = $salesBasis * $propertyExitMarkup
    $propertyBuy = $InputRow.PropertyBuy * $Fraction
    $capex = $Start.Property * $Maint * $Inputs.Maintenance * $Fraction
    $da = ($Start.Property * $PropertyDA + .5d) * $Fraction
    $revenue = $loanInterest + $loanFees + $secIncome + $rents + $cashIncome
    if ($null -ne $Frozen) {
        $capex = $Frozen.Capex / $Frozen.Revenue * $revenue
        $da = $Frozen.DA / $Frozen.Revenue * $revenue
    }
    $forecast.Property = $Start.Property + $capex + $propertyBuy + $foreclosure - $salesBasis - $da
    $forecast.Venture = $Start.Venture
    $forecast.LoanRepo = $forecast.Loan * $InputRow.LoanPledge * $Inputs.AssetDebt
    $forecast.SecRepo = $forecast.Securities * $InputRow.SecPledge * $Inputs.AssetDebt
    $forecast.PropertyDebt = $forecast.Property * $InputRow.PropertyPledge * $Inputs.AssetDebt
    $forecast.Restricted = $Start.Restricted + ($forecast.SecRepo - $Start.SecRepo) * .012d
    $forecast.OtherLiab = $Start.OtherLiab * (1d + .02d * $Fraction)
    $targetWC = -$revenue / $Fraction * .06d + $InputRow.CoverageWC * $Inputs.WorkingCapital
    if ($null -ne $Frozen) { $targetWC = $revenue / $Fraction * $Frozen.WC / $Frozen.Revenue }
    $forecast.WC = $Start.WC + ($targetWC - $Start.WC) * $Fraction
    $deltaWC = $forecast.WC - $Start.WC
    $loanFundingCost = $Start.LoanRepo * .0515d * $Fraction
    $secFundingCost = $Start.SecRepo * .0435d * $Fraction
    $propertyFundingCost = $Start.PropertyDebt * $PropertyDebtRates[$Period - 1] * $Fraction
    $tiedInterest = $loanFundingCost + $secFundingCost + $propertyFundingCost
    $directLoanCost = $fundings * $OriginationCost + $averageLoans * $LoanServiceCost * $Fraction + $conduitSales * .004d
    $directSecCost = $averageSec * $SecDirectCost * $Fraction
    $cashPay = $InputRow.CashPay * $Inputs.Overhead * $Fraction
    $sbc = $InputRow.SBC * $Inputs.Overhead * $Fraction
    $gna = $InputRow.GNA * $Inputs.Overhead * $Fraction
    $corpCost = $DebtOpening * ($InputRow.CorpRate / 100d + $Inputs.FundingCost) * $Fraction
    $ebit = $revenue - $tiedInterest - $directLoanCost - $directSecCost - $loanLoss - $secLoss - $propertyCost - $da - $cashPay - $sbc - $gna + $propertyGain
    if ($null -ne $Frozen) { $ebit = $revenue * $Frozen.Margin + $corpCost }
    $pretax = $ebit - $corpCost
    $tax = $InputRow.TRSIncome * $Inputs.TRSTax * $Fraction
    if ($Period -eq 1) { $tax -= $TaxShieldFirstYear * $Fraction }
    $ni = $pretax - $tax
    $other = ($forecast.Loan - $Start.Loan) + ($forecast.Conduit - $Start.Conduit) + ($forecast.Securities - $Start.Securities) + $propertyBuy + $foreclosure - $salesBasis + ($forecast.Cash - $Start.Cash) + ($forecast.Restricted - $Start.Restricted) - (($forecast.LoanRepo + $forecast.SecRepo + $forecast.PropertyDebt) - ($Start.LoanRepo + $Start.SecRepo + $Start.PropertyDebt))
    $investment = $capex - $da + $deltaWC + $other
    $borrow = $L * $investment
    if ($Outcome -eq 'C') {
        if ($investment -lt 0d) { $borrow = $RunoffPaydownFraction * $investment }
        else {
            $remainingCapacity = ((Get-Capital $Start) + $investment) * $RunoffDebtShareLimit - $Start.Corporate
            $borrow = [math]::Min([decimal]$borrow, [math]::Max(0d, [decimal]$remainingCapacity))
        }
    }
    if ($RunMode -eq 'NoBorrow' -and $borrow -gt 0d) { $borrow = 0d }
    $forecast.Corporate = $Start.Corporate + $borrow
    $flow = $ni - $investment + $borrow
    $forecast.TotalEquity = $Start.TotalEquity + $ni - $flow
    $capital = Get-Capital $forecast
    Confirm-Close $investment ($capital - (Get-Capital $Start)) "$Outcome/$Period investment bridge"
    Confirm-Close $capital ($forecast.Corporate + $forecast.TotalEquity) "$Outcome/$Period balance"
    return [pscustomobject]@{
        State=$forecast; Fundings=$fundings; Payoffs=$payoffs; LoanInterest=$loanInterest; LoanFees=$loanFees; SecIncome=$secIncome
        PropertyRevenue=$rents; CashIncome=$cashIncome; Revenue=$revenue; Credit=$loanLoss + $secLoss; ConduitSales=$conduitSales
        TiedInterest=$tiedInterest; PropertyInterest=$propertyFundingCost; DirectCosts=$directLoanCost + $directSecCost; PropertyCosts=$propertyCost
        DAndA=$da; CashPay=$cashPay; SBC=$sbc; GNA=$gna; PropertyGain=$propertyGain; PropertyBuy=$propertyBuy; SalesBasis=$salesBasis
        Foreclosure=$foreclosure; EBIT=$ebit; CorporateInterest=$corpCost; Pretax=$pretax; Tax=$tax
        NI=$ni; Capex=$capex; DeltaWC=$deltaWC; Other=$other; Investment=$investment; Borrow=$borrow; OCF=$flow
    }
}

function Get-Liquidation($Inputs,[decimal]$Rate) {
    $loan = ($opening.Loan + $opening.Conduit) * $Inputs.DefaultLoanRecovery
    $sec = $opening.Securities * $Default.SecRecovery
    $property = $opening.Property * $Default.PropertyRecovery
    $other = $Filed.OtherAsset * $Default.OtherRecovery + $opening.Venture * $Default.VentureRecovery
    # The declared dividend is paid in period one, before the period-three default.
    # Going concerns already count the net distribution through owner cash flow.
    $preDefaultDividend = $DeclaredDividendPerShare * $Shares
    $remainingCash = $opening.Cash + $opening.Restricted - $preDefaultDividend
    $assets = $loan + $sec + $property + $other + $remainingCash
    $grossCorp = $opening.Corporate + $Filed.CorporateFace - $Filed.Corporate
    $secured = $opening.LoanRepo + $opening.SecRepo + $Filed.PropertyDebtFace
    $claims = $grossCorp + $secured + $opening.OtherLiab + $Default.Costs
    $factor=1d
    for ($i=0; $i -lt $Default.Period; $i++) { $factor *= 1d + $Rate }
    $dividendPVPerShare = $DeclaredDividendPerShare / (1d + $Rate)
    $liquidationPVPerShare = ($assets - $claims) / $factor / $Shares
    $unfloored = $dividendPVPerShare + $liquidationPVPerShare
    return [pscustomobject]@{
        Id='D'; Fair=$dividendPVPerShare + [math]::Max(0d,[decimal]$liquidationPVPerShare); Unfloored=$unfloored; Assets=$assets; Claims=$claims
        Loan=$loan; Securities=$sec; Property=$property; Other=$other; Cash=$remainingCash; PriorDividend=$preDefaultDividend; DividendPV=$dividendPVPerShare
        CorporateClaim=$grossCorp; SecuredClaim=$secured; OtherLiab=$opening.OtherLiab; Costs=$Default.Costs; Factor=$factor
    }
}

function Get-GoingConcern([string]$Outcome,$Inputs,[decimal]$Rate,[string]$RunMode) {
    $rows = @()
    $start = $opening
    $baseAnchorOpening = $opening.Loan
    $factor = 1d
    $pv = 0d
    $frozen = $null
    $firstFraction = 15d / 365d
    $financingStart = $start.Corporate
    $shortInputs = New-PlanRow $Short2026
    if ($null -ne $ShortConduitOverride) { $shortInputs.ConduitSales = $ShortConduitOverride }
    $short = Get-ForecastSlice $start $shortInputs $Inputs $firstFraction $financingStart $baseAnchorOpening 1 $Outcome $RunMode $null
    $start = $short.State
    $baseAnchorOpening = (New-PlanRow $Short2026).LoanAnchor
    $flows = 'Fundings','Payoffs','LoanInterest','LoanFees','SecIncome','PropertyRevenue','CashIncome','Revenue','Credit','TiedInterest','PropertyInterest','DirectCosts','PropertyCosts','DAndA','CashPay','SBC','GNA','PropertyGain','PropertyBuy','SalesBasis','Foreclosure','EBIT','CorporateInterest','Pretax','Tax','NI','Capex','DeltaWC','Other','Investment','Borrow','OCF','ConduitSales'
    for ($n=1; $n -le 10; $n++) {
        $rowInput = New-PlanRow $Plan[$Outcome][$n - 1]
        $rowInput.ConduitSales *= $ExternalConduitScale[$Outcome]
        $fraction = 1d
        if ($n -eq 1) {
            $fraction -= $firstFraction
            $rowInput.CorpRate += 100d * $RefinancingUpdate2027
            $rowInput.SecYield += 100d * $SecuritiesUpdate2027
        }
        if ($RunMode -eq 'PreFade' -and $n -eq 7) {
            $six = $rows[5]
            $frozen = @{ Revenue=$six.Revenue; Margin=$six.Margin; Capex=$six.Capex; DA=$six.DAndA; WC=$six.WC }
        }
        $year = Get-ForecastSlice $start $rowInput $Inputs $fraction $financingStart $baseAnchorOpening $n $Outcome $RunMode $frozen
        $roll = $year.State
        $report = [ordered]@{ Period=$n; MarketVolume=$CycleOriginations[$n-1]; RealPrice=$CycleRealPrices[$n-1] }
        foreach ($field in $flows) {
            $report[$field] = $year.$field
            if ($n -eq 1) { $report[$field] += $short.$field }
        }
        $report['Margin'] = $report.Pretax / $report.Revenue
        $report['NOPAT'] = $report.EBIT - $report.Tax
        $report['PVFactor'] = 1d / ($factor * (1d + $Rate))
        $report['PV'] = $report.OCF * $report.PVFactor
        $report['Growth'] = if ($n -eq 1) { $null } else { $report.Revenue / $rows[-1].Revenue - 1d }
        foreach ($field in 'Loan','Conduit','Securities','Property','Venture','Cash','Restricted','WC','LoanRepo','SecRepo','PropertyDebt','OtherLiab','Corporate','TotalEquity') { $report[$field] = $roll[$field] }
        $report['OtherAsset'] = $roll.WC + $roll.OtherLiab
        $report['InvestedCapital'] = Get-Capital $roll
        $report['CommonEquity'] = $roll.TotalEquity - $Filed.NCI
        $report['TotalAssets'] = $report.InvestedCapital + $roll.LoanRepo + $roll.SecRepo + $roll.PropertyDebt + $roll.OtherLiab
        $report['TotalLiabilities'] = $roll.Corporate + $roll.LoanRepo + $roll.SecRepo + $roll.PropertyDebt + $roll.OtherLiab
        Confirm-Close $report.TotalAssets ($report.TotalLiabilities + $report.TotalEquity) "$Outcome/$n full balance"
        $rows += [pscustomobject]$report
        $factor *= (1d + $Rate)
        $pv += $report.PV
        $start = $roll
        $baseAnchorOpening = $rowInput.LoanAnchor
        $financingStart = $roll.Corporate
    }
    $last = $rows[-1]
    $g = $Inputs.G
    $terminalRevenue = $last.Revenue * (1d + $g)
    $terminalNI = $last.NI * (1d + $g)
    $terminalNOPAT = $last.NOPAT * (1d + $g)
    $terminalInvestment = $g / $Rate * $terminalNOPAT
    $terminalBorrowing = $L * $terminalInvestment
    if ($RunMode -eq 'NoBorrow') { $terminalBorrowing = 0d }
    $terminalFCFE = $terminalNI - $terminalInvestment + $terminalBorrowing
    $terminalValue = $terminalFCFE / ($Rate - $g)
    $pvTerminal = $terminalValue / $factor
    $unfloored = ($pv + $pvTerminal + $Excess) / $Shares
    return [pscustomobject]@{
        Id=$Outcome; Fair=[math]::Max(0d,[decimal]$unfloored); Unfloored=$unfloored; Rows=$rows; Short=$short; FirstNext=$firstFraction
        PVExplicit=$pv; PVTerminal=$pvTerminal; TerminalRevenue=$terminalRevenue; TerminalNI=$terminalNI
        TerminalNOPAT=$terminalNOPAT; TerminalInvestment=$terminalInvestment; TerminalBorrow=$terminalBorrowing
        TerminalOCF=$terminalFCFE; TerminalValue=$terminalValue; TerminalFactor=1d / $factor; R=$Rate; G=$g
    }
}

function Invoke-Valuation([string]$RunMode,[string]$InputName,[decimal]$InputValue) {
    $inputs = @{}
    foreach ($key in $Defaults.Keys) { $inputs[$key] = $Defaults[$key] }
    if ($InputName) {
        if (!$inputs.ContainsKey($InputName)) { throw "Unknown assumption: $InputName" }
        $inputs[$InputName] = $InputValue
    }
    $rate = $Treasury + $ERP
    if ($RunMode -eq 'RDown') { $rate -= .01d }
    if ($RunMode -eq 'RUp') { $rate += .01d }
    if ($inputs.G -ge $rate) { throw 'Terminal growth must be lower than discount rate.' }
    $outcomes = @{}
    $weighted = 0d
    $weight = 0d
    foreach ($id in $Probabilities.Keys) {
        if ($id -eq 'D') { $outcomes[$id] = Get-Liquidation $inputs $rate }
        else { $outcomes[$id] = Get-GoingConcern $id $inputs $rate $RunMode }
        $weighted += $outcomes[$id].Fair * $Probabilities[$id]
        $weight += $Probabilities[$id]
    }
    Confirm-Close $weight 1d 'Probability total'
    return [pscustomobject]@{ Outcomes=$outcomes; Weighted=$weighted; Rate=$rate }
}

function Write-Table($Rows,[string[]]$Fields) {
    Write-Output ('| ' + ($Fields -join ' | ') + ' |')
    Write-Output ('| ' + (($Fields | ForEach-Object { '---:' }) -join ' | ') + ' |')
    foreach ($row in $Rows) {
        $printed = foreach ($field in $Fields) {
            $item = $row.$field
            if ($null -eq $item) { '-' }
            elseif ($field -in 'Margin','Growth') { '{0:P1}' -f $item }
            elseif ($item -is [decimal]) { '{0:0.0}' -f $item }
            else { $item }
        }
        Write-Output ('| ' + ($printed -join ' | ') + ' |')
    }
}

$valuation = Invoke-Valuation $Mode $Assumption $Value
Write-Output ('Date={0:yyyy-MM-dd} Treasury={1} ERP={2} r={3} shares={4} excess={5} L={6:P8} SepIC={7} DecIC={8} DecCorpDebt={9} DecEquity={10}' -f $Date,$Treasury,$ERP,$valuation.Rate,$Shares,$Excess,$L,$latestCapital,(Get-Capital $opening),$opening.Corporate,$opening.TotalEquity)
foreach ($id in $Probabilities.Keys) {
    $result = $valuation.Outcomes[$id]
    Write-Output ('{0}: probability {1:0.00}, fair {2:0.0000}, unfloored {3:0.0000}' -f $id,$Probabilities[$id],$result.Fair,$result.Unfloored)
    if ($id -eq 'D') {
        Write-Output ('D waterfall: loans {0:0.000}; securities {1:0.000}; property {2:0.000}; other {3:0.000}; cash {4:0.000}; all proceeds {5:0.000}; all claims {6:0.000}; corporate {7:0.000}; secured {8:0.000}; other liab {9:0.000}; costs {10:0.000}; factor {11:0.000000}; prior dividend {12:0.000}; dividend PV per share {13:0.0000}' -f $result.Loan,$result.Securities,$result.Property,$result.Other,$result.Cash,$result.Assets,$result.Claims,$result.CorporateClaim,$result.SecuredClaim,$result.OtherLiab,$result.Costs,$result.Factor,$result.PriorDividend,$result.DividendPV)
        continue
    }
    $last = $result.Rows[-1]
    Write-Output ('{0}: P1 revenue {1:0.000}; P5 {2:0.000}; P10 {3:0.000}; last growth {4:P2}; last margin {5:P2}; short stub revenue {6:0.000} and NI {7:0.000}; P10 capex {8:0.000}; P10 D&A {9:0.000}; P10 WC {10:0.000}; P6 margin {11:P2}' -f $id,$result.Rows[0].Revenue,$result.Rows[4].Revenue,$last.Revenue,$last.Growth,$last.Margin,$result.Short.Revenue,$result.Short.NI,$last.Capex,$last.DAndA,$last.WC,$result.Rows[5].Margin)
    Write-Output ('{0}: PV explicit {1:0.000}; PV terminal {2:0.000}; terminal revenue {3:0.000}; NI {4:0.000}; NOPAT {5:0.000}; investment {6:0.000}; borrowing {7:0.000}; OCF {8:0.000}; TV {9:0.000}; factor {10:0.000000}; reinvestment rate {11:P4}' -f $id,$result.PVExplicit,$result.PVTerminal,$result.TerminalRevenue,$result.TerminalNI,$result.TerminalNOPAT,$result.TerminalInvestment,$result.TerminalBorrow,$result.TerminalOCF,$result.TerminalValue,$result.TerminalFactor,($result.G / $result.R))
    if ($Schedules) {
        $first = $result.Rows[0]
        Write-Output ('{0} P1 Jan-Dec 2027 only: revenue {1:0.000}; common NI {2:0.000}; group corporate interest {3:0.000}; net investment {4:0.000}' -f $id,($first.Revenue - $result.Short.Revenue),($first.NI - $result.Short.NI),($first.CorporateInterest - $result.Short.CorporateInterest),($first.Investment - $result.Short.Investment))
        Write-Table $result.Rows ('Period','MarketVolume','RealPrice','Fundings','Payoffs','LoanInterest','LoanFees','ConduitSales','SecIncome','PropertyRevenue','CashIncome','Revenue','Growth')
        Write-Table $result.Rows ('Period','Credit','TiedInterest','DirectCosts','PropertyCosts','DAndA','CashPay','SBC','GNA','PropertyGain','EBIT','CorporateInterest','Pretax','Margin','Tax','NI')
        Write-Table $result.Rows ('Period','NI','DAndA','Capex','DeltaWC','Other','Investment','Borrow','OCF','PV')
        Write-Table $result.Rows ('Period','Loan','Conduit','Securities','Property','Venture','Cash','Restricted','OtherAsset','TotalAssets')
        Write-Table $result.Rows ('Period','LoanRepo','SecRepo','PropertyDebt','OtherLiab','Corporate','TotalLiabilities','CommonEquity','TotalEquity','InvestedCapital')
        Write-Table $result.Rows ('Period','PropertyBuy','SalesBasis','Foreclosure','WC','NOPAT')
    }
}
Write-Output ('Weighted fair value: ${0:0.0000}' -f $valuation.Weighted)
if ($Screen) {
    foreach ($testMode in 'RDown','RUp','NoBorrow','PreFade') {
        $tested = Invoke-Valuation $testMode $Assumption $Value
        Write-Output ('{0}: A {1:0.0000}; B {2:0.0000}; C {3:0.0000}; D {4:0.0000}; weighted {5:0.0000}' -f $testMode,$tested.Outcomes.A.Fair,$tested.Outcomes.B.Fair,$tested.Outcomes.C.Fair,$tested.Outcomes.D.Fair,$tested.Weighted)
    }
    $ranked = foreach ($key in $Ranges.Keys) {
        $range = $Ranges[$key]
        $low = (Invoke-Valuation 'Base' $key $range[0]).Weighted
        $high = (Invoke-Valuation 'Base' $key $range[1]).Weighted
        [pscustomobject]@{ Driver=$key; Low=$range[0]; High=$range[1]; LowFV=$low; HighFV=$high; Swing=[math]::Abs([decimal]($high - $low)) }
    }
    foreach ($row in ($ranked | Sort-Object Swing -Descending)) {
        Write-Output ('{0}: {1} to {2} gives ${3:0.0000} to ${4:0.0000}; swing ${5:0.0000}' -f $row.Driver,$row.Low,$row.High,$row.LowFV,$row.HighFV,$row.Swing)
    }
}
