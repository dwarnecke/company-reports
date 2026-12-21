param(
    [ValidateSet('Summary','Schedules','Screen','All')]
    [string]$Output = 'All',
    [hashtable]$Overrides = @{},
    [switch]$Export
)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

function Get-Weighted {
    param([hashtable]$Inputs, [decimal]$DiscountRate = $rate, [switch]$NoDraw, [switch]$Freeze)
    $results = foreach ($id in $scenarioRows.Keys) {
        Get-GoingConcern -Id $id -Inputs $Inputs -DiscountRate $DiscountRate -NoDraw:$NoDraw -Freeze:$Freeze
    }
    $results = @($results) + @(Get-Distress -Inputs $Inputs -DiscountRate $DiscountRate)
    $weighted = [decimal]0
    $probability = [decimal]0
    foreach ($item in $results) {
        $weighted += $item.Price * $item.Probability
        $probability += $item.Probability
    }
    if ($probability -ne [decimal]1) { throw "Invalid probability total $probability." }
    return [pscustomobject]@{ Cases=$results; Weighted=$weighted }
}

function Get-Distress {
    param([hashtable]$Inputs,[decimal]$DiscountRate)
    $buyerValue = [decimal]$Inputs.Recovery * [decimal]$distress.BuyerCashMultiple
    $estate = $buyerValue + [decimal]$distress.AdditionalAssets -
        [decimal]$distress.DebtClaims - [decimal]$distress.PriorityAndWorkout -
        [decimal]$distress.OtherClaims - [decimal]$distress.Minority
    $weight = [decimal]1
    $periodDiscount = [decimal]1 / (1 + $DiscountRate)
    for ($n=1; $n -le $distress.Year; $n++) { $weight *= $periodDiscount }
    $raw = $estate * $weight / $shares
    return [pscustomobject]@{
        Id='E'; Name=$distress.Name; Probability=$distress.Probability
        Price=[Math]::Max([decimal]0,$raw); Raw=$raw; BuyerValue=$buyerValue
        EstateResidual=$estate; ExitYear=$distress.Year; PVOperations=[decimal]0; PVTerminal=[decimal]0
    }
}

function Get-GoingConcern {
    param([string]$Id,[hashtable]$Inputs,[decimal]$DiscountRate,[switch]$NoDraw,[switch]$Freeze)
    $s = $scenarioRows[$Id]
    $inflation = [decimal[]]@($baseDirectInflation,$baseWageGrowth,$baseCloudInflation,$baseAllocatedInflation,$baseOtherInflation)
    $productivityWeights = [decimal[]]@(.38,1,.87,.75,.60)
    $q4Remaining = ($q4Days - $q4PastDays) / $q4Days
    $fy27Weight = $fy27IncludedDays / $fy27Days
    $sectorVolume = [decimal[]]@(1,1,1)
    $priceFactor = [decimal[]]@(1,1,1)
    $costLevel = [decimal[]]@(1,1,1,1,1)
    $productivity = [decimal[]]@(1,1,1,1,1)
    $fixedCorporateFactor = [decimal]1
    $fullDebt = $reportedDebt - [decimal]$Inputs.OpeningSweep
    $commonEquity = $openingIC - $fullDebt - $minorityEquity
    $cash = $operatingCash
    $nwc = $openingNwc
    $tech = $openingTechnicalAssets
    $contracts = $openingContractAssets
    $purchaseAssets = $openingAcquisitionAssets
    $priorRevenue = [decimal]0
    $pv = [decimal]0
    $df = [decimal]1
    $periodDiscount = [decimal]1 / (1 + $DiscountRate)
    $rows = [System.Collections.Generic.List[object]]::new()
    for ($j=0; $j -lt 10; $j++) {
        $period = $j + 1
        $shiftFade = [decimal]1
        if ($period -gt 7) { $shiftFade = [decimal]1 - ([decimal]($period - 7) / [decimal]5) }
        $impact = $cycleShape[$j] * [decimal]$Inputs.Cycle
        $units = [decimal[]]@(
            ([decimal]$s.CoreUnits[$j] + [decimal]$Inputs.CoreUnits * $shiftFade),
            [decimal]$s.PayUnits[$j],
            ([decimal]$s.CapitalUnits[$j] + [decimal]$Inputs.CapitalUnits * $shiftFade)
        )
        $pricing = [decimal[]]@(
            $s.CorePrice[$j],
            ([decimal]$s.PayPrice[$j] + [decimal]$Inputs.PaymentFees * $shiftFade),
            $s.CapitalPrice[$j]
        )
        $fixedCorporateFactor *= 1 + $corpFixedInflation
        for ($k=0; $k -lt 5; $k++) {
            $costLevel[$k] *= 1 + $inflation[$k]
            $productivity[$k] *= 1 - [decimal]$s.Productivity[$j] * $productivityWeights[$k]
        }
        $rev = [decimal[]]@(0,0,0,[decimal]$s.Corporate[$j])
        $costs = [decimal[]]@(0,0,0,0,0)
        $segmentCosts = [decimal[]]@(0,0,0)
        for ($i=0; $i -lt 3; $i++) {
            $sectorVolume[$i] *= 1 + $units[$i]
            $priceFactor[$i] *= 1 + $pricing[$i]
            $periodVolume = $sectorVolume[$i]
            if ($i -eq 1) { $periodVolume *= 1 - $impact * $variablePaymentFraction }
            if ($i -eq 2) { $periodVolume *= 1 - $impact * ([decimal]'.12' * $capitalMarketsMixRate) }
            $rev[$i] = $fy26[$i] * $periodVolume * $priceFactor[$i]
            for ($k=0; $k -lt 5; $k++) {
                $usage = $fixedCostFractions[$k] + (1 - $fixedCostFractions[$k]) * $periodVolume
                $cost = $fy26[$i] * $costRates[$i][$k] * $usage * $costLevel[$k] * $productivity[$k]
                if ($k -eq 0) { $cost += $rev[$i] * [decimal]$Inputs.Delivery }
                if ($k -eq 1) { $cost += $rev[$i] * [decimal]$Inputs.Personnel }
                if ($period -eq 1) {
                    $stubCost = $q4[$i] * $costRates[$i][$k]
                    $cost = $cost * $fy27Weight + $stubCost * $q4Remaining
                }
                $costs[$k] += $cost
                $segmentCosts[$i] += $cost
            }
            if ($period -eq 1) { $rev[$i] = $rev[$i] * $fy27Weight + $q4[$i] * $q4Remaining }
        }
        if ($period -eq 1) { $rev[3] = $rev[3] * $fy27Weight + $q4[3] * $q4Remaining }
        $revenue = $rev[0] + $rev[1] + $rev[2] + $rev[3]
        $corp = $corpCost * ((1 - $corpVariableSplit) * $fixedCorporateFactor + $corpVariableSplit * $revenue / [decimal]13475)
        $transition = [decimal]$s.Transition[$j]
        $segmentEbitda = [decimal[]]@(
            ($rev[0]-$segmentCosts[0]),($rev[1]-$segmentCosts[1]),($rev[2]-$segmentCosts[2]),($rev[3]-$corp)
        )
        $ebitdaBeforeTransition = $segmentEbitda[0] + $segmentEbitda[1] + $segmentEbitda[2] + $segmentEbitda[3]
        $capexRatio = $baseCapex + ($baseLongCapex - $baseCapex) * [decimal]$j / [decimal]9 +
            [decimal]$s.CapexExtra[$j] + [decimal]$Inputs.Capex
        $techRatio = $techDepRate - [decimal]'.002' * [decimal]$j / [decimal]9
        $amortRatio = $contractAmortRate
        $contractSpendRatio = $longContractSpend + [decimal]$s.ContractExtra[$j] + [decimal]$Inputs.Contracts
        $nwcRatio = [decimal]$Inputs.Nwc
        $cashAdjCost = [decimal]0
        if ($Freeze -and $period -gt $integrationPreFade) {
            $freezeYear = $rows[$integrationPreFade - 1]
            $capexRatio = $freezeYear.CapexRatio
            $techRatio = $freezeYear.TechRatio
            $amortRatio = $freezeYear.AmortRatio
            $nwcRatio = $freezeYear.NwcRatio
            $cashAdjCost = $ebitdaBeforeTransition - $transition - ($techRatio + $amortRatio) * $revenue -
                $freezeYear.NormalMargin * $revenue
        }
        $capex = $revenue * $capexRatio
        $techDep = $revenue * $techRatio
        $contractAmort = $revenue * $amortRatio
        $otherInvest = $revenue * $contractSpendRatio
        $requiredCash = $operatingCash * ($revenue / [decimal]13475)
        $newNwc = $revenue * $nwcRatio
        $wcInvest = $newNwc - $nwc + $requiredCash - $cash
        $cash = $requiredCash
        $nwc = $newNwc
        $normalizedDa = $techDep + $contractAmort
        $netInvest = $capex - $normalizedDa + $wcInvest + $otherInvest
        $normEbit = $ebitdaBeforeTransition - $transition - $normalizedDa - $cashAdjCost
        $ppa = [decimal]$ppaRoll[$j]
        $bookEbit = $normEbit - $ppa
        $sectorSpread = [decimal]$s.Spread * $refinancePressure[$j]
        if ($Id -eq 'D' -and $period -eq 2) { $sectorSpread += [decimal]'.008' }
        $coupon = $netInterestOpening + ([decimal]$Inputs.Refinance - $netInterestOpening) * $refinancePressure[$j] + $sectorSpread
        $interest = $fullDebt * $coupon
        $bookPretax = $bookEbit - $interest
        $bookTax = [Math]::Max([decimal]0, $bookPretax * $bookTaxRate)
        $bookNet = $bookPretax - $bookTax - $minorityIncome
        $cashPretax = $normEbit - $interest
        $effectiveShelter = [decimal]$taxShelter[$j]
        if ($Id -eq 'D' -and $period -le 4 -and $period -ge 2) { $effectiveShelter *= [decimal]'.70' }
        $cashTax = [Math]::Max([decimal]0, $cashPretax * [decimal]$Inputs.Tax - $effectiveShelter)
        $normalizedNet = $cashPretax - $cashTax - $minorityIncome
        $preFinancing = $normalizedNet - $netInvest
        $debtCeiling = [decimal]$s.FundingCeiling * $ebitdaBeforeTransition
        $borrowing = $fundingShare * $netInvest
        if ($fullDebt -gt $debtCeiling) {
            $repaymentBudget = [Math]::Max([decimal]0, $preFinancing - [decimal]$s.Dividends[$j])
            $borrowing = -[Math]::Min($repaymentBudget, $fullDebt - $debtCeiling)
        } else {
            $borrowing = [Math]::Min($borrowing, $debtCeiling - $fullDebt)
        }
        if ($NoDraw) { $borrowing = [Math]::Min([decimal]0,$borrowing) }
        $ownerCash = $preFinancing + $borrowing
        $debtBegins = $fullDebt
        $fullDebt += $borrowing
        $tech += $capex - $techDep
        $contracts += $otherInvest - $contractAmort
        $purchaseAssets -= $ppa
        $commonEquity += $normalizedNet - $ppa - $ownerCash
        $assets = $cash + $nwc + $tech + $contracts + $purchaseAssets + $openingGoodwill + $openingOtherAssets
        $funding = $fullDebt + $commonEquity + $minorityEquity + $openingOtherOpLiabilities
        $balanceError = $assets - $funding
        if ([Math]::Abs($balanceError) -gt [decimal]'.00000001' -or $purchaseAssets -lt 0 -or $fullDebt -lt 0) {
            throw "Balance check failed for $Id period $period (error $balanceError, purchase assets $purchaseAssets)."
        }
        $df *= $periodDiscount
        $presentValue = $ownerCash * $df
        $pv += $presentValue
        $growth = [decimal]0
        if ($period -gt 1) { $growth = $revenue / $priorRevenue - 1 }
        $priorRevenue = $revenue
        $rows.Add([pscustomobject][ordered]@{
            Id=$Id; Period=$period; Ends=$valuationDate.AddYears($period).ToString('yyyy-MM-dd')
            Core=$rev[0]; Payments=$rev[1]; Capital=$rev[2]; Corporate=$rev[3]; Revenue=$revenue; Growth=$growth
            CoreUnits=$units[0]; PaymentsUnits=$units[1]; CapitalUnits=$units[2]
            CoreFee=$pricing[0]; PaymentsFee=$pricing[1]; CapitalFee=$pricing[2]; CycleIndex=(1-$impact)
            Direct=$costs[0]; Personnel=$costs[1]; Infrastructure=$costs[2]; Allocated=$costs[3]; Other=$costs[4]
            SbcMemo=($revenue*$sbcShare); CorporateCost=$corp; Transition=$transition; SensitivityCost=$cashAdjCost
            CoreEbitda=$segmentEbitda[0]; PaymentsEbitda=$segmentEbitda[1]; CapitalEbitda=$segmentEbitda[2]; CorporateEbitda=$segmentEbitda[3]
            EbitdaBeforeTransition=$ebitdaBeforeTransition; CashEbitda=($ebitdaBeforeTransition-$transition-$cashAdjCost)
            NormalDa=$normalizedDa; Amortization=$ppa; BookEbit=$bookEbit; NormalEbit=$normEbit; BookMargin=($bookEbit/$revenue); NormalMargin=($normEbit/$revenue)
            Coupon=$coupon; DebtBegins=$debtBegins; Interest=$interest; BookTax=$bookTax; CashTax=$cashTax; TaxShield=$effectiveShelter
            BookNet=$bookNet; NormalNet=$normalizedNet; Capex=$capex; WcInvestment=$wcInvest; ContractSpend=$otherInvest
            CapexRatio=$capexRatio; TechRatio=$techRatio; AmortRatio=$amortRatio; NwcRatio=$nwcRatio
            NetInvestment=$netInvest; NetBorrowing=$borrowing; OwnerCash=$ownerCash; PV=$presentValue; DiscountFactor=$df
            Cash=$cash; Nwc=$nwc; TechnicalAssets=$tech; ContractAssets=$contracts; PurchaseAssets=$purchaseAssets
            Goodwill=$openingGoodwill; OtherAssets=$openingOtherAssets; OtherOpLiabilities=$openingOtherOpLiabilities
            Debt=$fullDebt; Equity=$commonEquity; MinorityEquity=$minorityEquity; Assets=$assets
            TotalLiabEquity=$funding; BalanceError=$balanceError
        })
    }
    $terminalGrowth = [decimal]$Inputs.Growth
    $terminalR = $DiscountRate
    if ($s.Moat) { $terminalR = [decimal]$Inputs.Return }
    if ($terminalGrowth -ge $DiscountRate) { throw 'Terminal growth exceeds discount rate.' }
    $last = $rows[$rows.Count - 1]
    $terminalEbit = $last.NormalEbit * (1 + $terminalGrowth)
    $terminalNopat = $terminalEbit * (1 - [decimal]$Inputs.Tax)
    $terminalInterest = $fullDebt * $last.Coupon
    $terminalIncome = $terminalNopat - $terminalInterest * (1 - [decimal]$Inputs.Tax) - $minorityIncome
    $terminalInvest = $terminalGrowth / $terminalR * $terminalNopat
    $terminalBorrowing = $terminalInvest * $fundingShare
    if ($NoDraw) { $terminalBorrowing = [decimal]0 }
    $terminalOwnerCash = $terminalIncome - $terminalInvest + $terminalBorrowing
    $terminalValue = $terminalOwnerCash / ($DiscountRate - $terminalGrowth)
    $pvTerminal = $terminalValue * $df
    $raw = ($pv + $pvTerminal + $netExcessAssets) / $shares
    return [pscustomobject]@{
        Id=$Id; Name=$s.Name; Probability=$s.Probability; Research5=$s.Research5; Research10=$s.Research10
        Price=[Math]::Max([decimal]0,$raw); Raw=$raw; Rows=$rows
        TerminalRevenue=($last.Revenue*(1+$terminalGrowth)); TerminalEbit=$terminalEbit; TerminalNopat=$terminalNopat
        TerminalInterest=$terminalInterest; TerminalNet=$terminalIncome; TerminalInvest=$terminalInvest
        TerminalBorrow=$terminalBorrowing; TerminalCash=$terminalOwnerCash; TerminalValue=$terminalValue
        TerminalR=$terminalR; TerminalRetention=($terminalGrowth/$terminalR); PVOperations=$pv; PVTerminal=$pvTerminal
    }
}

$openingAssets = $openingNwc + $operatingCash + $openingTechnicalAssets + $openingAcquisitionAssets +
    $openingContractAssets + $openingGoodwill + $openingOtherAssets
if ($openingAssets - $openingOtherOpLiabilities -ne $openingIC -or
    ([decimal]'1.05' * [decimal]'1.05') -ne [decimal]'1.1025' -or
    [Math]::Abs(([decimal]100 / [decimal]'1.1' / [decimal]'1.1') * [decimal]'1.21' - [decimal]100) -gt [decimal]'.00000001') {
    throw 'Opening capital or decimal arithmetic failed.'
}
$inputs = @{}
foreach ($key in $assumptions.Keys) { $inputs[$key] = $assumptions[$key].Base }
foreach ($key in $Overrides.Keys) {
    if (!$inputs.ContainsKey($key)) { throw "Unknown model input $key." }
    $inputs[$key] = [decimal]$Overrides[$key]
}
$base = Get-Weighted -Inputs $inputs
if ($Output -in @('Summary','All')) {
    'Date {0:yyyy-MM-dd} | r {1:P2} | shares {2:N6} | L {3:P6} | invested capital {4:N1} | predate cash sweep {5:N1} | debt start {6:N1} | net excess assets {7:N1}' -f $valuationDate,$rate,$shares,$fundingShare,$openingIC,$inputs.OpeningSweep,($reportedDebt-$inputs.OpeningSweep),$netExcessAssets
    $slowRate = Get-Weighted -Inputs $inputs -DiscountRate ($rate-[decimal]'.01')
    $fastRate = Get-Weighted -Inputs $inputs -DiscountRate ($rate+[decimal]'.01')
    $noDraw = Get-Weighted -Inputs $inputs -NoDraw
    $freeze = Get-Weighted -Inputs $inputs -Freeze
    'ID | P | PV explicit | PV residual | Raw/share | Floored/share | r-100 | r+100 | No new debt | Ratios frozen'
    for ($i=0; $i -lt $base.Cases.Count; $i++) {
        $c = $base.Cases[$i]
        '{0} | {1:P0} | {2:N0} | {3:N0} | {4:N2} | {5:N2} | {6:N2} | {7:N2} | {8:N2} | {9:N2}' -f $c.Id,$c.Probability,$c.PVOperations,$c.PVTerminal,$c.Raw,$c.Price,$slowRate.Cases[$i].Price,$fastRate.Cases[$i].Price,$noDraw.Cases[$i].Price,$freeze.Cases[$i].Price
    }
    'Weighted base {0:N4} | r-100 {1:N2} | r+100 {2:N2} | no new debt {3:N2} | ratios frozen {4:N2}' -f $base.Weighted,$slowRate.Weighted,$fastRate.Weighted,$noDraw.Weighted,$freeze.Weighted
    $e = $base.Cases[-1]
    'Distress operating bid {0:N1} | estate residual {1:N1} | year {2}' -f $e.BuyerValue,$e.EstateResidual,$e.ExitYear
    'ID | Revenue P5 | Revenue P10 | growth P10 | Normal EBIT margin P10 | R | Reinvestment/NOPAT | FY11 revenue | NOPAT | interest | NI | reinvest | borrow | FCFE | TV'
    foreach ($c in $base.Cases | Where-Object Id -ne 'E') {
        '{0} | {1:N0} | {2:N0} | {3:P2} | {4:P2} | {5:P2} | {6:P2} | {7:N0} | {8:N0} | {9:N0} | {10:N0} | {11:N0} | {12:N0} | {13:N0} | {14:N0}' -f $c.Id,$c.Rows[4].Revenue,$c.Rows[9].Revenue,$c.Rows[9].Growth,$c.Rows[9].NormalMargin,$c.TerminalR,$c.TerminalRetention,$c.TerminalRevenue,$c.TerminalNopat,$c.TerminalInterest,$c.TerminalNet,$c.TerminalInvest,$c.TerminalBorrow,$c.TerminalCash,$c.TerminalValue
    }
}
if ($Output -in @('Screen','All')) {
    $screen = foreach ($key in $assumptions.Keys) {
        $range = $assumptions[$key]
        $lowInputs = $inputs.Clone()
        $highInputs = $inputs.Clone()
        $lowInputs[$key] = $range.Low
        $highInputs[$key] = $range.High
        $lo = (Get-Weighted -Inputs $lowInputs).Weighted
        $hi = (Get-Weighted -Inputs $highInputs).Weighted
        [pscustomobject]@{Input=$key; Base=$inputs[$key]; Low=$range.Low; High=$range.High; LowPrice=$lo; HighPrice=$hi; Span=[Math]::Abs($hi-$lo)}
    }
    'Input | Base | Low | High | Low FV | High FV | Span'
    foreach ($row in $screen | Sort-Object Span -Descending) {
        '{0} | {1:N5} | {2:N5} | {3:N5} | {4:N2} | {5:N2} | {6:N2}' -f $row.Input,$row.Base,$row.Low,$row.High,$row.LowPrice,$row.HighPrice,$row.Span
    }
}
if ($Output -in @('Schedules','All')) {
    foreach ($c in $base.Cases | Where-Object Id -ne 'E') {
        $c.Id
        'Period | Core | Pay | Cap markets | Corp | Sales | EBITDA | EBIT | PPA | Interest | cash tax | Book NI | Norm NI | D&A | Capex | WC | Contract | Debt change | Owner cash | PV'
        foreach ($row in $c.Rows) {
            '{0} | {1:N0} | {2:N0} | {3:N0} | {4:N0} | {5:N0} | {6:N0} | {7:N0} | {8:N0} | {9:N0} | {10:N0} | {11:N0} | {12:N0} | {13:N0} | {14:N0} | {15:N0} | {16:N0} | {17:N0} | {18:N0} | {19:N0}' -f $row.Period,$row.Core,$row.Payments,$row.Capital,$row.Corporate,$row.Revenue,$row.CashEbitda,$row.NormalEbit,$row.Amortization,$row.Interest,$row.CashTax,$row.BookNet,$row.NormalNet,$row.NormalDa,$row.Capex,$row.WcInvestment,$row.ContractSpend,$row.NetBorrowing,$row.OwnerCash,$row.PV
        }
        'Period | Operating cash | NWC | Tech | Contract assets | PPA assets | Other assets incl. goodwill | Assets | Op liabilities | Debt | Common equity | NCI | Liabs & equity'
        foreach ($row in $c.Rows) {
            '{0} | {1:N0} | {2:N0} | {3:N0} | {4:N0} | {5:N0} | {6:N0} | {7:N0} | {8:N0} | {9:N0} | {10:N0} | {11:N0} | {12:N0}' -f $row.Period,$row.Cash,$row.Nwc,$row.TechnicalAssets,$row.ContractAssets,$row.PurchaseAssets,($row.Goodwill+$row.OtherAssets),$row.Assets,$row.OtherOpLiabilities,$row.Debt,$row.Equity,$row.MinorityEquity,$row.TotalLiabEquity
        }
        'Period | Direct | Personnel | Infra | Allocated | Other | Corp | Transition | SBC memo | Normal EBIT %'
        foreach ($row in $c.Rows) {
            '{0} | {1:N0} | {2:N0} | {3:N0} | {4:N0} | {5:N0} | {6:N0} | {7:N0} | {8:N0} | {9:P2}' -f $row.Period,$row.Direct,$row.Personnel,$row.Infrastructure,$row.Allocated,$row.Other,$row.CorporateCost,$row.Transition,$row.SbcMemo,$row.NormalMargin
        }
    }
}
if ($Export) {
    foreach ($c in $base.Cases | Where-Object Id -ne 'E') {
        $c.Rows | Export-Csv -Path (Join-Path $PSScriptRoot ('02-model-schedule-' + $c.Id + '.csv')) -NoTypeInformation
    }
}
