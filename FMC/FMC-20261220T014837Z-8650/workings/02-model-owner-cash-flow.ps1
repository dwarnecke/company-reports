# Reproduce all FMC operating, balance-sheet, and valuation schedules.
param(
    [switch]$SaveTables,
    [double]$OpeningPrincipalBridge = 0.0,
    [double]$LiquidationTradeClaims = 0.0,
    [string]$TablePrefix = '02-model'
)
$ErrorActionPreference = 'Stop'

# USD millions except rates, indices, and USD per share.
$treasury = 0.0498
$erp = 0.0462
$g = 0.0225
$shareCount = 156.0
$statutoryRate = 0.25
$separateJurisdictionTax = 18.0
$dates = @{
    LastBalance = [datetime]'2026-09-30'; Valuation = [datetime]'2026-12-19'
    FiscalEnd = [datetime]'2026-12-31'
}
$book = @{
    Debt = 4177.7; Common = -19.4; Minority = 28.9; Cash = 735.8
    ForeignCash = 486.1; DomesticOperatingCash = 200.0; ForeignOperatingCash = 300.0
    Investments = 21.0; AR = 1723.1; Inventory = 1326.5; Payable = 723.9
    Advances = 67.8; Rebates = 811.9; VendorGuarantees = 51.6
    PPE = 491.9; Intangibles = 1995.9; HeldAssets = 319.4; HeldLiabilities = 36.8
    EnvironmentalReserve = 679.1; Pension = 19.8; CortevaAdvance = 200.0
}
$q4 = @{
    Sales = 1090.0; CashCOGS = 642.0; SGA = 165.0; RD = 63.0; DA = 40.0; Capex = 20.0
    FinanceRate = 0.0675; MinorityIncome = 1.0; Env = 25.0; AnnualRestruct = 180.0
    NineMonthRestruct = 115.1; NineMonthFcf = -288.9; FullYearFcf = -250.0
    FullYearDivestitureCost = 25.0; NineMonthDivestitureCost = 14.0
    OctoberDividend = 12.6; NextQ4SalesShare = 0.32; NextQ4ExpenseShare = 0.26
}
$ids = @('A','B','C','D','E','F')
$names = @{A='Channel Reset';B='Broadacre Adoption';C='Generic Displacement';D='Restricted Uses';E='Creditor Restructuring';F='Waste Liability'}
$weights = @{A=0.35;B=0.20;C=0.20;D=0.05;E=0.15;F=0.05}
$researchP5 = @{A=3600;B=4400;C=2900;D=3200;F=3600}
$researchP10 = @{A=4000;B=5400;C=3100;D=3500;F=4000}

# Cohort quantities are indexes expressed in USDm at the modeled 2026 net price.
# The bases sum to 9M26 ex India plus the true-up and Q4 midpoint ($3,438.7m).
$cohorts = @('Legacy','Ryn','Cy','New')
$baseVolume = @{Legacy=2098.7;Ryn=670.0;Cy=360.0;New=310.0}
$stress = @(1,1,1,0.77,1,1,1,1,1,1)
$stressGrossMargin = @(0,0,0,0.021,0.006,0,0.004,0.004,0.006,0.009)
$minDownturnRevenueDecline = 0.225
$cycleExtraSGA = @(0,0,0,12,0,0,0,0,0,0)
$environmentalPayments = @(68,68,66,65,64,64,62,62,62)
$pensionPayments = @(4,4,3,3,2,2,1,0.8,0,0)
$ongoingEnvironmentalInCogs = 18.0
$fixedMinorityIncome = 3.0
$leaseRent = 9.0
$baseSBC = 25.0
$newLaunchSellingRate = 0.03
$usdPerEur = 1.0704
$cnyPerEur = 7.1757
$technicalCnyPerTonne = @(230000,280000)
$saleIndia = @(125.0,27.0,0,0,0,0,0,0,0,0)
$saleNewark = @(105.0,0,0,0,0,0,0,0,0,0)
$currentaPeriod = 4
$currentaNetCash = 180.0

# Price indices and equivalent-volume levels are scenario assumptions.
# Margins below are cash contribution by cohort after manufacturing, freight and returns,
# before corporate SGA, research and D&A. SGA includes SBC.
$scenarios = @{
 A = @{
  Price = @{Legacy=@(.965,.970,.980,.985,.990,1.00,1.01,1.02,1.03,1.04);Ryn=@(.90,.84,.80,.77,.74,.72,.70,.69,.685,.68);Cy=@(.92,.88,.83,.80,.77,.74,.71,.69,.68,.67);New=@(1,1,1,1,1,1.01,1.02,1.03,1.04,1.05)}
  Volume = @{Legacy=@(2110,2160,2200,2220,2240,2250,2260,2260,2260,2270);Ryn=@(665,670,680,675,675,665,650,630,625,615);Cy=@(350,345,345,340,345,345,338,333,330,328);New=@(420,525,635,735,810,875,930,965,980,1000)}
  GM = @{Legacy=@(.387,.405,.413,.416,.415,.412,.410,.407,.404,.402);Ryn=@(.455,.480,.495,.495,.474,.465,.457,.450,.445,.440);Cy=@(.460,.487,.500,.495,.476,.469,.460,.450,.445,.440);New=@(.548,.558,.568,.570,.562,.555,.550,.546,.543,.540)}
  FixedSGA=438; VariableSGA=.046; FixedRD=159; VariableRD=.025; SGAReset=@(0,3,9,10,18,18,19,20,20,20)
  Capex=@(88,100,115,89,113,118,121,124,127,129); DA=@(154,149,144,137,131,128,126,125,125,126)
  AR=@(.52,.505,.49,.53,.48,.48,.48,.48,.48,.48); Inv=@(.62,.59,.57,.70,.56,.56,.55,.55,.55,.55); AP=@(.35,.35,.35,.34,.35,.35,.35,.35,.35,.35)
  Rebates=@(.154,.137,.130,.137,.125,.125,.125,.125,.125,.125); Advances=@(.095,.11,.12,.11,.12,.12,.12,.12,.12,.12)
  Restruct=@(88,43,22,20,8,0,0,0,0,0); Deferred=@(0,0,0,20,35,45,55,45,0,0)
  Debt=@(3940,3710,3370,3370,3110,2920,2750,2600,2460,2350)
  Interest=@(.0675,.069,.071,.073,.072,.071,.071,.070,.070,.070); TaxCreditBudget=40
 }
 B = @{
  Price=@{Legacy=@(.970,.980,.990,1,1.01,1.02,1.03,1.04,1.05,1.06);Ryn=@(.93,.88,.84,.81,.79,.77,.75,.74,.73,.72);Cy=@(.94,.91,.87,.84,.82,.80,.78,.76,.75,.74);New=@(1,1.01,1.02,1.04,1.06,1.08,1.09,1.10,1.11,1.12)}
  Volume=@{Legacy=@(2150,2190,2250,2280,2310,2330,2350,2370,2400,2420);Ryn=@(680,680,690,690,695,690,685,675,670,665);Cy=@(361,364,373,377,384,386,386,390,389,386);New=@(490,680,865,1050,1160,1360,1560,1700,1765,1830)}
  GM=@{Legacy=@(.397,.413,.423,.424,.423,.422,.420,.417,.414,.411);Ryn=@(.467,.495,.511,.512,.495,.488,.480,.472,.465,.458);Cy=@(.475,.498,.518,.515,.500,.493,.483,.475,.467,.460);New=@(.556,.569,.577,.575,.561,.544,.526,.510,.493,.481)}
  FixedSGA=442;VariableSGA=.047;FixedRD=172;VariableRD=.027;SGAReset=@(0,3,8,11,15,17,19,20,22,22)
  Capex=@(100,124,155,137,168,180,187,190,192,194);DA=@(156,155,155,154,155,162,168,175,181,186)
  AR=@(.525,.51,.50,.54,.505,.50,.495,.49,.49,.49);Inv=@(.64,.61,.59,.70,.61,.60,.59,.58,.58,.58);AP=@(.35,.35,.36,.35,.36,.36,.36,.36,.36,.36)
  Rebates=@(.158,.145,.138,.145,.135,.133,.131,.130,.130,.130);Advances=@(.095,.11,.12,.11,.12,.12,.12,.12,.12,.12)
  Restruct=@(90,48,28,18,8,0,0,0,0,0);Deferred=@(0,0,25,50,55,45,25,0,0,0)
  Debt=@(3890,3570,3180,3180,2780,2500,2250,2050,1880,1720)
  Interest=@(.0675,.068,.070,.071,.070,.069,.068,.067,.067,.067);TaxCreditBudget=65
 }
 C = @{
  Price=@{Legacy=@(.93,.91,.90,.90,.90,.905,.91,.915,.925,.935);Ryn=@(.80,.69,.62,.57,.53,.50,.47,.45,.44,.43);Cy=@(.83,.72,.64,.59,.55,.52,.49,.47,.455,.44);New=@(.99,.99,1,1,1,1.01,1.02,1.025,1.03,1.035)}
  Volume=@{Legacy=@(2040,2025,2040,2010,1995,2000,2010,2025,2030,2030);Ryn=@(643,645,655,658,655,640,630,610,595,580);Cy=@(345,325,316,306,304,313,320,322,324,328);New=@(390,450,510,570,630,655,690,725,760,790)}
  GM=@{Legacy=@(.376,.385,.386,.385,.388,.389,.387,.386,.385,.384);Ryn=@(.412,.415,.421,.420,.419,.415,.416,.412,.410,.407);Cy=@(.420,.429,.431,.431,.428,.425,.421,.417,.414,.411);New=@(.531,.537,.544,.545,.543,.540,.535,.531,.528,.525)}
  FixedSGA=428;VariableSGA=.044;FixedRD=143;VariableRD=.024;SGAReset=@(0,15,28,40,50,55,58,60,62,63)
  Capex=@(73,76,85,70,83,86,89,91,93,95);DA=@(147,136,126,119,113,109,106,104,102,102)
  AR=@(.52,.49,.475,.53,.46,.46,.46,.46,.46,.46);Inv=@(.62,.58,.57,.68,.565,.56,.56,.56,.56,.56);AP=@(.345,.345,.345,.33,.345,.345,.345,.345,.345,.345)
  Rebates=@(.152,.134,.122,.13,.118,.118,.118,.118,.118,.118);Advances=@(.09,.106,.112,.103,.112,.112,.112,.112,.112,.112)
  Restruct=@(105,58,42,30,20,8,0,0,0,0);Deferred=@(0,0,0,0,15,35,50,55,45,0)
  Debt=@(3780,3230,2590,2590,2380,2220,2090,1980,1880,1800)
  Interest=@(.0685,.074,.080,.081,.079,.077,.076,.075,.075,.075);TaxCreditBudget=15
 }
 D = @{
  Price=@{Legacy=@(.963,.962,.967,.970,.978,.988,.998,1.006,1.015,1.025);Ryn=@(.89,.83,.79,.755,.73,.709,.695,.685,.68,.675);Cy=@(.92,.86,.80,.76,.73,.71,.69,.68,.67,.66);New=@(1,1,1,1,1,1.01,1.02,1.03,1.04,1.05)}
  Volume=@{Legacy=@(2100,2120,2110,2100,2100,2110,2130,2150,2170,2180);Ryn=@(662,664,666,661,651,641,625,612,605,597);Cy=@(348,335,200,173,170,171,170,171,174,177);New=@(408,492,555,605,628,658,685,714,740,770)}
  GM=@{Legacy=@(.386,.402,.402,.399,.401,.402,.400,.399,.398,.397);Ryn=@(.453,.474,.479,.468,.463,.455,.450,.445,.440,.437);Cy=@(.457,.468,.412,.405,.411,.419,.421,.419,.417,.415);New=@(.546,.552,.552,.550,.548,.546,.544,.542,.539,.536)}
  FixedSGA=438;VariableSGA=.045;FixedRD=153;VariableRD=.026;SGAReset=@(0,5,12,22,28,31,33,34,35,36)
  Capex=@(86,98,103,85,100,104,108,110,112,115);DA=@(153,147,141,134,129,125,123,122,121,121)
  AR=@(.52,.50,.49,.535,.48,.48,.48,.48,.48,.48);Inv=@(.62,.60,.62,.71,.59,.58,.575,.57,.57,.57);AP=@(.347,.35,.348,.335,.35,.35,.35,.35,.35,.35)
  Rebates=@(.154,.140,.136,.142,.128,.126,.125,.125,.125,.125);Advances=@(.093,.108,.115,.105,.115,.115,.115,.115,.115,.115)
  Restruct=@(90,50,39,29,13,4,0,0,0,0);Deferred=@(0,0,0,15,30,45,55,55,0,0)
  Debt=@(3890,3580,3110,3110,2790,2620,2460,2320,2200,2090)
  Interest=@(.068,.071,.075,.078,.076,.075,.074,.073,.073,.073);TaxCreditBudget=25
 }
}
$scenarios.F = $scenarios.A

# Reorganization and liquidation cash recoveries, conditional on E, at period 2.
$default = @{
 Period=2; EBITDA=475.0; Multiple=5.0; AvailableCash=325.0; ReorgCost=170.0
 SecuredNotes=1200.0; Revolver=450.0; Unsecured=2000.0; Junior=750.0; ForeignDebt=75.0
 AdminAndPriority=140.0; ReorgLegacyAndLease=275.0
 RerateAccounts=0.62; RerateInventory=0.38; ReratePPE=0.58; RerateIntangibles=0.25
 LiquidationCost=230.0; LiquidationLegacyAndLease=550.0
}

$r = $treasury + $erp
$L = $book.Debt / ($book.Debt + $book.Common + $book.Minority)
$openingDebtPrincipal = $book.Debt + $OpeningPrincipalBridge
$minimumCash = $book.DomesticOperatingCash + $book.ForeignOperatingCash
$excludedCash = $book.ForeignCash - $book.ForeignOperatingCash
$q4Fraction = ($dates.Valuation - $dates.LastBalance).Days / ($dates.FiscalEnd - $dates.LastBalance).Days
$q4Remaining = 1 - $q4Fraction
$q4Fcf = $q4.FullYearFcf - $q4.NineMonthFcf
$q4DivestitureCost = $q4.FullYearDivestitureCost - $q4.NineMonthDivestitureCost
$q4Restruct = $q4.AnnualRestruct - $q4.NineMonthRestruct
$q4Ebit = $q4.Sales - $q4.CashCOGS - $q4.SGA - $q4.RD - $q4.DA
$q4NetIncome = ($q4Ebit - $openingDebtPrincipal * $q4.FinanceRate / 4) * (1 - $statutoryRate) - $q4.MinorityIncome
$q4WorkingCapital = $q4NetIncome - ($q4.Capex - $q4.DA) - $q4.Env - $q4Restruct - $q4Fcf
$asOfCash = $book.Cash + ($q4Fcf - $q4DivestitureCost) * $q4Fraction - $q4.OctoberDividend
$excess = [math]::Max(0.0, $asOfCash - $minimumCash - $excludedCash)
$bookTrade = $book.AR + $book.Inventory - $book.Payable - $book.Advances - $book.Rebates - $book.VendorGuarantees
$opAncillary = ($book.Debt + $book.Common + $book.Minority) - (
    $bookTrade + $book.PPE + $book.Intangibles + $book.Cash + $book.Investments + $book.HeldAssets -
    $book.HeldLiabilities - $book.EnvironmentalReserve - $book.Pension - $book.CortevaAdvance
)
$opening = @{
 Debt=$openingDebtPrincipal; Trade=$bookTrade+$q4WorkingCapital*$q4Fraction
 Productive=$book.PPE+$book.Intangibles+($q4.Capex-$q4.DA)*$q4Fraction
 Env=$book.EnvironmentalReserve-$q4.Env*$q4Fraction; Pension=$book.Pension; Deferred=$book.CortevaAdvance
 Held=$book.HeldAssets-$book.HeldLiabilities
 Common=$book.Common+($q4NetIncome-$q4Restruct-$q4DivestitureCost)*$q4Fraction-$q4.OctoberDividend-$excess-$OpeningPrincipalBridge
}
$fixedBalances = $minimumCash + $excludedCash + $book.Investments + $opAncillary
$checkOpening = $fixedBalances + $opening.Trade + $opening.Productive + $opening.Held -
    $opening.Env - $opening.Pension - $opening.Deferred - $opening.Debt - $opening.Common - $book.Minority
if ([math]::Abs($checkOpening) -gt 0.00001) { throw "Opening balance mismatch: $checkOpening" }
if ([math]::Round(($weights.Values | Measure-Object -Sum).Sum, 10) -ne 1) { throw 'Probabilities must sum to one.' }

function New-OperatingPlan([string]$Id) {
    $s = $scenarios[$Id]
    $priorSales = 0.0
    for ($i=0; $i -lt 10; $i++) {
        $salesByCohort = @{}
        $cashCOGS = 0.0
        $grossOrganic = 0.0
        foreach ($cohort in $cohorts) {
            $unshocked = $s.Price[$cohort][$i] * $s.Volume[$cohort][$i]
            $grossOrganic += $unshocked
            $salesByCohort[$cohort] = $unshocked * $stress[$i]
            $cashCOGS += $salesByCohort[$cohort] * (1 - $s.GM[$cohort][$i] + $stressGrossMargin[$i])
        }
        $sales = $grossOrganic * $stress[$i]
        if ($i -eq 3) {
            $stressLimit = $priorSales * (1 - $minDownturnRevenueDecline)
            $incrementalStress = [math]::Min(1.0, $stressLimit / $sales)
            foreach ($cohort in $cohorts) { $salesByCohort[$cohort] *= $incrementalStress }
            $sales *= $incrementalStress
            $cashCOGS *= $incrementalStress
        }
        $cashCOGS += $ongoingEnvironmentalInCogs * [math]::Pow(1.015,$i)
        $sbc = $baseSBC * [math]::Pow(1.015,$i)
        $sga = ($s.FixedSGA - $baseSBC) * [math]::Pow(1.012,$i) + $sbc + $s.VariableSGA * $sales - $s.SGAReset[$i] + $cycleExtraSGA[$i] + $leaseRent
        if ($Id -eq 'B') { $sga += $newLaunchSellingRate * $salesByCohort.New }
        $rd = $s.FixedRD * [math]::Pow(1.012,$i) + $s.VariableRD * $sales
        $da = $s.DA[$i]
        $capex = $s.Capex[$i]
        # Year 1 includes the actual calendar tail pro-rated from management Q4 guidance,
        # and excludes Dec. 20-31 from the modeled FY27 (Q4 share of each line).
        if ($i -eq 0) {
            $salesKeep = 1 - $q4Remaining * $q4.NextQ4SalesShare
            $costKeep = 1 - $q4Remaining * $q4.NextQ4ExpenseShare
            foreach ($cohort in $cohorts) {
                $salesByCohort[$cohort] = $salesByCohort[$cohort] * $salesKeep +
                    $q4.Sales * $q4Remaining * $baseVolume[$cohort] / 3438.7
            }
            $sales = $sales * $salesKeep + $q4.Sales * $q4Remaining
            $cashCOGS = $cashCOGS * $salesKeep + $q4.CashCOGS * $q4Remaining
            $sga = $sga * $costKeep + $q4.SGA * $q4Remaining
            $sbc = $sbc * $costKeep + $baseSBC / 4 * $q4Remaining
            $rd = $rd * $costKeep + $q4.RD * $q4Remaining
            $da = $da * $costKeep + $q4.DA * $q4Remaining
            $capex = $capex * $costKeep + $q4.Capex * $q4Remaining
        }
        $priorSales = $sales
        $ebit = $sales - $cashCOGS - $sga - $rd - $da
        [pscustomobject]@{
            Period=$i+1; Sales=$sales; Legacy=$salesByCohort.Legacy; Ryn=$salesByCohort.Ryn
            Cy=$salesByCohort.Cy; New=$salesByCohort.New; COGS=$cashCOGS; SGA=$sga; SBC=$sbc; RD=$rd
            DA=$da; Capex=$capex; EBIT=$ebit; Margin=$ebit/$sales
            AR=$s.AR[$i]*$sales; Inventory=$s.Inv[$i]*$cashCOGS
            Payables=$s.AP[$i]*$cashCOGS
            Advances=$s.Advances[$i]*$sales; Rebates=$s.Rebates[$i]*$sales
            Vendor=0.013*$sales
        }
    }
}

function Get-CashTax($ebt, $budget) {
    $gross = [math]::Max($separateJurisdictionTax, $statutoryRate * [math]::Max(0.0,$ebt))
    $used = [math]::Min([double]$budget,[math]::Min(15.0,[math]::Max(0.0,$gross-$separateJurisdictionTax) * 0.35))
    [pscustomobject]@{Gross=$gross; Credit=$used; Cash=$gross-$used}
}

function Invoke-GoingConcern([string]$Id, [double]$Discount, [switch]$NoBorrow, [switch]$Peak, [switch]$ProportionalTerminalDebt) {
    $s = $scenarios[$Id]
    $sourcePlan = @(New-OperatingPlan $Id)
    $firstPeak = $sourcePlan | Sort-Object -Property @{Expression='Margin';Descending=$true},Period | Select-Object -First 1
    $state = $opening.Clone()
    $taxBudget = $s.TaxCreditBudget
    $schedule = for ($i=0; $i -lt 10; $i++) {
        $op = $sourcePlan[$i]
        $year = $i + 1
        if ($Peak -and $year -ge $firstPeak.Period) {
            foreach ($line in @('COGS','SGA','RD','DA','Capex','EBIT','AR','Inventory','Payables','Advances','Rebates','Vendor')) {
                $op.$line = $op.Sales * $firstPeak.$line / $firstPeak.Sales
            }
            $op.Margin = $op.EBIT / $op.Sales
        }
        $environment = if ($year -eq 10) { $state.Env } else { $environmentalPayments[$i] }
        if ($year -eq 1) { $environment += $q4.Env * $q4Remaining }
        $restruct = $s.Restruct[$i]
        if ($year -eq 1) { $restruct += $q4Restruct * $q4Remaining }
        $divestitureCost = if ($year -eq 1) { $q4DivestitureCost * $q4Remaining } else { 0.0 }
        $pensionPayment = $pensionPayments[$i]
        $delivery = $s.Deferred[$i]
        $legal = if ($Id -eq 'F' -and $year -eq $currentaPeriod) { $currentaNetCash } else { 0.0 }
        $proceeds = $saleIndia[$i] + $saleNewark[$i]
        $trade = $op.AR + $op.Inventory - $op.Payables - $op.Advances - $op.Rebates - $op.Vendor
        $dTrade = $trade - $state.Trade
        $wcInvestment = $dTrade + $delivery
        $otherInvestment = $environment + $pensionPayment + $restruct + $legal + $divestitureCost - $proceeds
        $netInvestment = $op.Capex - $op.DA + $wcInvestment + $otherInvestment

        $interest = $state.Debt * $s.Interest[$i]
        $borrow = $s.Debt[$i] - $(if ($i -eq 0) { $opening.Debt } else { $s.Debt[$i-1] })
        if ($NoBorrow) { $borrow = [math]::Min(0.0,$borrow) }
        $endDebt = $state.Debt + $borrow
        $minority = $fixedMinorityIncome * [math]::Pow(1.015,$i)
        $tax = Get-CashTax ($op.EBIT-$interest) $taxBudget
        $taxBudget -= $tax.Credit
        $normalNI = $op.EBIT - $interest - $tax.Cash - $minority
        $owner = $normalNI - $netInvestment + $borrow
        $pv = $owner / [math]::Pow(1+$Discount,$year)

        $endHeld = if ($year -eq 1) { 27.0 } else { 0.0 }
        $disposalBookAdjustment = $proceeds + $endHeld - $state.Held
        $bookNI = $normalNI - $restruct - $legal - $divestitureCost + $disposalBookAdjustment
        $endCommon = $state.Common + $bookNI - $owner
        $endProductive = $state.Productive + $op.Capex - $op.DA
        $endEnv = $state.Env - $environment
        $endPension = $state.Pension - $pensionPayment
        $endDeferred = $state.Deferred - $delivery
        $capital = $fixedBalances + $trade + $endProductive + $endHeld - $endEnv - $endPension - $endDeferred
        $funding = $endDebt + $endCommon + $book.Minority
        $check = $capital - $funding
        if ([math]::Abs($check) -gt 0.00001) { throw "Balance mismatch in ${Id}, year ${year}: $check" }
        [pscustomobject]@{
            ID=$Id; P=$year; Sales=$op.Sales; Legacy=$op.Legacy; Ryn=$op.Ryn; Cy=$op.Cy; New=$op.New
            CashCOGS=$op.COGS; SGA=$op.SGA; SBC=$op.SBC; RD=$op.RD; DA=$op.DA; EBIT=$op.EBIT; Margin=$op.Margin
            Interest=$interest; GrossTax=$tax.Gross; Credit=$tax.Credit; CashTax=$tax.Cash; NCI=$minority; NetIncome=$normalNI
            Capex=$op.Capex; WCInvestment=$wcInvestment; OtherInvestment=$otherInvestment; Investment=$netInvestment
            EnvPaid=$environment; PensionPaid=$pensionPayment; ResetPaid=$restruct; LegalPaid=$legal; SaleCash=$proceeds; DivestitureCost=$divestitureCost
            NetBorrowing=$borrow; OwnerCash=$owner; PresentValue=$pv
            AR=$op.AR; Inventory=$op.Inventory; AP=$op.Payables; Advances=$op.Advances; Rebates=$op.Rebates; Vendor=$op.Vendor
            TradeWC=$trade; Productive=$endProductive; Fixed=$fixedBalances; Held=$endHeld; Env=$endEnv; Pension=$endPension
            Contract=$endDeferred; Capital=$capital; Debt=$endDebt; Common=$endCommon; Minority=$book.Minority
            GrossLeverage=$endDebt/($op.EBIT+$op.DA); EBITDAInterest=($op.EBIT+$op.DA)/$interest; BalanceCheck=$check
        }
        $state = @{Trade=$trade; Productive=$endProductive; Env=$endEnv; Pension=$endPension
            Deferred=$endDeferred; Held=$endHeld; Debt=$endDebt; Common=$endCommon}
    }

    $last = $schedule[-1]
    $return = $Discount
    $terminalRevenue = $last.Sales * (1+$g)
    $terminalEbit = $last.EBIT * (1+$g)
    $terminalNopat = $terminalEbit * (1-$statutoryRate)
    $terminalInterest = $last.Debt * $s.Interest[-1]
    $terminalCashTax = (Get-CashTax ($terminalEbit-$terminalInterest) 0).Cash
    $terminalNI = $terminalEbit - $terminalInterest - $terminalCashTax - $last.NCI*(1+$g)
    $terminalInvestment = ($g/$return) * $terminalNopat
    $terminalBorrow = if ($NoBorrow) { 0.0 } else { $L*$terminalInvestment }
    if ($ProportionalTerminalDebt) { $terminalBorrow = $last.Debt*$g }
    $terminalOwner = $terminalNI - $terminalInvestment + $terminalBorrow
    $terminalValue = $terminalOwner / ($Discount-$g)
    $pvTerminal = $terminalValue / [math]::Pow(1+$Discount,10)
    $pvExplicit = ($schedule.PresentValue | Measure-Object -Sum).Sum
    $unfloored = ($pvExplicit+$pvTerminal+$excess)/$shareCount
    [pscustomobject]@{
        ID=$Id; Schedule=$schedule; Peak=$firstPeak.Period; R=$return; ReinvestRate=$g/$return
        TerminalSales=$terminalRevenue; TerminalEBIT=$terminalEbit; NOPAT=$terminalNopat
        TerminalInterest=$terminalInterest; TerminalNI=$terminalNI; TerminalInvestment=$terminalInvestment
        TerminalBorrow=$terminalBorrow; TerminalOwner=$terminalOwner; TerminalValue=$terminalValue
        PVExplicit=$pvExplicit; PVTerminal=$pvTerminal; Excess=$excess
        Year5Gap=$schedule[4].Sales/$researchP5[$Id]-1; Year10Gap=$last.Sales/$researchP10[$Id]-1
        LastGrowth=$last.Sales/$schedule[8].Sales-1; Unfloored=$unfloored; Value=[math]::Max(0.0,$unfloored)
    }
}

function Get-Default([double]$Discount) {
    $d = $default
    $reorgEV = $d.EBITDA * $d.Multiple
    $liquidation = $book.AR*$d.RerateAccounts+$book.Inventory*$d.RerateInventory+
        $book.PPE*$d.ReratePPE+$book.Intangibles*$d.RerateIntangibles+$d.AvailableCash
    $debtClaims = $d.SecuredNotes+$d.Revolver+$d.Unsecured+$d.Junior+$d.ForeignDebt
    $reorgToDebt = $reorgEV+$d.AvailableCash-$d.ReorgCost-$d.AdminAndPriority-$d.ReorgLegacyAndLease
    $liquidationToDebt = $liquidation-$d.LiquidationCost-$d.AdminAndPriority-$d.LiquidationLegacyAndLease-$LiquidationTradeClaims
    $reorgResidual = $reorgToDebt-$debtClaims
    $liqResidual = $liquidationToDebt-$debtClaims
    $pvResidual = [math]::Max($reorgResidual,$liqResidual) / [math]::Pow(1+$Discount,$d.Period)
    [pscustomobject]@{
        ID='E'; EnterpriseRecovery=$reorgEV; LiquidationGross=$liquidation; DebtClaims=$debtClaims
        ReorgToDebt=$reorgToDebt; LiquidationToDebt=$liquidationToDebt; LiquidationTradeClaims=$LiquidationTradeClaims
        ReorgUnsecuredPct=[math]::Max(0.0,$reorgToDebt-$d.SecuredNotes-$d.Revolver-$d.ForeignDebt)/$d.Unsecured
        ReorgResidual=$reorgResidual; LiquidationResidual=$liqResidual; PVResidual=$pvResidual
        Unfloored=$pvResidual/$shareCount; Value=[math]::Max(0.0,$pvResidual)/$shareCount
    }
}

$base = @{}
$sensitivity = foreach ($id in $ids) {
    if ($id -eq 'E') {
        $base[$id] = Get-Default $r
        $low = Get-Default ($r-0.01)
        $high = Get-Default ($r+0.01)
        $noBorrow = $base[$id]
        $peak = $base[$id]
        $proportional = $base[$id]
    } else {
        $base[$id] = Invoke-GoingConcern $id $r
        $low = Invoke-GoingConcern $id ($r-0.01)
        $high = Invoke-GoingConcern $id ($r+0.01)
        $noBorrow = Invoke-GoingConcern $id $r -NoBorrow
        $peak = Invoke-GoingConcern $id $r -Peak
        $proportional = Invoke-GoingConcern $id $r -ProportionalTerminalDebt
    }
    [pscustomobject]@{
        ID=$id; LowRate=$low.Value; HighRate=$high.Value; NoBorrow=$noBorrow.Value; Peak=$peak.Value
        ProportionalTerminalDebt=$proportional.Value
        BaseUnfloored=$base[$id].Unfloored; Base=$base[$id].Value; Weight=$weights[$id]; Name=$names[$id]
        Weighted=$weights[$id]*$base[$id].Value
    }
}
$w = ($sensitivity.Weighted | Measure-Object -Sum).Sum
[pscustomobject]@{
    Discount=$r; Treasury=$treasury; ERP=$erp; TerminalGrowth=$g; Shares=$shareCount
    BookInvestedCapital=$book.Debt+$book.Common+$book.Minority; L=$L; Q4Fcf=$q4Fcf; Q4DivestitureCost=$q4DivestitureCost; OpenCash=$asOfCash
    Excess=$excess; FlatBalanceItems=$fixedBalances; OpenTrade=$opening.Trade; OpenCommon=$opening.Common; OpeningDebtPrincipal=$openingDebtPrincipal
    OpeningCheck=$checkOpening; WeightedFairValue=$w
    WeightedIfTerminalDebtGrowsAtG=($sensitivity | ForEach-Object { $_.ProportionalTerminalDebt*$_.Weight } | Measure-Object -Sum).Sum
    ChlorantraniliproleTechnicalUsdPerKg=@($technicalCnyPerTonne | ForEach-Object { $_*$usdPerEur/$cnyPerEur/1000 })
} | ConvertTo-Json -Compress
foreach ($id in $ids) { $base[$id] | Select-Object -Property * -ExcludeProperty Schedule | ConvertTo-Json -Compress }
$sensitivity | ConvertTo-Json -Compress

if ($SaveTables) {
    $out = Join-Path $PSScriptRoot "$TablePrefix-schedules.csv"
    $rows = foreach ($id in $ids) { if ($id -ne 'E') { $base[$id].Schedule } }
    $rows | Export-Csv -LiteralPath $out -Encoding UTF8 -NoTypeInformation
    $sensitivity | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "$TablePrefix-valuation.csv") -Encoding UTF8 -NoTypeInformation
}
