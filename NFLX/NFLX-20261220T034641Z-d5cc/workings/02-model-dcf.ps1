param([switch]$WriteTables)
$ErrorActionPreference = 'Stop'

# Inputs. USD billions unless noted. Annual assumption vectors use FY27, 29, 31, 34, 35, 36.
# Dates, sources and interpretation are in 02-model-inputs.md.
$valuationDate = [datetime]'2026-12-19'
$treasury = [decimal]0.0498
$equityRiskPremium = [decimal]0.0462
$r = $treasury + $equityRiskPremium
$rateShock = [decimal]0.01
$shares = 4.166989903
$sep = [ordered]@{
    Cash = 8.194275; ShortInvestments = 0.028678; NotesBook = 15.132394; NotesPar = 15.337
    Equity = 29.286253; Content = 34.605477; ContentLiabilities = 5.608103
    PPE = 2.560619; TradeAR = 2.060374; OtherCurrentAssets = 2.939010
    OtherNoncurrentAssets = 6.324464; LeaseAsset = 1.969057; LeaseLiability = 2.252237
    TradeAP = 0.860098; NonleaseAccruals = 2.865534; DeferredRevenue = 1.779633
    OtherNoncurrentLiabilities = 0.897702
    Licensed = 12.508405; Released = 10.369622; InProduction = 10.905673; InDevelopment = 0.821777
}
$minCash = 2.0
$unavailableForeignReserve = 0.4
$maturityPaid = 1.0
$estimatedQ4Property = 0.50
$fy26FcfGuide = 12.0
$ytdFcf = 10.196296 - 0.693540
$ytdCashBuybacks = 10.781716
$ytdShareCashReceipts = 0.183964 - 0.041026
$q4Revenue = 13.442
$q4EbitMargin = 0.260
$nineMonthRegions = @(16.305180, 12.138506, 4.683951, 4.556234)
$q3Regions = @(5.628215, 4.106572, 1.602603, 1.536786)
$q4HistoricalSpend = @{
    ContentDA = 4.685337; OtherDA = 0.113795; NormalCapex = 0.32
    ContentCash = 4.2177; SBC = 0.14; NoncontentInvestment = 0.18
}
$fy26Ad = 2.7
$fy26Other = 0.15
$fy26Accounts = @(94,117,59,67)
$fy26AdAccounts = 110.0
$legacyTaxUse = @(0.10,0.08,0.06,0.04,0.02,0,0,0,0,0)
$taxRate = @(0.180,0.181,0.183,0.185,0.188,0.190,0.192,0.194,0.195,0.195)
$interestRates = @(0.054,0.056,0.059,0.060,0.060,0.060,0.060,0.060,0.060,0.060)
$years = @(1,3,5,8,9,10)
$regionalAdWeights = @(0.60,0.25,0.07,0.08)
$adTierPriceRatio = @(0.55,0.60,0.68,0.65)
$costNames = @('ContentDA','OtherCost','Marketing','Technology','Admin','SBC','OtherDA','Capex','ContentCashMultiple')
# Cost vectors use years 1, 3, 5, 8, 10. SBC is already included in reported expense categories.
$costYears = @(1,3,5,8,10)
$scenarios = [ordered]@{
    A = @{
        Name='Subscription Compounding'; P=[decimal]0.45; G=.025; Size=@(75,98)
        Accounts=@(@(98,126,64,75),@(104,139,74,92),@(109,151,83,109),@(115,165,94,129),@(117,169,97,134),@(119,172,99,139))
        Price=@(@(1.052,1.035,1.035,1.020),@(1.14,1.11,1.10,1.064),@(1.21,1.17,1.17,1.105),@(1.32,1.29,1.28,1.18),@(1.344,1.314,1.304,1.20),@(1.365,1.337,1.326,1.22))
        Ad=@(@(.35,40,5.0,.53,21),@(.37,41,5.3,.59,21),@(.38,42,5.5,.62,21),@(.39,43,5.7,.65,21),@(.39,43,5.7,.66,21.2),@(.39,43,5.7,.67,21.4))
        Costs=@(
            ,@(.336,.141,.067,.079,.043,.0105,.0090,.0200,1.11)
            ,@(.329,.140,.064,.075,.041,.0105,.0100,.0190,1.11)
            ,@(.325,.141,.061,.072,.038,.0100,.0110,.0180,1.12)
            ,@(.327,.141,.061,.073,.038,.0100,.0120,.0170,1.11)
            ,@(.332,.144,.062,.074,.039,.0100,.0125,.0170,1.10))
    }
    B = @{
        Name='Advertising Breakthrough'; P=[decimal]0.20; G=.025; Size=@(90,132)
        Accounts=@(@(99,127,65,76),@(109,146,82,103),@(118,165,99,129),@(130,188,121,164),@(132,192,125,170),@(134,196,129,176))
        Price=@(@(1.048,1.032,1.032,1.018),@(1.13,1.10,1.09,1.055),@(1.21,1.16,1.15,1.09),@(1.33,1.29,1.27,1.17),@(1.354,1.313,1.293,1.193),@(1.38,1.338,1.318,1.215))
        Ad=@(@(.37,41,5.2,.58,21.5),@(.44,44,6.2,.67,23),@(.49,47,7.1,.74,24),@(.52,48,7.2,.78,25),@(.52,48,7.2,.79,25.3),@(.52,48,7.2,.80,25.6))
        Costs=@(
            ,@(.335,.146,.072,.082,.043,.0110,.0090,.0220,1.12)
            ,@(.312,.149,.074,.080,.041,.0110,.0100,.0220,1.13)
            ,@(.294,.148,.076,.078,.039,.0110,.0110,.0210,1.14)
            ,@(.285,.149,.074,.077,.038,.0105,.0120,.0200,1.13)
            ,@(.286,.150,.074,.077,.038,.0105,.0130,.0190,1.12))
    }
    C = @{
        Name='Broadcaster Aggregation'; P=[decimal]0.10; G=.025; Size=@(86,120)
        Accounts=@(@(99,127,66,77),@(112,153,83,105),@(124,174,102,132),@(137,200,128,164),@(140,204,132,169),@(143,208,136,174))
        Price=@(@(1.05,1.04,1.03,1.025),@(1.13,1.13,1.10,1.08),@(1.21,1.21,1.18,1.15),@(1.32,1.33,1.30,1.25),@(1.344,1.355,1.325,1.272),@(1.37,1.38,1.35,1.295))
        Ad=@(@(.35,41,5,.54,21),@(.38,43,5.3,.62,21),@(.41,45,5.6,.67,21.5),@(.44,46,5.8,.70,22.0),@(.44,46,5.8,.71,22.3),@(.44,46,5.9,.72,22.5))
        Partners=@(.025,.08,.14,.19,.20,.21); PartnerPrice=.89; PartnerRightsCost=.20
        Costs=@(
            ,@(.334,.143,.068,.081,.043,.0110,.0090,.0220,1.11)
            ,@(.320,.142,.067,.080,.042,.0110,.0100,.0210,1.11)
            ,@(.307,.140,.065,.077,.040,.0105,.0120,.0190,1.11)
            ,@(.307,.137,.062,.074,.038,.0100,.0130,.0180,1.10)
            ,@(.312,.135,.062,.074,.038,.0100,.0135,.0180,1.10))
    }
    D = @{
        Name='Rival Bundle Squeeze'; P=[decimal]0.15; G=.025; Size=@(61,68)
        Accounts=@(@(98,125,63,74),@(98,130,68,83),@(97,134,72,92),@(96,137,76,101),@(96,138,78,104),@(97,139,80,107))
        Price=@(@(1.045,1.028,1.03,1.015),@(1.075,1.054,1.052,1.04),@(1.10,1.08,1.09,1.07),@(1.15,1.13,1.14,1.12),@(1.173,1.153,1.163,1.141),@(1.197,1.177,1.186,1.163))
        Ad=@(@(.35,40,5,.53,20),@(.36,40,5,.53,19),@(.37,40,5.1,.55,18.5),@(.37,40,5.4,.58,18),@(.37,40,5.4,.58,18.25),@(.37,40,5.4,.58,18.5))
        Costs=@(
            ,@(.354,.145,.070,.080,.044,.0105,.0090,.0190,1.09)
            ,@(.391,.151,.071,.079,.047,.0105,.0100,.0160,1.10)
            ,@(.377,.147,.069,.074,.044,.0100,.0110,.0140,1.00)
            ,@(.359,.144,.065,.072,.041,.0095,.0110,.0140,1.03)
            ,@(.354,.143,.063,.072,.040,.0095,.0110,.0140,1.04))
    }
    E = @{
        Name='Creator Video Shift'; P=[decimal]0.09; G=.020; Size=@(54,51)
        Accounts=@(@(97,125,63,73),@(92,125,65,79),@(87,123,65,81),@(78,113,62,79),@(77,112,62,80),@(77,112,63,81))
        Price=@(@(1.045,1.028,1.03,1.013),@(1.08,1.06,1.06,1.04),@(1.10,1.08,1.09,1.07),@(1.13,1.11,1.13,1.11),@(1.144,1.124,1.144,1.124),@(1.16,1.14,1.16,1.14))
        Ad=@(@(.35,39,5,.51,20),@(.37,35,5,.50,18),@(.38,32,5,.48,17),@(.38,30,5,.49,16),@(.38,30,5,.50,16.2),@(.38,30,5,.50,16.4))
        Costs=@(
            ,@(.350,.145,.071,.080,.044,.0105,.0090,.0190,1.10)
            ,@(.395,.156,.074,.081,.049,.0105,.0100,.0160,1.06)
            ,@(.416,.154,.074,.077,.049,.0100,.0100,.0130,.94)
            ,@(.401,.149,.069,.072,.045,.0095,.0100,.0120,.96)
            ,@(.385,.147,.067,.071,.044,.0095,.0100,.0120,1.01))
    }
}
# F is an illustrative year-three recovery. Recoverable shares apply to sourced Sep asset balances.
$distress = @{
    Name='Liquidity Failure'; P=[decimal]0.01; Year=3; Cash=.5; Draw=3.0
    RecoverRates=@(.20,.65,.25,0,.75,.55)
    OtherRecovery=1.0; EstatePriority=1.5; ContentAndTradeClaims=6.0; RejectionClaims=2.0
}

function Interpolate([int]$year, [int[]]$nodes, [object[]]$values, [int]$column) {
    for ($i=1; $i -lt $nodes.Count; $i++) {
        if ($year -le $nodes[$i]) {
            $fraction = ($year-$nodes[$i-1])/($nodes[$i]-$nodes[$i-1])
            return ([double]$values[$i-1][$column] + $fraction*($values[$i][$column]-$values[$i-1][$column]))
        }
    }
    throw "Missing interpolation node at year $year."
}

$revenue26 = ($nineMonthRegions | Measure-Object -Sum).Sum + $q4Revenue
$regionQuarterSum = ($q3Regions | Measure-Object -Sum).Sum
$retained26 = $fy26AdAccounts / (($fy26Accounts | Measure-Object -Sum).Sum)
$regionBase = @(for ($i=0; $i -lt 4; $i++) {
    $total = $nineMonthRegions[$i] + $q4Revenue * $q3Regions[$i] / $regionQuarterSum
    $sub = $total - ($fy26Ad + $fy26Other) * $regionalAdWeights[$i]
    [pscustomobject]@{
        Sub=$sub; Total=$total
        ExAdPrice=$sub*1000/(12*$fy26Accounts[$i]*(1-$retained26*(1-$adTierPriceRatio[$i])))
    }
})
$fy26Subscription = ($regionBase | Measure-Object -Property Sub -Sum).Sum
$quarterStart = [datetime]'2026-10-01'
$quarterEnd = [datetime]'2026-12-31'
$quarterDays = 1 + ($quarterEnd-$quarterStart).Days
$elapsed = 1 + ($valuationDate-$quarterStart).Days
$futureStub = ($quarterDays-$elapsed)/$quarterDays
$earnedQ4 = 1-$futureStub
$q4FcfBeforeProperty = $fy26FcfGuide-$ytdFcf+$estimatedQ4Property
$preCashFcf = $q4FcfBeforeProperty*$earnedQ4-$estimatedQ4Property
$preBuybacks = $ytdCashBuybacks*$elapsed/273
$preIssuance = $ytdShareCashReceipts*$elapsed/273
$unrestrictedAtDate = $sep.Cash+$sep.ShortInvestments+$preCashFcf-$preBuybacks+$preIssuance-$maturityPaid
$operatingCash = $minCash + $unavailableForeignReserve
$excess = $unrestrictedAtDate-$operatingCash
$latestInvestment = $sep.Equity+$sep.NotesBook-($sep.Cash+$sep.ShortInvestments-$operatingCash)
$L = $sep.NotesBook/$latestInvestment
$openingDebt = $sep.NotesPar-$maturityPaid
$openingContent = $sep.Content+($q4HistoricalSpend.ContentCash-$q4HistoricalSpend.ContentDA)*$earnedQ4
$openingPPE = $sep.PPE+($q4HistoricalSpend.NormalCapex-$q4HistoricalSpend.OtherDA)*$earnedQ4+$estimatedQ4Property
$openingAR = $sep.TradeAR+$q4HistoricalSpend.NoncontentInvestment*$earnedQ4
$openingOpsAssets = $operatingCash+$openingContent+$openingPPE+$openingAR+$sep.OtherCurrentAssets+$sep.OtherNoncurrentAssets+$sep.LeaseAsset
$openingOpsLiabilities = $sep.ContentLiabilities+$sep.TradeAP+$sep.NonleaseAccruals+$sep.DeferredRevenue+$sep.OtherNoncurrentLiabilities+$sep.LeaseLiability
$operatingEquity = $openingOpsAssets-$openingOpsLiabilities-$openingDebt
$quarterShare = $q4Revenue/$revenue26

function Get-CalendarForecast($scenario) {
    $calendar = @()
    for ($year=1; $year -le 10; $year++) {
        $accounts = @(0..3 | ForEach-Object { Interpolate $year $years $scenario.Accounts $_ })
        $price = @(0..3 | ForEach-Object { (Interpolate $year $years $scenario.Price $_)*$regionBase[$_].ExAdPrice })
        $ad = @(0..4 | ForEach-Object { Interpolate $year $years $scenario.Ad $_ })
        $n = ($accounts | Measure-Object -Sum).Sum
        $adRevenue = $n*$ad[0]*$ad[1]*$ad[2]*$ad[3]*$ad[4]*12/1e6
        $partnerShare = 0.0
        $partnerPrice = 1.0
        if ($scenario.ContainsKey('Partners')) {
            $partnerNodes = @($scenario.Partners | ForEach-Object { ,@($_) })
            $partnerShare = Interpolate $year $years $partnerNodes 0
            $partnerPrice = $scenario.PartnerPrice
        }
        $subscriptionByRegion = @(0..3 | ForEach-Object {
            $accounts[$_]*12/1000*$price[$_]*(1-$ad[0]*(1-$adTierPriceRatio[$_]))*(1-$partnerShare*(1-$partnerPrice))
        })
        $subs = ($subscriptionByRegion | Measure-Object -Sum).Sum
        $partnerRev = $subs*$partnerShare*$partnerPrice/(1-$partnerShare*(1-$partnerPrice))
        $ancillary = $fy26Other*[math]::Pow(1.025,$year)
        $rev = $subs+$adRevenue+$ancillary
        $yearCosts = [ordered]@{}
        for ($index=0; $index -lt $costNames.Count; $index++) {
            $yearCosts[$costNames[$index]] = Interpolate $year $costYears $scenario.Costs $index
        }
        $rightsPayments = $partnerRev*$scenario.PartnerRightsCost
        $calendar += [pscustomobject]@{
            Revenue=$rev; Subscriptions=$subs; Ads=$adRevenue; Ancillary=$ancillary; PartnerRevenue=$partnerRev; Accounts=$n
            UCAN=$subscriptionByRegion[0]; EMEA=$subscriptionByRegion[1]; LATAM=$subscriptionByRegion[2]; APAC=$subscriptionByRegion[3]
            UCANAccounts=$accounts[0]; EMEAAccounts=$accounts[1]; LATAMAccounts=$accounts[2]; APACAccounts=$accounts[3]
            UCANArm=$subscriptionByRegion[0]*1000/(12*$accounts[0]); EMEAArm=$subscriptionByRegion[1]*1000/(12*$accounts[1])
            LATAMArm=$subscriptionByRegion[2]*1000/(12*$accounts[2]); APACArm=$subscriptionByRegion[3]*1000/(12*$accounts[3])
            AdAccounts=$n*$ad[0]; AdHours=$ad[1]; AdSlots=$ad[2]; AdFill=$ad[3]; AdCpm=$ad[4]
            ContentDA=$rev*$yearCosts.ContentDA; OtherCost=$rev*$yearCosts.OtherCost+$rightsPayments
            Marketing=$rev*$yearCosts.Marketing; Technology=$rev*$yearCosts.Technology; Admin=$rev*$yearCosts.Admin
            SBC=$rev*$yearCosts.SBC; OtherDA=$rev*$yearCosts.OtherDA; Capex=$rev*$yearCosts.Capex
            ContentCash=$rev*$yearCosts.ContentDA*$yearCosts.ContentCashMultiple
        }
    }
    return $calendar
}

# Q4 FY26 anchors. EBIT and revenue use Q3 guidance. The cost allocation is a judgment and sums to guided EBIT.
$q4 = [ordered]@{ Revenue=$q4Revenue; Ads=0.89; Ancillary=.045; PartnerRevenue=0 }
$q4.Subscriptions = $q4.Revenue-$q4.Ads-$q4.Ancillary
$q4.ContentDA = $q4HistoricalSpend.ContentDA
$q4.ContentCash = $q4HistoricalSpend.ContentCash
$q4.Marketing = 1.02
$q4.Technology = 1.15
$q4.Admin = .70
$q4.OtherCost = $q4Revenue*(1-$q4EbitMargin)-$q4.ContentDA-$q4.Marketing-$q4.Technology-$q4.Admin
$q4.SBC = $q4HistoricalSpend.SBC
$q4.OtherDA = $q4HistoricalSpend.OtherDA
$q4.Capex = $q4HistoricalSpend.NormalCapex

function Get-PeriodForecast([array]$calendar, $scenario) {
    $periods = @()
    $keys = @('Revenue','Subscriptions','Ads','Ancillary','PartnerRevenue','ContentDA','OtherCost',
        'Marketing','Technology','Admin','SBC','OtherDA','Capex','ContentCash')
    $smoothing = @(0,0,0,0,0,0,.10,.35,.70,1.00)
    for ($i=0; $i -lt $calendar.Count; $i++) {
        $period = [ordered]@{ P=$i+1 }
        foreach ($key in $keys) {
            $priorQuarter = if ($i -eq 0) { $q4[$key] } else { $calendar[$i-1].$key*$quarterShare }
            $period[$key] = $calendar[$i].$key + $futureStub*($priorQuarter-$calendar[$i].$key*$quarterShare)
        }
        $totalExpense = $period.ContentDA+$period.OtherCost+$period.Marketing+$period.Technology+$period.Admin
        $period['EBIT'] = $period.Revenue-$totalExpense
        $period['Margin'] = $period.EBIT/$period.Revenue
        $scale = $period.Revenue/$revenue26
        $period['OpCash'] = $operatingCash*$scale
        $period['TradeAR'] = $openingAR*$scale+0.10*($period.Ads-$fy26Ad*$scale+$period.PartnerRevenue)
        $period['OtherCurrent'] = $sep.OtherCurrentAssets*(.55+.45*$scale)
        $period['CreditUse'] = $legacyTaxUse[$i]
        $period['OtherNoncurrent'] = $sep.OtherNoncurrentAssets-($legacyTaxUse[0..$i] | Measure-Object -Sum).Sum+.06*($period.Revenue-$revenue26)
        $period['TradeAP'] = $sep.TradeAP*$scale
        $period['Accrual'] = $sep.NonleaseAccruals*(.5+.5*$scale)
        $period['DeferredRevenue'] = $sep.DeferredRevenue*$period.Subscriptions/$fy26Subscription
        $period['OtherLiability'] = $sep.OtherNoncurrentLiabilities
        $period['LeaseAsset'] = $sep.LeaseAsset+.025*($period.Revenue-$revenue26)
        $period['LeaseLiability'] = $sep.LeaseLiability+.025*($period.Revenue-$revenue26)
        $period['ContentLiabs'] = $sep.ContentLiabilities*$period.ContentDA/17.45
        $period['OtherOpAssets'] = $period.OpCash+$period.TradeAR+$period.OtherCurrent+$period.OtherNoncurrent+$period.LeaseAsset
        $period['OtherOpLiabs'] = $period.TradeAP+$period.Accrual+$period.DeferredRevenue+$period.OtherLiability+$period.LeaseLiability
        $period['OtherNet'] = $period.OtherOpAssets-$period.OtherOpLiabs
        $priorOtherNet = if ($i -eq 0) {
            $openingOpsAssets-$openingContent-$openingPPE-($openingOpsLiabilities-$sep.ContentLiabilities)
        } else { $periods[-1].OtherNet }
        $period['WorkingInv'] = $period.OtherNet-$priorOtherNet
        $regularReinvestment = $period.Capex-$period.OtherDA+$period.WorkingInv+$period.ContentCash-$period.ContentDA
        $steadyReinvestment = $scenario.G/[double]$r*$period.EBIT*(1-$taxRate[$i])
        $period['CompetitiveInvestment'] = $smoothing[$i]*($steadyReinvestment-$regularReinvestment)
        $period['ContentCash'] += $period.CompetitiveInvestment
        $period['NetInv'] = $regularReinvestment+$period.CompetitiveInvestment
        $periods += [pscustomobject]$period
    }
    return $periods
}

function Get-Value([array]$periods, $scenario, [decimal]$discount, [double]$leverage, [switch]$Peak) {
    $debt = $openingDebt
    $bookEquity = $operatingEquity
    $content = $openingContent
    $ppe = $openingPPE
    $priorContentLiabs = $sep.ContentLiabilities
    $prevRevenue = $revenue26
    $otherNet = $openingOpsAssets-$openingContent-$openingPPE-($openingOpsLiabilities-$sep.ContentLiabilities)
    $pv = 0.0
    $rows = @()
    $peakRow = $periods | Sort-Object -Property @{Expression='Margin';Descending=$true},@{Expression='P';Descending=$false} | Select-Object -First 1
    foreach ($p in $periods) {
        $i = $p.P-1
        $source = $p
        if ($Peak -and $p.P -ge $peakRow.P) { $source = $peakRow }
        $factor = $p.Revenue/$source.Revenue
        $contentDA = $source.ContentDA*$factor
        $contentCash = $source.ContentCash*$factor
        $capex = $source.Capex*$factor
        $otherDA = $source.OtherDA*$factor
        $working = $source.WorkingInv*$factor
        $netInv = $capex-$otherDA+$working+$contentCash-$contentDA
        $ebit = $source.EBIT*$factor
        $interest = $debt*$interestRates[$i]
        $pretax = $ebit-$interest
        $tax = $pretax*$taxRate[$i]
        $ni = $pretax-$tax
        $borrowing = $leverage*$netInv
        $owner = $ni-$netInv+$borrowing
        $debt += $borrowing
        $ppe += $capex-$otherDA
        $contentAdditions = $contentCash+$p.ContentLiabs-$priorContentLiabs
        $content += $contentAdditions-$contentDA
        $priorContentLiabs = $p.ContentLiabs
        $otherNet += $working
        $bookEquity += $ni-$owner
        $asset = $content+$ppe+$p.OtherOpLiabs+$otherNet
        $liab = $p.OtherOpLiabs+$p.ContentLiabs
        if ([math]::Abs($asset-$liab-$debt-$bookEquity) -gt 0.000001) { throw "Operating balance sheet failed to tie in P$($p.P)." }
        foreach ($value in @($content,$ppe,$asset,$liab,$debt)) {
            if ($value -lt 0) {
                throw "$($scenario.Name) P$($p.P) negative balance. PPE=$ppe content=$content assets=$asset operating liabilities=$liab debt=$debt revenue=$($p.Revenue) net investment=$netInv peak=$Peak"
            }
        }
        $pvPeriod = $owner/[math]::Pow(1+[double]$discount,$p.P)
        $pv += $pvPeriod
        $rows += [pscustomobject][ordered]@{
            P=$p.P; Year=2026+$p.P; Revenue=$p.Revenue; Growth=$p.Revenue/$prevRevenue-1
            Subs=$p.Subscriptions; Ads=$p.Ads; Ancillary=$p.Ancillary; Partner=$p.PartnerRevenue
            ContentDA=$contentDA; OtherCost=$source.OtherCost*$factor; Marketing=$source.Marketing*$factor
            Tech=$source.Technology*$factor; GA=$source.Admin*$factor; SBC=$source.SBC*$factor
            EBIT=$ebit; Margin=$ebit/$p.Revenue; Interest=$interest; Tax=$tax; CashTax=$tax-$p.CreditUse; NI=$ni
            PPECapex=$capex; OtherDA=$otherDA; ContentCash=$contentCash; ContentAdditions=$contentAdditions
            Working=$working; NetInvest=$netInv; Borrow=$borrowing; Owner=$owner; PV=$pvPeriod
            OpCash=$p.OpCash; PPE=$ppe; Content=$content; OtherNet=$otherNet-$p.OpCash; ContentLiabs=$p.ContentLiabs
            OtherOpAssets=$asset-$content-$ppe-$p.OpCash; OtherOpLiabs=$p.OtherOpLiabs
            Assets=$asset; OpLiab=$liab; Debt=$debt; Equity=$bookEquity
        }
        $prevRevenue = $p.Revenue
    }
    $last = $rows[-1]
    $terminalEbit = $last.EBIT*(1+$scenario.G)
    $terminalNopat = $terminalEbit*(1-$taxRate[-1])
    $terminalNi = ($terminalEbit-$last.Debt*$interestRates[-1])*(1-$taxRate[-1])
    $terminalInvestment = $scenario.G/[double]$discount*$terminalNopat
    $terminalOwner = $terminalNi-(1-$leverage)*$terminalInvestment
    $terminalValue = $terminalOwner/([double]$discount-$scenario.G)
    $pvTerminal = $terminalValue/[math]::Pow(1+[double]$discount,$last.P)
    return [pscustomobject]@{
        Rows=$rows; PeakPeriod=$peakRow.P; PVExplicit=$pv; TerminalEBIT=$terminalEbit
        TerminalNOPAT=$terminalNopat; TerminalNI=$terminalNi; TerminalInvest=$terminalInvestment
        TerminalBorrow=$leverage*$terminalInvestment; TerminalOCF=$terminalOwner; TV=$terminalValue; PVTV=$pvTerminal
        PerShare=($pv+$pvTerminal+$excess)/$shares
    }
}

$allP = [decimal]0
$weighted = 0.0
$baseResults = [ordered]@{}
$summary = @()
$calendarRows = @()
$rollRows = @()
'valuation={0:yyyy-MM-dd} r={1} L={2:P6} diluted={3:N9} op-equity-open={4:N3} excess={5:N6} debt={6:N3}' -f (
    $valuationDate,$r,$L,$shares,$operatingEquity,$excess,$openingDebt)
'bridge 2026 rev {0:N6}, Q4 FCF {1:N6}, elapsed FCF {2:N6}, buybacks {3:N6}, issuance net {4:N6}, date unrestricted {5:N6}' -f (
    $revenue26,($fy26FcfGuide-$ytdFcf),$preCashFcf,$preBuybacks,$preIssuance,$unrestrictedAtDate)
'open content {0:N6}, PPE {1:N6}, assets {2:N6}, operating liabilities {3:N6}, latest invested capital {4:N6}' -f (
    $openingContent,$openingPPE,$openingOpsAssets,$openingOpsLiabilities,$latestInvestment)
'FY26 base: accounts {0:N0}m, subs {1:N6}, Americas/EMEA/LATAM/APAC ad-free ARM {2:N2}/{3:N2}/{4:N2}/{5:N2}' -f (
    (($fy26Accounts | Measure-Object -Sum).Sum),$fy26Subscription,$regionBase[0].ExAdPrice,$regionBase[1].ExAdPrice,$regionBase[2].ExAdPrice,$regionBase[3].ExAdPrice)
foreach ($id in $scenarios.Keys) {
    $scenario = $scenarios[$id]
    $calendar = Get-CalendarForecast $scenario
    $periods = Get-PeriodForecast $calendar $scenario
    $base = Get-Value $periods $scenario $r $L
    $minus = Get-Value $periods $scenario ($r - $rateShock) $L
    $plus = Get-Value $periods $scenario ($r + $rateShock) $L
    if ($minus.PerShare -le $base.PerShare -or $plus.PerShare -ge $base.PerShare) {
        throw "$id discount sensitivity did not move the base value in the expected direction."
    }
    $noBorrow = Get-Value $periods $scenario $r 0
    $peakMargin = Get-Value $periods $scenario $r $L -Peak
    $p5 = $base.Rows[4]
    $p10 = $base.Rows[9]
    if ([math]::Abs($p10.Growth-$scenario.G) -gt .02) { throw "$id P10 growth exceeds maturation tolerance." }
    if ([math]::Abs($p5.Revenue/$scenario.Size[0]-1) -gt .25 -or [math]::Abs($p10.Revenue/$scenario.Size[1]-1) -gt .25) {
        throw "$id revenue is more than 25% away from a research size anchor."
    }
    $allP += $scenario.P
    $weighted += [double]$scenario.P*$base.PerShare
    $baseResults[$id] = $base
    $summary += [pscustomobject][ordered]@{
        ID=$id; Name=$scenario.Name; Probability=$scenario.P; Base=$base.PerShare
        Minus100=$minus.PerShare; Plus100=$plus.PerShare; NoBorrow=$noBorrow.PerShare; Peak=$peakMargin.PerShare
        PeakPeriod=$base.PeakPeriod; G=$scenario.G; R=$r; ReinvestNOPAT=$scenario.G/[double]$r
        P5Rev=$p5.Revenue; P5Gap=$p5.Revenue/$scenario.Size[0]-1; P10Rev=$p10.Revenue
        P10Gap=$p10.Revenue/$scenario.Size[1]-1; P10Growth=$p10.Growth; P10Margin=$p10.Margin
        TerminalNOPAT=$base.TerminalNOPAT; TerminalNI=$base.TerminalNI; TerminalInvest=$base.TerminalInvest
        TerminalBorrow=$base.TerminalBorrow; TerminalOwner=$base.TerminalOCF; TV=$base.TV
        PVExplicit=$base.PVExplicit; PVTV=$base.PVTV
    }
    for ($i=0; $i -lt $calendar.Count; $i++) {
        $calendarRows += $calendar[$i] | Select-Object @{n='ID';e={$id}},@{n='FY';e={2027+$i}},*
        $rollRows += $base.Rows[$i] | Select-Object @{n='ID';e={$id}},*
    }
}

$recovery = [ordered]@{ Cash=$distress.Cash; Licensed=$sep.Licensed*$distress.RecoverRates[0]
    Released=$sep.Released*$distress.RecoverRates[1]; InProduction=$sep.InProduction*$distress.RecoverRates[2]
    InDevelopment=$sep.InDevelopment*$distress.RecoverRates[3]; Receivables=$sep.TradeAR*$distress.RecoverRates[4]
    PPE=$openingPPE*$distress.RecoverRates[5]; Other=$distress.OtherRecovery }
$claims = [ordered]@{ Notes=$openingDebt; Draw=$distress.Draw; EstatePriority=$distress.EstatePriority
    ContentAndTrade=$distress.ContentAndTradeClaims; Rejection=$distress.RejectionClaims }
$grossRecovery = ($recovery.Values | Measure-Object -Sum).Sum
$claimTotal = ($claims.Values | Measure-Object -Sum).Sum
$rawEquity = $grossRecovery-$claimTotal
$floor = [math]::Max(0,$rawEquity)
$allP += $distress.P
if ($allP -ne 1) { throw "Probabilities sum to $allP." }
$summary += [pscustomobject][ordered]@{
    ID='F'; Name=$distress.Name; Probability=$distress.P; Base=$floor; Minus100=$floor; Plus100=$floor
    NoBorrow=[math]::Max(0,$rawEquity+$distress.Draw)/$shares; Peak=$floor; PeakPeriod=$null; G=$null; R=$null
    ReinvestNOPAT=$null; P5Rev=$null; P5Gap=$null; P10Rev=$null; P10Gap=$null; P10Growth=$null; P10Margin=$null
    TerminalNOPAT=$null; TerminalNI=$null; TerminalInvest=$null; TerminalBorrow=$null; TerminalOwner=$null
    TV=$null; PVExplicit=$null; PVTV=$null
}
$weighted += [double]$distress.P*$floor
$summary | Format-Table ID,Base,Minus100,Plus100,NoBorrow,Peak,PeakPeriod,P5Rev,P10Rev,P10Growth,P10Margin -AutoSize | Out-String -Width 200
$summary | Format-Table ID,TerminalNOPAT,TerminalNI,TerminalInvest,TerminalBorrow,TerminalOwner,TV,PVExplicit,PVTV -AutoSize | Out-String -Width 200
'F P{0} recovery {1:N4}; claims {2:N4}; raw {3:N4}; raw/share discounted {4:N4}; floored value {5:N2}' -f (
    $distress.Year,$grossRecovery,$claimTotal,$rawEquity,($rawEquity/$shares/[math]::Pow(1+[double]$r,$distress.Year)),$floor)
'Probability-weighted value per share: {0:N4}' -f $weighted

if ($WriteTables) {
    $calendarRows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-revenue.csv') -NoTypeInformation
    $rollRows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-annual.csv') -NoTypeInformation
    $summary | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-valuations.csv') -NoTypeInformation
    $markdown = [System.Collections.Generic.List[string]]::new()
    foreach ($id in $baseResults.Keys) {
        $markdown.Add(('### {0}. {1}' -f $id,$scenarios[$id].Name))
        $markdown.Add('')
        $markdown.Add('| P | Revenue | Growth | Ads | Content amort. | Other cost | S&M | Tech | G&A | EBIT | Margin | Interest | Tax | NI |')
        $markdown.Add('|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|')
        foreach ($p in $baseResults[$id].Rows) {
            $markdown.Add(('| {0} | {1:F2} | {2:P1} | {3:F2} | {4:F2} | {5:F2} | {6:F2} | {7:F2} | {8:F2} | {9:F2} | {10:P1} | {11:F2} | {12:F2} | {13:F2} |' -f (
                $p.P,$p.Revenue,$p.Growth,$p.Ads,$p.ContentDA,$p.OtherCost,$p.Marketing,$p.Tech,$p.GA,$p.EBIT,$p.Margin,$p.Interest,$p.Tax,$p.NI)))
        }
        $markdown.Add('')
        $markdown.Add('| P | PP&E capex | Other D&A | Content cash | WC inv. | Net inv. | Borrow | Owner CF | Op. assets | Op. liab. | Debt | Equity |')
        $markdown.Add('|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|')
        foreach ($p in $baseResults[$id].Rows) {
            $markdown.Add(('| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:F2} | {6:F2} | {7:F2} | {8:F2} | {9:F2} | {10:F2} | {11:F2} |' -f (
                $p.P,$p.PPECapex,$p.OtherDA,$p.ContentCash,$p.Working,$p.NetInvest,$p.Borrow,$p.Owner,$p.Assets,$p.OpLiab,$p.Debt,$p.Equity)))
        }
        $markdown.Add('')
    }
    Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md') -Value $markdown -Encoding UTF8
    $results = [System.Collections.Generic.List[string]]::new()
    $results.Add('### Terminal and valuation bridge')
    $results.Add('')
    $results.Add('| ID | P10 margin | g | R | NOPAT reinvested | P11 NOPAT | P11 NI | P11 invest | P11 borrow | P11 owner CF | TV at P10 | PV periods | PV terminal |')
    $results.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($line in $summary | Where-Object { $_.ID -ne 'F' }) {
        $results.Add(('| {0} | {1:P2} | {2:P2} | {3:P2} | {4:P2} | {5:F2} | {6:F2} | {7:F2} | {8:F2} | {9:F2} | {10:F2} | {11:F2} | {12:F2} |' -f (
            $line.ID,$line.P10Margin,$line.G,$line.R,$line.ReinvestNOPAT,$line.TerminalNOPAT,$line.TerminalNI,
            $line.TerminalInvest,$line.TerminalBorrow,$line.TerminalOwner,$line.TV,$line.PVExplicit,$line.PVTV)))
    }
    $results.Add('')
    $results.Add('### Sensitivities, USD per share')
    $results.Add('')
    $results.Add('| ID | r less 100 bp | r plus 100 bp | Without new borrowing | Ratios held at peak margin |')
    $results.Add('|---|---:|---:|---:|---:|')
    foreach ($line in $summary) {
        $results.Add(('| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} |' -f (
            $line.ID,$line.Minus100,$line.Plus100,$line.NoBorrow,$line.Peak)))
    }
    $results.Add('')
    $results.Add('### Outcome table')
    $results.Add('')
    $results.Add('| ID | Name | Probability | Per-share value |')
    $results.Add('|---|---|---:|---:|')
    foreach ($line in $summary) {
        $results.Add(('| {0} | {1} | {2:F2} | {3:F2} |' -f $line.ID,$line.Name,$line.Probability,$line.Base))
    }
    $results.Add(('| | Probability-weighted | {0:F2} | {1:F2} |' -f $allP,$weighted))
    Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-results.md') -Value $results -Encoding UTF8
}
