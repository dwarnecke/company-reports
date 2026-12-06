param([switch]$Compact)

$ErrorActionPreference = 'Stop'

# Inputs are USD millions except course price (USD thousands), patients and shares
# (thousands and millions, respectively), and ratios (decimals). Array entries
# are consecutive periods. Most inputs are forecast judgments, documented in 03-model.md.
$treasury = [decimal]0.0493
$erp = [decimal]0.0462
$baseRate = $treasury + $erp
$valuationDate = [datetime]'2026-11-30'
$shares = [decimal]428.620975
$probabilities = [ordered]@{ A = [decimal]0.25; B = [decimal]0.45; C = [decimal]0.20; D = [decimal]0.07; E = [decimal]0.03 }

# September 2026 Form 10-Q balance sheet, Notes 8, 10 and 11, and guidance in Form 8-K Exhibit 99.1.
$sepLiquid = [decimal]7976
$minimumCash = [decimal]500
$restrictedOrTrappedIncluded = [decimal]0
$sepBookEquity = [decimal]6837
$sepTermCarrying = [decimal]591
$sepNoteCarrying = [decimal]2958
$termPrincipal = [decimal]600
$notePrincipal = [decimal]3000
$sepFinanceLease = [decimal]27
$sepWCAssets = @(1367, 313, 493, 87, 69)
$sepWCLiabilities = @(259, 1395, 268, 56, 139) # Other current 106 less finance lease 27 and operating lease 23.
$sepPpeAndIntangibles = [decimal]2138 # 2036 PP&E + 102 finite-lived intangibles.
$otherOperatingAssets = [decimal]1025 # 687 operating right-of-use + 338 residual other noncurrent assets.
$otherOperatingLiabilities = [decimal]938 # 653 operating lease + 285 other noncurrent liabilities.
$fy25Revenue = [decimal]1944
$fy26Growth = [decimal]0.20
$ytd26Revenue = [decimal]1847
$yearEndCashTarget = [decimal]8200
$q4Rev = @(310, 80, 50, 18, 27.8) # US COVID, contract COVID, other COVID, flu/RSV/combo, other.
$q4Cost = [decimal]334 # FY guidance 1700 less 1366 year to date.
$q4Rd = [decimal]817 # 2700 less 1883.
$q4Sga = [decimal]329 # 1000 less 671.
$q4Da = [decimal]62
$q4Capex = [decimal]54 # 200 less 146.
$q4Sbc = [decimal]120
$q4Interest = [decimal]14
$q4Tax = [decimal]10
$q4ActualCashOnInvestments = [decimal]45
$q4FinLeasePrincipal = [decimal]9
$octNovWCShare = [decimal]0.75
$decQ4SalesShare = [decimal]0.20
$decQ4CosShare = [decimal]0.25
$dec27SalesFractions = @(0.10, 0.08, 0.08, 0.14, 0.10)
$dec27OncologyFraction = [decimal]0.20

$currentSecuredRate = [decimal]0.0848 # 9.23% September rate less the 75 bp November margin reduction.
$aresDrawLimit = [decimal]900
$lastFullDrawPeriod = 2 # Remaining facility expires Nov. 24, 2029, before period 3 end.
$refiNoteFirstYearFraction = [decimal]0.75
$adverseLegalPayment = [decimal]1300
$adverseLegalProbability = [decimal]0.50
$legalPeriod = 1
$oncologyEconomicShare = [decimal]0.50
$usTaxShare = [decimal]0.80
$fedRate = [decimal]0.21
$stateRate = [decimal]0.04
$foreignRate = [decimal]0.25
$fedNolCap = [decimal]0.80
$stateNolCap = [decimal]0.50
$startFedNolFY2025 = [decimal]4100
$ytd26PretaxLoss = [decimal]1930
$usableStateNol = [decimal]990
$availableFedCredits = [decimal]111
$availableStateCredits = [decimal]52
$creditUseFraction = [decimal]0.25
$creditLastPeriod = 3
$foreignTaxFloorRatio = [decimal]0.009
$foreignTaxFloorAbsolute = [decimal]8
$preFade = 8

$regularVaccinePrice = @(95,55,65,55)
$retrenchedVaccinePrice = @(85,38,50,45)
$commonUs = @(12.4,12,11.7,11.3,10.95,10.75,10.5,10.5,10.63)
$commonContract = @(14,14.55,15.1,15.45,15.1,14.36,13.73,13.27,13.55)
$commonOtherCovid = @(6.62,6.46,6.46,6.31,6.15,6,5.92,5.92,6)
$commonNewVaccines = @(7.82,10.55,13.27,15.45,17.09,18.36,19.64,20.36,20.91)
$commonOther = @(145,150,150,145,145,140,140,145,150)
$commonWc = @(-0.195,-0.19,-0.185,-0.18,-0.18,-0.18,-0.18,-0.17,-0.16,-0.155)
$zero = @(0,0,0,0,0,0,0,0,0,0)
$scenarios = [ordered]@{
    A = @{
        FY27Doses = @(12.6,13.3,6.6,5.5); FY27Other = 132; VaccinePrice = $regularVaccinePrice
        FY27Melanoma = 0.6; FY27RD = 2520; FY27SGA = 1020; FY27DA = 245; FY27Capex = 235; FY27SBC = 390
        US = $commonUs; Contracts = $commonContract; OtherCovid = $commonOtherCovid; NewVaccines = $commonNewVaccines; Other = $commonOther
        Melanoma = @(0,4.5,8,11,13,14,14.5,14.8,15.1,15.4); OtherCancer = @(0,0,0,4,16,34,53,68,74,76)
        Price = @(128,128,128,128,127,126,125,124,121,120)
        VaccineCos = @(0.35,0.34,0.33,0.32,0.32,0.315,0.315,0.32,0.33,0.34)
        CancerCos = @(0.49,0.46,0.43,0.41,0.38,0.35,0.33,0.32,0.35,0.38)
        RD = @(0,2600,2750,2740,2630,2430,2220,2160,2230,2310); SGA = @(0,1050,1120,1160,1150,1120,1090,1080,1190,1230)
        Capex = @(0,270,390,550,700,810,860,850,875); DA = @(0,245,260,288,330,388,435,480,505,530)
        SBC = @(0,395,410,425,440,453,466,475,485,495); WC = $commonWc; CancerWC = 0.11; OtherInv = $zero
        RefiRate = 0.065; DrawLimit = 900; NotePaydown = 0; Growth = 0.025
    }
    B = @{
        FY27Doses = @(12.6,13.3,6.6,5.5); FY27Other = 132; VaccinePrice = $regularVaccinePrice
        FY27Melanoma = 0.6; FY27RD = 2520; FY27SGA = 1020; FY27DA = 245; FY27Capex = 235; FY27SBC = 390
        US = $commonUs; Contracts = $commonContract; OtherCovid = $commonOtherCovid; NewVaccines = $commonNewVaccines; Other = $commonOther
        Melanoma = @(0,4.5,8,10,11.5,12.2,12.6,12.7,12.8,12.9); OtherCancer = $zero
        Price = @(128,128,128,127,126,125,123,122,120,118)
        VaccineCos = @(0.35,0.34,0.33,0.32,0.32,0.315,0.315,0.32,0.33,0.34)
        CancerCos = @(0.50,0.48,0.46,0.45,0.44,0.43,0.43,0.43,0.45,0.46)
        RD = @(0,2300,2040,1740,1520,1360,1240,1190,1220,1250); SGA = @(0,985,930,890,850,820,780,760,770,790)
        Capex = @(0,250,265,270,280,275,270,275,280); DA = @(0,242,245,249,252,252,245,240,235,230)
        SBC = @(0,365,335,305,280,260,245,232,225,220); WC = $commonWc; CancerWC = 0.11; OtherInv = $zero
        RefiRate = 0.075; DrawLimit = 900; NotePaydown = 0; Growth = 0.02
    }
    C = @{
        FY27Doses = @(12.6,13.3,6.6,5.5); FY27Other = 132; VaccinePrice = $regularVaccinePrice
        FY27Melanoma = 0; FY27RD = 2450; FY27SGA = 1000; FY27DA = 225; FY27Capex = 205; FY27SBC = 375
        US = $commonUs; Contracts = $commonContract; OtherCovid = $commonOtherCovid
        NewVaccines = @(7.64,10.18,12.73,14.73,16.36,17.82,18.91,19.82,20.36); Other = $commonOther
        Melanoma = $zero; OtherCancer = $zero; Price = $zero
        VaccineCos = @(0.35,0.34,0.335,0.33,0.325,0.32,0.32,0.32,0.325,0.33); CancerCos = $zero
        RD = @(0,2060,1630,1330,1170,1030,965,950,990,1010); SGA = @(0,900,820,760,690,655,630,600,620,640)
        Capex = @(0,195,200,205,210,215,220,230,245); DA = @(0,222,213,202,192,182,178,175,172,172)
        SBC = @(0,320,270,230,200,180,170,165,165,166); WC = $commonWc; CancerWC = 0; OtherInv = $zero
        RefiRate = 0.0825; DrawLimit = 900; NotePaydown = 0; Growth = 0.02
    }
    D = @{
        FY27Doses = @(12.1,12.2,6.15,4.27); FY27Other = 130; VaccinePrice = $retrenchedVaccinePrice
        FY27Melanoma = 0; FY27RD = 2300; FY27SGA = 940; FY27DA = 220; FY27Capex = 165; FY27SBC = 345
        US = @(11.76,9.88,7.94,6.29,5.29,5,4.94,5,5.08); Contracts = @(13.16,8.55,4.74,2.63,1.58,1.18,1.11,1.11,1.13)
        OtherCovid = @(6.6,5.2,4.1,3.2,2.8,2.6,2.5,2.5,2.56); NewVaccines = @(5,4.78,4.44,4.11,3.78,3.67,3.56,3.56,3.6)
        Other = @(160,180,190,193,196,192,188,191,193)
        Melanoma = $zero; OtherCancer = $zero; Price = $zero
        VaccineCos = @(0.40,0.48,0.54,0.53,0.49,0.45,0.43,0.41,0.42,0.43); CancerCos = $zero
        RD = @(0,1740,1120,670,460,330,265,224,220,220); SGA = @(0,790,620,445,334,265,220,189,190,194)
        Capex = @(0,120,90,75,65,60,60,62,65); DA = @(0,195,160,125,97,77,65,58,55,55)
        SBC = @(0,230,155,105,73,55,50,47,46,45); WC = @(-0.16,-0.12,-0.08,-0.03,0.01,0.03,0.03,0.035,0.04,0.04)
        CancerWC = 0; OtherInv = @(0,0,-200,-150,0,0,0,0,0,0)
        RefiRate = 0.095; DrawLimit = 0; NotePaydown = 2500; Growth = 0.015
    }
}
$distress = @{ Period = 6; Cash = 900; Sites = 650; ReceivablesAndInventoryNet = 250; IP = 600; PriorityAndProcess = 250; Litigation = 1300 }
$fy24Equity = [decimal]10901
$fy24Liquidity = [decimal]9519
$fy24FinLease = [decimal]62
$fy25Equity = [decimal]8650
$fy25Liquidity = [decimal]8135
$fy25FinancialDebt = [decimal]635
$fy25OperatingIncome = [decimal]-3074
$usMelanomaIncidenceThousands = [decimal]112
$usMelanomaEligibility = [decimal]0.18
$otherRegionsMelanomaEligibleThousands = [decimal]18
$usLungIncidenceThousands = [decimal]229.410
$usLungLocalizedOrRegional = [decimal]0.45
$usLungEligibilityWithinThoseStages = [decimal]0.60
$otherRegionsBroaderEligibleThousands = [decimal]118
$pembroSixWeekWac = [decimal]25034.88
$pembroTrialMaxDoses = [decimal]9

function Get-DecimalSum($items) {
    $total = [decimal]0
    foreach ($item in $items) { $total += [decimal]$item }
    return $total
}

if (([decimal]121 / ([decimal]1.10 * [decimal]1.10)) -ne [decimal]100) { throw 'Decimal arithmetic check failed.' }
if ((Get-DecimalSum $probabilities.Values) -ne [decimal]1) { throw 'Outcome probabilities do not sum to one.' }
$q4Revenue = Get-DecimalSum $q4Rev
if ($q4Revenue -ne $fy25Revenue * ([decimal]1 + $fy26Growth) - $ytd26Revenue) { throw 'Quarterly revenue inputs do not match guidance bridge.' }
$sepWorkingCapital = (Get-DecimalSum $sepWCAssets) - (Get-DecimalSum $sepWCLiabilities)
$otherNetOperating = $otherOperatingAssets - $otherOperatingLiabilities
$sepOperatingCapital = $minimumCash + $sepWorkingCapital + $sepPpeAndIntangibles + $otherNetOperating
$sepDebtCarrying = $sepTermCarrying + $sepNoteCarrying + $sepFinanceLease
$sepCapitalFromFunding = $sepBookEquity + $sepDebtCarrying - ($sepLiquid - $minimumCash)
if ($sepOperatingCapital -ne $sepCapitalFromFunding) { throw 'September invested capital does not reconcile.' }
$lenderShare = $sepDebtCarrying / $sepOperatingCapital
$decExpenseShare = [decimal]1 / [decimal]3
$q4Ebit = $q4Revenue - $q4Cost - $q4Rd - $q4Sga
$q4CashBeforeWC = $q4Ebit - $q4Interest - $q4Tax + $q4Da + $q4Sbc - $q4Capex - $q4FinLeasePrincipal + $q4ActualCashOnInvestments
$q4WCRelease = $yearEndCashTarget - $sepLiquid - $q4CashBeforeWC
$decEbit = $q4Revenue * $decQ4SalesShare - $q4Cost * $decQ4CosShare - ($q4Rd + $q4Sga) * $decExpenseShare
$decCashBeforeWC = $decEbit + (-$q4Interest - $q4Tax + $q4Da + $q4Sbc - $q4Capex - $q4FinLeasePrincipal + $q4ActualCashOnInvestments) * $decExpenseShare
$octNovCashBeforeWC = $q4CashBeforeWC - $decCashBeforeWC
$openingLiquid = $sepLiquid + $octNovCashBeforeWC + $octNovWCShare * $q4WCRelease
$openingFinanceLease = $sepFinanceLease - ($q4FinLeasePrincipal * ([decimal]1 - $decExpenseShare))
$excess = $openingLiquid - $minimumCash - $restrictedOrTrappedIncluded
$openingWC = $sepWorkingCapital - $octNovWCShare * $q4WCRelease
$openingFixed = $sepPpeAndIntangibles + ($q4Capex - $q4Da) * ([decimal]1 - $decExpenseShare)
$openingCapital = $minimumCash + $openingWC + $openingFixed + $otherNetOperating
$openingFedNol = $startFedNolFY2025 + ($ytd26PretaxLoss - ($q4Ebit - $decEbit) + ($q4Interest - $q4ActualCashOnInvestments) * ([decimal]1 - $decExpenseShare)) * $usTaxShare
$fy24IC = $fy24Equity + $fy24FinLease - $fy24Liquidity + $minimumCash
$fy25IC = $fy25Equity + $fy25FinancialDebt - $fy25Liquidity + $minimumCash
$historyRoic = $fy25OperatingIncome / (($fy24IC + $fy25IC) / [decimal]2)
$melanomaEligible = $usMelanomaIncidenceThousands * $usMelanomaEligibility + $otherRegionsMelanomaEligibleThousands
$broaderEligible = $usLungIncidenceThousands * $usLungLocalizedOrRegional * $usLungEligibilityWithinThoseStages + $otherRegionsBroaderEligibleThousands

function Get-ScenarioValue($s, [decimal]$r, [bool]$noNewBorrow, [bool]$freeze) {
    $noteDebt = $notePrincipal
    $termDebt = $termPrincipal
    $leaseDebt = $openingFinanceLease
    $wc = $openingWC
    $fixed = $openingFixed
    $openingDebt = $noteDebt + $termDebt + $leaseDebt
    $opEquity = $openingCapital - $openingDebt
    $drawn = [decimal]0
    $discount = [decimal]1
    $present = [decimal]0
    $cumulativeOwner = [decimal]0
    $maximumFunding = [decimal]0
    $fedNol = $openingFedNol
    $stateNol = $usableStateNol
    $fedCredits = $availableFedCredits
    $stateCredits = $availableStateCredits
    $prefadeRatios = $null
    $rows = [System.Collections.Generic.List[object]]::new()
    $g = [decimal]$s.Growth
    $normalizedTax = $usTaxShare * ($fedRate + $stateRate) + ([decimal]1 - $usTaxShare) * $foreignRate

    for ($i = 0; $i -lt 10; $i++) {
        $year = $i + 1
        $price = [decimal]$s.Price[$i]
        $melanoma = [decimal]$s.Melanoma[$i]
        $otherCancer = [decimal]$s.OtherCancer[$i]
        if ($year -eq 1) {
            $fy27Sales = @(for ($channel = 0; $channel -lt 4; $channel++) {
                [decimal]$s.FY27Doses[$channel] * [decimal]$regularVaccinePrice[$channel]
            }) + @([decimal]$s.FY27Other)
            $sales = @(for ($channel = 0; $channel -lt 5; $channel++) {
                [decimal]$q4Rev[$channel] * $decQ4SalesShare + $fy27Sales[$channel] * ([decimal]1 - [decimal]$dec27SalesFractions[$channel])
            })
            $fy27VaccineCos = (Get-DecimalSum $fy27Sales) * [decimal]$s.VaccineCos[$i]
            $vaccCos = $q4Cost * $decQ4CosShare + $fy27VaccineCos * ([decimal]1 - [decimal]0.10)
            $melanoma = [decimal]$s.FY27Melanoma * ([decimal]1 - $dec27OncologyFraction)
            $rd = $q4Rd * $decExpenseShare + [decimal]$s.FY27RD * ([decimal]1 - $decExpenseShare / [decimal]4)
            $sga = $q4Sga * $decExpenseShare + [decimal]$s.FY27SGA * ([decimal]1 - $decExpenseShare / [decimal]4)
            $capex = $q4Capex * $decExpenseShare + [decimal]$s.FY27Capex * ([decimal]1 - $decExpenseShare / [decimal]4)
            $da = $q4Da * $decExpenseShare + [decimal]$s.FY27DA * ([decimal]1 - $decExpenseShare / [decimal]4)
            $sbc = $q4Sbc * $decExpenseShare + [decimal]$s.FY27SBC * ([decimal]1 - $decExpenseShare / [decimal]4)
        } else {
            $j = $i - 1
            $doses = @($s.US[$j], $s.Contracts[$j], $s.OtherCovid[$j], $s.NewVaccines[$j])
            $sales = @(for ($channel = 0; $channel -lt 4; $channel++) {
                [decimal]$doses[$channel] * [decimal]$s.VaccinePrice[$channel]
            }) + @([decimal]$s.Other[$j])
            $vaccCos = (Get-DecimalSum $sales) * [decimal]$s.VaccineCos[$i]
            $rd = [decimal]$s.RD[$i]; $sga = [decimal]$s.SGA[$i]
            $capex = [decimal]0
            if ($year -lt 10) { $capex = [decimal]$s.Capex[$i] }
            $da = [decimal]$s.DA[$i]; $sbc = [decimal]$s.SBC[$i]
        }
        $respiratory = Get-DecimalSum $sales
        $oncology = ($melanoma + $otherCancer) * $price * $oncologyEconomicShare
        $revenue = $respiratory + $oncology
        $cos = $vaccCos + $oncology * [decimal]$s.CancerCos[$i]
        $ebit = $revenue - $cos - $rd - $sga
        $endWC = $respiratory * [decimal]$s.WC[$i] + $oncology * [decimal]$s.CancerWC

        if ($year -eq 10) {
            # Set mature capex so the year-10 capex/revenue ratio can grow at g
            # into year 11 while financing Gordon growth at the prescribed return.
            # Hold that operating budget fixed when the discount rate is stressed.
            $normalNetInvestment = ($g / $baseRate) * $ebit * ([decimal]1 - $normalizedTax)
            $scaledWcInvestment = $endWC * $g / ([decimal]1 + $g)
            $capex = $da + $normalNetInvestment - $scaledWcInvestment
        }

        if ($year -eq $preFade) {
            $prefadeRatios = @{ Margin = $ebit / $revenue; Capex = $capex / $revenue; DA = $da / $revenue; WC = $endWC / $revenue }
        }
        if ($freeze -and $year -gt $preFade) {
            $ebit = $revenue * $prefadeRatios.Margin
            $capex = $revenue * $prefadeRatios.Capex
            $da = $revenue * $prefadeRatios.DA
            $endWC = $revenue * $prefadeRatios.WC
        }
        $other = [decimal]$s.OtherInv[$i]
        $wcInvestment = $endWC - $wc
        $netInvestment = $capex - $da + $wcInvestment + $other

        $refiRate = [decimal]$s.RefiRate
        $leasePaydown = [decimal]0
        $notePaydown = [decimal]0
        $interest = $termDebt * $refiRate + $noteDebt * $refiRate
        if ($year -le 5) { $interest = $termDebt * $currentSecuredRate }
        if ($year -eq 1) { $leasePaydown = $leaseDebt; $interest += [decimal]1 }
        if ($year -eq 6) {
            $notePaydown = [decimal]$s.NotePaydown
            $interest = $termDebt * $refiRate + ($noteDebt - $notePaydown) * $refiRate * $refiNoteFirstYearFraction
        }
        $newDraw = [decimal]0
        if (!$noNewBorrow -and $year -le $lastFullDrawPeriod -and $netInvestment -gt 0) {
            $capacity = [math]::Min($aresDrawLimit, [decimal]$s.DrawLimit) - $drawn
            $newDraw = [math]::Min($capacity, $lenderShare * $netInvestment)
        }
        $netBorrowing = $newDraw - $leasePaydown - $notePaydown
        $drawn += $newDraw
        $termDebt += $newDraw
        $leaseDebt -= $leasePaydown
        $noteDebt -= $notePaydown
        $closingDebt = $termDebt + $leaseDebt + $noteDebt

        $ebt = $ebit - $interest
        $usTaxBase = $ebt * $usTaxShare
        $taxFloor = [math]::Max($foreignTaxFloorAbsolute, $foreignTaxFloorRatio * $revenue)
        $taxes = $taxFloor
        $fedUsed = [decimal]0
        $stateUsed = [decimal]0
        $creditUsed = [decimal]0
        if ($usTaxBase -le 0) {
            $fedNol -= $usTaxBase
        } else {
            $fedUsed = [math]::Min($fedNol, $usTaxBase * $fedNolCap)
            $stateUsed = [math]::Min($stateNol, $usTaxBase * $stateNolCap)
            $fedNol -= $fedUsed
            $stateNol -= $stateUsed
            $federalTax = ($usTaxBase - $fedUsed) * $fedRate
            $stateTax = ($usTaxBase - $stateUsed) * $stateRate
            if ($year -le $creditLastPeriod) {
                $fedCredit = [math]::Min($fedCredits, $federalTax * $creditUseFraction)
                $stateCredit = [math]::Min($stateCredits, $stateTax * $creditUseFraction)
                $fedCredits -= $fedCredit
                $stateCredits -= $stateCredit
                $creditUsed = $fedCredit + $stateCredit
            }
            $taxes = $federalTax + $stateTax - $creditUsed + [math]::Max($taxFloor, ($ebt - $usTaxBase) * $foreignRate)
        }
        if ($year -eq $creditLastPeriod + 1) { $fedCredits = [decimal]0; $stateCredits = [decimal]0 }
        $income = $ebt - $taxes
        $owner = $income + $da - $capex - $wcInvestment - $other + $netBorrowing
        $cumulativeOwner += $owner
        $standaloneFunding = -$cumulativeOwner
        if ($year -ge $legalPeriod) { $standaloneFunding += $adverseLegalProbability * $adverseLegalPayment }
        $maximumFunding = [math]::Max($maximumFunding, $standaloneFunding)
        $fixed += $capex - $da + $other
        $wc = $endWC
        $capital = $minimumCash + $fixed + $wc + $otherNetOperating
        $opEquity += $income - $owner
        $balanceError = $capital - $closingDebt - $opEquity
        if ([math]::Abs($balanceError) -gt [decimal]0.000001) { throw "Balance sheet at period $year is off by $balanceError." }

        $discount *= [decimal]1 + $r
        $pv = $owner / $discount
        $present += $pv
        $rows.Add([pscustomobject]@{
            Year = $year; Date = $valuationDate.AddYears($year).ToString('yyyy-MM-dd'); US = [decimal]$sales[0]; Contracts = [decimal]$sales[1]
            OtherCovid = [decimal]$sales[2]; NewV = [decimal]$sales[3]; OtherRev = [decimal]$sales[4]; Mel = $melanoma; OtherCancer = $otherCancer
            Price = $price; Onco = $oncology; Sales = $revenue; COS = $cos; RD = $rd; SGA = $sga; EBIT = $ebit; Margin = $ebit / $revenue
            Interest = $interest; Tax = $taxes; NI = $income; SBC = $sbc; DA = $da; Capex = $capex; DWC = $wcInvestment; Other = $other
            NetInv = $netInvestment; DebtChange = $netBorrowing; Owner = $owner; PV = $pv; WC = $wc; Fixed = $fixed; IC = $capital
            Debt = $closingDebt; Equity = $opEquity; FedNOL = $fedNol; StateNOL = $stateNol; FedUsed = $fedUsed; StateUsed = $stateUsed
            CreditUsed = $creditUsed; Check = $balanceError
        })
    }

    $last = $rows[9]
    $returnOnCapital = $r
    if ($r -le $g) { throw 'Terminal growth must be below the discount rate.' }
    $terminalRevenue = $last.Sales * ([decimal]1 + $g)
    $terminalEbit = $terminalRevenue * $last.Margin
    $terminalNopat = $terminalEbit * ([decimal]1 - $normalizedTax)
    $terminalInterest = $last.Debt * [decimal]$s.RefiRate
    $terminalNi = ($terminalEbit - $terminalInterest) * ([decimal]1 - $normalizedTax)
    $terminalInvestment = ($g / $returnOnCapital) * $terminalNopat
    $terminalCapex = $terminalInvestment + $last.DA * ([decimal]1 + $g) - $last.WC * $g
    if (!$freeze -and $r -eq $baseRate -and [math]::Abs($terminalCapex - $last.Capex * ([decimal]1 + $g)) -gt [decimal]0.000001) {
        throw 'Mature capex ratio does not reconcile to terminal investment.'
    }
    $terminalBorrowing = [decimal]0 # Disclosed delayed draws have expired. Existing debt rolls at face.
    $terminalOwner = $terminalNi - $terminalInvestment + $terminalBorrowing
    $terminalValue = $terminalOwner / ($r - $g)
    $pvTerminal = $terminalValue / $discount
    $legalDiscount = [decimal]1
    for ($i = 0; $i -lt $legalPeriod; $i++) { $legalDiscount *= [decimal]1 + $r }
    $pvLegal = ($adverseLegalPayment * $adverseLegalProbability) / $legalDiscount
    $unfloored = ($present + $pvTerminal + $excess - $pvLegal) / $shares

    return [pscustomobject]@{
        Rows = $rows; R = $returnOnCapital; Growth = $g; Year10Growth = $last.Sales / $rows[8].Sales - [decimal]1
        Prefade = $prefadeRatios; TerminalRevenue = $terminalRevenue; TerminalEBIT = $terminalEbit; TerminalNOPAT = $terminalNopat
        TerminalInterest = $terminalInterest; TerminalNI = $terminalNi; TerminalInvest = $terminalInvestment; TerminalBorrow = $terminalBorrowing
        TerminalCapex = $terminalCapex
        UncappedTerminalBorrow = $lenderShare * $terminalInvestment
        TerminalOwner = $terminalOwner; TerminalValue = $terminalValue; PVTerminal = $pvTerminal; PVYears = $present; PVLegal = $pvLegal
        InvestShare = $g / $returnOnCapital; GrossDraws = $drawn; Raw = $unfloored; Value = [math]::Max([decimal]0, $unfloored)
        PeakFunding = $maximumFunding
    }
}

function Write-Row($row, $keys, [string]$format) {
    $values = foreach ($key in $keys) { ([decimal]$row.$key).ToString($format, [cultureinfo]::InvariantCulture) }
    Write-Output ($values -join '|')
}

$disp = [ordered]@{
    Rate = $baseRate; L = $lenderShare; SeptemberWorkingCapital = $sepWorkingCapital; NetOtherOp = $otherNetOperating
    SeptemberInvestedCapital = $sepOperatingCapital; SeptemberDebtCarrying = $sepDebtCarrying; SepCash = $sepLiquid
    Q4Revenue = $q4Revenue; Dec26Revenue = $q4Revenue * $decQ4SalesShare
    Q4EBIT = $q4Ebit; Q4CashBeforeWC = $q4CashBeforeWC; Q4WCRelease = $q4WCRelease
    OctNovCashBeforeWC = $octNovCashBeforeWC; OctNovWCRelease = $q4WCRelease * $octNovWCShare; OpeningLiquid = $openingLiquid
    Excess = $excess; OpeningWC = $openingWC; OpeningFixed = $openingFixed; OpeningIC = $openingCapital
    OpeningDebt = $termPrincipal + $notePrincipal + $openingFinanceLease; OpeningOpEquity = $openingCapital - $termPrincipal - $notePrincipal - $openingFinanceLease
    OpeningFedNOL = $openingFedNol; FY24IC = $fy24IC; FY25IC = $fy25IC; FY25ROIC = $historyRoic
    MelanomaEligibleK = $melanomaEligible; BroaderEligibleK = $broaderEligible
    PembrolizumabTrialCourseWac = $pembroSixWeekWac * $pembroTrialMaxDoses
}
foreach ($key in $disp.Keys) { Write-Output ('{0}={1}' -f $key, $disp[$key]) }

$weighted = [decimal]0
foreach ($id in $scenarios.Keys) {
    $s = $scenarios[$id]
    $base = Get-ScenarioValue $s $baseRate $false $false
    $minus = Get-ScenarioValue $s ($baseRate - [decimal]0.01) $false $false
    $plus = Get-ScenarioValue $s ($baseRate + [decimal]0.01) $false $false
    $noBorrow = Get-ScenarioValue $s $baseRate $true $false
    $held = Get-ScenarioValue $s $baseRate $false $true
    $weighted += $base.Value * $probabilities[$id]
    Write-Output "OUTCOME $id"
    $fy27PatientSales = [decimal]$s.FY27Melanoma * [decimal]$s.Price[0] * $oncologyEconomicShare
    $fy27RespiratorySales = [decimal]$s.FY27Other
    for ($j = 0; $j -lt 4; $j++) {
        $fy27RespiratorySales += [decimal]$s.FY27Doses[$j] * [decimal]$regularVaccinePrice[$j]
    }
    $fy27CashCosts = $fy27RespiratorySales * [decimal]$s.VaccineCos[0] + $fy27PatientSales * [decimal]$s.CancerCos[0] + [decimal]$s.FY27RD + [decimal]$s.FY27SGA - [decimal]$s.FY27DA - [decimal]$s.FY27SBC
    Write-Output ('FY27 revenue|cash costs: {0:F3}|{1:F3}' -f ($fy27PatientSales + $fy27RespiratorySales), $fy27CashCosts)
    if ($Compact) {
        $keys = 'Year','US','Contracts','OtherCovid','NewV','OtherRev','Onco','Sales','COS','RD','SGA','EBIT','Interest','Tax','NI'
        Write-Output ($keys -join '|')
        foreach ($row in $base.Rows) { Write-Row $row $keys '0' }
        $keys = 'Year','SBC','DA','Capex','DWC','Other','DebtChange','Owner','PV','WC','Fixed','IC','Debt','Equity'
        Write-Output ($keys -join '|')
        foreach ($row in $base.Rows) { Write-Row $row $keys '0' }
    } else {
        $keys = 'Year','US','Contracts','OtherCovid','NewV','OtherRev','Mel','OtherCancer','Price','Onco','Sales','COS','RD','SGA','EBIT','Margin','Interest','Tax','NI','SBC','DA','Capex','DWC','Other','DebtChange','Owner','PV','WC','Fixed','IC','Debt','Equity','FedNOL','StateNOL','CreditUsed'
        Write-Output ($keys -join '|')
        foreach ($row in $base.Rows) { Write-Row $row $keys '0.000' }
    }
    $keys = 'Growth','Year10Growth','R','InvestShare','TerminalRevenue','TerminalEBIT','TerminalNOPAT','TerminalInterest','TerminalNI','TerminalInvest','TerminalCapex','TerminalBorrow','UncappedTerminalBorrow','TerminalOwner','TerminalValue','PVTerminal','PVYears','PVLegal','GrossDraws','PeakFunding','Raw','Value'
    Write-Output ($keys -join '|')
    Write-Row $base $keys '0.000000'
    Write-Output ('Period 10 Margin|FedNOL|StateNOL: {0:P4}|{1:F1}|{2:F1}' -f $base.Rows[9].Margin,$base.Rows[9].FedNOL,$base.Rows[9].StateNOL)
    Write-Output ('Margins P1 to P10: {0}' -f (($base.Rows | ForEach-Object { $_.Margin.ToString('P1',[cultureinfo]::InvariantCulture) }) -join ', '))
    Write-Output ('PreFade Margin|Capex|DA|WC: {0}|{1}|{2}|{3}' -f $base.Prefade.Margin,$base.Prefade.Capex,$base.Prefade.DA,$base.Prefade.WC)
    Write-Output ('Sensitivity minus|plus|no draw|held: {0:F4}|{1:F4}|{2:F4}|{3:F4}' -f $minus.Value,$plus.Value,$noBorrow.Value,$held.Value)
    Write-Output ('Sensitivity unfloored minus|plus|no draw|held: {0:F4}|{1:F4}|{2:F4}|{3:F4}' -f $minus.Raw,$plus.Raw,$noBorrow.Raw,$held.Raw)
}

$distressAssets = Get-DecimalSum @($distress.Cash, $distress.Sites, $distress.ReceivablesAndInventoryNet, $distress.IP)
$distressClaims = Get-DecimalSum @($termPrincipal, $notePrincipal, $distress.PriorityAndProcess, $distress.Litigation)
$distressNet = $distressAssets - $distressClaims
$distressDiscount = [decimal]1
for ($i = 0; $i -lt $distress.Period; $i++) { $distressDiscount *= [decimal]1 + $baseRate }
$distressRaw = $distressNet / $distressDiscount / $shares
$distressValue = [math]::Max([decimal]0, $distressRaw)
$weighted += $distressValue * $probabilities.E
Write-Output ('E assets {0}; claims {1}; unfloored/share {2:F4}; floored/share {3:F4}' -f $distressAssets,$distressClaims,$distressRaw,$distressValue)
Write-Output ('E shortfall excluding disputed claim {0}' -f ($distressNet + $distress.Litigation))
Write-Output ('Weighted/share {0:F6}' -f $weighted)
