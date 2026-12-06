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

if (([decimal]'0.04' + [decimal]'0.055') -ne [decimal]'0.095') { throw 'Decimal addition check failed.' }
$known = [decimal]110 / ([decimal]1 + [decimal]'.10')
if ([decimal]::Round($known,10) -ne [decimal]100) { throw 'Discount check failed.' }

function Get-Sum([decimal[]]$items) {
    [decimal]$amount = 0
    foreach ($item in $items) { $amount += $item }
    return $amount
}

[decimal]$sepDebt = [decimal]$sept.Debt + [decimal]$sept.FinanceLeases
[decimal]$secTotal = [decimal]$sept.CashEquivalents + [decimal]$sept.DebtSecurities + [decimal]$sept.ListedEquity + [decimal]$sept.PrivateSecurities
[decimal]$legacyTax = [decimal]$sept.CurrentIncomeTax + [decimal]$sept.UncertainIncomeTax
[decimal]$legacyClaims = $legacyTax + [decimal]$sept.LegalPayable
[decimal]$valuationClaims = $legacyClaims + [decimal]$sept.BrokerPayable
[decimal]$sepIC = [decimal]$sept.Equity + $sepDebt - $secTotal + $liquidityFloor + $valuationClaims + [decimal]$sept.SecuritiesDTL
[decimal]$debtShare = $sepDebt / $sepIC
[decimal]$sepTradeLiabilities = [decimal]$sept.CurrentLiabilities - [decimal]$sept.CurrentDebt - [decimal]$sept.CurrentFinanceLease - [decimal]$sept.CurrentOpLease - [decimal]$sept.CapexPayables - [decimal]$sept.LegalPayable - [decimal]$sept.CurrentIncomeTax - [decimal]$sept.BrokerPayable
[decimal]$sepNWC = [decimal]$sept.Receivables + [decimal]$sept.Inventory + [decimal]$sept.OtherCurrentAssets - [decimal]$sept.GFiberBook + $liquidityFloor - $sepTradeLiabilities
[decimal]$sepNetPPE = [decimal]$sept.PPE - [decimal]$sept.CapexPayables
[decimal]$leaseNet = [decimal]$sept.LeaseAsset - [decimal]$sept.LeaseDebt
[decimal]$sepOther = $sepIC - $sepNWC - $sepNetPPE - [decimal]$sept.Intangibles - $leaseNet
[decimal]$novDebtProceeds = $closingEUR + $closingCAD + $closingEnergy - $estimatedDebtIssueFees
[decimal]$octNov = [decimal]2 / [decimal]3
[decimal]$dec = [decimal]1 / [decimal]3
[decimal]$novOpCashFlow = $q4OpCash * $octNov
[decimal]$novCashCapex = $q4CashCapex * $octNov
[decimal]$novWithholding = $q4AwardWithholding * $octNov
[decimal]$novFinancePrincipal = $q4FinancePrincipal * $octNov
[decimal]$novFinanceAsset = $q4FinanceCapex * $octNov
[decimal]$novPreferredCash = $annualPref / 4
[decimal]$cashAndDebtSecuritiesNov = [decimal]$sept.CashEquivalents + [decimal]$sept.DebtSecurities + $novOpCashFlow - $novCashCapex - $novWithholding - $novFinancePrincipal + $novDebtProceeds - $anthropicPurchase - $novPreferredCash
[decimal]$listedValue = [decimal]$sept.ListedEquity - [decimal]$sept.RestrictedSpaceX * $spaceXRestrictionDiscount
[decimal]$privateValue = [decimal]$sept.PrivateSecurities * (1 - $privatePortfolioDiscount) + $anthropicPurchase
[decimal]$excess = $cashAndDebtSecuritiesNov - $liquidityFloor + $listedValue + $privateValue - [decimal]$sept.SecuritiesDTL - $valuationClaims - $minorityOpeningValue

$opening = @{
    Debt = $sepDebt + $novDebtProceeds + $inaccessibleWaymoFunding + $novFinanceAsset - $novFinancePrincipal
    NWC  = $sepNWC + $q4WorkingCapitalBuild * $octNov + $inaccessibleWaymoFunding
    NetPPE = $sepNetPPE + $novCashCapex + $novFinanceAsset - $q4TangibleDepreciation * $octNov
    IP = [decimal]$sept.Intangibles - $q4IntangibleAmort * $octNov
    Other = $sepOther
    OpLease = [decimal]$sept.LeaseDebt
}
$opening['IC'] = $opening.NWC + $opening.NetPPE + $opening.IP + $opening.Other + $leaseNet
$opening['Equity'] = $opening.IC - $opening.Debt
$fy26 = [decimal[]]@(for ($i=0; $i -lt $specs.Count; $i++) { $fy26NineMonths[$i] + $q4Sales[$i] })
$novCashRunRate = (Get-Sum $fy26) + $fy26ExcludedFX
$decShare = [decimal[]]@(for ($i=0; $i -lt $specs.Count; $i++) {
    if ($fy25[$i] -eq 0 -or $i -eq 6) { [decimal]1 / 12 }
    else { ($fy25[$i] - $fy25NineMonths[$i]) / $fy25[$i] / 3 }
})

function Get-Case([hashtable]$case, [string]$id, [decimal]$rate, [decimal]$leverage, [hashtable]$freeze, [switch]$LiteralTerminalFreeze) {
    [decimal]$factor = 1
    [decimal]$pvFlows = 0
    $begin = $opening
    $salesPrior = $fy26
    [decimal]$revenuePrior = $novCashRunRate
    $schedule = [Collections.Generic.List[object]]::new()
    for ($i=0; $i -lt 10; $i++) {
        $year = $i + 1
        $sales = [decimal[]]@(
            $salesPrior[0] * (1 + [decimal]$case.Volume[$i]) * (1 + [decimal]$case.Yield[$i])
            $salesPrior[1] * (1 + [decimal]$case.YouTube[$i])
            $salesPrior[2] * (1 + [decimal]$case.Network[$i])
            $salesPrior[3] * (1 + [decimal]$case.Subs[$i])
            $salesPrior[4] * (1 + [decimal]$case.Hosted[$i])
            $salesPrior[5] * (1 + [decimal]$case.TPU[$i])
            $salesPrior[6] * (1 + [decimal]$case.Bets[$i])
        )
        if ($year -eq 1) {
            $fy27Sales = $sales.Clone()
            for ($j=0; $j -lt $sales.Length; $j++) { $sales[$j] = $sales[$j] * (1 - $decShare[$j]) + $q4Sales[$j] * $dec }
        }
        if ($id -eq 'E' -and $year -eq $eSaleYear) { $sales[2] *= (1 - $eSaleNetworkShare) }
        [decimal]$services = Get-Sum $sales[0..3]
        [decimal]$cloud = $sales[4] + $sales[5]
        [decimal]$revenue = $services + $cloud + $sales[6]

        [decimal]$tangibleDep = $begin.NetPPE * [decimal]$case.Dep[$i]
        [decimal]$amort = $amortLegacy[$i]
        if ($year -gt 2) { $amort += [decimal]'.10' * ($begin.IP - [decimal]3) }
        if ($amort -lt 0) { $amort = 0 }
        [decimal]$da = $tangibleDep + $amort
        [decimal]$tac = $sales[0] * [decimal]$case.SearchTAC[$i] + $sales[2] * [decimal]'.68'
        [decimal]$serviceCost = $sales[0] * [decimal]$case.SearchCost[$i] + $sales[1] * [decimal]'.49' + $sales[2] * [decimal]'.05' + $sales[3] * [decimal]'.50'
        [decimal]$directCloudCost = $sales[4] * [decimal]$case.HostCost[$i] + $sales[5] * [decimal]$case.TPUCost[$i]
        [decimal]$costOfSales = $tac + $serviceCost + $directCloudCost + $sales[6] * [decimal]'.60' + $da * [decimal]'.72'
        [decimal]$marketing = $revenue * [decimal]$case.Sales[$i]
        [decimal]$research = $revenue * ([decimal]$case.RD[$i] - [decimal]'.012') + [decimal]$case.BetsCost[$i] + $da * [decimal]'.24'
        [decimal]$betsEBIT = $sales[6] * [decimal]'.40' - [decimal]$case.BetsCost[$i]
        [decimal]$admin = $revenue * [decimal]$case.GA[$i] + $da * [decimal]'.04'
        if ($id -eq 'E') { $admin += $eSaleTransition[$i] }
        [decimal]$ebit = $revenue - $costOfSales - $marketing - $research - $admin
        [decimal]$cashTax = $baseTax[$i]
        [decimal]$nopat = $ebit * (1 - $cashTax)
        [decimal]$interest = $begin.Debt * [decimal]$case.Interest
        [decimal]$tax = ($ebit - $interest) * $cashTax - $usableExistingCredits[$i]
        [decimal]$pref = 0
        if ($year -le 2) { $pref = $annualPref }
        elseif ($year -eq 3) { $pref = $annualPref / 2 }
        [decimal]$commonNI = $ebit - $interest - $tax - $pref - [decimal]$case.RiskCash[$i]

        [decimal]$cash = $revenue * [decimal]'.05' + $inaccessibleWaymoFunding
        [decimal]$receivable = $revenue * [decimal]$case.AR
        [decimal]$inventory = [decimal]2.8 + $sales[3] * [decimal]'.04' + $sales[5] * [decimal]$case.INV
        [decimal]$otherCA = $revenue * [decimal]$case.OCA
        [decimal]$liabilityRatio = [decimal]$case.OCL
        if ($year -eq 1) { $liabilityRatio = $initialTradeLiabilityRatio }
        elseif ($year -eq 2) { $liabilityRatio = ($initialTradeLiabilityRatio + $liabilityRatio) / 2 }
        [decimal]$currentLiabilities = $revenue * $liabilityRatio
        [decimal]$nwc = $cash + $receivable + $inventory + $otherCA - $currentLiabilities
        [decimal]$wcInvestment = $nwc - $begin.NWC
        [decimal]$ipBuy = $revenue * [decimal]$case.IP
        [decimal]$netProceeds = 0
        [decimal]$bookOutPPE = 0
        [decimal]$bookOutOther = 0
        if ($year -eq 1) {
            $netProceeds = $buyerNetCashGFiber
            $bookOutOther = [decimal]$sept.GFiberBook
        }
        if ($id -eq 'E' -and $year -eq $eSaleYear) {
            $netProceeds += $eSaleNetCash
            $bookOutPPE = $eSaleNetBook
        }
        [decimal]$otherInvestment = $ipBuy - $netProceeds
        if ($year -eq 1) {
            [decimal]$capex = ($q4CashCapex * (1 - $capexInterestEmbedded) + $q4FinanceCapex) * $dec +
                ([decimal]$case.FY27Cash * (1 - $capexInterestEmbedded) + [decimal]$case.FY27Finance) * ([decimal]11 / 12)
        } elseif ($year -le $fadeYear) { [decimal]$capex = $revenue * [decimal]$case.Capex[$i-1] }
        else {
            [decimal]$blend = [decimal]($year - $fadeYear) / [decimal](10 - $fadeYear)
            [decimal]$target = $da - $wcInvestment - $otherInvestment + [decimal]$case.G / [decimal]$case.R * $nopat
            [decimal]$capex = (1 - $blend) * $schedule[$fadeYear-1].CapexRatio * $revenue + $blend * $target
        }
        if ($null -ne $freeze -and $year -gt $fadeYear) {
            # Hold the year-six operating ratios through the terminal year.
            $da = [decimal]$freeze.DA * $revenue
            $tangibleDep = $da - $amort
            $ebit = [decimal]$freeze.Margin * $revenue
            # Keep operating expense allocation visible while fixing the combined margin.
            $costOfSales = $revenue - $ebit - $marketing - $research - $admin
            $nopat = $ebit * (1 - $cashTax)
            $tax = ($ebit - $interest) * $cashTax - $usableExistingCredits[$i]
            $commonNI = $ebit - $interest - $tax - $pref - [decimal]$case.RiskCash[$i]
            $nwc = [decimal]$freeze.WC * $revenue
            $currentLiabilities = $cash + $receivable + $inventory + $otherCA - $nwc
            $wcInvestment = $nwc - $begin.NWC
            $capex = [decimal]$freeze.Capex * $revenue
        }

        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherInvestment
        [decimal]$borrow = $leverage * $netInvestment
        if ($borrow -lt -$begin.Debt) { $borrow = -$begin.Debt }
        [decimal]$ocf = $commonNI - $netInvestment + $borrow
        [decimal]$debt = $begin.Debt + $borrow
        [decimal]$endPPE = $begin.NetPPE + $capex - $tangibleDep - $bookOutPPE
        [decimal]$endIP = $begin.IP + $ipBuy - $amort
        [decimal]$endOther = $begin.Other - $bookOutOther
        [decimal]$endLease = [decimal]$opening.OpLease + $rouScale * ($revenue - $novCashRunRate)
        [decimal]$endROU = $endLease + $leaseNet
        [decimal]$deferredCapex = [decimal]'.18' * $capex
        [decimal]$grossPPE = $endPPE + $deferredCapex
        [decimal]$operatingAssets = $cash + $receivable + $inventory + $otherCA + $grossPPE + $endIP + $endOther + $endROU
        [decimal]$opLiabilities = $currentLiabilities + $deferredCapex + $endLease
        [decimal]$investedCapital = $operatingAssets - $opLiabilities
        [decimal]$equity = $begin.Equity + $commonNI + $netProceeds - $bookOutOther - $bookOutPPE - $ocf
        if ([math]::Abs($operatingAssets - $opLiabilities - $debt - $equity) -gt [decimal]'.00000001') {
            throw "Balance-sheet check failed for $id period $year."
        }
        if ($endIP -lt 0 -or $capex -lt 0 -or $tangibleDep -lt 0) { throw "Negative operating asset, capex or depreciation in $id period $year." }
        $factor /= (1 + $rate)
        $pvFlows += $ocf * $factor
        $row = [pscustomobject][ordered]@{
            ID=$id; Year=$year; Date=$valuationDate.AddYears($year).ToString('yyyy-MM-dd')
            Search=$sales[0]; YT=$sales[1]; Network=$sales[2]; Subs=$sales[3]; Services=$services
            Hosted=$sales[4]; TPU=$sales[5]; Cloud=$cloud; Bets=$sales[6]; Rev=$revenue
            Growth=$revenue / $revenuePrior - 1; TAC=$tac; COGS=$costOfSales; GM=1 - $costOfSales / $revenue
            Sales=$marketing; RD=$research; GA=$admin; SBC=$revenue*$sbcShare[$i]; BetsEBIT=$betsEBIT; EBIT=$ebit; Margin=$ebit / $revenue
            Interest=$interest; Tax=$tax; Risk=[decimal]$case.RiskCash[$i]; Pref=$pref; CommonNI=$commonNI; NOPAT=$nopat
            DA=$da; Capex=$capex; WCI=$wcInvestment; OtherI=$otherInvestment; Borrow=$borrow
            OwnerCF=$ocf; PVOwnerCF=$ocf*$factor
            Cash=$cash; AR=$receivable; Inventory=$inventory; OtherCA=$otherCA; TradeLiab=$currentLiabilities; NWC=$nwc
            PPE=$grossPPE; CapexPayable=$deferredCapex; NetPPE=$endPPE; IP=$endIP; ROU=$endROU; OpLease=$endLease
            OtherNet=$endOther; OpAssets=$operatingAssets; OpLiab=$opLiabilities; IC=$investedCapital; Debt=$debt; Equity=$equity
            DA_Ratio=$da/$revenue; CapexRatio=$capex/$revenue; WC_Ratio=$nwc/$revenue; IP_Ratio=$ipBuy/$revenue
        }
        $schedule.Add($row)
        $salesPrior = $sales
        $revenuePrior = $revenue
        $begin = @{ Debt=$debt; NWC=$nwc; NetPPE=$endPPE; IP=$endIP; Other=$endOther; Equity=$equity }
    }

    $last = $schedule[9]
    if ([math]::Abs($last.Growth - [decimal]$case.G) -gt [decimal]0.02) {
        throw "Period-ten growth in $id must converge to terminal growth."
    }
    [decimal]$g = [decimal]$case.G
    [decimal]$rNewCapital = [decimal]$case.R
    [decimal]$p11Revenue = $last.Rev * (1 + $g)
    [decimal]$p11EBIT = $p11Revenue * $last.Margin
    [decimal]$p11TaxRate = $baseTax[9]
    [decimal]$p11NOPAT = $p11EBIT * (1 - $p11TaxRate)
    [decimal]$p11Int = $last.Debt * [decimal]$case.Interest
    [decimal]$p11NI = ($p11EBIT - $p11Int) * (1 - $p11TaxRate)
    [decimal]$p11WCI = $g * $last.NWC
    [decimal]$p11DA = $last.DA_Ratio * $p11Revenue
    [decimal]$p11IP = $last.IP_Ratio * $p11Revenue
    [decimal]$reinvestmentRate = $g / $rNewCapital
    [decimal]$p11Reinvestment = $reinvestmentRate * $p11NOPAT
    [decimal]$p11Capex = $p11Reinvestment + $p11DA - $p11WCI - $p11IP
    if ($null -ne $freeze -and $LiteralTerminalFreeze) {
        $p11Capex = [decimal]$freeze.Capex * $p11Revenue
        $p11Reinvestment = $p11Capex - $p11DA + $p11WCI + $p11IP
        $reinvestmentRate = $p11Reinvestment / $p11NOPAT
    }
    [decimal]$p11Borrow = $leverage * $p11Reinvestment
    [decimal]$p11CF = $p11NI - $p11Reinvestment + $p11Borrow
    [decimal]$tv = $p11CF / ($rate - $g)
    [decimal]$pvtv = $tv * $factor
    [decimal]$unfloored = $pvFlows + $pvtv + $excess
    return [pscustomobject][ordered]@{
        ID=$id; Name=$case.Name; Probability=[decimal]$case.Prob; FY27=Get-Sum $fy27Sales; PVFlows=$pvFlows; TV=$tv; PVTV=$pvtv
        Excess=$excess; Unfloored=$unfloored; Floor=[math]::Max([decimal]0,$unfloored); PerShare=[math]::Max([decimal]0,$unfloored)/$shares
        G=$g; R=$rNewCapital; ReinvestRate=$reinvestmentRate; TRev=$p11Revenue; TEBIT=$p11EBIT; TNOPAT=$p11NOPAT; TInt=$p11Int; TNI=$p11NI
        TDA=$p11DA; TCapex=$p11Capex; TWCI=$p11WCI; TIP=$p11IP; TNetInv=$p11Reinvestment; TBorrow=$p11Borrow; TCF=$p11CF
        Schedule=$schedule; CalendarSales=$fy27Sales
    }
}

$answers = [ordered]@{}
$variants = [Collections.Generic.List[object]]::new()
[decimal]$weighted = 0
[decimal]$probability = 0
foreach ($id in $cases.Keys) {
    $case = $cases[$id]
    $value = Get-Case $case $id $discountRate $debtShare $null
    $answers[$id] = $value
    $pre = $value.Schedule[$fadeYear-1]
    $hold = @{Margin=$pre.Margin; DA=$pre.DA_Ratio; Capex=$pre.CapexRatio; WC=$pre.WC_Ratio}
    $low = Get-Case $case $id ($discountRate-[decimal]'.01') $debtShare $null
    $high = Get-Case $case $id ($discountRate+[decimal]'.01') $debtShare $null
    $noDebt = Get-Case $case $id $discountRate 0 $null
    $frozen = Get-Case $case $id $discountRate $debtShare $hold
    $literalFreeze = Get-Case $case $id $discountRate $debtShare $hold -LiteralTerminalFreeze
    $variants.Add([pscustomobject]@{
        ID=$id; Low=$low.PerShare; High=$high.PerShare; NoBorrow=$noDebt.PerShare; Frozen=$frozen.PerShare
        FrozenUnfloored=$frozen.Unfloored; LiteralFrozen=$literalFreeze.PerShare; LiteralFrozenReinvestment=$literalFreeze.ReinvestRate
        Margin=$pre.Margin; CapexRatio=$pre.CapexRatio; DA_Ratio=$pre.DA_Ratio; WC_Ratio=$pre.WC_Ratio
    })
    $weighted += $value.PerShare * $value.Probability
    $probability += $value.Probability
}

[decimal]$recoveryAssets = [decimal]$distress.Liquid + [decimal]$sept.ListedEquity*[decimal]$distress.MarketableRealization +
    ([decimal]$sept.PrivateSecurities + $anthropicPurchase)*[decimal]$distress.PrivateRealization +
    [decimal]$sept.Receivables*[decimal]$distress.CustomerCollection + [decimal]$sept.Inventory*[decimal]$distress.InventoryRealization +
    [decimal]$distress.PPEAtEvent*[decimal]$distress.PPERealization + [decimal]$distress.OtherOpAssetsAndIP
[decimal]$recoveryClaims = [decimal]$distress.DebtAtEvent + $sepTradeLiabilities + [decimal]$distress.WindDownLease +
    $valuationClaims + [decimal]$distress.IncrementalSupplyClaims + [decimal]$distress.BackstopClaims + [decimal]$distress.Administration +
    $minorityOpeningValue
# By period three preferred has converted. Common recoveries are floored at the event.
[decimal]$recoveryDiscount = 1
for ($i=1; $i -le $distress.Year; $i++) { $recoveryDiscount /= (1 + $discountRate) }
$recoveryRaw = ($recoveryAssets - $recoveryClaims) * $recoveryDiscount
$recovery = [math]::Max([decimal]0, $recoveryRaw) / $shares
$weighted += $recovery * [decimal]'.01'
$probability += [decimal]'.01'
if ($probability -ne 1) { throw 'Probabilities do not sum to one.' }

$histIC = foreach ($v in $historic) {
    [decimal]$v.Equity+[decimal]$v.Borrowing+[decimal]$v.Finance-[decimal]$v.Sec-[decimal]$v.Private+[decimal]$v.Cash+[decimal]$v.SecTax+[decimal]$v.Legacy
}
$constants = [pscustomobject][ordered]@{
    DiscountRate=$discountRate; Shares=$shares; L=$debtShare; Excess=$excess; CashAndSecuritiesNov=$cashAndDebtSecuritiesNov
    Q4Rev=Get-Sum $q4Sales; FY26Rev=$novCashRunRate; Q4CashCapex=$q4CashCapex; NovOpCashFlow=$novOpCashFlow; NovCashCapex=$novCashCapex
    NovWithholding=$novWithholding; NovFinancePrincipal=$novFinancePrincipal; NovFinanceAsset=$novFinanceAsset
    NovPreferredCash=$novPreferredCash; NovParentDebtNet=$novDebtProceeds; ListedAfterDiscount=$listedValue
    PrivateAfterDiscount=$privateValue; LegacyClaims=$legacyClaims; BrokerPayable=$sept.BrokerPayable; ESaleIncomeCheck=$eSaleIncomeValue
    SepIC=$sepIC; SepDebt=$sepDebt; SepNWC=$sepNWC; SepNetPPE=$sepNetPPE; SepOther=$sepOther
    NovIC=$opening.IC; NovDebt=$opening.Debt; NovNWC=$opening.NWC; NovNetPPE=$opening.NetPPE; NovIP=$opening.IP; NovOwnerEquity=$opening.Equity
    HistIC2024=$histIC[0]; HistIC2025=$histIC[1]; ROIC2025=$fy25EBIT*(1-$referenceTax)/(($histIC[0]+$histIC[1])/2)
    HistICSep2025=$histIC[2]; TTMROICProxy=$ttmEBIT*(1-$referenceTax)/(($histIC[2]+$sepIC)/2)
    DistressAssets=$recoveryAssets; DistressClaims=$recoveryClaims; DistressRawPV=$recoveryRaw; DistressPerShare=$recovery
    Weighted=$weighted
}

function Show-RoundedTable($items, [string[]]$columns) {
    foreach ($item in $items) {
        $line = [ordered]@{}
        foreach ($column in $columns) {
            $v = $item.$column
            if ($v -is [decimal]) { $line[$column] = [decimal]::Round($v, 3) }
            else { $line[$column] = $v }
        }
        [pscustomobject]$line
    }
}
$constants | Format-List | Out-String -Width 200
Show-RoundedTable $answers.Values @('ID','FY27','PVFlows','TV','PVTV','Excess','Unfloored','Floor','PerShare','G','R','ReinvestRate') | Format-Table -AutoSize | Out-String -Width 240
Show-RoundedTable $variants @('ID','Low','High','NoBorrow','Frozen','LiteralFrozen','LiteralFrozenReinvestment','Margin','CapexRatio','DA_Ratio','WC_Ratio') | Format-Table -AutoSize | Out-String -Width 240
foreach ($answer in $answers.Values) {
    Show-RoundedTable @($answer) @('ID','TRev','TEBIT','TNOPAT','TInt','TNI','TDA','TCapex','TWCI','TIP','TNetInv','TBorrow','TCF') | Format-Table -AutoSize | Out-String -Width 240
    Show-RoundedTable $answer.Schedule @('ID','Year','Search','YT','Network','Subs','Hosted','TPU','Bets','Rev','Growth') | Format-Table -AutoSize | Out-String -Width 115
    Show-RoundedTable $answer.Schedule @('ID','Year','COGS','Sales','RD','GA','EBIT','Margin','Interest','Tax','Pref','Risk','CommonNI') | Format-Table -AutoSize | Out-String -Width 115
    Show-RoundedTable $answer.Schedule @('ID','Year','DA','Capex','WCI','OtherI','Borrow','OwnerCF','OpAssets','OpLiab','Debt','Equity') | Format-Table -AutoSize | Out-String -Width 115
}
if ($Export) {
    $constants | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-model-constants.csv') -NoTypeInformation
    $variants | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-model-sensitivities.csv') -NoTypeInformation
    $answers.Values | Select-Object * -ExcludeProperty Schedule,CalendarSales | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-model-values.csv') -NoTypeInformation
    $answers.Values | ForEach-Object { $_.Schedule } | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-model-schedules.csv') -NoTypeInformation
}
