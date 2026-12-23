$ErrorActionPreference = 'Stop'

# All financial amounts and common shares in millions. Rates below are fractions.
# Treasury Daily Treasury Par Yield Curve Rates, Dec 18 2026; NYU Stern ERP, Dec 1.
$riskFree = 0.0498
$premium = 0.0462
$g = 0.0275
$shares = 168.548545
$baseTax = 0.25
$excessReturn = 0.13
$valuationDate = [datetime]'2026-12-21'
$forecastYears = 10
$researchMargins = @(0.1507,0.0561)
$historyPretax = @(95.440,142.636,280.627,75.996)
$historyTaxProvision = @(27.632,43.447,-112.810,15.806)
$historyCashTaxes = @(11.664,82.317,21.630,22.609)

# PEGA FY2025 10-K, Q3 2026 10-Q, FY25 and Q3 releases; forecasts are judgments.
$nineMonth = @(637.890, 222.498, 232.458, 151.202)
$quarter3 = @(218.925, 72.653, 55.578, 46.203)
$priorQ4 = @(193.487, 79.305, 178.215, 53.310)
$q4 = @(235.0, 70.0, 150.0, 47.0)
$q4GrossMargins = @(.780,.920,.995,-.060)
$q4OperatingCosts = @{ Sales=164.0; Research=82.0; General=36.0; Sbc=36.0 }
$q4Other2026 = @{ Legal=10.0; Restructuring=3.0; NetInterestIncome=2.0; NineMonthNetIncome=60.190; NineMonthDilutedShares=173.064 }
$startingAcv = @(1040.0, 253.0, 417.0)
$stub2026 = @((10/92), (10/92), 0.18, (10/92))
$laterStub = @(0.030, 0.030, 0.075, 0.030)
$bridge = @{
    MarketableAndCash=309.711; Domestic=101.700; CfoBeforeAccruedSettlement=155.0
    AccruedSettlementPaid=16.0; Capex=5.4; Buybacks=54.0; Dividend=4.906
    DomesticShareOfOperatingCash=0.60; MinimumCash=90.0; Venture=21.313; VentureRealization=0.75
    Debt=0.0; LatestEquity=549.061; FY26FullQuarterReportedCfo=155.0; FY26FullQuarterCapex=6.0
}
$opening = @{
    Cash=90.0; Billed=225.0; Unbilled=246.0; Contract=58.0; OtherAssets=113.0
    Deferred=500.0; OtherLiabilities=268.0; LeaseAsset=54.0; LeaseLiability=69.0
    Commission=91.0; Fixed=56.0; Goodwill=81.270; GrowthAssets=0.0; Debt=0.0; Settlement=0.0
}
$baseWc = @{
    Cash=0.0515; Billed=0.130; Contract=0.033; OtherAssets=0.064
    OtherLiabilities=0.153; LeaseAsset=0.030; LeaseLiability=0.038; Commission=0.058
}
# Portion of incremental run-rate investment built before the explicit horizon ends.
$growthSpendPhase = @(0,0,0,0,0,0,0.20,0.45,0.75,1.00)
$agreementInterest = 0.058
$fundedSettlementAccrued = 475.0
$fundedSettlementPaid = @(0,300,50,50,50,25,0,0,0,0)
$defaultCase = @{
    SalePeriod=2; Sales=1650.0; SaleMultiple=1.0; EstateCash=175.0
    Secured=90.0; Administration=85.0; OtherPriority=30.0; Appian=2180.0
    OtherUnsecured=35.0; Receivables=400.0; ReceivableRecovery=0.75
    Fixed=60.0; FixedRecovery=0.40; IP=140.0; VentureRecovery=10.0; OperatingEstateClaims=320.0
}

# Inputs are chronological FY2027-36. Cloud volume is existing expansion net of churn.
# New production ACV is a fraction of opening Cloud ACV; migration is neutral per
# dollar of removed license/support ACV. License and maintenance retention are
# net of organic expansion/adds and before migrations. Timing is revenue/avg ACV.
$commonPrice = @(0.010,0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015)
$commonLicensePrice = @(0.00,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01)
$smallLegal = @(34,38,6,0,0,0,0,0,0,0)
$taxRelief = @(7,7,6,5,4,2,0,0,0,0)
$config = [ordered]@{
    C = @{
        Name='Cloud Conversion'; Probability=0.50; Target5=2450; Target10=3300; R=$excessReturn
        Existing=@(.038,.050,.048,.043,.037,.031,.027,.021,.015,.012)
        New=@(.055,.059,.053,.049,.046,.043,.037,.030,.022,.016)
        Price=$commonPrice; LicensePrice=$commonLicensePrice
        Migration=@(.09,.09,.09,.08,.08,.07,.07,.06,.05,.04)
        LicenseBase=@(1.02,1.02,1.015,1.015,1.01,1.01,1.00,1.00,1.00,1.00)
        MaintBase=@(.99,.985,.98,.98,.98,.98,.98,.98,.98,.98)
        Delivery=@(.963,.965,.970,.973,.977,.980,.983,.985,.988,.990)
        Timing=@(1.015,1.02,1.01,1.00,.99,.99,.98,.98,.98,.98)
        ServiceGrowth=@(-.035,-.025,-.02,-.01,0,.015,.02,.02,.02,.02)
        CloudGM=@(.767,.782,.792,.800,.807,.814,.818,.822,.817,.813)
        MaintGM=@(.922,.922,.920,.917,.914,.910,.907,.903,.900,.898)
        ServiceGM=@(-.065,-.040,-.020,-.010,0,.005,.010,.010,.005,0)
        Sales=@(.377,.361,.351,.343,.337,.331,.327,.323,.325,.329)
        RD=@(.192,.191,.188,.185,.181,.179,.176,.174,.175,.176)
        GA=@(.091,.088,.086,.085,.084,.083,.082,.082,.082,.083)
        Sbc=@(.083,.080,.077,.074,.071,.069,.067,.066,.066,.066)
        Capex=@(.012,.011,.0105,.010,.010,.010,.010,.010,.010,.010)
        DA=@(.008,.008,.008,.008,.008,.008,.008,.008,.008,.008)
        Unbilled=.60; Deferred=@(.438,.438,.438,.437,.435,.433,.43,.428,.425,.425)
        Relief=$taxRelief; Legal=$smallLegal; Financing=@(0,0,0,0,0,0,0,0,0,0)
    }
    B = @{
        Name='Modernization Breakout'; Probability=0.20; Target5=3150; Target10=5300; R=$excessReturn
        Existing=@(.042,.072,.068,.064,.058,.051,.045,.035,.016,.009)
        New=@(.067,.141,.139,.120,.105,.097,.088,.070,.024,.012)
        Price=@(.010,.018,.018,.018,.018,.017,.017,.017,.014,.014); LicensePrice=$commonLicensePrice
        Migration=@(.10,.105,.105,.10,.095,.09,.08,.07,.06,.05)
        LicenseBase=@(1.025,1.03,1.03,1.02,1.02,1.015,1.01,1.00,1.00,1.00)
        MaintBase=@(.99,.985,.98,.98,.98,.98,.98,.98,.98,.98)
        Delivery=@(.962,.966,.971,.977,.981,.985,.988,.990,.992,.992)
        Timing=@(1.02,1.02,1.02,1.015,1.01,1.00,.99,.99,.99,.99)
        ServiceGrowth=@(-.01,.05,.07,.07,.065,.055,.045,.035,.030,.025)
        CloudGM=@(.761,.768,.779,.791,.804,.814,.821,.826,.827,.824)
        MaintGM=@(.922,.920,.917,.913,.911,.907,.904,.901,.899,.898)
        ServiceGM=@(-.065,-.050,-.025,-.010,.005,.010,.020,.020,.015,.010)
        Sales=@(.383,.374,.365,.351,.340,.330,.322,.316,.314,.316)
        RD=@(.195,.204,.198,.192,.185,.180,.176,.173,.172,.173)
        GA=@(.093,.090,.088,.086,.085,.084,.083,.082,.081,.082)
        Sbc=@(.084,.084,.081,.079,.076,.074,.071,.070,.070,.070)
        Capex=@(.014,.014,.014,.013,.012,.011,.0105,.0105,.0105,.0105)
        DA=@(.008,.008,.0085,.009,.009,.009,.009,.009,.009,.009)
        Unbilled=.58; Deferred=@(.439,.442,.444,.444,.442,.440,.436,.433,.430,.430)
        Relief=@(8,8,6,5,3,1,0,0,0,0); Legal=$smallLegal; Financing=@(0,0,0,0,0,0,0,0,0,0)
    }
    E = @{
        Name='Switching Barriers Erode'; Probability=0.15; Target5=1450; Target10=1400; R=$null
        Existing=@(.027,-.033,-.064,-.080,-.075,-.045,-.033,-.020,-.012,-.006)
        New=@(.042,.036,.031,.026,.027,.028,.028,.027,.026,.027)
        Price=@(.000,-.015,-.025,-.025,-.020,-.015,-.010,-.005,.002,.009)
        LicensePrice=@(-.01,-.02,-.025,-.025,-.02,-.015,-.01,-.005,0,.01)
        Migration=@(.075,.070,.064,.058,.052,.046,.044,.040,.033,.030)
        LicenseBase=@(.980,.940,.900,.900,.920,.935,.950,.963,.975,.984)
        MaintBase=@(.975,.960,.943,.940,.948,.954,.960,.966,.973,.985)
        Delivery=@(.960,.964,.967,.973,.976,.978,.983,.986,.987,.987)
        Timing=@(1.00,.99,.98,.98,.98,.98,.98,.98,.98,.98)
        ServiceGrowth=@(-.075,-.080,-.080,-.060,-.045,-.02,-.01,0,.015,.02)
        CloudGM=@(.760,.754,.748,.741,.739,.741,.744,.749,.748,.746)
        MaintGM=@(.918,.910,.901,.890,.880,.878,.878,.880,.880,.879)
        ServiceGM=@(-.08,-.09,-.07,-.045,-.025,0,.005,.005,0,0)
        Sales=@(.390,.382,.370,.356,.345,.335,.326,.320,.321,.322)
        RD=@(.196,.189,.182,.174,.167,.162,.158,.156,.157,.158)
        GA=@(.099,.100,.099,.094,.091,.088,.083,.080,.081,.082)
        Sbc=@(.083,.081,.078,.074,.070,.066,.063,.062,.062,.062)
        Capex=@(.010,.010,.009,.0085,.008,.008,.008,.008,.008,.008)
        DA=@(.008,.008,.0075,.0075,.0075,.0075,.0075,.0075,.0075,.0075)
        Unbilled=.55; Deferred=@(.420,.407,.396,.385,.378,.373,.368,.365,.360,.360)
        Relief=@(5,5,4,4,3,3,2,1,0,0)
        Legal=@(49,48,13,6,0,0,0,0,0,0); Financing=@(0,0,0,0,0,0,0,0,0,0)
    }
    A = @{
        Name='Funded Legal Loss'; Probability=0.10; Target5=2150; Target10=2900; R=$excessReturn
        Existing=@(.033,.028,.027,.037,.040,.035,.030,.025,.016,.012)
        New=@(.046,.023,.025,.039,.044,.040,.036,.029,.019,.017)
        Price=@(.008,.006,.010,.012,.014,.015,.015,.015,.015,.015)
        LicensePrice=@(-.005,0,.005,.006,.008,.01,.01,.01,.01,.01)
        Migration=@(.085,.075,.075,.075,.074,.07,.065,.06,.052,.046)
        LicenseBase=@(1.005,.975,.980,.995,1.005,1.01,1.01,1.01,1.01,1.01)
        MaintBase=@(.985,.978,.978,.981,.984,.984,.984,.984,.985,.988)
        Delivery=@(.962,.963,.966,.971,.976,.979,.981,.985,.987,.989)
        Timing=@(1.007,.985,.985,.990,.995,1.00,1.00,.99,.99,.99)
        ServiceGrowth=@(-.04,-.065,-.04,-.02,0,.01,.02,.025,.025,.025)
        CloudGM=@(.765,.763,.773,.782,.793,.804,.812,.816,.811,.808)
        MaintGM=@(.920,.915,.911,.907,.904,.901,.900,.899,.899,.899)
        ServiceGM=@(-.075,-.080,-.056,-.037,-.02,-.012,0,.005,0,0)
        Sales=@(.382,.376,.369,.359,.349,.341,.336,.331,.332,.334)
        RD=@(.194,.187,.185,.182,.180,.179,.178,.177,.177,.178)
        GA=@(.095,.097,.093,.091,.089,.087,.086,.085,.085,.086)
        Sbc=@(.083,.080,.077,.074,.071,.069,.067,.066,.066,.066)
        Capex=@(.011,.010,.009,.009,.009,.009,.010,.010,.010,.010)
        DA=@(.008,.008,.008,.008,.008,.008,.008,.008,.008,.008)
        Unbilled=.60; Deferred=@(.433,.427,.422,.420,.420,.420,.422,.423,.424,.425)
        Relief=@(6,6,5,5,4,3,0,0,0,0)
        Legal=@(50,310,50,50,50,25,0,0,0,0); Financing=@(0,150,-35,-45,-70,0,0,0,0,0)
        SettlementPaid=$fundedSettlementPaid; SettlementExpense=@(0,$fundedSettlementAccrued,0,0,0,0,0,0,0,0)
    }
}

function Sum-Values($Values) {
    return ($Values | Measure-Object -Sum).Sum
}

$r = $riskFree + $premium
$l = $bridge.Debt / ($bridge.LatestEquity + $bridge.Debt - $bridge.MarketableAndCash)
$domesticCash = $bridge.Domestic + $bridge.DomesticShareOfOperatingCash * $bridge.CfoBeforeAccruedSettlement - $bridge.AccruedSettlementPaid - $bridge.Capex - $bridge.Buybacks - $bridge.Dividend
$globalCash = $bridge.MarketableAndCash + $bridge.CfoBeforeAccruedSettlement - $bridge.AccruedSettlementPaid - $bridge.Capex - $bridge.Buybacks - $bridge.Dividend
$excess = [math]::Max(0,$domesticCash - $bridge.MinimumCash) + $bridge.Venture * $bridge.VentureRealization
$fy26 = (Sum-Values $nineMonth) + (Sum-Values $q4)
$stubRevenue = @(0..3 | ForEach-Object { $q4[$_]*$stub2026[$_] })
$stubOperatingFraction = 10/92
$taxShieldFace = (7.5*0.21 + 4.0*0.05 + 10.7 + 118*0.25)
$taxShieldAtValuation = (3.5*0.21 + 3.0*0.05 + 8.5 + 90*0.25)
$awsCloudPackage = .990

function Get-OpeningOperatingCapital($Position) {
    $assets = Sum-Values @($Position.Cash,$Position.Billed,$Position.Unbilled,$Position.Contract,$Position.OtherAssets,$Position.LeaseAsset,$Position.Commission,$Position.Fixed,$Position.Goodwill,$Position.GrowthAssets)
    $liabilities = Sum-Values @($Position.Deferred,$Position.OtherLiabilities,$Position.LeaseLiability,$Position.Settlement)
    return $assets - $liabilities
}

function New-RevenueForecast($Case) {
    $cloud, $maint, $license = $startingAcv
    $consult = $nineMonth[3] + $q4[3]
    $prior = $q4
    $periods = for ($i=0; $i -lt $forecastYears; $i++) {
        $nextMaint = $maint * $Case.MaintBase[$i] * (1+$Case.LicensePrice[$i]) * (1-$Case.Migration[$i])
        $nextLicense = $license * $Case.LicenseBase[$i] * (1+$Case.LicensePrice[$i]) * (1-$Case.Migration[$i])
        $migrated = $Case.Migration[$i] * ($maint * $Case.MaintBase[$i] + $license * $Case.LicenseBase[$i]) * (1+$Case.LicensePrice[$i])
        $netNew = $cloud * $Case.New[$i] * (1+$Case.Price[$i])
        $nextCloud = $cloud * (1+$Case.Existing[$i]) * (1+$Case.Price[$i]) + $netNew + $migrated
        $consult *= 1 + $Case.ServiceGrowth[$i]
        $calendar = @(
            ($cloud+$nextCloud)/2 * $Case.Delivery[$i]
            ($maint+$nextMaint)/2
            ($license+$nextLicense)/2 * $Case.Timing[$i]
            $consult
        )
        $priorTail = $laterStub
        if ($i -eq 0) { $priorTail = $stub2026 }
        $period = for ($j=0; $j -lt 4; $j++) {
            $calendar[$j] * (1-$laterStub[$j]) + $prior[$j] * $priorTail[$j]
        }
        [pscustomobject]@{
            Year=$i+1; Cloud=$period[0]; Maintenance=$period[1]; License=$period[2]; Service=$period[3]
            Revenue=(Sum-Values $period); ACV=$nextCloud+$nextMaint+$nextLicense
            CloudACV=$nextCloud; NewCloudACV=$netNew; MigratedACV=$migrated; Calendar=(Sum-Values $calendar)
        }
        $cloud, $maint, $license = $nextCloud, $nextMaint, $nextLicense
        $prior = $calendar
    }
    return $periods
}

function Get-Costs($Case,$Sales,$Index) {
    $gross = $Sales.Cloud*$Case.CloudGM[$Index] + $Sales.Maintenance*$Case.MaintGM[$Index] + $Sales.License*.995 + $Sales.Service*$Case.ServiceGM[$Index]
    $salesCost = $Sales.Revenue * $Case.Sales[$Index]
    $research = $Sales.Revenue * $Case.RD[$Index]
    $general = $Sales.Revenue * $Case.GA[$Index]
    $sbc = $Sales.Revenue * $Case.Sbc[$Index]
    if ($Index -eq 0) {
        $firstYearRate = @($Case.CloudGM[0],$Case.MaintGM[0],.995,$Case.ServiceGM[0])
        for ($stream=0; $stream -lt 4; $stream++) {
            $gross += $stubRevenue[$stream]*($q4GrossMargins[$stream]-$firstYearRate[$stream])
        }
        $revenue2027 = $Sales.Revenue - (Sum-Values $stubRevenue)
        $salesCost = $revenue2027*$Case.Sales[0] + $stubOperatingFraction*$q4OperatingCosts.Sales
        $research = $revenue2027*$Case.RD[0] + $stubOperatingFraction*$q4OperatingCosts.Research
        $general = $revenue2027*$Case.GA[0] + $stubOperatingFraction*$q4OperatingCosts.General
        $sbc = $revenue2027*$Case.Sbc[0] + $stubOperatingFraction*$q4OperatingCosts.Sbc
    }
    $ebit = $gross - $salesCost - $research - $general
    return [pscustomobject]@{Gross=$gross; SalesCost=$salesCost; Research=$research; General=$general; Sbc=$sbc; Ebit=$ebit; Margin=$ebit/$Sales.Revenue}
}

function Invoke-Valuation($Case,$Discount,$Peak,$NoBorrowing) {
    $return = $Case.R
    if ($null -eq $return) { $return = $Discount }
    $revenues = @(New-RevenueForecast $Case)
    $costs = @(for ($i=0; $i -lt $forecastYears; $i++) { Get-Costs $Case $revenues[$i] $i })
    $highest = 0
    for ($i=1; $i -lt $forecastYears; $i++) {
        if ($costs[$i].Margin -gt $costs[$highest].Margin) { $highest=$i }
    }

    $prior = $opening.Clone()
    $equity = (Get-OpeningOperatingCapital $prior) - $prior.Debt
    $priorGrowthRevenue = $fy26
    $pv = 0.0
    $results = for ($i=0; $i -lt $forecastYears; $i++) {
        $sales = $revenues[$i]
        $revenue = $sales.Revenue
        $cost = $costs[$i]
        $ratioIndex = $i
        $ratioSales = $sales
        if ($Peak -and $i -gt $highest) {
            $ratioIndex = $highest
            $ratioSales = $revenues[$highest]
            $scale = $revenue / $ratioSales.Revenue
            $peakCost = $costs[$highest]
            $cost = [pscustomobject]@{
                Gross=$peakCost.Gross*$scale; SalesCost=$peakCost.SalesCost*$scale
                Research=$peakCost.Research*$scale; General=$peakCost.General*$scale; Sbc=$peakCost.Sbc*$scale
                Ebit=$peakCost.Ebit*$scale; Margin=$peakCost.Margin
            }
        }
        $wc = @{
            Cash=$baseWc.Cash*$revenue; Billed=$baseWc.Billed*$revenue
            Unbilled=$Case.Unbilled*$ratioSales.License/$ratioSales.Revenue*$revenue
            Contract=$baseWc.Contract*$revenue; OtherAssets=$baseWc.OtherAssets*$revenue
            Deferred=$Case.Deferred[$ratioIndex]*($ratioSales.Cloud+$ratioSales.Maintenance)/$ratioSales.Revenue*$revenue
            OtherLiabilities=$baseWc.OtherLiabilities*$revenue; LeaseAsset=$baseWc.LeaseAsset*$revenue
            LeaseLiability=$baseWc.LeaseLiability*$revenue
            Commission=$baseWc.Commission*($ratioSales.Cloud+$ratioSales.Maintenance+$ratioSales.License)/$ratioSales.Revenue*$revenue
        }
        $otherAssetKeys = @('Cash','Billed','Unbilled','Contract','OtherAssets','LeaseAsset')
        $liabilityKeys = @('Deferred','OtherLiabilities','LeaseLiability')
        $wcAssets = Sum-Values ($otherAssetKeys | ForEach-Object { $wc[$_] })
        $settlementMovement = 0.0
        if ($Case.ContainsKey('SettlementPaid')) {
            $settlementMovement = $Case.SettlementExpense[$i] - $Case.SettlementPaid[$i]
        }
        $wc.Settlement = $prior.Settlement + $settlementMovement
        $operatingLiabilities = (Sum-Values ($liabilityKeys | ForEach-Object { $wc[$_] })) + $wc.Settlement
        $priorWc = (Sum-Values ($otherAssetKeys | ForEach-Object { $prior[$_] })) - (Sum-Values ($liabilityKeys | ForEach-Object { $prior[$_] })) - $prior.Settlement
        $endWc = $wcAssets - $operatingLiabilities
        $changeWc = $endWc - $priorWc
        $changeComm = $wc.Commission - $prior.Commission
        $capex = $Case.Capex[$ratioIndex]*$revenue
        $da = $Case.DA[$ratioIndex]*$revenue
        $organicInvestment = $capex - $da + $changeWc + $changeComm
        # Explicitly allow cash for acquired deployment capabilities as the business
        # reaches terminal scale. These assets are net of renewal/amortization.
        $sameMixSteadyInvestment = $capex - $da + $g*($endWc+$wc.Settlement+$wc.Commission)
        $requiredNetInvestment = ($g/$return)*$cost.Ebit*(1-$baseTax)
        $externalInvestment = $growthSpendPhase[$i]*[math]::Max(0,$requiredNetInvestment-$sameMixSteadyInvestment)
        $netInvestment = $organicInvestment + $externalInvestment
        $netBorrowing = 0.0
        if (!$NoBorrowing) {
            $netBorrowing = $l*$netInvestment + $Case.Financing[$i]
        }
        $interest = $prior.Debt * $agreementInterest
        $corePretax = $cost.Ebit - $interest
        $cashTax = [math]::Max(0, $corePretax*$baseTax-$Case.Relief[$i])
        $legalExpense = $Case.Legal[$i] + $settlementMovement
        $normalizedNetIncome = $corePretax - $cashTax
        $afterSpecials = $normalizedNetIncome - $legalExpense
        $owner = $afterSpecials - $netInvestment + $netBorrowing
        $pvCash = $owner / [math]::Pow(1+$Discount,$sales.Year)
        $pv += $pvCash
        $fixed = $prior.Fixed + $capex - $da
        $growthAssets = $prior.GrowthAssets + $externalInvestment
        $assets = $wcAssets + $wc.Commission + $fixed + $prior.Goodwill + $growthAssets
        $debt = $prior.Debt + $netBorrowing
        $equity += $afterSpecials - $owner
        $check = $assets - $operatingLiabilities - $debt - $equity
        if ([math]::Abs($check) -gt 0.0001) { throw "Operating balance sheet is out of balance in year $($sales.Year)." }
        [pscustomobject]@{
            Year=$sales.Year; Cloud=$sales.Cloud; Maint=$sales.Maintenance; License=$sales.License; Consulting=$sales.Service; Revenue=$revenue
            Growth=$revenue/$priorGrowthRevenue-1; ACV=$sales.ACV; CloudACV=$sales.CloudACV; CloudNew=$sales.NewCloudACV; Migrated=$sales.MigratedACV; Calendar=$sales.Calendar
            Gross=$cost.Gross; SalesCost=$cost.SalesCost; Research=$cost.Research; General=$cost.General; Ebit=$cost.Ebit; Margin=$cost.Margin
            Sbc=$cost.Sbc; Interest=$interest; Tax=$cashTax; Relief=$Case.Relief[$i]; NormNI=$normalizedNetIncome
            Legal=$legalExpense; LegalPaid=$Case.Legal[$i]; SettlementPayable=$wc.Settlement
            CommonNI=$afterSpecials; Capex=$capex; DA=$da; DeltaWC=$changeWc; DeltaCommission=$changeComm
            External=$externalInvestment; OtherReinvestment=$changeComm+$externalInvestment
            NetInvest=$netInvestment; Borrowing=$netBorrowing; Owner=$owner; PV=$pvCash
            Cash=$wc.Cash; Billed=$wc.Billed; Unbilled=$wc.Unbilled; Contract=$wc.Contract; OtherAssets=$wc.OtherAssets
            LeaseAsset=$wc.LeaseAsset; LeaseLiability=$wc.LeaseLiability; Deferred=$wc.Deferred; OtherLiabilities=$wc.OtherLiabilities
            NWC=$endWc; Commission=$wc.Commission; Fixed=$fixed; Goodwill=$prior.Goodwill; GrowthAssets=$growthAssets
            OpAssets=$assets; OpLiabilities=$operatingLiabilities; Debt=$debt; Equity=$equity; BalanceCheck=$check
        }
        $wc.Fixed=$fixed
        $wc.Goodwill=$prior.Goodwill
        $wc.GrowthAssets=$growthAssets
        $wc.Debt=$debt
        $prior=$wc
        $priorGrowthRevenue=$revenue
    }

    $last = $results[-1]
    $terminalRevenue = $last.Revenue*(1+$g)
    $terminalEbit = $terminalRevenue*$last.Margin
    $terminalNopat = $terminalEbit*(1-$baseTax)
    $terminalInterest = $last.Debt*$agreementInterest
    $terminalTax = ($terminalEbit-$terminalInterest)*$baseTax
    $terminalNI = $terminalEbit-$terminalInterest-$terminalTax
    $terminalInvestment = ($g/$return)*$terminalNopat
    $terminalRecurring = ($last.Capex-$last.DA)*(1+$g) + $g*($last.NWC+$last.Commission)
    $terminalBorrowing = 0.0
    if (!$NoBorrowing) { $terminalBorrowing=$l*$terminalInvestment }
    $terminalOwner = $terminalNI-$terminalInvestment+$terminalBorrowing
    $terminalValue = $terminalOwner/($Discount-$g)
    $pvTerminal = $terminalValue/[math]::Pow(1+$Discount,$forecastYears)
    return [pscustomobject]@{
        Schedules=$results; Rate=$Discount; R=$return; PeakYear=$highest+1; PVExplicit=$pv
        TerminalSales=$terminalRevenue; TerminalEBIT=$terminalEbit; TerminalNOPAT=$terminalNopat
        TerminalNI=$terminalNI; TerminalTax=$terminalTax; TerminalInterest=$terminalInterest; TerminalInvest=$terminalInvestment
        TerminalRecurring=$terminalRecurring; TerminalResidual=$terminalInvestment-$terminalRecurring
        TerminalBorrowing=$terminalBorrowing; TerminalOCF=$terminalOwner; TerminalValue=$terminalValue
        PVTerminal=$pvTerminal; Equity=$pv+$pvTerminal+$excess; Price=($pv+$pvTerminal+$excess)/$shares
        Target5=$Case.Target5; Target10=$Case.Target10
    }
}

function Write-Table($Path,$Rows,$Columns) {
    $names = @($Columns.Keys)
    $table = @(
        '| '+($names -join ' | ')+' |'
        '| '+(($names | ForEach-Object {'---:'}) -join ' | ')+' |'
    )
    foreach ($row in $Rows) {
        $values = foreach ($name in $names) {
            $property = $Columns[$name]
            if ($property.EndsWith('%')) { '{0:N1}%' -f (100*$row.($property.TrimEnd('%'))) }
            elseif ($property -eq 'Year') { $row.Year.ToString() }
            else { '{0:N1}' -f $row.$property }
        }
        $table += '| '+($values -join ' | ')+' |'
    }
    $table | Set-Content -LiteralPath (Join-Path $PSScriptRoot $Path) -Encoding UTF8
}

$all = [ordered]@{}
$valuation = @()
foreach ($id in $config.Keys) {
    $case = $config[$id]
    $v = Invoke-Valuation $case $r $false $false
    $p5Gap = $v.Schedules[4].Revenue/$case.Target5 - 1
    $p10Gap = $v.Schedules[-1].Revenue/$case.Target10 - 1
    if ([math]::Abs($p5Gap) -gt .25 -or [math]::Abs($p10Gap) -gt .25) { throw "Research size variance above 25% for $id." }
    if ([math]::Abs($v.Schedules[-1].Growth-$g) -gt .021) { throw "P10 growth is outside terminal band for $id." }
    if ($taxShieldAtValuation -gt $taxShieldFace -or (Sum-Values $v.Schedules.Relief) -gt $taxShieldAtValuation) { throw "Tax benefit exceeds estimated available tax assets for $id." }
    $all[$id]=$v
    $v.Schedules | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-$id-schedule.csv") -NoTypeInformation -Encoding UTF8
    Write-Table "02-model-$id-income.md" $v.Schedules ([ordered]@{
        P='Year'; Cloud='Cloud'; Maint='Maint'; License='License'; Consult='Consulting'; Sales='Revenue'
        GP='Gross'; SAndM='SalesCost'; RD='Research'; GA='General'; EBIT='Ebit'; 'Margin %'='Margin%'; SBC='Sbc'
    })
    Write-Table "02-model-$id-cash-flow.md" $v.Schedules ([ordered]@{
        P='Year'; Int='Interest'; Tax='Tax'; NNI='NormNI'; Legal='Legal'; Common='CommonNI'
        Capex='Capex'; 'D&A'='DA'; 'dWC'='DeltaWC'; 'Other reinv.'='OtherReinvestment'; 'Net inv.'='NetInvest'; DebtFlow='Borrowing'; OCF='Owner'; PV='PV'
    })
    Write-Table "02-model-$id-balance.md" $v.Schedules ([ordered]@{
        P='Year'; OA='OpAssets'; OL='OpLiabilities'; NWC='NWC'; Commissions='Commission'; Fixed='Fixed'; Settlement='SettlementPayable'
        'Growth assets'='GrowthAssets'; Debt='Debt'; 'Op equity'='Equity'
    })
    Write-Table "02-model-$id-revenue-assumptions.md" $v.Schedules ([ordered]@{
        P='Year'; CalendarSales='Calendar'; Sales='Revenue'; 'Growth %'='Growth%'; ACV='ACV'; CloudACV='CloudACV'; NewCloudACV='CloudNew'; MigratedACV='Migrated'
    })
    $valuation += [pscustomobject]@{
        ID=$id; Name=$case.Name; Probability=$case.Probability; Price=$v.Price
        Minus=(Invoke-Valuation $case ($r-.01) $false $false).Price
        Plus=(Invoke-Valuation $case ($r+.01) $false $false).Price
        NoDraw=(Invoke-Valuation $case $r $false $true).Price
        Peak=(Invoke-Valuation $case $r $true $false).Price
    }
    '{0}: P5 {1:N1} ({2:P1}); P10 {3:N1} ({4:P1}); P10 growth {5:P2}; value {6:N2}' -f $id,$v.Schedules[4].Revenue,$p5Gap,$v.Schedules[-1].Revenue,$p10Gap,$v.Schedules[-1].Growth,$v.Price
}

$sale = $defaultCase.Sales*$defaultCase.SaleMultiple
$legalClaims = Sum-Values @($defaultCase.Appian,$defaultCase.OtherUnsecured)
$priority = Sum-Values @($defaultCase.Secured,$defaultCase.Administration,$defaultCase.OtherPriority)
$unfloored = $sale+$defaultCase.EstateCash+$defaultCase.VentureRecovery-$priority-$legalClaims
$liquidation = $defaultCase.EstateCash+$defaultCase.Receivables*$defaultCase.ReceivableRecovery+$defaultCase.Fixed*$defaultCase.FixedRecovery+$defaultCase.IP+$defaultCase.VentureRecovery-$priority-$legalClaims-$defaultCase.OperatingEstateClaims
$defaultPV = [math]::Max(0,$unfloored)/[math]::Pow(1+$r,$defaultCase.SalePeriod)
$valuation += [pscustomobject]@{ID='D'; Name='Judgment Forces Restructuring'; Probability=.05; Price=$defaultPV/$shares; Minus=0; Plus=0; NoDraw=0; Peak=0}
$weighted = Sum-Values ($valuation | ForEach-Object { $_.Probability*$_.Price })
if ([math]::Abs((Sum-Values $valuation.Probability)-1) -gt .000001) { throw 'Probabilities do not sum to one.' }
$summary = @(
    '| ID | Name | Probability | Per-share value |'
    '|---|---|---:|---:|'
)
$sensitivity = @(
    '| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at peak margin |'
    '|---|---:|---:|---:|---:|'
)
foreach ($row in $valuation) {
    $summary += ('| {0} | {1} | {2:N2} | ${3:N2} |' -f $row.ID,$row.Name,$row.Probability,$row.Price)
    $sensitivity += ('| {0} | ${1:N2} | ${2:N2} | ${3:N2} | ${4:N2} |' -f $row.ID,$row.Minus,$row.Plus,$row.NoDraw,$row.Peak)
}
$summary += ('| | Probability-weighted value | 1.00 | ${0:N2} |' -f $weighted)
$summary | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-outcomes.md') -Encoding UTF8
$sensitivity | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-sensitivities.md') -Encoding UTF8
$terminalTable = @(
    '| ID | Sales | NOPAT | NI to common | Reinvestment | Reinvestment / NOPAT | Terminal owner CF | TV | PV of TV | PV of explicit CF | Equity |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
)
foreach ($id in $all.Keys) {
    $x=$all[$id]
    $terminalTable += ('| {0} | {1:N1} | {2:N1} | {3:N1} | {4:N1} | {5:P2} | {6:N1} | {7:N1} | {8:N1} | {9:N1} | {10:N1} |' -f $id,$x.TerminalSales,$x.TerminalNOPAT,$x.TerminalNI,$x.TerminalInvest,($x.TerminalInvest/$x.TerminalNOPAT),$x.TerminalOCF,$x.TerminalValue,$x.PVTerminal,$x.PVExplicit,$x.Equity)
}
$terminalTable | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-terminal.md') -Encoding UTF8
$defaultTable = @(
    '| Asset or claim at P2 | Going-concern sale | Orderly liquidation |'
    '|---|---:|---:|'
    ('| Cash of the estate | {0:N1} | {0:N1} |' -f $defaultCase.EstateCash)
    ('| Cash-free debt-free purchase price | {0:N1} | 0.0 |' -f $sale)
    ('| Net non-sale asset recoveries | {0:N1} | {1:N1} |' -f $defaultCase.VentureRecovery,($liquidation-$defaultCase.EstateCash+$priority+$legalClaims+$defaultCase.OperatingEstateClaims))
    ('| Secured, priority and administrative | ({0:N1}) | ({0:N1}) |' -f $priority)
    ('| Appian plus other unsecured | ({0:N1}) | ({0:N1}) |' -f $legalClaims)
    ('| Operating estate claims not assumed by purchaser | 0.0 | ({0:N1}) |' -f $defaultCase.OperatingEstateClaims)
    ('| Unfloored residual | {0:N1} | {1:N1} |' -f $unfloored,$liquidation)
    '| Old common floored recovery | 0.0 | 0.0 |'
)
$defaultTable | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-D-waterfall.md') -Encoding UTF8
'As of {0:yyyy-MM-dd}: rate {1}; L {2}; FY26 estimated {3:N3}; consolidated cash and marketable {4:N3}, domestic {5:N3}, excess assets {6:N3}; opening operating capital {7:N3}' -f $valuationDate,$r,$l,$fy26,$globalCash,$domesticCash,$excess,(Get-OpeningOperatingCapital $opening)
'FY26 company-style FCF estimate: {0:N3}' -f (304.299+$bridge.FY26FullQuarterReportedCfo-14.474-$bridge.FY26FullQuarterCapex)
'FY25 reported operating margin less research comparable decline: {0:P2}' -f ($researchMargins[0]-$researchMargins[1])
'Q4 FY2026 revenue estimate {0:N3}; late December stub {1:N3}; Q4 FY2025 comparator {2:N3}' -f (Sum-Values $q4),(Sum-Values (0..3 | ForEach-Object { $q4[$_]*$stub2026[$_] })),(Sum-Values $priorQ4)
$q4Gross = Sum-Values (0..3 | ForEach-Object { $q4[$_]*$q4GrossMargins[$_] })
$q4Pretax = $q4Gross - $q4OperatingCosts.Sales - $q4OperatingCosts.Research - $q4OperatingCosts.General - $q4Other2026.Legal - $q4Other2026.Restructuring + $q4Other2026.NetInterestIncome
$full2026Net = $q4Other2026.NineMonthNetIncome+$q4Pretax*(1-$baseTax)
$full2026Diluted = (3*$q4Other2026.NineMonthDilutedShares+$shares)/4
'Illustrative FY26 EPS {0:N2}, net income {1:N1}' -f ($full2026Net/$full2026Diluted),$full2026Net
'FY25 normalized effective tax, reversing valuation allowance: {0:P2}; December scenario rate: {1:P2}' -f (($historyTaxProvision[2]+175)/$historyPretax[2]),$baseTax
'FY23, FY24, FY25, 9M26 cash taxes as % of pre-tax profit: {0}' -f ((0..3 | ForEach-Object { '{0:P1}' -f ($historyCashTaxes[$_]/$historyPretax[$_]) }) -join ', ')
'D sale residual {0:N2}; liquidation residual {1:N2}; unfloored PV per share {2:N2}' -f $unfloored,$liquidation,($unfloored/[math]::Pow(1+$r,$defaultCase.SalePeriod)/$shares)
$valuation | Format-Table -AutoSize | Out-String
$all.GetEnumerator() | ForEach-Object {
    $x=$_.Value
    '{0}: peak P{1}, P1 {2:P2}, P10 {3:P2}; term sales {4:N1}, NOPAT {5:N1}, invest {6:N1}, residual {7:N1}, OCF {8:N1}, TV {9:N1}, PV term {10:N1}, PV explicit {11:N1}, equity {12:N1}, model P2 company FCF comparison {13:N1}' -f $_.Key,$x.PeakYear,$x.Schedules[0].Margin,$x.Schedules[-1].Margin,$x.TerminalSales,$x.TerminalNOPAT,$x.TerminalInvest,$x.TerminalResidual,$x.TerminalOCF,$x.TerminalValue,$x.PVTerminal,$x.PVExplicit,$x.Equity,($x.Schedules[1].Owner-$x.Schedules[1].Borrowing+$x.Schedules[1].Sbc+$x.Schedules[1].External)
}
'AWS list-price equivalents of B incremental P2/P5 Cloud ACV: {0:N0}/{1:N0}' -f ($all.B.Schedules[1].CloudNew/$awsCloudPackage),($all.B.Schedules[4].CloudNew/$awsCloudPackage)
'Estimated maximum tax assets used: {0:N3}; filed FY2025 face value: {1:N3}' -f $taxShieldAtValuation,$taxShieldFace
$summary
$sensitivity
$terminalTable
