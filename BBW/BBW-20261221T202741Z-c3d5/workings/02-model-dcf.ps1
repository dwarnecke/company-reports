$ErrorActionPreference = 'Stop'

# Nominal USD millions except per-share data, door counts, ticket prices and transaction counts.
# Treasury daily nominal par curve, December 18, 2026. Damodaran adjusted payout, December 1, 2026.
$treasury = [decimal]0.0498
$erp = [decimal]0.0462
$valuationDate = [datetime]'2026-12-21'
$shares = 11.991189
$shareCountDec9 = 11.982234
$g = 0.025
$statutoryUS = 0.21
$ukTax = 0.25
$effectiveTax = 0.245
$openingUKLosses = 5.3
$interestRateOnDraws = 0.061
$commitmentFee = 0.080

# Filed at October 31, followed by a judgmental November-December bridge.
$filed = @{ Cash = 9.293; Restricted = .402; Inventory = 80.254; AR = 14.712; Prepaid = 12.693;
    AP = 16.001; Accrual = 16.433; Gift = 13.822; Deferred = 4.360; PPE = 80.427;
    ROU = 123.877; Lease = 129.431; Debt = 0.0; BookEquity = 152.511 }
$cashPreValueFCF = 8.500
$buybacksPostBalanceSheet = 6.0
$oldDividendPerShare = 0.23
$operatingCashFloor = 10.0
$opening = @{ Inv = 76.0; AR = 14.0; Prepaid = 12.0; AP = 17.0; Accr = 20.0; Gifts = 26.0;
    PPE = 83.0; ROU = 127.95; Lease = 133.50; Other = 4.5; Debt = $filed.Debt }
$fy26NineMonth = @{ DTC = 324.650; Commercial = 25.860; Franchise = 2.594; Pretax = 40.074 }
$fy26Full = @{ Total = 482.5; Commercial = 33.90625; Franchise = 4.0; ManagementAdjustedPretax = 42.0 }
$currentTariffRefund = 6.2
$priorTariffRefund = 7.0
$fy26StubShare = @{ DTC = .37; Commercial = .40; Franchise = .40; EBIT = .33 }
$followingFiscalQ4Share = @{ DTC = .285; Commercial = .28; Franchise = .30; EBIT = .45 }
$nextFiscalQ4Remaining = .38

# Ratios and cost drivers grounded in FY25 Note 15, leases Note 4 and the FY26 quarterly trajectory.
# Counterfactual inputs quantify the common next-cycle shock without setting an EBIT target.
$shared = @{ ExitRentPerDoor = .117; StorePayrollPerDoor = .230; WageInflation = .026;
    RentInflation = .023; CorporateInflation = .023; VariableRent = .024;
    FulfillmentBase = .024; FulfillmentOnline = .108;
    SellingBase = .122; DirectOnlineMarketing = .105;
    CorpFixed = 51.0; CorpVariable = .048; Sbc = .0055; CommercialSupport = .025;
    DepreciationRate = .178; NetOpeningCapex = .60; MaintenancePerDoor = .030;
    MaintenanceRetailRatio = .006; CorporateCapex = .0115; PartnerCapexPerDoor = .004;
    GiftBreakage = .012; PartnerOpenFill = .045; FranchiseRoyalty = .060;
    FranchiseFixtures = .012; FranchiseOpenFill = .025; FranchiseCosts = .700;
    PrepaidRatio = .023; GiftRatio = .053; AccrualRatio = .042;
    DTCARDays = 4.0; CommercialARDays = 92.0; FranchiseARDays = 40.0;
    PayableDays = 35.0; RentMultiple = 2.90; LeaseBookGap = -.0425;
    OpCashRatio = .020;
    UncycledBasketDiscount = .02; UncycledUnitsDecline = .137;
    UncycledLandedMarkup = .030; UncycledCommercialOrderDecline = .135;
    UncycledOnlineDecline = .125; UncycledPromoSupportChange = .003 }

# Store transactions in thousands per equivalent store. Online orders in millions.
# The first driver year is a full-FY27 equivalent, used only to build the FY27 slice in P1.
# Store counts are productivity-weighted by maturity and format. Partner and franchise counts are average doors.
$cases = [ordered]@{
 A = @{ Name='Workshop Recovery'; Probability=[decimal]0.40; Anchor5=595; Anchor10=735;
    Doors=382,379,383,395,407,415,423,429,436,444; Transactions=28.4,27.5,29.0,30.6,31.3,32.1,32.5,32.8,32.9,32.9;
    Basket=36.5,36.8,37.2,37.9,38.7,39.5,40.1,40.7,41.2,41.7;
    Web=.62,.62,.69,.75,.83,.90,.96,1.00,1.04,1.07; WebTicket=52; WebInfl=.017;
    Partners=188,195,208,227,245,260,275,290,300,310; PartnerRate=134,128,142,147,150,152,154,156,158,160;
    OtherComm=7,6,6,6,6,6,6,6,6,6; Fran=125,132,139,149,160,169,177,185,193,199; FranSell=.61;
    Landed=.299,.316,.298,.286,.280,.276,.275,.277,.279,.282; CommCOGS=.44,.46,.445,.44,.435,.433,.432,.432,.433,.434;
    RentFactor=1,1,1,1,1,1,1,1,1,1; LaborFactor=1,1.02,1,1,1,1,1,1,1,1;
    CorpFactor=1,1,1,1,1,1,1,1,1,1; Initiative=3,2,1,0,0,0,0,0,0,0;
    ExtraCapex=3,1,1,2,2,1,1,1,1,1; InvFactor=.55,.59,.55,.52,.51,.51,.51,.51,.51,.51;
    Content=.35,.25,.35,.40,.42,.45,.45,.45,.45,.45; UKShare=.045 }
 B = @{ Name='Destination Rollout'; Probability=[decimal]0.15; Anchor5=675; Anchor10=900;
    Doors=383,382,390,406,420,432,440,448,454,460; Transactions=28.6,27.8,29.6,31.3,32.6,33.3,33.8,34.3,34.6,34.9;
    Basket=36.7,36.9,37.4,38.3,39.0,39.9,40.7,41.5,42.3,43.0;
    Web=.63,.63,.70,.80,.92,1.00,1.12,1.21,1.28,1.33; WebTicket=53; WebInfl=.016;
    Partners=195,215,255,300,350,390,425,450,467,480; PartnerRate=138,129,145,154,164,170,174,177,179,180;
    OtherComm=7,6,7,8,9,10,10,10,10,10; Fran=131,143,158,180,204,221,234,246,255,262; FranSell=.70;
    Landed=.299,.314,.295,.285,.279,.276,.275,.277,.281,.285; CommCOGS=.44,.46,.44,.43,.42,.42,.418,.420,.425,.428;
    RentFactor=1.01,1.02,1.03,1.035,1.035,1.035,1.03,1.027,1.024,1.02; LaborFactor=1,1.025,1.02,1.025,1.025,1.02,1.015,1.012,1.01,1.01;
    CorpFactor=1.01,1.025,1.04,1.06,1.08,1.09,1.10,1.10,1.10,1.10; Initiative=3.5,3,3,2.5,2,1.5,1,1,1,1;
    ExtraCapex=5,3,3,5,5,4,3,2,2,2; InvFactor=.56,.59,.56,.54,.53,.53,.53,.53,.53,.53;
    Content=.35,.35,.40,.45,.50,.55,.55,.55,.55,.55; UKShare=.050 }
 C = @{ Name='Ritual Erosion'; Probability=[decimal]0.20; Anchor5=390; Anchor10=385;
    Doors=377,363,347,331,320,312,304,300,297,294; Transactions=27.7,25.6,25.9,26.6,27.3,27.4,27.4,27.3,27.3,27.4;
    Basket=36.1,35.9,36.0,36.4,37.0,37.4,37.9,38.3,38.6,39.0;
    Web=.60,.51,.49,.50,.52,.53,.54,.55,.55,.56; WebTicket=50; WebInfl=.012;
    Partners=184,179,176,173,171,167,165,164,163,163; PartnerRate=131,116,120,125,129,133,135,137,138,139;
    OtherComm=6,5,5,5,5,5,5,5,5,5; Fran=124,125,121,118,117,115,115,115,115,115; FranSell=.52;
    Landed=.307,.327,.318,.310,.301,.298,.296,.295,.297,.300; CommCOGS=.46,.48,.474,.47,.46,.46,.46,.46,.46,.46;
    RentFactor=1,1.02,.98,.95,.91,.88,.86,.85,.84,.83; LaborFactor=1,.99,.94,.90,.86,.84,.83,.82,.81,.80;
    CorpFactor=1,.94,.85,.77,.73,.71,.69,.68,.68,.68; Initiative=4,6,5,4,2,1,0,0,0,0;
    ExtraCapex=0,-3,-2,0,0,0,0,0,0,0; InvFactor=.55,.58,.55,.53,.51,.50,.50,.50,.50,.50;
    Content=.18,.12,.10,.10,.12,.15,.15,.15,.15,.15; UKShare=.015 }
 D = @{ Name='Import Squeeze'; Probability=[decimal]0.10; Anchor5=475; Anchor10=580;
    Doors=380,375,369,368,372,377,384,392,399,405; Transactions=28.2,26.3,27.1,28.1,28.4,28.6,28.9,29.1,29.3,29.5;
    Basket=36.9,37.3,37.4,37.8,38.1,39.0,39.9,40.8,41.4,42.0;
    Web=.62,.55,.56,.58,.62,.65,.68,.71,.73,.74; WebTicket=52; WebInfl=.014;
    Partners=185,183,182,186,193,207,219,228,237,245; PartnerRate=132,118,121,130,137,140,144,147,149,151;
    OtherComm=6,5,5,5,5,5,5,5,5,5; Fran=125,128,131,135,142,148,153,159,166,173; FranSell=.57;
    Landed=.313,.343,.328,.312,.303,.296,.291,.288,.289,.292; CommCOGS=.47,.51,.49,.47,.46,.45,.45,.45,.45,.45;
    RentFactor=1,1,.99,.98,.97,.97,.97,.97,.97,.97; LaborFactor=1,.98,.96,.94,.94,.94,.94,.94,.94,.94;
    CorpFactor=1,.95,.92,.91,.90,.89,.89,.89,.89,.89; Initiative=4,5,4,3,2,1,0,0,0,0;
    ExtraCapex=2,-2,-1,1,2,1,1,1,1,1; InvFactor=.55,.59,.58,.56,.55,.54,.54,.53,.53,.53;
    Content=.20,.15,.15,.20,.25,.27,.30,.30,.30,.30; UKShare=.040 }
 E = @{ Name='License Reset'; Probability=[decimal]0.03; Anchor5=445; Anchor10=525;
    Doors=380,372,361,356,357,360,364,369,373,376; Transactions=28.3,26.2,26.5,27.1,27.9,28.1,28.1,28.0,28.0,28.0;
    Basket=36.4,36.1,36.4,36.8,37.4,38.1,38.8,39.4,39.9,40.4;
    Web=.62,.55,.55,.59,.62,.66,.70,.73,.76,.78; WebTicket=51; WebInfl=.015;
    Partners=187,185,184,188,195,201,209,218,225,231; PartnerRate=133,120,124,130,137,141,145,148,150,151;
    OtherComm=7,6,6,6,6,6,6,6,6,6; Fran=125,128,130,136,143,149,155,161,166,172; FranSell=.59;
    Landed=.307,.333,.318,.304,.294,.288,.285,.285,.286,.288; CommCOGS=.46,.48,.475,.46,.455,.45,.45,.45,.45,.45;
    RentFactor=1,1,1,.99,.98,.97,.97,.96,.96,.96; LaborFactor=1,1,.98,.95,.94,.93,.92,.92,.92,.92;
    CorpFactor=1,.96,.92,.89,.85,.83,.82,.81,.81,.81; Initiative=4,5,4,3,2,1.5,1,1,1,1;
    ExtraCapex=1,-2,-1,1,1,1,1,1,1,1; InvFactor=.55,.58,.57,.55,.54,.53,.52,.52,.52,.52;
    Content=.60,.65,.75,.80,.75,.70,.65,.60,.60,.60; UKShare=.035 }
 G = @{ Name='Collector Breakout'; Probability=[decimal]0.10; Anchor5=680; Anchor10=900;
    Doors=382,380,389,401,412,423,433,439,444,448; Transactions=28.5,27.6,30.0,31.5,32.3,32.8,33.2,33.4,33.4,33.4;
    Basket=36.8,37.0,38.0,39.5,41.0,42.5,43.5,44.4,45.2,46.0;
    Web=.64,.65,.88,1.12,1.36,1.58,1.80,2.00,2.14,2.25; WebTicket=55; WebInfl=.020;
    Partners=188,194,205,219,233,247,260,271,278,283; PartnerRate=136,129,139,144,149,152,155,156,157,158;
    OtherComm=7,6,6,6,6,6,6,6,6,6; Fran=126,133,141,153,163,173,183,191,198,204; FranSell=.64;
    Landed=.299,.314,.298,.286,.277,.274,.273,.275,.279,.283; CommCOGS=.44,.46,.445,.44,.435,.434,.435,.436,.437,.438;
    RentFactor=1,1,1,1,1,1,1,1,1,1; LaborFactor=1,1.025,1,1,1,1,1,1,1,1;
    CorpFactor=1,1.015,1.03,1.05,1.07,1.08,1.09,1.1,1.10,1.10; Initiative=3,3,3,2.5,2,1.8,1.8,2,2,2;
    ExtraCapex=3,2,3,4,4,3,3,2,2,2; InvFactor=.57,.61,.57,.56,.55,.54,.54,.54,.54,.54;
    Content=.55,.55,.75,.95,1.15,1.25,1.30,1.30,1.30,1.30; UKShare=.045 }
}

$failure = @{ Name='Liquidity Restructuring'; Probability=[decimal]0.02; Year=2;
    Cash=6.0; InventoryBook=68.0; InventoryRecovery=.52; ReceivablesBook=12.0; ARRecovery=.78;
    PPEBook=68.0; PPERecovery=.25; Brand=20.0; Other=2.0;
    RevolverDraw=28.0; AP=16.0; EmployeeTaxAccrual=12.0; GiftSettlements=9.5;
    LeaseClaims=28.0; Admin=8.0; OtherClaims=4.0;
    EarlyCash=2.0; EarlyInventory=50.0; EarlyAR=9.0; TradeAndPayrollArrears=9.5 }

function Get-Capital($b) {
    $b.Cash + $b.Inv + $b.AR + $b.Prepaid - $b.AP - $b.Accr - $b.Gifts
}

$preRecordDividend = $shareCountDec9 * $oldDividendPerShare
$unrestrictedAfterDividend = $filed.Cash + $cashPreValueFCF - $buybacksPostBalanceSheet - $preRecordDividend
$excessAssets = [Math]::Max(0.0, $unrestrictedAfterDividend - $operatingCashFloor)
$opening.Cash = $unrestrictedAfterDividend - $excessAssets
$initialCapital = Get-Capital $opening
$filedInvestedCapital = $filed.BookEquity + $filed.Debt - $filed.Cash - $filed.Restricted
$l = $filed.Debt / $filedInvestedCapital
$baseRate = $treasury + $erp
$fy26DTC = $fy26Full.Total - $fy26Full.Commercial - $fy26Full.Franchise
$stubDTC = ($fy26DTC - $fy26NineMonth.DTC) * $fy26StubShare.DTC
$stubCommercial = ($fy26Full.Commercial - $fy26NineMonth.Commercial) * $fy26StubShare.Commercial
$stubFranchise = ($fy26Full.Franchise - $fy26NineMonth.Franchise) * $fy26StubShare.Franchise
$fy26Q4Pretax = ($fy26Full.ManagementAdjustedPretax - $currentTariffRefund) -
    ($fy26NineMonth.Pretax - $currentTariffRefund - $priorTariffRefund)
$stubEBIT = $fy26Q4Pretax * $fy26StubShare.EBIT

function Get-Operations($case, [int]$i, [double]$openingPPE, [switch]$NoCycle) {
    $door = $case.Doors[$i]
    $units = $case.Transactions[$i]
    $basket = $case.Basket[$i]
    $orders = $case.Web[$i]
    $partnerRate = $case.PartnerRate[$i]
    $landedRate = $case.Landed[$i]
    $sellingRate = $shared.SellingBase
    $commercialCostRate = $case.CommCOGS[$i]
    if ($NoCycle) {
        $units /= 1 - $shared.UncycledUnitsDecline
        $basket /= 1 - $shared.UncycledBasketDiscount
        $orders /= 1 - $shared.UncycledOnlineDecline
        $partnerRate /= 1 - $shared.UncycledCommercialOrderDecline
        $landedRate -= $shared.UncycledLandedMarkup
        $commercialCostRate -= .012
        $sellingRate -= $shared.UncycledPromoSupportChange
    }
    $rentIndex = [Math]::Pow(1 + $shared.RentInflation, $i)
    $wageIndex = [Math]::Pow(1 + $shared.WageInflation, $i)
    $buildIndex = [Math]::Pow(1.024, $i)
    $webTicket = $case.WebTicket * [Math]::Pow(1 + $case.WebInfl, $i)
    $physical = $door * $units * $basket / 1000
    $online = $orders * $webTicket
    $retail = ($physical + $online) * (1 + $shared.GiftBreakage)
    $priorCorpDoors = if ($i -eq 0) { 380 } else { $case.Doors[$i-1] }
    $priorPartnerDoors = if ($i -eq 0) { 180 } else { $case.Partners[$i-1] }
    $priorFranDoors = if ($i -eq 0) { 123 } else { $case.Fran[$i-1] }
    $newCorp = [Math]::Max(0, $door - $priorCorpDoors)
    $newPartner = [Math]::Max(0, $case.Partners[$i] - $priorPartnerDoors)
    $newFran = [Math]::Max(0, $case.Fran[$i] - $priorFranDoors)
    $commercial = $case.Partners[$i] * $partnerRate / 1000 + $newPartner * $shared.PartnerOpenFill + $case.OtherComm[$i]
    $franchise = $case.Fran[$i] * ($case.FranSell * $buildIndex * $shared.FranchiseRoyalty + $shared.FranchiseFixtures) +
        $newFran * $shared.FranchiseOpenFill
    $sales = $retail + $commercial + $franchise
    $merch = $retail * $landedRate
    $fulfill = $retail * $shared.FulfillmentBase + $online * $shared.FulfillmentOnline
    $rentFixed = $door * $shared.ExitRentPerDoor * $rentIndex * $case.RentFactor[$i]
    $rent = $rentFixed + $physical * $shared.VariableRent
    $storeCost = $door * $shared.StorePayrollPerDoor * $wageIndex * $case.LaborFactor[$i] +
        $retail * $sellingRate + $online * $shared.DirectOnlineMarketing
    $commercialGoods = $commercial * $commercialCostRate
    $comCost = $commercialGoods + $commercial * $shared.CommercialSupport
    $franCost = $franchise * $shared.FranchiseCosts
    $corpCost = $shared.CorpFixed * [Math]::Pow(1 + $shared.CorporateInflation, $i) * $case.CorpFactor[$i] +
        $sales * $shared.CorpVariable + $case.Initiative[$i]
    $sbc = $sales * $shared.Sbc
    $retailCapex = $door * $shared.MaintenancePerDoor * $buildIndex + $retail * $shared.MaintenanceRetailRatio +
        $newCorp * $shared.NetOpeningCapex * $buildIndex
    $commercialCapex = $newPartner * $shared.PartnerCapexPerDoor
    $corporateCapex = $sales * $shared.CorporateCapex + $case.ExtraCapex[$i]
    $capex = $retailCapex + $commercialCapex + $corporateCapex
    $da = $shared.DepreciationRate * ($openingPPE + .5 * $capex)
    $ebit = $sales - $merch - $fulfill - $rent - $storeCost - $comCost - $franCost - $corpCost - $sbc - $da
    [ordered]@{ Retail=$retail; Physical=$physical; Online=$online; Commercial=$commercial; Franchise=$franchise; Sales=$sales;
        Landed=$merch; Fulfill=$fulfill; Rent=$rent; FixedRent=$rentFixed; StoreCost=$storeCost; CommCost=$comCost;
        CommGoods=$commercialGoods; FranCost=$franCost; CorpCost=$corpCost; Sbc=$sbc;
        DTCcapex=$retailCapex; CommercialCapex=$commercialCapex; CorpCapex=$corporateCapex; Capex=$capex;
        DA=$da; EBIT=$ebit; Doors=$door; Transactions=$units; Basket=$basket; WebOrders=$orders; WebTicket=$webTicket;
        PartnerDoors=$case.Partners[$i]; FranchiseDoors=$case.Fran[$i] }
}

function Get-Forecast($case, [bool]$noBorrow=$false, [int]$peakYear=0, $peak=$null) {
    $balance = $opening.Clone()
    $capital = $initialCapital
    $openingEquity = $capital + $opening.PPE + $opening.Other + $opening.ROU - $opening.Lease - $opening.Debt
    $equity = $openingEquity
    $ukNol = $openingUKLosses
    $newUSNol = 0.0
    for ($i=0; $i -lt 10; $i++) {
        $year = $i + 1
        $plan = Get-Operations $case $i $balance.PPE
        $fullFiscalEquivalent = $plan.Sales
        $fullFiscalEBIT = $plan.EBIT
        if ($i -eq 0) {
            $plan.Retail = $plan.Retail * (1 - $followingFiscalQ4Share.DTC * $nextFiscalQ4Remaining) + $stubDTC
            $plan.Commercial = $plan.Commercial * (1 - $followingFiscalQ4Share.Commercial * $nextFiscalQ4Remaining) + $stubCommercial
            $plan.Franchise = $plan.Franchise * (1 - $followingFiscalQ4Share.Franchise * $nextFiscalQ4Remaining) + $stubFranchise
            $full = $plan.Sales
            $plan.Sales = $plan.Retail + $plan.Commercial + $plan.Franchise
            $merchFactor = $plan.Sales / $full
            foreach ($key in 'Physical','Online','Landed','Fulfill','Rent','FixedRent','StoreCost','CommCost','CommGoods','FranCost','CorpCost','Sbc') {
                $plan[$key] *= $merchFactor
            }
            $plan.EBIT = $fullFiscalEBIT * (1 - $followingFiscalQ4Share.EBIT * $nextFiscalQ4Remaining) + $stubEBIT
            $plan.CorpCost += ($plan.Sales - $plan.Landed - $plan.Fulfill - $plan.Rent - $plan.StoreCost -
                $plan.CommCost - $plan.FranCost - $plan.CorpCost - $plan.Sbc - $plan.DA - $plan.EBIT)
        }
        $next = @{
            Cash=[Math]::Max($operatingCashFloor, $plan.Sales * $shared.OpCashRatio)
            Inv=$case.InvFactor[$i] * ($plan.Landed + $plan.CommGoods)
            AR=($plan.Retail * $shared.DTCARDays + $plan.Commercial * $shared.CommercialARDays + $plan.Franchise * $shared.FranchiseARDays) / 365
            Prepaid=$plan.Sales * $shared.PrepaidRatio
            AP=($plan.Landed + $plan.CommGoods + $plan.FranCost) * $shared.PayableDays / 365
            Accr=$plan.Sales * $shared.AccrualRatio
            Gifts=$plan.Retail * $shared.GiftRatio
            Lease=$plan.FixedRent * $shared.RentMultiple
        }
        $next.ROU = $next.Lease * (1 + $shared.LeaseBookGap)
        if ($peakYear -gt 0 -and $year -gt $peakYear) {
            $salesScale = $plan.Sales / $peak.Sales
            $plan.EBIT = $plan.Sales * $peak.Margin
            $plan.Capex = $peak.Capex * $salesScale
            $plan.DA = $peak.DA * $salesScale
            foreach ($key in 'Cash','Inv','AR','Prepaid','AP','Accr','Gifts','Lease','ROU') { $next[$key] = $peak.Balance[$key] * $salesScale }
        }
        $next.PPE = $balance.PPE + $plan.Capex - $plan.DA
        $content = $case.Content[$i]
        $next.Other = $balance.Other + $content
        $nextCapital = Get-Capital $next
        $wc = $nextCapital - $capital
        $leaseTiming = ($next.ROU - $next.Lease) - ($balance.ROU - $balance.Lease)
        $other = $content + $leaseTiming
        $investment = $plan.Capex - $plan.DA + $wc + $other
        $interest = $balance.Debt * $interestRateOnDraws + $commitmentFee
        $pretax = $plan.EBIT - $interest
        $tax = [Math]::Max(0.0, $pretax * $effectiveTax)
        if ($pretax -lt 0) { $newUSNol += -$pretax * .86 }
        $ukUsed = [Math]::Min($ukNol, [Math]::Max(0.0, $pretax * $case.UKShare))
        $usUsed = [Math]::Min($newUSNol, [Math]::Max(0.0, $pretax * .86 * .80))
        $ukNol -= $ukUsed
        $newUSNol -= $usUsed
        $tax = [Math]::Max(0.0, $tax - $ukUsed * $ukTax - $usUsed * $statutoryUS)
        $net = $pretax - $tax
        $borrowing = if ($noBorrow) { 0.0 } else { $l * $investment }
        $next.Debt = $balance.Debt + $borrowing
        $ocf = $net - $investment + $borrowing
        $equity += $net - $ocf
        $assets = $next.Cash + $next.Inv + $next.AR + $next.Prepaid + $next.PPE + $next.ROU + $next.Other
        $opLiab = $next.AP + $next.Accr + $next.Gifts + $next.Lease
        $balanceError = $assets - $opLiab - $next.Debt - $equity
        if ([Math]::Abs($balanceError) -gt 0.0000001) { throw "Unbalanced year $year in $($case.Name): $balanceError" }
        $plan.Year = $year
        $plan.Margin = $plan.EBIT / $plan.Sales
        $plan.OpeningDebt = $balance.Debt
        $plan.Interest = $interest
        $plan.Tax = $tax
        $plan.Net = $net
        $plan.WC = $wc
        $plan.LeaseTiming = $leaseTiming
        $plan.OtherInvestment = $other
        $plan.Investment = $investment
        $plan.Borrowing = $borrowing
        $plan.OCF = $ocf
        $plan.Balance = $next
        $plan.Assets = $assets
        $plan.OpLiabilities = $opLiab
        $plan.Equity = $equity
        $plan.BalanceError = $balanceError
        $plan.FY27EquivalentRevenue = $fullFiscalEquivalent
        $plan.FY27EquivalentEBIT = $fullFiscalEBIT
        [pscustomobject]$plan
        $balance = $next
        $capital = $nextCapital
    }
}

function Get-Valuation($forecast, [double]$rate, [bool]$noBorrow=$false) {
    $rOnNewCapital = $rate
    $pv = 0.0
    foreach ($row in $forecast) { $pv += $row.OCF / [Math]::Pow(1 + $rate, $row.Year) }
    $last = $forecast[-1]
    $terminalSales = $last.Sales * (1 + $g)
    $terminalEBIT = $terminalSales * $last.Margin
    $terminalNOPAT = $terminalEBIT * (1 - $effectiveTax)
    $terminalFee = $commitmentFee * (1 + $g)
    $terminalNet = ($terminalEBIT - $last.Balance.Debt * $interestRateOnDraws - $terminalFee) * (1 - $effectiveTax)
    $terminalReinvest = ($g / $rOnNewCapital) * $terminalNOPAT
    $terminalDebtShare = if ($noBorrow) { 0.0 } else { $l }
    $terminalCash = $terminalNet - $terminalReinvest + $terminalDebtShare * $terminalReinvest
    $terminalValue = $terminalCash / ($rate - $g)
    $terminalPV = $terminalValue / [Math]::Pow(1 + $rate, $last.Year)
    [pscustomobject]@{ PV=$pv; TermPV=$terminalPV; TerminalSales=$terminalSales; TerminalEBIT=$terminalEBIT;
        TerminalNOPAT=$terminalNOPAT; TerminalNet=$terminalNet; TerminalInvestment=$terminalReinvest;
        TerminalCash=$terminalCash; TerminalValue=$terminalValue; R=$rOnNewCapital;
        ReinvestShare=$g / $rOnNewCapital; Value=($pv + $terminalPV + $excessAssets) / $shares }
}

function Get-Failure([double]$rate, [bool]$noBorrow=$false) {
    $realization = $failure.Cash + $failure.InventoryBook * $failure.InventoryRecovery +
        $failure.ReceivablesBook * $failure.ARRecovery + $failure.PPEBook * $failure.PPERecovery + $failure.Brand + $failure.Other
    $claims = $failure.RevolverDraw + $failure.AP + $failure.EmployeeTaxAccrual +
        $failure.GiftSettlements + $failure.LeaseClaims + $failure.Admin + $failure.OtherClaims
    if ($noBorrow) {
        # Earlier stoppage without draws leaves fewer ready-to-sell assets and larger trade/payroll arrears.
        $realization += ($failure.EarlyCash - $failure.Cash) +
            ($failure.EarlyInventory - $failure.InventoryBook) * $failure.InventoryRecovery +
            ($failure.EarlyAR - $failure.ReceivablesBook) * $failure.ARRecovery
        $claims = $claims - $failure.RevolverDraw + $failure.TradeAndPayrollArrears
    }
    $residual = $realization - $claims
    $rawPerShare = $residual / [Math]::Pow(1 + $rate, $failure.Year) / $shares
    [pscustomobject]@{ Assets=$realization; Claims=$claims; Residual=$residual; RawShare=$rawPerShare;
        Value=[Math]::Max(0, $rawPerShare) }
}

$forecasts = [ordered]@{}
$values = [ordered]@{}
foreach ($id in $cases.Keys) {
    $case = $cases[$id]
    $forecast = @(Get-Forecast $case)
    $forecasts[$id] = $forecast
    $base = Get-Valuation $forecast $baseRate
    $noBorrowForecast = @(Get-Forecast $case $true)
    $peak = $forecast | Sort-Object @{Expression='Margin';Descending=$true},Year | Select-Object -First 1
    $peakForecast = @(Get-Forecast $case $false $peak.Year $peak)
    $d5 = $forecast[4].Sales / $case.Anchor5 - 1
    $d10 = $forecast[9].Sales / $case.Anchor10 - 1
    if ([Math]::Abs($d5) -gt .25 -or [Math]::Abs($d10) -gt .25) { throw "Research size violation in $id" }
    $priorPPE = $forecast[0].Balance.PPE
    $normalP2 = Get-Operations $case 1 $priorPPE -NoCycle
    $values[$id] = [pscustomobject]@{ ID=$id; Name=$case.Name; Probability=$case.Probability; Base=$base;
        Lower=(Get-Valuation $forecast ($baseRate-.01)).Value; Higher=(Get-Valuation $forecast ($baseRate+.01)).Value;
        NoBorrow=(Get-Valuation $noBorrowForecast $baseRate $true).Value; Peak=(Get-Valuation $peakForecast $baseRate).Value;
        PeakYear=$peak.Year; P5Gap=$d5; P10Gap=$d10; SalesShock=$forecast[1].Sales/$normalP2.Sales-1;
        MarginShock=$forecast[1].Margin-$normalP2.EBIT/$normalP2.Sales }
}
$failureBase = Get-Failure $baseRate
$values.F = [pscustomobject]@{ ID='F'; Name=$failure.Name; Probability=$failure.Probability; Base=$failureBase;
    Lower=(Get-Failure ($baseRate-.01)).Value; Higher=(Get-Failure ($baseRate+.01)).Value;
    NoBorrow=(Get-Failure $baseRate $true).Value; Peak=$null }

$probability = [decimal]0
$weightedValue = 0.0
foreach ($value in $values.Values) {
    $probability += $value.Probability
    $weightedValue += [double]$value.Probability * $value.Base.Value
}
if ($probability -ne 1) { throw "Probabilities total $probability" }

$openingAssets = $opening.Cash + $opening.Inv + $opening.AR + $opening.Prepaid + $opening.PPE + $opening.Other + $opening.ROU
$openingLiab = $opening.AP + $opening.Accr + $opening.Gifts + $opening.Lease
$openingEquityShown = $openingAssets - $openingLiab
$constants = 'Valuation {0:yyyy-MM-dd} | Treasury {1:P2} | ERP {2:P2} | r {3:P2} | g {4:P2} | L {5:P2} | shares {6:N6}m | excess assets ${7:N3}m' -f `
    $valuationDate,$treasury,$erp,$baseRate,$g,$l,$shares,$excessAssets
$constants
'Opening cash available net of dividend {0:N3}; opening equity {1:N3}; latest invested capital {2:N3}; FY26 remaining EBIT {3:N3}' -f `
    $opening.Cash,$openingEquityShown,$filedInvestedCapital,$stubEBIT
'FY26 remaining DTC {0:N3}; commercial {1:N3}; franchise {2:N3}; total {3:N3}' -f `
    $stubDTC,$stubCommercial,$stubFranchise,($stubDTC+$stubCommercial+$stubFranchise)

$forecastTable = foreach ($id in $cases.Keys) {
    $value = $values[$id]
    $fc = $forecasts[$id]
    "### $id. $($value.Name)"
    ''
    '| P | DTC | Comm. | Fran. | Sales | EBIT | Margin | Tax | Net income | Capex | D&A | WC inv. | Other inv. | OCF | Op. assets | Op. liabilities | Equity |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($f in $fc) {
        '| {0} | {1:N1} | {2:N1} | {3:N1} | {4:N1} | {5:N1} | {6:P1} | {7:N1} | {8:N1} | {9:N1} | {10:N1} | {11:N1} | {12:N1} | {13:N1} | {14:N1} | {15:N1} | {16:N1} |' -f `
            $f.Year,$f.Retail,$f.Commercial,$f.Franchise,$f.Sales,$f.EBIT,$f.Margin,$f.Tax,$f.Net,$f.Capex,$f.DA,$f.WC,$f.OtherInvestment,$f.OCF,$f.Assets,$f.OpLiabilities,$f.Equity
    }
    ''
    'FY27 full-year driver equivalent revenue {0:N2}; EBIT {1:N2}. P2 shock {2:P2} revenue and {3:N2} pp margin.' -f `
        $fc[0].FY27EquivalentRevenue,$fc[0].FY27EquivalentEBIT,$value.SalesShock,(100*$value.MarginShock)
    'P5 gap {0:P2}; P10 gap {1:P2}; P10 growth {2:P2}. R {3:P2}; reinvestment share {4:P2}; peak period {5}.' -f `
        $value.P5Gap,$value.P10Gap,($fc[9].Sales/$fc[8].Sales-1),$value.Base.R,$value.Base.ReinvestShare,$value.PeakYear
    'P11 sales {0:N2}; EBIT {1:N2}; NOPAT {2:N2}; NI {3:N2}; reinvestment {4:N2}; owner cash {5:N2}; TV {6:N2}; PV of explicit cash {7:N2}; PV of TV {8:N2}; ${9:N2}/share.' -f `
        $value.Base.TerminalSales,$value.Base.TerminalEBIT,$value.Base.TerminalNOPAT,$value.Base.TerminalNet,$value.Base.TerminalInvestment,
        $value.Base.TerminalCash,$value.Base.TerminalValue,$value.Base.PV,$value.Base.TermPV,$value.Base.Value
    ''
}
$forecastTable | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-forecasts.md')

# Detail gives every source of revenue, cost, capex, annual owner-cash flow and the operating balance sheet.
$fullSchedule = foreach ($id in $cases.Keys) {
    foreach ($f in $forecasts[$id]) {
        [pscustomobject][ordered]@{ ID=$id; Date=$valuationDate.AddYears($f.Year).ToString('yyyy-MM-dd');
            Stores=$f.Doors; TransactionsPerStoreThousands=$f.Transactions; BasketUSD=$f.Basket; StoreSales=$f.Physical;
            OnlineOrdersMillions=$f.WebOrders; OnlineBasketUSD=$f.WebTicket; OnlineSales=$f.Online; DTC=$f.Retail;
            PartnerDoors=$f.PartnerDoors; Commercial=$f.Commercial; FranchiseDoors=$f.FranchiseDoors; Franchise=$f.Franchise;
            Revenue=$f.Sales; Landed=$f.Landed; Fulfillment=$f.Fulfill; Rent=$f.Rent; StorePayrollAndSelling=$f.StoreCost;
            CommercialCosts=$f.CommCost; FranchiseCosts=$f.FranCost; CorporateCosts=$f.CorpCost; SBC=$f.Sbc; DA=$f.DA;
            EBIT=$f.EBIT; FeeAndInterest=$f.Interest; Tax=$f.Tax; NetIncomeCommon=$f.Net;
            DTCcapex=$f.DTCcapex; CommercialCapex=$f.CommercialCapex; CorporateCapex=$f.CorpCapex;
            WorkingCapitalInvestment=$f.WC; RentCashTiming=$f.LeaseTiming; OtherInvestment=$f.OtherInvestment;
            NetInvestment=$f.Investment; NetBorrowing=$f.Borrowing; OwnerCash=$f.OCF;
            OperatingCash=$f.Balance.Cash; Inventory=$f.Balance.Inv; Receivables=$f.Balance.AR; Prepaid=$f.Balance.Prepaid;
            PPE=$f.Balance.PPE; ROU=$f.Balance.ROU; OtherOperatingAssets=$f.Balance.Other; OperatingAssets=$f.Assets;
            Payables=$f.Balance.AP; Accruals=$f.Balance.Accr; GiftCardsAndDeferred=$f.Balance.Gifts; LeaseLiability=$f.Balance.Lease;
            FinDebt=$f.Balance.Debt; OperatingLiabilities=$f.OpLiabilities; OperatingEquity=$f.Equity; BalanceError=$f.BalanceError }
    }
}
$fullSchedule | Export-Csv -Encoding UTF8 -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '02-model-operating-detail.csv')

$valuationTable = @(
    '| ID | Name | Probability | Per share | r - 100 bp | r + 100 bp | No borrowing | Peak ratios |'
    '|---|---|---:|---:|---:|---:|---:|---:|'
    foreach ($id in 'A','B','C','D','E','F','G') {
        $value = $values[$id]
        $peakText = if ($null -eq $value.Peak) { 'n/a' } else { '{0:N2}' -f $value.Peak }
        '| {0} | {1} | {2:F2} | {3:N2} | {4:N2} | {5:N2} | {6:N2} | {7} |' -f `
            $id,$value.Name,$value.Probability,$value.Base.Value,$value.Lower,$value.Higher,$value.NoBorrow,$peakText
    }
)
$valuationTable | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-values.md')
$valuationTable
$persistence = @(
    '| ID | Last period | Operating margin | R | NOPAT reinvested | Peak period |'
    '|---|---:|---:|---:|---:|---:|'
    foreach ($id in $cases.Keys) {
        '| {0} | 10 | {1:P2} | {2:P2} | {3:P2} | {4} |' -f $id,$forecasts[$id][-1].Margin,
            $values[$id].Base.R,$values[$id].Base.ReinvestShare,$values[$id].PeakYear
    }
)
$persistence | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-persistence.md')
$sensitivities = @(
    '| ID | Base minus 100 bp | Base plus 100 bp | No new borrowing | Peak ratios |'
    '|---|---:|---:|---:|---:|'
    foreach ($id in 'A','B','C','D','E','F','G') {
        $value = $values[$id]
        $peakText = if ($null -eq $value.Peak) { 'n/a' } else { '{0:N2}' -f $value.Peak }
        '| {0} | {1:N2} | {2:N2} | {3:N2} | {4} |' -f $id,$value.Lower,$value.Higher,$value.NoBorrow,$peakText
    }
)
$sensitivities | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-sensitivities.md')
$outcomes = @(
    '| ID | Name | Probability | Per-share value |'
    '|---|---|---:|---:|'
    foreach ($id in 'A','B','C','D','E','F','G') {
        $value = $values[$id]
        '| {0} | {1} | {2:F2} | {3:N2} |' -f $id,$value.Name,$value.Probability,$value.Base.Value
    }
    '| | Probability-weighted | {0:F2} | {1:N2} |' -f $probability,$weightedValue
)
$outcomes | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-outcomes.md')
'F realization {0:N2}; claims {1:N2}; residual {2:N2}; PV unfloored per share {3:N2}; floor {4:N2}' -f `
    $failureBase.Assets,$failureBase.Claims,$failureBase.Residual,$failureBase.RawShare,$failureBase.Value
'Weighted per share ${0:N4}' -f $weightedValue
