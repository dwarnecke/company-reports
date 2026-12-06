param(
    [ValidateSet('Initial','Final')][string]$Profile = 'Final',
    [ValidateSet('All','Ranges','Schedules')][string]$Mode = 'All'
)
$ErrorActionPreference = 'Stop'

# USD millions and millions of shares. Sources are documented in the model report.
$treasury = 0.0508d
$erp = 0.0462d
$valuationDate = [datetime]'2026-12-04'
$lastBalanceDate = [datetime]'2026-09-30'
$yearEnd = [datetime]'2026-12-31'
$shares = 21.397385d
$excess = 0d
$preValuationDividend = .36d*20.789055d
$filed = @{
    Loans=10882.449d; ACL=134.780d; Cash=510.531d; AFS=1980.623d
    OtherInvestments=118.067d; Boli=298.496d; PPE=193.341d; LoansForSale=9.080d
    OtherAssets=247.342d; Goodwill=838.426d; FiniteIntangibles=121.233d
    Deposits=12596.635d; OtherLiabs=141.183d; Debt=92.750d; Equity=2234.240d
}
$dailyYear = 365d
$stubDays = [decimal]($yearEnd-$valuationDate).Days
$elapsedQuarter = [decimal]($valuationDate-$lastBalanceDate).Days
$quarterDays = [decimal]($yearEnd-$lastBalanceDate).Days
$nextYearWeight = ($dailyYear-$stubDays)/$dailyYear
$stubWeight = $stubDays/$quarterDays
$actualAverageDeposits = 12660d

# Q4 2026 as a complete quarter. NII here excludes parent-note interest.
$q4 = @{
    LoanInterest=174.7d; LiquidInterest=25.7d; DepositInterest=55.5d
    Wealth=12.8d; Mortgage=3.6d; Cards=6.8d; Service=4d; BoliIncome=2.35d; OtherFees=4.15d
    Personnel=44.2d; SBC=3.1d; Occupancy=15.8d; Processing=7d; Marketing=3.3d
    FDIC=1.8d; OtherExpense=5.2d; Amort=5.838d; Merger=1.5d; LoanNco=1.2d
    NetIncomeForOpening=69d; FullQuarterBuybackProxy=12d
    DepositChange=140d; LoanChange=60d; ReserveChange=2d; Capex=4.7d; PremisesDep=3.5d
}

# Balances and fee model. Paths express growth, deposit mix and credit, not a revenue target.
$settings = @{
    GrowthTerminal=0.03d; TerminalReturn=0.125d; DepositRateShift=0d
    LoanYieldShift=0d; PersonnelFactor=1d; CapitalShift=0d; CreditFactor=1d
    GrowthShift=0d; DealPremium=0.115d; FeeFactor=1d; TaxShift=0d
    CapexFactor=1d; DebitCapPrice=0.27d; CardVolumeFactor=1d
    LoanRatioShift=0d; SecuritiesYieldShift=0d; DemandMixShift=0d; DealSizeFactor=1d
    AccretionFactor=1d; MortgageFactor=1d
}
$paths = [ordered]@{
    A=@{
        Name='Regional Compounder'; P=0.55d; Size5=800d; Size10=950d
        DepositGrowth=[decimal[]](.044,.045,.006,.045,.046,.043,.041,.039,.036,.034)
        LoanRatio=[decimal[]](.865,.872,.855,.861,.869,.872,.873,.873,.873,.873)
        NIB=[decimal[]](.228,.232,.222,.229,.236,.238,.240,.241,.242,.242)
        Brokered=[decimal[]](.026,.025,.037,.028,.024,.022,.021,.020,.020,.020)
        Pricing=[decimal[]](0,0,.0004,0,0,0,0,0,0,0)
        Capital=[decimal[]](.113,.113,.116,.114,.113,.1125,.1125,.1125,.1125,.1125)
        AumGrowth=[decimal[]](.055,.055,-.070,.085,.064,.054,.049,.043,.038,.035)
        Eff=[decimal[]](1,1,1.015,1,.990,.985,.980,.978,.978,.978)
    }
    B=@{
        Name='Repeat Acquirer'; P=0.25d; Size5=950d; Size10=1350d
        DepositGrowth=[decimal[]](.044,.045,.006,.040,.043,.040,.038,.038,.035,.034)
        LoanRatio=[decimal[]](.865,.872,.855,.851,.858,.862,.849,.854,.858,.860)
        NIB=[decimal[]](.228,.232,.222,.218,.220,.224,.214,.218,.222,.225)
        Brokered=[decimal[]](.026,.025,.037,.038,.035,.033,.040,.036,.033,.031)
        Pricing=[decimal[]](0,0,.0004,.0008,.0007,.0006,.0011,.001,.0009,.0008)
        Capital=[decimal[]](.113,.113,.116,.116,.115,.114,.116,.115,.114,.114)
        AumGrowth=[decimal[]](.055,.055,-.070,.080,.058,.051,.044,.044,.039,.035)
        Eff=[decimal[]](1,1,1.015,1.012,.997,.990,1.004,.990,.980,.975)
    }
    C=@{
        Name='Franchise Erosion'; P=0.15d; Size5=560d; Size10=620d
        DepositGrowth=[decimal[]](.015,0,-.023,.025,.029,.029,.028,.026,.025,.026)
        LoanRatio=[decimal[]](.861,.852,.829,.829,.838,.842,.844,.845,.845,.846)
        NIB=[decimal[]](.211,.191,.150,.146,.142,.140,.138,.137,.136,.136)
        Brokered=[decimal[]](.041,.053,.077,.075,.073,.070,.069,.067,.065,.064)
        Pricing=[decimal[]](.0008,.0023,.0042,.0046,.0045,.0043,.0043,.0043,.0043,.0043)
        Capital=[decimal[]](.116,.118,.122,.121,.119,.118,.118,.118,.118,.118)
        AumGrowth=[decimal[]](.030,.010,-.105,.051,.040,.037,.033,.030,.028,.028)
        Eff=[decimal[]](1.015,1.032,1.068,1.075,1.061,1.055,1.050,1.047,1.045,1.045)
    }
}
$acqDeposits = [decimal[]](0,0,0,3500,0,0,4400,0,0,0)
$baseLoanYield = [decimal[]](.0610,.0607,.05805,.0599,.0610,.0609,.0606,.0603,.0602,.0602)
$assetCycle = [decimal[]](.040,.039,.036,.037,.038,.038,.038,.038,.038,.038)
$cashYield = [decimal[]](.039,.038,.032,.034,.035,.035,.035,.035,.035,.035)
$rateCycle = [decimal[]](.00065,.00055,.0012,.0005,.00015,0,0,0,0,0)
$longPaidRates = [decimal[]](.0115,.0210,.0120,.0345,.0400)
$startLoanAccretion = [decimal[]](23,16,10,6,3,1,0,0,0,0)
$dealLoanAccretion = [decimal[]](0,0,0,7,9,4,9,10,5,1)
$amortCalendar = [decimal[]](23.019,20.361,17.457,14.703,11.882,9.5,7.4,5.5,3.6,1.973,0)
$loanWeights = [decimal[]](.21,.21,.17,.20,.21)
$loanOffsets = [decimal[]](.0025,.0005,.0015,.0010,-.0052)
$regularNco = [decimal[]](.0012,.0017,.0036,.0024,.0017,.00155,.0015,.00145,.0014,.0014)
if ($Profile -eq 'Final') {
    # Full-cycle mean of opening credit path, and covered-debit economics in the merger exhibit.
    $regularNco[7] = .0017d
    $regularNco[8] = .0019d
    $regularNco[9] = .0021d
    $settings.DebitCapPrice = .23d
}
$aclRatios = [decimal[]](.0123,.0131,.0162,.0150,.0133,.0128,.01275,.01275,.01275,.01275)
$tax = [decimal[]](.214,.218,.220,.221,.222,.222,.222,.222,.222,.222)
$mortgageCycle = [decimal[]](.98,1.00,.89,1.08,1.04,1,1,1,1,1)
$costs = @{
    CashPersonnel=178d; SBC=11d; OccupancyCash=48.4d; Depreciation=14d; Processing=28d
    Marketing=12.5d; FDIC=7.3d; Other=21.4d; Capex=18.5d; WealthAUM=7600d
    WealthYield=.0065d; MortgageProduction=420d; GainSell=.027d; MortgageNetServicing=2.1d
    DebitEvents=50d; DebitPrice=.40d; CreditFees=7.0d; DepositFee=15.6d; OtherFee=16.3d
}
$capitalRules = @{ RiskPerLoan=1.132d; AociAndOther=.00952d; LiquidCashRatio=.041d; InterestCashShare=.80d }
$debtCoupon = .0612d
$rangeInputs = [ordered]@{
    LoanYieldShift=@(-.0025d,.0020d); DepositRateShift=@(-.0018d,.0030d)
    PersonnelFactor=@(.94d,1.12d); GrowthTerminal=@(.020d,.041d)
    GrowthShift=@(-.018d,.013d); TerminalReturn=@(.1075d,.155d)
    CapitalShift=@(-.0040d,.0100d); CreditFactor=@(.63d,1.75d)
    DealPremium=@(.075d,.157d); FeeFactor=@(.87d,1.08d); TaxShift=@(-.013d,.027d)
    CapexFactor=@(.65d,1.35d); DebitCapPrice=@(.195d,.33d); CardVolumeFactor=@(.87d,1.10d)
    LoanRatioShift=@(-.025d,.016d); SecuritiesYieldShift=@(-.0030d,.0020d)
    DemandMixShift=@(-.019d,.016d); DealSizeFactor=@(.67d,1.22d)
    AccretionFactor=@(.54d,1.25d); MortgageFactor=@(.78d,1.20d)
}
$resolution = @{ P=.05d; Period=3; LoanHaircut=.12d; AfsHaircut=.05d; PremisesHaircut=.25d; OtherHaircut=.08d; Expense=75d }
# Year, reported NI, adjusted NI, parent interest, effective tax, average equity,
# opening parent debt and closing parent debt (FY 2024 and FY 2025 filings).
$historic = @(
    @(2024,124.059d,120.668d,8.645d,.200d,1100.396d,161.930d,156.387d),
    @(2025,150.686d,151.324d,7.587d,.194d,1198.089d,156.387d,134.860d)
)

$r = $treasury+$erp
$L = $filed.Debt/($filed.Debt+$filed.Equity)
$test = 100d/(1.10d*1.10d)
if ([decimal]::Round($test,2) -ne 82.64d) { throw 'Decimal discount check failed.' }

function Get-TotalAssets($balance) {
    $balance.Loans-$balance.ACL+$balance.Cash+$balance.AFS+$balance.OtherInvestments+$balance.Boli+
        $balance.PPE+$balance.LoansForSale+$balance.OtherAssets+$balance.Goodwill+$balance.FiniteIntangibles
}
function Get-LiabilitiesAndEquity($balance) {
    $balance.Deposits+$balance.OtherLiabs+$balance.Debt+$balance.Equity
}
if ([math]::Abs((Get-TotalAssets $filed)-(Get-LiabilitiesAndEquity $filed)) -gt .0001d) { throw 'Filed balance does not balance.' }

# Carry published equity and operating cash forward to the valuation date using the Q4 bridge.
$opening = $filed.Clone()
$opening.Deposits += $q4.DepositChange*$elapsedQuarter/$quarterDays
$opening.Loans += $q4.LoanChange*$elapsedQuarter/$quarterDays
$opening.ACL += $q4.ReserveChange*$elapsedQuarter/$quarterDays
$opening.PPE += ($q4.Capex-$q4.PremisesDep)*$elapsedQuarter/$quarterDays
$opening.FiniteIntangibles -= $q4.Amort*$elapsedQuarter/$quarterDays
$opening.Equity += ($q4.NetIncomeForOpening-$q4.FullQuarterBuybackProxy)*$elapsedQuarter/$quarterDays
$opening.Equity -= $preValuationDividend
$opening.Cash = (Get-LiabilitiesAndEquity $opening)-(Get-TotalAssets $opening)+$opening.Cash
$opening.AUM = $costs.WealthAUM
$opening.AcqCDI = 0d

function Get-PathValue([string]$id,[hashtable]$inputSet,[decimal]$rate,[decimal]$debtShare,[bool]$holdRatios) {
    $path = $paths[$id]
    $g = $inputSet.GrowthTerminal
    if ($g -ge $rate) { throw 'Terminal growth must be lower than discount rate.' }
    $prev = $opening
    $pv = 0d
    $factor = 1d
    $list = [System.Collections.Generic.List[object]]::new()
    for ($i = 0; $i -lt 10; $i++) {
        $period = $i+1
        $frozen = $holdRatios -and $period -gt 5
        $depGrowth = $path.DepositGrowth[$i]+$inputSet.GrowthShift
        if ($period -ge 8) { $depGrowth = ($depGrowth*(11-$period)+$g*($period-7))/4d }
        $purchased = if ($id -eq 'B') { $acqDeposits[$i]*$inputSet.DealSizeFactor } else { 0d }
        $dep = $prev.Deposits*(1d+$depGrowth)+$purchased
        if ($i -eq 0) { $dep = ($prev.Deposits+$q4.DepositChange*$stubWeight)*(1d+$depGrowth*$nextYearWeight) }
        $loanRatio = $path.LoanRatio[$i]+$inputSet.LoanRatioShift
        $loan = $dep*$loanRatio
        $aclRate = $aclRatios[$i]
        if ($id -eq 'C' -and $period -ge 2) { $aclRate += .0013d }
        $acl = $loan*$aclRate
        $avgDep = ($prev.Deposits+$dep)/2d
        $avgLoan = ($prev.Loans+$loan)/2d
        $scale = $avgDep/$actualAverageDeposits
        $cdAddition = $purchased*.022d
        $acqAmort = ($prev.AcqCDI+$cdAddition*.5d)*.17d
        $openingAmort = ($amortCalendar[$i]*$nextYearWeight)
        if ($i -eq 0) { $openingAmort += $q4.Amort*$stubWeight }
        else { $openingAmort += $amortCalendar[$i-1]*(1d-$nextYearWeight) }
        $openingAmort = [math]::Min($prev.FiniteIntangibles-$prev.AcqCDI,$openingAmort)
        $amort = $openingAmort+$acqAmort
        $gw = $prev.Goodwill+$purchased*($inputSet.DealPremium-.022d)
        $finite = $prev.FiniteIntangibles+$cdAddition-$amort
        $risk = $loan*$capitalRules.RiskPerLoan
        $cet = $path.Capital[$i]+$inputSet.CapitalShift
        $tce = $risk*($cet-$capitalRules.AociAndOther)
        $equity = $tce+$gw+$finite
        $debt = $prev.Debt+($equity-$prev.Equity)*$debtShare/(1d-$debtShare)
        $cash = $dep*$capitalRules.LiquidCashRatio
        $reinvestments = $dep*$filed.OtherInvestments/$filed.Deposits
        $boli = $dep*$filed.Boli/$filed.Deposits
        $heldForSale = $dep*$filed.LoansForSale/$filed.Deposits
        $otherLiabs = $dep*$filed.OtherLiabs/$filed.Deposits
        $otherAssets = $dep*$filed.OtherAssets/$filed.Deposits
        $ppePurchase = $purchased*.014d
        $capex = ($costs.Capex*$scale+$purchased*.0012d)*$inputSet.CapexFactor
        $depreciation = $costs.Depreciation*$scale
        if ($frozen) {
            $capex = $anchor.Capex/$anchor.AvgDeposits*$avgDep
            $totalDA = $anchor.DA/$anchor.AvgDeposits*$avgDep
            $depreciation = $totalDA-$amort
            $otherAssets = $otherLiabs+$prev.OtherAssets-$prev.OtherLiabs+$anchor.WC/$anchor.AvgDeposits*$avgDep
        }
        $ppe = $prev.PPE+$capex-$depreciation+$ppePurchase
        $balance = @{
            Deposits=$dep; Loans=$loan; ACL=$acl; Cash=$cash; AFS=0d; Boli=$boli
            OtherInvestments=$reinvestments; LoansForSale=$heldForSale; OtherAssets=$otherAssets
            PPE=$ppe; Goodwill=$gw; FiniteIntangibles=$finite; OtherLiabs=$otherLiabs
            Debt=$debt; Equity=$equity; AcqCDI=$prev.AcqCDI+$cdAddition-$acqAmort
            AUM=$prev.AUM*(1d+$path.AumGrowth[$i])+$purchased*.43d
        }
        $balance.AFS = (Get-LiabilitiesAndEquity $balance)-(Get-TotalAssets $balance)
        if ($balance.AFS -lt 0d) { throw "Infeasible securities balances for $id period $period." }
        $assets = Get-TotalAssets $balance
        if ([math]::Abs($assets-(Get-LiabilitiesAndEquity $balance)) -gt .0001d) { throw "Balance error $id period $period." }

        # Weighted pricing by C&I, investor CRE, agriculture, other commercial, and retail.
        $loanInterest = 0d
        $loanShift = $inputSet.LoanYieldShift
        if ($id -eq 'C') { $loanShift -= .00055d }
        for ($j=0; $j -lt 5; $j++) {
            $loanInterest += $avgLoan*$loanWeights[$j]*($baseLoanYield[$i]+$loanOffsets[$j]+$loanShift)
        }
        $loanInterest += $startLoanAccretion[$i]*$inputSet.AccretionFactor
        if ($id -eq 'B') { $loanInterest += $dealLoanAccretion[$i]*$inputSet.DealSizeFactor*$inputSet.AccretionFactor }
        $liquidInterest = (($prev.AFS+$balance.AFS)/2d)*($assetCycle[$i]+$inputSet.SecuritiesYieldShift)+
            (($prev.Cash+$cash)/2d)*$capitalRules.InterestCashShare*$cashYield[$i]
        $nib = $path.NIB[$i]+$inputSet.DemandMixShift
        $brokered = $path.Brokered[$i]
        $paidDemand = .165d
        $savings = .135d
        $moneyMarket = .247d
        if ($id -eq 'C' -and $period -ge 3) { $paidDemand=.142d; $savings=.130d; $moneyMarket=.258d }
        $cd = 1d-$nib-$brokered-$paidDemand-$savings-$moneyMarket
        $paidMix = @($paidDemand,$moneyMarket,$savings,$cd,$brokered)
        $depInterest = 0d
        for ($j=0; $j -lt 5; $j++) {
            $depInterest += $avgDep*$paidMix[$j]*($longPaidRates[$j]+$rateCycle[$i]+$path.Pricing[$i]+$inputSet.DepositRateShift)
        }
        $wealth = (($prev.AUM+$balance.AUM)/2d)*$costs.WealthYield*$inputSet.FeeFactor
        $mortgage = ($costs.MortgageProduction*$mortgageCycle[$i]*$costs.GainSell*$inputSet.MortgageFactor+$costs.MortgageNetServicing)*$scale
        $cardPrice = $inputSet.DebitCapPrice
        if ($period -eq 1) { $cardPrice = ($costs.DebitPrice+$cardPrice)/2d }
        $card = ($costs.DebitEvents*$cardPrice*$inputSet.CardVolumeFactor+$costs.CreditFees)*$scale
        $service = $costs.DepositFee*$scale
        if ($id -eq 'C') { $service *= .92d }
        $boliIncome = (($prev.Boli+$boli)/2d)*.031d
        $otherFee = $costs.OtherFee*$scale
        $personnel = $costs.CashPersonnel*$scale*$path.Eff[$i]*$inputSet.PersonnelFactor
        $sbc = $costs.SBC*$scale
        $occupancy = $costs.OccupancyCash*$scale*$path.Eff[$i]+$depreciation
        $processing = $costs.Processing*$scale*(.55d+.45d*$path.Eff[$i])
        $marketing = $costs.Marketing*$scale*$path.Eff[$i]
        $fdic = $costs.FDIC*$scale
        if ($id -eq 'C') { $fdic *= 1.12d }
        $otherExpense = $costs.Other*$scale*$path.Eff[$i]
        $integration = $purchased*.0085d
        $ncoRate = $regularNco[$i]*$inputSet.CreditFactor
        if ($id -eq 'C') { $ncoRate += .0006d }
        $nco = $avgLoan*$ncoRate
        if ($period -eq 1) { $nco = $nco*$nextYearWeight+$q4.LoanNco*$stubWeight }
        $acquiredACL = $purchased*$loanRatio*$aclRate
        $provision = $nco+$acl-$prev.ACL-$acquiredACL+.50d*$scale
        $q4IncomeWeight = $stubWeight
        if ($period -eq 1) {
            $loanInterest = $loanInterest*$nextYearWeight+$q4.LoanInterest*$q4IncomeWeight
            $liquidInterest = $liquidInterest*$nextYearWeight+$q4.LiquidInterest*$q4IncomeWeight
            $depInterest = $depInterest*$nextYearWeight+$q4.DepositInterest*$q4IncomeWeight
            $wealth = $wealth*$nextYearWeight+$q4.Wealth*$q4IncomeWeight
            $mortgage = $mortgage*$nextYearWeight+$q4.Mortgage*$q4IncomeWeight
            $card = $card*$nextYearWeight+$q4.Cards*$q4IncomeWeight
            $service = $service*$nextYearWeight+$q4.Service*$q4IncomeWeight
            $boliIncome = $boliIncome*$nextYearWeight+$q4.BoliIncome*$q4IncomeWeight
            $otherFee = $otherFee*$nextYearWeight+$q4.OtherFees*$q4IncomeWeight
            $personnel = $personnel*$nextYearWeight+$q4.Personnel*$q4IncomeWeight
            $sbc = $sbc*$nextYearWeight+$q4.SBC*$q4IncomeWeight
            $occupancy = ($occupancy-$depreciation)*$nextYearWeight+($q4.Occupancy-$q4.PremisesDep)*$q4IncomeWeight+$depreciation
            $processing = $processing*$nextYearWeight+$q4.Processing*$q4IncomeWeight
            $marketing = $marketing*$nextYearWeight+$q4.Marketing*$q4IncomeWeight
            $fdic = $fdic*$nextYearWeight+$q4.FDIC*$q4IncomeWeight
            $otherExpense = $otherExpense*$nextYearWeight+$q4.OtherExpense*$q4IncomeWeight
            $integration = $q4.Merger*$q4IncomeWeight
        }
        $interest = $prev.Debt*$debtCoupon
        $nii = $loanInterest+$liquidInterest-$depInterest-$interest
        $fees = $wealth+$mortgage+$card+$service+$boliIncome+$otherFee
        $revenue = $nii+$fees
        $opex = $personnel+$sbc+$occupancy+$processing+$marketing+$fdic+$otherExpense+$amort+$integration
        $preTax = $revenue-$opex-$provision
        if ($frozen) {
            $frozenPretax = $anchor.Margin*$revenue
            $otherExpense += $preTax-$frozenPretax
            $opex += $preTax-$frozenPretax
            $preTax = $frozenPretax
        }
        $taxRate = $tax[$i]+$inputSet.TaxShift
        $taxAssetUse = if ($period -le 3) { .20d } else { 0d }
        $taxCash = $preTax*$taxRate-$taxAssetUse
        $income = $preTax-$taxCash
        $da = $depreciation+$amort
        $wc = ($otherAssets-$otherLiabs)-($prev.OtherAssets-$prev.OtherLiabs)
        $bankAssets = $loan-$acl+$cash+$balance.AFS+$reinvestments+$boli+$heldForSale-$dep
        $prevBankAssets = $prev.Loans-$prev.ACL+$prev.Cash+$prev.AFS+$prev.OtherInvestments+$prev.Boli+$prev.LoansForSale-$prev.Deposits
        $assetReinvestment = $bankAssets-$prevBankAssets
        $premium = $purchased*$inputSet.DealPremium
        $otherInvestment = $assetReinvestment+$ppePurchase+$premium
        $netInvest = $capex-$da+$wc+$otherInvestment
        $borrowing = $debt-$prev.Debt
        $netCapitalDelta = $equity-$prev.Equity+$borrowing
        if ([math]::Abs($netCapitalDelta-$netInvest) -gt .0001d) { throw "Capital bridge error $id period $period." }
        if ([math]::Abs($borrowing-$debtShare*$netInvest) -gt .0001d) { throw "Debt share error $id period $period." }
        $fcfe = $income-$netInvest+$borrowing
        if ([math]::Abs($prev.Equity+$income-$fcfe-$equity) -gt .0001d) { throw "Equity roll error $id period $period." }
        $factor *= (1d+$rate)
        $periodPv = $fcfe/$factor
        $pv += $periodPv
        $row = [pscustomobject]@{
            Period=$period; LoanIncome=$loanInterest; LiquidIncome=$liquidInterest; DepositExpense=$depInterest
            DebtInterest=$interest; NII=$nii; Fees=$fees; Wealth=$wealth; Mortgage=$mortgage; Card=$card
            Service=$service; BoliIncome=$boliIncome; OtherFees=$otherFee; Revenue=$revenue
            Personnel=$personnel; SBC=$sbc; Occupancy=$occupancy; Processing=$processing
            Marketing=$marketing; FDIC=$fdic; OtherCost=$otherExpense; IntangAmort=$amort
            Integration=$integration; Opex=$opex; Provision=$provision; Pretax=$preTax; Tax=$taxCash
            TaxRate=$taxRate; NI=$income; Margin=$preTax/$revenue
            Assets=$assets; Loans=$loan; ACL=$acl; Liquidity=$cash+$balance.AFS; Cash=$cash; AFS=$balance.AFS
            Investments=$reinvestments; Boli=$boli; PPE=$ppe; LoansForSale=$heldForSale; OtherAssets=$otherAssets
            Goodwill=$gw; Finite=$finite; Deposits=$dep; OtherLiabs=$otherLiabs
            Debt=$debt; Equity=$equity; TCE=$tce; RWA=$risk; CET1=$cet
            DA=$da; Capex=$capex; WC=$wc; OtherInvestment=$otherInvestment
            Premium=$premium; AcquiredDeposits=$purchased; NetInvestment=$netInvest; Borrowing=$borrowing
            FCFE=$fcfe; PV=$periodPv; AvgDeposits=$avgDep; AUM=$balance.AUM
            DepositCost=$depInterest/$avgDep; NCO=$nco; InterestEarningAssets=$avgLoan+($prev.AFS+$balance.AFS)/2d+($prev.Cash+$cash)*.40d
        }
        $list.Add($row)
        if ($period -eq 5) { $anchor = $row }
        $prev = $balance
    }
    $last = $list[9]
    $terminalReturn = if ($id -eq 'C') { $rate } else { $inputSet.TerminalReturn }
    # All ratios in the terminal operating business follow the final forecast period.
    $terminalOpProfit = ($last.Pretax+$last.DebtInterest)*(1d+$g)
    $terminalNopat = $terminalOpProfit*(1d-$last.TaxRate)
    $terminalIncome = ($terminalOpProfit-$last.Debt*$debtCoupon)*(1d-$last.TaxRate)
    $terminalInvestment = $g/$terminalReturn*$terminalNopat
    $terminalBorrowing = $debtShare*$terminalInvestment
    $terminalCash = $terminalIncome-$terminalInvestment+$terminalBorrowing
    $tv = $terminalCash/($rate-$g)
    $tvPv = $tv/$factor
    $unfloored = ($pv+$tvPv+$excess)/$shares
    [pscustomobject]@{
        ID=$id; P=$path.P; Schedule=$list; Value=[math]::Max(0d,$unfloored); Unfloored=$unfloored
        PVExplicit=$pv; PVTerminal=$tvPv; TV=$tv; TerminalReturn=$terminalReturn
        TerminalNopat=$terminalNopat; TerminalIncome=$terminalIncome; TerminalInvestment=$terminalInvestment
        TerminalBorrowing=$terminalBorrowing; TerminalCash=$terminalCash; ReinvestRate=$g/$terminalReturn
        Growth10=$last.Revenue/$list[8].Revenue-1d; Size5Delta=$list[4].Revenue/$path.Size5-1d
        Size10Delta=$last.Revenue/$path.Size10-1d
    }
}

function Get-Resolution([decimal]$rate) {
    $loanNet = $filed.Loans-$filed.ACL
    $cashRecovery = $filed.Cash
    $loanRecovery = $loanNet*(1d-$resolution.LoanHaircut)
    $afsRecovery = $filed.AFS*(1d-$resolution.AfsHaircut)
    $premisesRecovery = $filed.PPE*(1d-$resolution.PremisesHaircut)
    $otherCarrying = $filed.OtherInvestments+$filed.Boli+$filed.OtherAssets+$filed.LoansForSale
    $otherRecovery = $otherCarrying*(1d-$resolution.OtherHaircut)
    $bankClaims = $filed.Deposits+$filed.OtherLiabs
    $waterfall = $cashRecovery+$loanRecovery+$afsRecovery+$premisesRecovery+$otherRecovery-$resolution.Expense-$bankClaims-$filed.Debt
    $factor = 1d
    for ($year=1; $year -le $resolution.Period; $year++) { $factor *= 1d+$rate }
    $unfloored = $waterfall/$factor/$shares
    [pscustomobject]@{
        ID='D'; P=$resolution.P; Value=[math]::Max(0d,$unfloored); Unfloored=$unfloored; Waterfall=$waterfall
        Cash=$cashRecovery; Loans=$loanRecovery; AFS=$afsRecovery; PPE=$premisesRecovery; Other=$otherRecovery
        Claims=$bankClaims+$filed.Debt; ResolutionExpense=$resolution.Expense
    }
}

function Get-Weighted([hashtable]$inputSet) {
    $weighted = 0d
    foreach ($id in $paths.Keys) {
        $v = Get-PathValue $id $inputSet $r $L $false
        $weighted += $v.P*$v.Value
    }
    $v = Get-Resolution $r
    $weighted+$v.P*$v.Value
}
function Write-Row($values,[int]$digits) {
    $parts = foreach ($value in $values) {
        if ($value -is [string]) { $value } else { $value.ToString('F'+$digits,[cultureinfo]::InvariantCulture) }
    }
    $parts -join ' | '
}

Write-Output ('Decimal check {0:F2}; r {1}; L {2}; g {3}; shares {4}; excess {5}' -f $test,$r,$L,$settings.GrowthTerminal,$shares,$excess)
Write-Output ('Bridge: elapsed {0}/{1}; remaining {2}/{1}; FY27 weight {3}; opening assets {4:F3}; cash {5:F3}; loans {6:F3}; deposits {7:F3}; equity {8:F3}' -f $elapsedQuarter,$quarterDays,$stubDays,$nextYearWeight,(Get-TotalAssets $opening),$opening.Cash,$opening.Loans,$opening.Deposits,$opening.Equity)
$q4Revenue = $q4.LoanInterest+$q4.LiquidInterest-$q4.DepositInterest-$filed.Debt*$debtCoupon*$quarterDays/$dailyYear+
    $q4.Wealth+$q4.Mortgage+$q4.Cards+$q4.Service+$q4.BoliIncome+$q4.OtherFees
Write-Output ('Q4 revenue {0:F3}, future stub revenue {1:F3}, pre-valuation dividend {2:F3}, modeled elapsed net buyback {3:F3}' -f $q4Revenue,($q4Revenue*$stubWeight),$preValuationDividend,($q4.FullQuarterBuybackProxy*$elapsedQuarter/$quarterDays))
foreach ($period in $historic) {
    $interestTaxShield = $period[3]*(1d-$period[4])
    $averageInvestedCapital = $period[5]+($period[6]+$period[7])/2d
    Write-Output ('Historical invested-capital return | {0} | reported {1:P2} | adjusted {2:P2} | average invested capital {3:F3}' -f $period[0],(($period[1]+$interestTaxShield)/$averageInvestedCapital),(($period[2]+$interestTaxShield)/$averageInvestedCapital),$averageInvestedCapital)
}
$sumProb = $resolution.P
foreach ($path in $paths.Values) { $sumProb += $path.P }
if ($sumProb -ne 1d) { throw 'Probabilities do not add to 1.' }
if ($Mode -ne 'Ranges') {
    $weighted = 0d
    foreach ($id in $paths.Keys) {
        $v = Get-PathValue $id $settings $r $L $false
        $lowR = Get-PathValue $id $settings ($r-.01d) $L $false
        $highR = Get-PathValue $id $settings ($r+.01d) $L $false
        $zeroL = Get-PathValue $id $settings $r 0d $false
        $locked = Get-PathValue $id $settings $r $L $true
        $weighted += $v.P*$v.Value
        'Value | ID | P | Equity/share | Unfloored | Explicit PV | Terminal PV | Y11 NOPAT | Y11 NI | Y11 net investment | Y11 borrowing | Y11 cash | TV | R | reinvestment share | Year 10 growth | Size5 delta | Size10 delta'
        Write-Row @('value',$id,$v.P,$v.Value,$v.Unfloored,$v.PVExplicit,$v.PVTerminal,$v.TerminalNopat,$v.TerminalIncome,$v.TerminalInvestment,$v.TerminalBorrowing,$v.TerminalCash,$v.TV,$v.TerminalReturn,$v.ReinvestRate,$v.Growth10,$v.Size5Delta,$v.Size10Delta) 4
        Write-Row @('sens',$id,$lowR.Value,$highR.Value,$zeroL.Value,$locked.Value) 4
        if ($Mode -in @('All','Schedules')) {
            'P&L | Period | Loan income | Liquid income | Deposit expense | Note interest | NII | Fees | Revenue | Personnel | SBC | Occupancy | Processing | Marketing | FDIC | Other cost | CDI | Integration | Opex | Provision | Pretax | Tax | Common NI | Margin %'
            foreach ($p in $v.Schedule) {
                Write-Row @('pnl',$p.Period,$p.LoanIncome,$p.LiquidIncome,$p.DepositExpense,$p.DebtInterest,$p.NII,$p.Fees,$p.Revenue,$p.Personnel,$p.SBC,$p.Occupancy,$p.Processing,$p.Marketing,$p.FDIC,$p.OtherCost,$p.IntangAmort,$p.Integration,$p.Opex,$p.Provision,$p.Pretax,$p.Tax,$p.NI,($p.Margin*100d)) 2
            }
            'Fee | Period | Wealth | Mortgage | Card | Service | BOLI | Other | AUM | Average deposits | Deposit cost %'
            foreach ($p in $v.Schedule) {
                Write-Row @('fee',$p.Period,$p.Wealth,$p.Mortgage,$p.Card,$p.Service,$p.BoliIncome,$p.OtherFees,$p.AUM,$p.AvgDeposits,($p.DepositCost*100d)) 2
            }
            'BS | Period | Gross loans | ACL | Cash | AFS | Other investments | BOLI | PPE | Loans for sale | Other assets | Goodwill | Finite intangible | Assets | Deposits | Other liabilities | Debt | Equity | TCE | RWA | CET1 %'
            foreach ($p in $v.Schedule) {
                Write-Row @('bs',$p.Period,$p.Loans,$p.ACL,$p.Cash,$p.AFS,$p.Investments,$p.Boli,$p.PPE,$p.LoansForSale,$p.OtherAssets,$p.Goodwill,$p.Finite,$p.Assets,$p.Deposits,$p.OtherLiabs,$p.Debt,$p.Equity,$p.TCE,$p.RWA,($p.CET1*100d)) 2
            }
            'CF | Period | Common NI | DA | Capex | WC | Other investment | Premium within other | Net investment | Borrowing | FCFE | PV'
            foreach ($p in $v.Schedule) {
                Write-Row @('cf',$p.Period,$p.NI,$p.DA,$p.Capex,$p.WC,$p.OtherInvestment,$p.Premium,$p.NetInvestment,$p.Borrowing,$p.FCFE,$p.PV) 2
            }
            'Compact | Period | Staff incl SBC | Other noninterest | Net loans | Cash and AFS | Other assets | Deposit and other liabilities'
            foreach ($p in $v.Schedule) {
                Write-Row @('compact',$p.Period,($p.Personnel+$p.SBC),($p.Opex-$p.Personnel-$p.SBC),($p.Loans-$p.ACL),($p.Cash+$p.AFS),($p.Assets-$p.Loans+$p.ACL-$p.Cash-$p.AFS),($p.Deposits+$p.OtherLiabs)) 2
            }
        }
    }
    $v = Get-Resolution $r
    $weighted += $v.P*$v.Value
    Write-Row @('resolution',$v.P,$v.Value,$v.Unfloored,$v.Waterfall,$v.Cash,$v.Loans,$v.AFS,$v.PPE,$v.Other,$v.Claims,$v.ResolutionExpense) 4
    Write-Row @('weighted',$weighted) 4
}
if ($Mode -ne 'Schedules') {
    $base = Get-Weighted $settings
    $rangeResults = foreach ($key in $rangeInputs.Keys) {
        $down = $settings.Clone()
        $up = $settings.Clone()
        $down[$key] = $rangeInputs[$key][0]
        $up[$key] = $rangeInputs[$key][1]
        $v0 = Get-Weighted $down
        $v1 = Get-Weighted $up
        [pscustomobject]@{
            Name=$key; Low=$down[$key]; High=$up[$key]; V0=$v0; V1=$v1
            Swing=[math]::Abs($v1-$v0); MaxMove=[math]::Max([math]::Abs($v1-$base),[math]::Abs($v0-$base))
        }
    }
    'Range | Input | Low | High | Low-end value | High-end value | Swing | Largest move from base'
    foreach ($row in ($rangeResults | Sort-Object Swing -Descending)) {
        Write-Row @('range',$row.Name,$row.Low,$row.High,$row.V0,$row.V1,$row.Swing,$row.MaxMove) 4
    }
}


