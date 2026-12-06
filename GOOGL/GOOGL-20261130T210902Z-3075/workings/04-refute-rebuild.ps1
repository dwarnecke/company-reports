param([switch]$Export)
$ErrorActionPreference = 'Stop'

# All flows and balances are USD billions, rates are decimals, shares are billions.
$valuationDate = [datetime]'2026-11-30'
$treasury = [decimal]'0.0493'
$erp = [decimal]'0.0441'
$discountRate = $treasury + $erp
$common = [decimal]12.406
$preferredDepositary = [decimal]0.385
$depositaryPerPreferred = [decimal]20
$conversionMin = [decimal]'2.2520' + [decimal]'2.2740'
$conversionMax = [decimal]'2.8160' + [decimal]'2.8420'
$shares = $common + $preferredDepositary / $depositaryPerPreferred / 2 * ($conversionMin + $conversionMax) / 2
$preferredFace = $preferredDepositary / $depositaryPerPreferred * 1000
$annualPref = $preferredFace * [decimal]'0.0625'

# Alphabet September 2026 balance sheet and Notes 3, 4, 6-9. Financial asset DTL is allocated.
$sept = @{
    Assets = 1003.312; Liabilities = 325.763; Equity = 677.549
    CashEquivalents = 56.334; DebtSecurities = 118.380; ListedEquity = 90.384
    RestrictedSpaceX = 75.2; PrivateSecurities = 135.230; NCI = 6.9
    Debt = 126.118; FinanceLeases = 3.705; CurrentDebt = 1.016; CurrentFinanceLease = 1.053
    Receivables = 72.784; Inventory = 13.308; OtherCurrentAssets = 23.475; GFiberBook = 7.1
    CurrentLiabilities = 134.501; CapexPayables = 35.921; LegalPayable = 13.807
    CurrentIncomeTax = 1.703; UncertainIncomeTax = 12.219; SecuritiesDTL = 24.0; BrokerPayable = 3.886
    PPE = 372.827; LeaseAsset = 20.273; LeaseDebt = 20.508; CurrentOpLease = 3.693
    Intangibles = 8.817
}
$liquidityFloor = [decimal]25
$inaccessibleWaymoFunding = [decimal]5
$closingEUR = [decimal]6 * [decimal]'1.0894'
$closingCAD = [decimal]6 * [decimal]'1.0894' / [decimal]'1.5554'
$closingEnergy = [decimal]1.5
$estimatedDebtIssueFees = [decimal]0.15
$anthropicPurchase = [decimal]10
$q4OpCash = [decimal]51
$fy26CashCapexGuidanceMid = [decimal]200
$nineMonthCashCapex = [decimal]131.953
$q4CashCapex = $fy26CashCapexGuidanceMid - $nineMonthCashCapex
$q4FinanceCapex = [decimal]4.5
$q4FinancePrincipal = [decimal]1.2
$q4TangibleDepreciation = [decimal]8.5
$q4IntangibleAmort = [decimal]0.374
$q4AwardWithholding = [decimal]4.5
$q4WorkingCapitalBuild = [decimal]8
$spaceXRestrictionDiscount = [decimal]0.10
$privatePortfolioDiscount = [decimal]0.35

# November operating anchor. Cloud split in both columns is a judgment, totals sourced when marked.
$fy26NineMonths = [decimal[]]@(187.020, 32.145, 21.729, 39.585, 70.9, 4.605, 1.165)
$fy25 = [decimal[]]@(224.532, 40.367, 29.792, 48.030, 58.705, 0, 1.537)
$fy25NineMonths = [decimal[]]@(161.459, 28.984, 21.964, 34.452, 41.041, 0, 1.167)
$q4Sales = [decimal[]]@(71.5, 13.0, 8.0, 16.2, 32.0, 7.0, 0.43)
$specs = @('Search','YouTube','Network','Subscriptions','Hosted','TPU','Bets')
$capexInterestEmbedded = [decimal]0.006
$fy26ExcludedFX = [decimal]0.120
$buyerNetCashGFiber = [decimal]1.5 + [decimal]1.6 + [decimal]1.25
$eSaleYear = 3
$eSaleNetCash = [decimal]8
# Implied standalone check: net revenue 3.1 x 24% margin x 79% after tax / (r - 2% growth).
$eSaleIncomeValue = [decimal]3.1 * [decimal]0.24 * [decimal]0.79 / ($discountRate - [decimal]0.02)
$eSaleNetBook = [decimal]4
$eSaleNetworkShare = [decimal]0.35
$eSaleTransition = [decimal[]]@(0, 1, 3, 2, 1, 0, 0, 0, 0, 0)
$fadeYear = 6
$sbcShare = [decimal[]]@(.067,.066,.065,.064,.063,.062,.061,.060,.059,.058)
$baseTax = [decimal[]]@(.175,.18,.185,.19,.195,.20,.205,.21,.21,.21)
$usableExistingCredits = [decimal[]]@(.25,.15,.10,0,0,0,0,0,0,0)
$amortLegacy = [decimal[]]@(1.28,1.15,1.10,1.06,.97,.90,.64,.50,.35,.30)
$rouScale = [decimal]0.035
$initialTradeLiabilityRatio = [decimal]0.152
$minorityOpeningValue = [decimal]6.9

# Arrays contain calendar FY2027 input for the P1 stub, followed by P2-P10 annual inputs.
# Growth rates apply to the line as defined. Search growth multiplies volume and yield.
# S&M / R&D / G&A ratios exclude D&A and include SBC. Capex P2-P6 includes financed equipment.
$cases = [ordered]@{
    A = @{
        Name='Integrated Advantage'; Prob=.40; G=.035; R=.17; FY27Cash=260; FY27Finance=7; BetsCost=@(9.8,9.6,9.4,9,8.6,8.1,7.6,7.2,6.9,6.6)
        Volume=@(.105,.085,.070,.058,.049,.042,.036,.030,.027,.025)
        Yield=@(.035,.038,.037,.034,.030,.025,.022,.018,.014,.011)
        YouTube=@(.165,.145,.12,.105,.09,.075,.065,.055,.047,.041)
        Network=@(-.005,0,.012,.020,.024,.027,.030,.030,.030,.030)
        Subs=@(.16,.14,.12,.105,.09,.075,.065,.055,.048,.042)
        Hosted=@(.53,.40,.32,.26,.21,.166,.13,.092,.062,.042)
        TPU=@(1.00,.55,.42,.32,.245,.175,.125,.09,.060,.040)
        Bets=@(.02,.18,.18,.16,.14,.125,.10,.075,.05,.04)
        SearchTAC=@(.178,.177,.176,.175,.174,.173,.172,.171,.170,.170)
        SearchCost=@(.111,.117,.119,.118,.116,.113,.109,.106,.103,.102)
        HostCost=@(.325,.330,.333,.33,.323,.312,.302,.295,.289,.285)
        TPUCost=@(.735,.730,.72,.71,.70,.69,.685,.680,.680,.680)
        Sales=@(.066,.064,.062,.060,.058,.057,.056,.055,.054,.054)
        RD=@(.147,.146,.143,.140,.136,.132,.129,.126,.124,.123)
        GA=@(.037,.036,.035,.034,.033,.032,.031,.031,.030,.030)
        Dep=@(.108,.112,.115,.121,.128,.135,.142,.149,.153,.156)
        Capex=@(.360,.305,.253,.212,.180)
        AR=.147; INV=.42; OCA=.032; OCL=.168; IP=.0040; Interest=.047
        RiskCash=@(0,0,0,0,0,0,0,0,0,0)
    }
    B = @{
        Name='Search Anchored'; Prob=.30; G=.030; R=.15; FY27Cash=248; FY27Finance=7; BetsCost=@(9.5,9.2,8.7,8.2,7.6,7.0,6.5,6.0,5.6,5.3)
        Volume=@(.090,.079,.067,.055,.047,.040,.034,.028,.025,.022)
        Yield=@(.033,.032,.032,.027,.023,.022,.019,.016,.012,.010)
        YouTube=@(.15,.13,.11,.095,.08,.07,.06,.05,.043,.037)
        Network=@(-.01,-.01,0,.008,.015,.020,.023,.025,.027,.029)
        Subs=@(.15,.13,.11,.09,.080,.068,.059,.050,.044,.039)
        Hosted=@(.48,.33,.24,.18,.14,.106,.088,.068,.048,.036)
        TPU=@(.82,.30,.20,.15,.12,.095,.075,.058,.044,.034)
        Bets=@(-.06,.105,.109,.10,.09,.083,.074,.060,.043,.035)
        SearchTAC=@(.180,.181,.182,.182,.182,.181,.181,.180,.180,.180)
        SearchCost=@(.115,.121,.124,.125,.125,.124,.123,.121,.120,.120)
        HostCost=@(.337,.356,.373,.385,.390,.390,.388,.384,.380,.377)
        TPUCost=@(.763,.785,.815,.835,.847,.855,.857,.858,.858,.858)
        Sales=@(.067,.065,.063,.061,.059,.058,.057,.056,.055,.055)
        RD=@(.146,.144,.140,.135,.132,.127,.122,.118,.116,.115)
        GA=@(.037,.036,.035,.034,.033,.032,.032,.031,.031,.031)
        Dep=@(.108,.114,.120,.128,.137,.145,.151,.157,.160,.163)
        Capex=@(.339,.278,.225,.181,.151)
        AR=.146; INV=.38; OCA=.032; OCL=.167; IP=.0035; Interest=.049
        RiskCash=@(0,.4,.6,.4,0,0,0,0,0,0)
    }
    C = @{
        Name='Compute Reanchoring'; Prob=.15; G=.0325; R=.14; FY27Cash=255; FY27Finance=8; BetsCost=@(9.6,9.7,9.5,9.1,8.6,8.1,7.6,7.0,6.6,6.3)
        Volume=@(.052,.005,-.040,-.050,-.038,-.020,-.005,.009,.018,.023)
        Yield=@(.022,.010,-.004,-.006,-.002,.004,.008,.009,.010,.010)
        YouTube=@(.145,.13,.11,.095,.080,.068,.057,.050,.045,.039)
        Network=@(-.035,-.045,-.047,-.038,-.020,-.010,0,.012,.022,.030)
        Subs=@(.148,.13,.105,.087,.075,.066,.058,.052,.045,.040)
        Hosted=@(.54,.43,.35,.275,.217,.173,.135,.097,.062,.040)
        TPU=@(1.05,.60,.45,.34,.255,.181,.132,.089,.058,.039)
        Bets=@(-.05,.12,.14,.133,.12,.105,.09,.07,.053,.04)
        SearchTAC=@(.183,.188,.198,.205,.212,.217,.220,.220,.220,.220)
        SearchCost=@(.118,.133,.151,.168,.175,.174,.170,.166,.161,.158)
        HostCost=@(.327,.335,.340,.339,.335,.324,.316,.309,.303,.300)
        TPUCost=@(.735,.73,.72,.71,.70,.692,.685,.682,.680,.680)
        Sales=@(.068,.069,.070,.070,.068,.066,.063,.060,.059,.058)
        RD=@(.151,.153,.156,.155,.151,.145,.141,.137,.133,.130)
        GA=@(.039,.039,.039,.038,.037,.036,.035,.034,.033,.033)
        Dep=@(.108,.111,.117,.123,.131,.139,.146,.153,.157,.160)
        Capex=@(.359,.313,.267,.228,.194)
        AR=.152; INV=.45; OCA=.037; OCL=.169; IP=.0045; Interest=.053
        RiskCash=@(0,1,2,1,0,0,0,0,0,0)
    }
    D = @{
        Name='Dual Erosion'; Prob=.10; G=.025; R=.11; FY27Cash=235; FY27Finance=7; BetsCost=@(9.3,8.8,8.0,7.1,6.1,5.4,4.8,4.4,4.0,3.7)
        Volume=@(.028,-.020,-.065,-.068,-.055,-.033,-.012,.004,.013,.017)
        Yield=@(.003,-.012,-.022,-.020,-.012,-.006,0,.004,.007,.008)
        YouTube=@(.135,.115,.093,.079,.069,.061,.054,.046,.039,.034)
        Network=@(-.042,-.065,-.066,-.050,-.038,-.021,-.008,.008,.018,.025)
        Subs=@(.135,.110,.09,.075,.066,.056,.049,.044,.039,.035)
        Hosted=@(.415,.260,.150,.080,.050,.042,.038,.035,.032,.029)
        TPU=@(.65,.16,.07,.015,-.012,0,.015,.023,.026,.027)
        Bets=@(-.14,.035,.045,.050,.056,.058,.050,.045,.036,.028)
        SearchTAC=@(.187,.199,.214,.230,.239,.242,.242,.240,.238,.235)
        SearchCost=@(.123,.145,.172,.186,.191,.190,.185,.177,.169,.165)
        HostCost=@(.361,.401,.441,.475,.478,.470,.454,.438,.424,.413)
        TPUCost=@(.775,.82,.87,.90,.91,.91,.90,.89,.88,.88)
        Sales=@(.070,.071,.072,.073,.072,.070,.068,.065,.063,.062)
        RD=@(.155,.155,.156,.153,.147,.140,.134,.128,.124,.122)
        GA=@(.040,.042,.043,.041,.040,.038,.036,.035,.034,.034)
        Dep=@(.111,.121,.128,.137,.149,.157,.162,.164,.165,.165)
        Capex=@(.320,.246,.190,.152,.132)
        AR=.155; INV=.52; OCA=.036; OCL=.158; IP=.0025; Interest=.061
        RiskCash=@(0,2,5,5,3,1,0,0,0,0)
    }
    E = @{
        Name='Mandated Separation'; Prob=.04; G=.030; R=.14; FY27Cash=246; FY27Finance=7; BetsCost=@(9.5,9.2,8.7,8.2,7.6,7.0,6.5,6.0,5.6,5.3)
        Volume=@(.081,.068,.053,.043,.038,.035,.031,.027,.024,.021)
        Yield=@(.031,.030,.026,.022,.021,.019,.017,.015,.012,.010)
        YouTube=@(.151,.13,.108,.094,.081,.071,.062,.053,.045,.037)
        Network=@(-.025,-.030,-.035,-.024,-.012,0,.012,.020,.027,.030)
        Subs=@(.146,.125,.105,.089,.078,.068,.060,.052,.046,.040)
        Hosted=@(.47,.32,.235,.177,.14,.107,.085,.067,.047,.036)
        TPU=@(.80,.29,.195,.148,.121,.092,.072,.057,.043,.034)
        Bets=@(-.065,.105,.108,.101,.092,.081,.074,.058,.044,.035)
        SearchTAC=@(.181,.185,.191,.194,.194,.194,.193,.192,.191,.190)
        SearchCost=@(.115,.123,.129,.132,.132,.131,.128,.127,.126,.125)
        HostCost=@(.340,.357,.376,.388,.391,.392,.390,.386,.382,.379)
        TPUCost=@(.770,.79,.816,.836,.848,.855,.857,.858,.858,.858)
        Sales=@(.067,.066,.064,.062,.061,.059,.058,.057,.056,.055)
        RD=@(.147,.146,.142,.139,.135,.130,.126,.122,.118,.116)
        GA=@(.038,.038,.039,.037,.036,.035,.034,.033,.032,.032)
        Dep=@(.108,.115,.121,.130,.138,.146,.152,.158,.162,.164)
        Capex=@(.340,.280,.226,.183,.153)
        AR=.147; INV=.39; OCA=.033; OCL=.166; IP=.0037; Interest=.050
        RiskCash=@(0,.4,.6,.4,0,0,0,0,0,0)
    }
}

# Historical invested-capital comparables, Alphabet balance sheets and debt/lease notes.
$historic = @(
    @{Period='FY2024'; Equity=325.084; Borrowing=14.182; Finance=1.677; Sec=95.657; Private=37.982; Cash=18; SecTax=2.978; Legacy=(9.830+2.905+8.782+3.866)}
    @{Period='FY2025'; Equity=415.265; Borrowing=48.543; Finance=2.500; Sec=126.843; Private=68.687; Cash=20; SecTax=8.242; Legacy=(15.594+0.523+9.531+0.950)}
    @{Period='Sep2025'; Equity=386.867; Borrowing=26.602; Finance=2.388; Sec=98.496; Private=63.800; Cash=21; SecTax=6; Legacy=(10.564+1.4+10.072+0.551+4.004)}
)
$referenceTax = [decimal].21
$fy25EBIT = [decimal]129.039
$ttmEBIT = [decimal]156.976

# Distress recovery inputs. Going-concern use values of operating assets are scenario judgments.
$distress = @{
    Year=3; Liquid=90; MarketableRealization=.65; PrivateRealization=.27
    CustomerCollection=.70; InventoryRealization=.33; PPEAtEvent=500; PPERealization=.32
    OtherOpAssetsAndIP=35; DebtAtEvent=200; WindDownLease=55
    IncrementalSupplyClaims=90; BackstopClaims=30; Administration=12
}


# Refute inputs from the arranger's and bond desk's November issuance notices,
# the ECB's 2026-11-30 snapshot and the September 10-Q, Note 6.
$hkdIssue = [decimal]16
$sgdIssue = [decimal]'2.28'
$usdPerEur = [decimal]'1.0894'
$hkdPerEur = [decimal]'8.5326'
$sgdPerEur = [decimal]'1.4071'
$asiaFace = $usdPerEur * ($hkdIssue / $hkdPerEur + $sgdIssue / $sgdPerEur)
$asiaFees = [decimal]'.05'
$waymoBase = [decimal]'.0398'
$waymoContractSpread = [decimal]'.0525'
$waymoMaturityPeriod = 6
$waymoLastPeriodFraction = [decimal]11 / 12

# Filed cash flow rows from FY2025 10-K and Q3 2026 10-Q. Positive cash capex/use.
$baselineInputs = [ordered]@{
    Revenue = @(402.836,289.007,357.269)
    EBIT = @(129.039,93.105,121.042)
    NetIncome = @(132.170,97.715,201.239)
    CommonNI = @(132.170,97.715,200.855)
    PropertyDepreciation = @(21.136,15.096,21.955)
    CashCapex = @(91.447,63.596,131.953)
    OCF = @(164.713,112.311,127.149)
    CashFlowSBC = @(24.953,17.882,23.338)
    TotalSBC = @(27.1,17.9,23.9)
    AcquisitionsAndIntangibles = @(1.592,1.425,34.103)
    NetSecuritiesGain = @(24.620,22.266,126.755)
    ResearchExpense = @(61.087,42.515,55.891)
    Search = @(224.532,161.459,187.020)
    YouTube = @(40.367,28.984,32.145)
    Network = @(29.792,21.964,21.729)
    Subs = @(48.030,34.452,39.585)
    Cloud = @(58.705,41.041,75.505)
    Bets = @(1.537,1.167,1.165)
    RevenueHedge = @(-.127,-.060,.120)
    ServicesEBIT = @(139.404,99.272,119.290)
    CloudEBIT = @(13.910,8.597,26.533)
    BetsEBIT = @(-7.515,-3.898,-5.946)
    CorporateEBIT = @(-16.760,-10.866,-18.835)
}
$workingCashFlow = @(
    ,@(-8.779,-4.542,.907,12.939,.899,2.420)
    ,@(-3.582,-1.154,-2.906,-.771,6.299,1.317)
    ,@(-10.821,-10.959,-17.757,1.925,-.860,3.340)
)
$amortDisclosedCurrentYear = [decimal]'.920'

function Sum-Decimal($items) {
    [decimal]$total = 0
    foreach ($n in $items) { $total += [decimal]$n }
    return $total
}
function Assert-Close([decimal]$actual, [decimal]$expected, [string]$name) {
    if ([math]::Abs($actual - $expected) -gt [decimal]'.00000001') {
        throw "$name expected $expected, got $actual"
    }
}
function Discount([decimal]$rate, [int]$years) {
    [decimal]$denominator = 1
    for ($p = 1; $p -le $years; $p++) { $denominator *= 1 + $rate }
    return 1 / $denominator
}

Assert-Close (110 * (Discount ([decimal]'.10') 1)) 100 'Known PV'
if ($discountRate -ne [decimal]'.0934') { throw 'Source-rate arithmetic failed' }

$ttm = [ordered]@{}
foreach ($series in $baselineInputs.GetEnumerator()) {
    $values = $series.Value
    $ttm[$series.Key] = [decimal]$values[0] - [decimal]$values[1] + [decimal]$values[2]
}
$ttm.WorkingCapitalInvestment = -(Sum-Decimal $workingCashFlow[0]) +
    (Sum-Decimal $workingCashFlow[1]) - (Sum-Decimal $workingCashFlow[2])
Assert-Close $ttm.WorkingCapitalInvestment 30.491 'TTM broad ex-tax working capital'
$ttm.KnownMinimumDA = $ttm.PropertyDepreciation + $amortDisclosedCurrentYear
$ttm.OCFMinusCashCapex = $ttm.OCF - $ttm.CashCapex
Assert-Close (Sum-Decimal @($ttm.Search,$ttm.YouTube,$ttm.Network,$ttm.Subs,$ttm.Cloud,$ttm.Bets,$ttm.RevenueHedge)) $ttm.Revenue 'TTM segments'
Assert-Close (Sum-Decimal @($ttm.ServicesEBIT,$ttm.CloudEBIT,$ttm.BetsEBIT,$ttm.CorporateEBIT)) $ttm.EBIT 'TTM EBIT'

$reportedFinanceDebt = Sum-Decimal @($sept.Debt,$sept.FinanceLeases)
$openingFinancialAssets = Sum-Decimal @($sept.CashEquivalents,$sept.DebtSecurities,$sept.ListedEquity,$sept.PrivateSecurities)
$excludedClaims = Sum-Decimal @($sept.CurrentIncomeTax,$sept.UncertainIncomeTax,$sept.LegalPayable,$sept.BrokerPayable)
$operatingCapital = (Sum-Decimal @($sept.Equity,$reportedFinanceDebt,$liquidityFloor,$excludedClaims,$sept.SecuritiesDTL)) - $openingFinancialAssets
$fundingShare = $reportedFinanceDebt / $operatingCapital
$operatingCurrentLiabilities = [decimal]$sept.CurrentLiabilities -
    (Sum-Decimal @($sept.CurrentDebt,$sept.CurrentFinanceLease,$sept.CurrentOpLease,$sept.CapexPayables,
        $sept.LegalPayable,$sept.CurrentIncomeTax,$sept.BrokerPayable))
$reportedNwc = (Sum-Decimal @($sept.Receivables,$sept.Inventory,$sept.OtherCurrentAssets,$liquidityFloor)) -
    [decimal]$sept.GFiberBook - $operatingCurrentLiabilities
$reportedPlant = [decimal]$sept.PPE - [decimal]$sept.CapexPayables
$leaseCarry = [decimal]$sept.LeaseAsset - [decimal]$sept.LeaseDebt
$otherNet = $operatingCapital - $reportedNwc - $reportedPlant - [decimal]$sept.Intangibles - $leaseCarry
$twoMonths = [decimal]2 / 3
$oldNewDebt = $closingEUR + $closingCAD + $closingEnergy - $estimatedDebtIssueFees
$novCashBase = [decimal]$sept.CashEquivalents + [decimal]$sept.DebtSecurities +
    $twoMonths * ($q4OpCash - $q4CashCapex - $q4AwardWithholding - $q4FinancePrincipal) + $oldNewDebt -
    $anthropicPurchase - $annualPref / 4
$portfolioAfterClaims = [decimal]$sept.ListedEquity - [decimal]$sept.RestrictedSpaceX * $spaceXRestrictionDiscount +
    [decimal]$sept.PrivateSecurities * (1 - $privatePortfolioDiscount) + $anthropicPurchase -
    [decimal]$sept.SecuritiesDTL - $excludedClaims - $minorityOpeningValue
$startingNwc = $reportedNwc + $twoMonths * $q4WorkingCapitalBuild + $inaccessibleWaymoFunding
$startingPlant = $reportedPlant + $twoMonths * ($q4CashCapex + $q4FinanceCapex - $q4TangibleDepreciation)
$startingIntangibles = [decimal]$sept.Intangibles - $twoMonths * $q4IntangibleAmort
$startingDebt = $reportedFinanceDebt + $oldNewDebt + $inaccessibleWaymoFunding +
    $twoMonths * ($q4FinanceCapex - $q4FinancePrincipal)
$calendar26 = [decimal[]]@(for ($k = 0; $k -lt 7; $k++) { $fy26NineMonths[$k] + $q4Sales[$k] })
$calendar26WithHedge = (Sum-Decimal $calendar26) + $fy26ExcludedFX
$decemberFraction = [decimal[]]@(for ($k = 0; $k -lt 7; $k++) {
    if ($k -in 5,6) { [decimal]1 / 12 } else { (1 - $fy25NineMonths[$k] / $fy25[$k]) / 3 }
})

function Rebuild([string]$id, [decimal]$rate, [int]$step, [string]$variant) {
    $d = $cases[$id]
    $addAsia = $step -ge 1
    $priceWaymo = $step -ge 2
    [decimal]$novCash = $novCashBase
    [decimal]$debt = $startingDebt
    if ($addAsia) {
        $novCash += $asiaFace - $asiaFees
        $debt += $asiaFace - $asiaFees
    }
    [decimal]$excessAssets = $novCash - $liquidityFloor + $portfolioAfterClaims
    [decimal]$plant = $startingPlant
    [decimal]$intangibles = $startingIntangibles
    [decimal]$nwc = $startingNwc
    [decimal]$other = $otherNet
    [decimal]$equity = $plant + $intangibles + $nwc + $other + $leaseCarry - $debt
    [decimal]$previousRevenue = $calendar26WithHedge
    $lines = $calendar26.Clone()
    [decimal]$interestRate = $d.Interest
    [decimal]$g = $d.G
    [decimal]$rCapital = $d.R
    [decimal]$flowPV = 0
    $log = [Collections.Generic.List[object]]::new()
    for ($i = 0; $i -lt 10; $i++) {
        $p = $i + 1
        $changes = @(((1 + [decimal]$d.Volume[$i]) * (1 + [decimal]$d.Yield[$i]) - 1),
            $d.YouTube[$i],$d.Network[$i],$d.Subs[$i],$d.Hosted[$i],$d.TPU[$i],$d.Bets[$i])
        for ($k = 0; $k -lt 7; $k++) { $lines[$k] *= 1 + [decimal]$changes[$k] }
        if ($p -eq 1) {
            $fy27Total = Sum-Decimal $lines
            for ($k = 0; $k -lt 7; $k++) {
                $lines[$k] += $q4Sales[$k] / 3 - $lines[$k] * $decemberFraction[$k]
            }
        }
        $seller = $id -eq 'E' -and $p -eq $eSaleYear
        if ($seller) { $lines[2] *= 1 - $eSaleNetworkShare }
        [decimal]$rev = Sum-Decimal $lines
        [decimal]$depreciation = $plant * [decimal]$d.Dep[$i]
        [decimal]$amort = $amortLegacy[$i]
        if ($p -ge 3) { $amort = [math]::Max([decimal]0, $amort + [decimal]'.10' * ($intangibles - 3)) }
        [decimal]$da = $depreciation + $amort
        $cashUnitCost = @(([decimal]$d.SearchTAC[$i] + [decimal]$d.SearchCost[$i]),.49,.73,.50,$d.HostCost[$i],$d.TPUCost[$i],.60)
        [decimal]$direct = 0
        for ($k = 0; $k -lt 7; $k++) { $direct += $lines[$k] * [decimal]$cashUnitCost[$k] }
        [decimal]$grossProfit = $rev - $direct - [decimal]'.72' * $da
        [decimal]$overheads = $rev * ([decimal]$d.Sales[$i] + [decimal]$d.RD[$i] + [decimal]$d.GA[$i] - [decimal]'.012') +
            [decimal]$d.BetsCost[$i] + [decimal]'.28' * $da
        if ($id -eq 'E') { $overheads += $eSaleTransition[$i] }
        [decimal]$ebit = $grossProfit - $overheads

        [decimal]$cashTax = $baseTax[$i]
        [decimal]$interest = $debt * $interestRate
        if ($priceWaymo -and $p -le $waymoMaturityPeriod) {
            [decimal]$portion = 1
            if ($p -eq $waymoMaturityPeriod) { $portion = $waymoLastPeriodFraction }
            $interest += $inaccessibleWaymoFunding * ($waymoBase + $waymoContractSpread - $interestRate) * $portion
        }
        [decimal]$preferred = 0
        if ($p -le 3) { $preferred = $annualPref * (4 - [math]::Max([decimal]0, $p - 2) * 2) / 4 }
        [decimal]$cash = $rev * [decimal]'.05' + $inaccessibleWaymoFunding
        [decimal]$ar = $rev * [decimal]$d.AR
        [decimal]$inv = [decimal]'2.8' + $lines[3] * [decimal]'.04' + $lines[5] * [decimal]$d.INV
        [decimal]$otherCA = $rev * [decimal]$d.OCA
        [decimal]$liabRate = $d.OCL
        if ($p -eq 1) { $liabRate = $initialTradeLiabilityRatio }
        if ($p -eq 2) { $liabRate = ($initialTradeLiabilityRatio + $liabRate) / 2 }
        [decimal]$trade = $rev * $liabRate
        [decimal]$nextNwc = $cash + $ar + $inv + $otherCA - $trade
        [decimal]$boughtIP = $rev * [decimal]$d.IP
        [decimal]$disposalCash = 0
        [decimal]$disposedOther = 0
        [decimal]$disposedPlant = 0
        if ($p -eq 1) {
            $disposalCash = $buyerNetCashGFiber
            $disposedOther = [decimal]$sept.GFiberBook
        }
        if ($seller) {
            $disposalCash += $eSaleNetCash
            $disposedPlant = $eSaleNetBook
        }
        [decimal]$otherReinvestment = $boughtIP - $disposalCash
        [decimal]$capex = 0
        if ($variant -in 'Freeze','Literal' -and $p -gt $fadeYear) {
            $ebit = $rev * $preFade.Margin
            $da = $rev * $preFade.DARatio
            $depreciation = $da - $amort
            $capex = $rev * $preFade.CapexRatio
            $nextNwc = $rev * $preFade.WCRatio
            $trade = $cash + $ar + $inv + $otherCA - $nextNwc
        } elseif ($p -eq 1) {
            $capex = ((1 - $capexInterestEmbedded) *
                ($q4CashCapex * 4 + [decimal]$d.FY27Cash * 11) + $q4FinanceCapex * 4 +
                [decimal]$d.FY27Finance * 11) / 12
        } elseif ($p -le $fadeYear) {
            $capex = $rev * [decimal]$d.Capex[$i-1]
        } else {
            [decimal]$fade = [decimal]($p - $fadeYear) / (10 - $fadeYear)
            $capex = (1 - $fade) * $rev * $preFade.CapexRatio +
                $fade * ($da - ($nextNwc - $nwc) - $otherReinvestment + $g / $rCapital * $ebit * (1 - $cashTax))
        }
        [decimal]$income = ($ebit - $interest) * (1 - $cashTax) + $usableExistingCredits[$i] - $preferred - [decimal]$d.RiskCash[$i]
        [decimal]$wcInvest = $nextNwc - $nwc
        [decimal]$investment = $capex - $da + $wcInvest + $otherReinvestment
        [decimal]$netDebt = [math]::Max(-$debt,$fundingShare * $investment)
        if ($variant -eq 'NoNew') { $netDebt = 0 }
        if ($variant -eq 'RepayOnly') { $netDebt = [math]::Min([decimal]0,$netDebt) }
        [decimal]$flow = $income + $da - $capex - $wcInvest - $otherReinvestment + $netDebt
        $flowPV += $flow * (Discount $rate $p)
        $plant += $capex - $depreciation - $disposedPlant
        $intangibles += $boughtIP - $amort
        $other -= $disposedOther
        $nwc = $nextNwc
        $debt += $netDebt
        $equity += $income - $flow + $disposalCash - $disposedPlant - $disposedOther
        [decimal]$leases = [decimal]$sept.LeaseDebt + $rouScale * ($rev - $calendar26WithHedge)
        [decimal]$owedForCapex = [decimal]'.18' * $capex
        [decimal]$assets = $cash + $ar + $inv + $otherCA + $plant + $owedForCapex + $intangibles + $other + $leases + $leaseCarry
        [decimal]$operatingLiabilities = $trade + $owedForCapex + $leases
        Assert-Close $assets ($operatingLiabilities + $debt + $equity) "$id/$variant/$p operating balance sheet"
        if ($plant -lt 0 -or $intangibles -lt 0 -or $capex -lt 0 -or $depreciation -lt 0) { throw "$id/$variant/$p invalid asset or capex" }
        $row = [pscustomobject]@{
            ID=$id; Year=$p; Date=$valuationDate.AddYears($p).ToString('yyyy-MM-dd')
            Revenue=$rev; Growth=$rev / $previousRevenue - 1; Search=$lines[0]; YT=$lines[1]; Network=$lines[2]
            Subs=$lines[3]; Hosted=$lines[4]; TPU=$lines[5]; Bets=$lines[6]
            GM=$grossProfit / $rev; EBIT=$ebit; Margin=$ebit / $rev; Interest=$interest; CommonNI=$income; DA=$da
            Capex=$capex; WCI=$wcInvest; OtherI=$otherReinvestment; NetI=$investment; Borrow=$netDebt; OwnerCF=$flow
            NWC=$nwc; DARatio=$da/$rev; CapexRatio=$capex/$rev; WCRatio=$nwc/$rev; Asset=$assets
            OpLiab=$operatingLiabilities; Debt=$debt; Equity=$equity
        }
        $log.Add($row)
        if ($p -eq $fadeYear) { $preFade = $row }
        $previousRevenue = $rev
    }
    [decimal]$lastRevenue = $rev * (1 + $g)
    [decimal]$nopat = $ebit * (1 + $g) * (1 - $baseTax[9])
    [decimal]$common = $nopat - $debt * $interestRate * (1 - $baseTax[9])
    [decimal]$netI11 = $g / $rCapital * $nopat
    if ($variant -eq 'Literal') {
        $netI11 = $lastRevenue * ($preFade.CapexRatio - $preFade.DARatio + [decimal]$d.IP) + $nwc * $g
    }
    [decimal]$loan11 = $fundingShare * $netI11
    if ($variant -eq 'NoNew') { $loan11 = 0 }
    if ($variant -eq 'RepayOnly') { $loan11 = [math]::Min([decimal]0,$loan11) }
    [decimal]$flow11 = $common - $netI11 + $loan11
    [decimal]$terminal = $flow11 / ($rate - $g)
    [decimal]$pvTerminal = $terminal * (Discount $rate 10)
    [decimal]$unfloored = ($flowPV + $pvTerminal + $excessAssets) / $shares
    if ($variant -ne 'Literal') { Assert-Close $netI11 ($nopat * $g / $rCapital) "$id terminal investment" }
    if ([math]::Abs($log[9].Growth - $g) -gt [decimal]'.02') { throw "$id period-ten growth misses fade" }
    return [pscustomobject]@{
        ID=$id; Step=$step; Variant=$variant; P=[decimal]$d.Prob; FY27=$fy27Total; Excess=$excessAssets
        Price=[math]::Max([decimal]0,$unfloored); Unfloored=$unfloored; ExplicitPV=$flowPV; TV=$terminal; TerminalPV=$pvTerminal
        Growth=$g; R=$rCapital; NOPAT11=$nopat; NetI11=$netI11; NI11=$common; DebtDraw11=$loan11; Flow11=$flow11; Rows=$log
    }
}

$recoveryAsset = (Sum-Decimal @($distress.Liquid,$distress.OtherOpAssetsAndIP)) +
    [decimal]$sept.ListedEquity * [decimal]$distress.MarketableRealization +
    ([decimal]$sept.PrivateSecurities + $anthropicPurchase) * [decimal]$distress.PrivateRealization +
    [decimal]$sept.Receivables * [decimal]$distress.CustomerCollection +
    [decimal]$sept.Inventory * [decimal]$distress.InventoryRealization + [decimal]$distress.PPEAtEvent * [decimal]$distress.PPERealization
$recoveryClaim = $operatingCurrentLiabilities + $excludedClaims + $minorityOpeningValue +
    (Sum-Decimal @($distress.DebtAtEvent,$distress.WindDownLease,$distress.IncrementalSupplyClaims,$distress.BackstopClaims,$distress.Administration))
$unflooredF = ($recoveryAsset - $recoveryClaim) * (Discount $discountRate $distress.Year) / $shares
[decimal]$pF = '.01'
$baseF = [math]::Max([decimal]0,$unflooredF)
$original = @{}
$corrected = @{}
$sensitivities = @()
$changelog = @()
[decimal[]]$weighted = @(0,0,0)
[decimal]$probability = $pF
foreach ($id in $cases.Keys) {
    $base = Rebuild $id $discountRate 0 'Base'
    $asia = Rebuild $id $discountRate 1 'Base'
    $full = Rebuild $id $discountRate 2 'Base'
    $original[$id] = $base
    $corrected[$id] = $full
    $probability += $base.P
    $weighted[0] += $base.P * $base.Price
    $weighted[1] += $asia.P * $asia.Price
    $weighted[2] += $full.P * $full.Price
    $changelog += [pscustomobject]@{Finding='R1'; ID=$id; Probability=$base.P; Before=$base.Price; After=$asia.Price}
    $changelog += [pscustomobject]@{Finding='R2'; ID=$id; Probability=$base.P; Before=$asia.Price; After=$full.Price}
    $sensitivities += [pscustomobject]@{
        ID=$id
        Minus100=(Rebuild $id ($discountRate - [decimal]'.01') 2 'Base').Price
        Plus100=(Rebuild $id ($discountRate + [decimal]'.01') 2 'Base').Price
        NoNewBorrowing=(Rebuild $id $discountRate 2 'RepayOnly').Price
        NoNetDebtChange=(Rebuild $id $discountRate 2 'NoNew').Price
        Freeze=(Rebuild $id $discountRate 2 'Freeze').Price
        LiteralFreeze=(Rebuild $id $discountRate 2 'Literal').Price
        LiteralTerminalNetI=(Rebuild $id $discountRate 2 'Literal').NetI11
    }
}
if ($probability -ne 1) { throw "Probability total $probability" }
for ($step = 0; $step -lt $weighted.Count; $step++) { $weighted[$step] += $baseF * $pF }

# The independent rebuild above uses only input assumptions and reported figures.
# Compare results with Model files only after computing the rebuild.
if (Test-Path ./03-model-values.csv) {
    foreach ($old in (Import-Csv ./03-model-values.csv)) {
        $a = $original[$old.ID]
        Assert-Close $a.Price ([decimal]$old.PerShare) "$($old.ID) old per share"
        Assert-Close $a.ExplicitPV ([decimal]$old.PVFlows) "$($old.ID) old explicit PV"
        Assert-Close $a.TerminalPV ([decimal]$old.PVTV) "$($old.ID) old terminal PV"
    }
}
if (Test-Path ./03-model-schedules.csv) {
    $map = @{Revenue='Rev'; EBIT='EBIT'; CommonNI='CommonNI'; DA='DA'; Capex='Capex'; WCI='WCI'; OtherI='OtherI';
        Borrow='Borrow'; OwnerCF='OwnerCF'; Asset='OpAssets'; OpLiab='OpLiab'; Debt='Debt'; Equity='Equity'}
    foreach ($row in (Import-Csv ./03-model-schedules.csv)) {
        $independent = $original[$row.ID].Rows[([int]$row.Year - 1)]
        if ($row.Date -ne $independent.Date) { throw "Period date mismatch for $($row.ID) $($row.Year)" }
        foreach ($key in $map.Keys) {
            Assert-Close $independent.$key ([decimal]$row.($map[$key])) "$($row.ID) $($row.Year) $key"
        }
    }
}
$baseSummary = foreach ($id in $cases.Keys) { $original[$id] | Select-Object * -ExcludeProperty Rows }
$correctedSummary = foreach ($id in $cases.Keys) { $corrected[$id] | Select-Object * -ExcludeProperty Rows }
$constants = [pscustomobject]@{
    Date=$valuationDate.ToString('yyyy-MM-dd'); Shares=$shares; Treasury=$treasury; ERP=$erp; Rate=$discountRate
    DebtShare=$fundingShare; AsiaFace=$asiaFace; AsiaNet=$asiaFace-$asiaFees
    ExcessBefore=$original.A.Excess; ExcessAfter=$corrected.A.Excess
    DebtBefore=$startingDebt; DebtAfter=$startingDebt+$asiaFace-$asiaFees
    WaymoRateProxy=$waymoBase+$waymoContractSpread; Probability=$probability
    RecoveryAsset=$recoveryAsset; RecoveryClaim=$recoveryClaim; FUnfloored=$unflooredF; F=$baseF
    WeightedBefore=$weighted[0]; WeightedAsia=$weighted[1]; WeightedAfter=$weighted[2]
}
$ttm.GetEnumerator() | Format-Table -AutoSize
$constants | Format-List
$baseSummary | Format-Table ID,Price,ExplicitPV,TerminalPV -AutoSize
$correctedSummary | Format-Table ID,Price,FY27,ExplicitPV,TerminalPV,NOPAT11,NetI11,Flow11 -AutoSize
$sensitivities | Format-Table -AutoSize
$changelog | Format-Table -AutoSize
if ($Export) {
    $constants | Export-Csv -NoTypeInformation ./04-refute-constants.csv
    $correctedSummary | Export-Csv -NoTypeInformation ./04-refute-values.csv
    $sensitivities | Export-Csv -NoTypeInformation ./04-refute-sensitivities.csv
    $changelog | Export-Csv -NoTypeInformation ./04-refute-changes.csv
    $schedule = foreach ($id in $cases.Keys) { $corrected[$id].Rows }
    $schedule | Export-Csv -NoTypeInformation ./04-refute-schedules.csv
}





