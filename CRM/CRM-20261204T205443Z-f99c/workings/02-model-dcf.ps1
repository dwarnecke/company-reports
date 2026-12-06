[CmdletBinding()]
param(
    [switch]$Export,
    [switch]$Original,
    [string]$Assumption,
    [decimal]$Endpoint
)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

$DecimalCheck = [decimal]1
for ($n = 0; $n -lt 2; $n++) { $DecimalCheck *= 1d + 0.08d }
if ((12.50d * 0.08d -ne 1d) -or ($DecimalCheck -ne 1.1664d)) { throw 'Decimal arithmetic check failed.' }

function Get-InterpolatedRate($Values, [int]$Period) {
    for ($index = 1; $index -lt $Periods.Count; $index++) {
        if ($Period -le $Periods[$index]) {
            $left = $index - 1
            $fraction = [decimal]($Period - $Periods[$left]) / [decimal]($Periods[$index] - $Periods[$left])
            return ($Values[$left] + ($Values[$index] - $Values[$left]) * $fraction) / 100d
        }
    }
    throw "Period $Period is outside the forecast."
}

function Get-Setting($Adjustments, [string]$Name, [decimal]$Default = 0d) {
    if ($Adjustments.ContainsKey($Name)) { return [decimal]$Adjustments[$Name] }
    return $Default
}

function Get-OpeningState {
    $reserve = $Opening.TrailingRevenue * $Opening.ReserveRate
    $working = $Opening.AR + $Opening.Prepaid - ($Opening.AP - $Opening.FinanceCurrent) - $Opening.Deferred
    $debtBook = $Opening.ReportedNotes + $Opening.FinanceLeases
    $excess = $Opening.Cash - $reserve
    $capital = $Opening.ReportedEquity + $debtBook - $excess - $Opening.Strategic
    $other = $Opening.ROU - $Opening.OpLease + $Opening.DeferredTaxOther -
        ($Opening.OtherLiability - ($Opening.FinanceLeases - $Opening.FinanceCurrent))
    $capitalFromAssets = $reserve + $working + $Opening.Commission + $Opening.OwnedAndFinancePPE +
        $Opening.Goodwill + $Opening.AcquiredIntangibles + $other
    if ([math]::Abs($capital - $capitalFromAssets) -gt 0.000001d) { throw 'Opening capital does not balance.' }
    return @{ Reserve=$reserve; Working=$working; Capital=$capital; Other=$other; DebtBook=$debtBook; DebtShare=$debtBook/$capital }
}
$State = Get-OpeningState

function Get-Revenue([string]$Id, [int]$Period, $Prior, $Adjustments) {
    $case = $Cases[$Id]
    $revenue = [ordered]@{}
    $calendarWeight = ($Fy27Q4 / ($Fy27NineMonthsRevenue + $Fy27Q4)) * ($RemainingQuarterDays / $QuarterDays)
    foreach ($line in $case.Vol.Keys) {
        $volume = Get-InterpolatedRate $case.Vol[$line] $Period
        $prices = $CommonPrices[$line]
        if ($case.ContainsKey('Price') -and $case.Price.ContainsKey($line)) { $prices = $case.Price[$line] }
        $price = Get-InterpolatedRate $prices $Period
        if ($Period -gt 1) {
            # Tested incremental growth fades towards the structural terminal range.
            $weight = [decimal](11 - $Period) / 9d
            if ($line -in @('Sales','Service','Slack')) { $volume += (Get-Setting $Adjustments CoreSeats) / 100d * $weight }
            if ($line -in @('AppUsage','DataUsage','Cresta')) { $volume += (Get-Setting $Adjustments UsagePace) / 100d * $weight }
            if ($line -in @('Marketing','DataBase','Consulting','Braze')) { $volume += (Get-Setting $Adjustments OtherDemand) / 100d * $weight }
            if ($line -in @('Sales','Service','Slack','Marketing','DataBase')) { $price += (Get-Setting $Adjustments CorePrice) / 100d * $weight }
            if ($line -in @('AppUsage','DataUsage','Cresta')) { $price += (Get-Setting $Adjustments UsagePrice) / 100d * $weight }
        }
        if ($Period -eq 1) {
            if ($line -eq 'Braze') { $revenue[$line] = $Period1Braze; continue }
            if ($line -eq 'Cresta') { $revenue[$line] = $Period1Cresta; continue }
            $priorFiscal = $Fy27Revenue[$line]
            $nextFiscal = $priorFiscal * (1d + $volume) * (1d + $price)
            $revenue[$line] = $priorFiscal * $calendarWeight + $nextFiscal * (1d - $calendarWeight)
        } else {
            $revenue[$line] = $Prior[$line] * (1d + $volume) * (1d + $price)
        }
    }
    return ,$revenue
}

function Get-CostRatios([string]$Id, [int]$Period, $Adjustments) {
    $settings = @{SM='Sell'; Usage='UseCost'; Core='BaseCost'; Def='Deferred'; RD='RD'; GA='GA'; Dev='Dev'; Capex='Capex'; Comm='Commission'}
    $cost = @{}
    foreach ($line in $Cases[$Id].Cost.Keys) {
        $value = Get-InterpolatedRate $Cases[$Id].Cost[$line] $Period
        if ($Period -gt 1 -and $settings.ContainsKey($line)) {
            $value += (Get-Setting $Adjustments $settings[$line]) / 100d * [math]::Min(1d,([decimal]($Period - 1) / 3d))
        }
        $cost[$line] = $value
    }
    if ($Id -eq 'B' -and $Period -gt 4) {
        $cost.Usage += (Get-Setting $Adjustments UseCostB) / 100d * [decimal]($Period - 4) / 6d
    }
    return $cost
}

function Get-OutcomeValue([string]$Id, $Adjustments, [decimal]$Discount, [bool]$NoDebt = $false, [bool]$Freeze = $false) {
    if ($Id -eq 'E') {
        # Distressed resolution at P4. The impaired cash flow represents operations
        # after maintenance and before debt service. Remaining strategic assets are net.
        $resolutionYear = 4
        $impairedUnleveredCash = 1.80d
        $otherRecoveries = 5.0d
        $debtClaims = 40.06d
        $cost = 2.30d
        $factor = 1d
        for ($year = 1; $year -le $resolutionYear; $year++) { $factor *= 1d + $Discount }
        $deficit = $impairedUnleveredCash / $Discount + $otherRecoveries - $debtClaims - $cost
        $rawPrice = $deficit / $factor / $Opening.Shares
        return [pscustomobject]@{ Id=$Id; Forecast=@(); Unfloored=$rawPrice; Price=[math]::Max($rawPrice,0d) }
    }

    $case = $Cases[$Id]
    $growth = (Get-Setting $Adjustments Growth ($Rates.Growth * 100d)) / 100d
    $rNew = $Discount
    if ($case.Moat) { $rNew = (Get-Setting $Adjustments MoatReturn ($Rates.MoatReturn * 100d)) / 100d }
    $rNew = [math]::Max($Discount, $rNew)
    if ($growth -ge $Discount) { throw 'Growth must be below the discount rate.' }
    $debtShare = $State.DebtShare
    if ($NoDebt) { $debtShare = 0d }
    $debtRate = ($case.DebtRate + (Get-Setting $Adjustments DebtCost)) / 100d
    $deal = Get-Setting $Adjustments DealCash ($Opening.BrazeNet + $Opening.CrestaNet)
    $cashStub = Get-Setting $Adjustments StubCash $Opening.OrdinaryStubCash
    $portfolioRealization = Get-Setting $Adjustments Assets $Opening.PortfolioRealization
    $privateMark = ($Opening.Strategic - $Opening.PublicStrategic) * $portfolioRealization
    $portfolio = $Opening.PublicStrategic + $privateMark -
        [math]::Max(0d, $privateMark - $Opening.PrivateBasis) * $Opening.PortfolioTax
    $liquid = $Opening.Cash - $Opening.Listen - $State.Reserve + $cashStub
    $excess = $liquid + $portfolio

    $reserve = $State.Reserve
    $working = $State.Working
    $commissions = $Opening.Commission
    $plant = $Opening.OwnedAndFinancePPE
    $intangibles = $Opening.AcquiredIntangibles + $Opening.Listen * 0.35d
    $goodwill = $Opening.Goodwill + $Opening.Listen * 0.65d
    $openingDebt = $Opening.DebtFace + $Opening.FinanceLeases
    # This normalizes recorded debt to principal and removes opening excess assets.
    $equity = $State.Capital + $Opening.Listen - $openingDebt
    $grossInterest = $Opening.OpeningInterest
    $priorRevenue = $Fy27Revenue
    $priorTotal = 0d
    $factor = 1d
    $explicitPV = 0d
    $forecast = for ($year = 1; $year -le 10; $year++) {
        $revenue = Get-Revenue $Id $year $priorRevenue $Adjustments
        $total = 0d
        foreach ($amount in $revenue.Values) { $total += $amount }
        $salesService = $revenue.Sales + $revenue.Service
        $data = $revenue.DataBase + $revenue.DataUsage
        $usageRevenue = $revenue.AppUsage + $revenue.DataUsage + $revenue.Cresta
        $coreRevenue = $total - $usageRevenue - $revenue.Consulting
        $ratios = Get-CostRatios $Id $year $Adjustments
        if ($Freeze -and $year -gt 5) {
            $preFade = Get-CostRatios $Id 5 $Adjustments
            $ratios.Capex = $preFade.Capex
            $ratios.Def = $preFade.Def
        }
        $grossMarginCosts = $coreRevenue * $ratios.Core + $usageRevenue * $ratios.Usage +
            $revenue.Consulting * $ratios.Services
        $sbc = $total * $ratios.SBC
        $rd = $total * $ratios.RD
        $sm = $total * $ratios.SM
        $ga = $total * $ratios.GA
        $reorg = $total * $ratios.Reorg
        $ebit = $total - $grossMarginCosts - $rd - $sm - $ga - $reorg
        if ($Freeze -and $year -gt 5) {
            $ebit = $total * $freezeMargin
            $grossMarginCosts = $total - $rd - $sm - $ga - $reorg - $ebit
        }

        $taxRatePeriod = ($TaxRate[$year - 1] + (Get-Setting $Adjustments Tax)) / 100d
        $interest = $grossInterest
        $pretax = $ebit - $interest
        $tax = [math]::Max(0d, $pretax * $taxRatePeriod - $TaxCredit[$year - 1])
        $netIncome = $pretax - $tax

        $capex = $total * $ratios.Capex
        $techInvestment = $total * $ratios.Dev
        $namedDeal = 0d
        if ($year -eq 1) { $namedDeal = $deal }
        $intangiblesAdded = $techInvestment * 0.55d + $namedDeal * 0.35d
        $capitalAdded = $techInvestment + $namedDeal
        $physicalRate = 0.30d + (Get-Setting $Adjustments PhysicalDA)
        $physicalDA = ($plant + $capex / 2d) * $physicalRate
        $intangibleDA = ($intangibles + $intangiblesAdded / 2d) * 0.235d
        if ($Freeze -and $year -gt 5) {
            $physicalDA = $total * $freezePhysicalDA
            $intangibleDA = $total * $freezeIntangibleDA
        }
        $physicalDA = [math]::Min($plant + $capex, $physicalDA)
        $intangibleDA = [math]::Min($intangibles + $intangiblesAdded, $intangibleDA)
        $da = $physicalDA + $intangibleDA
        $plant += $capex - $physicalDA
        $intangibles += $intangiblesAdded - $intangibleDA
        $goodwill += $capitalAdded - $intangiblesAdded

        # Same-season operating balance ratios. Commissions are a separate operating asset.
        $newReserve = $total * $Opening.ReserveRate
        $ar = $total * 0.143d
        $prepaids = $total * 0.051d
        $ap = $total * 0.154d
        $def = $total * $ratios.Def
        $newWorking = $ar + $prepaids - $ap - $def
        $workingInvest = $newWorking - $working + $newReserve - $reserve
        $working = $newWorking
        $reserve = $newReserve
        $commissionCash = $total * $ratios.Comm
        $amortCommission = ($commissions + $commissionCash / 2d) * 0.36d
        $commissionNet = $commissionCash - $amortCommission
        $commissions += $commissionNet
        $otherInvestment = $capitalAdded + $commissionNet
        $netInvestment = $capex - $da + $workingInvest + $otherInvestment
        $netBorrow = $netInvestment * $debtShare
        $closingDebt = $openingDebt + $netBorrow
        $grossInterest += $netBorrow * $debtRate
        if ($Refinances.ContainsKey($year)) {
            $refi = $Refinances[$year]
            $grossInterest += $refi[0] * $debtRate - $refi[1]
        }
        $ownerCash = $netIncome - $netInvestment + $netBorrow
        $equity += $netIncome - $ownerCash
        $opAssets = $reserve + $ar + $prepaids + $commissions + $plant + $goodwill + $intangibles + $Opening.ROU + $Opening.DeferredTaxOther
        $opLiabilities = $ap + $def + $Opening.OpLease + $Opening.OtherLiability -
            ($Opening.FinanceLeases - $Opening.FinanceCurrent)
        $balanceError = $opAssets - $opLiabilities - $closingDebt - $equity
        if ([math]::Abs($balanceError) -gt 0.000001d) { throw "$Id P$year balance error $balanceError" }
        $factor *= 1d + $Discount
        $explicitPV += $ownerCash / $factor
        $revenueGrowth = $null
        if ($priorTotal -gt 0) { $revenueGrowth = $total / $priorTotal - 1d }
        if ($year -eq 5) {
            $freezeMargin = $ebit / $total
            $freezePhysicalDA = $physicalDA / $total
            $freezeIntangibleDA = $intangibleDA / $total
        }
        [pscustomobject]@{
            Case=$Id; P=$year; Sales=$revenue.Sales; Service=$revenue.Service; Marketing=$revenue.Marketing
            Slack=$revenue.Slack; AppUsage=$revenue.AppUsage; DataBase=$revenue.DataBase; DataUsage=$revenue.DataUsage
            Consulting=$revenue.Consulting; Braze=$revenue.Braze; Cresta=$revenue.Cresta; SalesService=$salesService
            Data=$data; Revenue=$total; Growth=$revenueGrowth; COGS=$grossMarginCosts; RD=$rd; SM=$sm; GA=$ga
            Reorg=$reorg; SBC=$sbc; EBIT=$ebit; Margin=$ebit/$total; Interest=$interest; Tax=$tax; NI=$netIncome
            DA=$da; Capex=$capex; WC=$workingInvest; Other=$otherInvestment; NetInvestment=$netInvestment
            Borrow=$netBorrow; Owner=$ownerCash; PV=$ownerCash/$factor; CashReserve=$reserve; AR=$ar
            Prepaids=$prepaids; AP=$ap; DeferredRevenue=$def; OperatingWC=$working; CommissionAsset=$commissions
            PPE=$plant; FiniteIntangibles=$intangibles; Goodwill=$goodwill; OperatingAssets=$opAssets
            OperatingLiabilities=$opLiabilities; OpeningDebt=$openingDebt; Debt=$closingDebt; BookEquity=$equity
            BalanceError=$balanceError; NamedDeal=$namedDeal; NetCommission=$commissionNet; TechInvestment=$techInvestment
        }
        $priorRevenue = $revenue
        $priorTotal = $total
        $openingDebt = $closingDebt
    }
    $last = $forecast[-1]
    $terminalRevenue = $last.Revenue * (1d + $growth)
    $terminalEbit = $terminalRevenue * $last.Margin
    $terminalTaxRate = ($TaxRate[-1] + (Get-Setting $Adjustments Tax)) / 100d
    $nopat = $terminalEbit * (1d - $terminalTaxRate)
    $terminalNi = ($terminalEbit - $grossInterest) * (1d - $terminalTaxRate)
    $terminalInvest = $growth / $rNew * $nopat
    # Keep explicit physical capex, D&A and working-capital ratios to bridge other reinvestment.
    $terminalCapex = $last.Capex * (1d + $growth)
    $terminalDA = $last.DA * (1d + $growth)
    $terminalWC = ($last.OperatingWC + $last.CashReserve) * $growth
    $terminalOther = $terminalInvest - ($terminalCapex - $terminalDA + $terminalWC)
    $terminalBorrow = $debtShare * $terminalInvest
    $terminalOwner = $terminalNi - $terminalInvest + $terminalBorrow
    $terminalValue = $terminalOwner / ($Discount - $growth)
    $terminalPV = $terminalValue / $factor
    $unfloored = ($explicitPV + $terminalPV + $excess) / $Opening.Shares
    return [pscustomobject]@{
        Id=$Id; Forecast=$forecast; Growth=$growth; R=$rNew; Reinvestment=$growth/$rNew; TerminalRevenue=$terminalRevenue
        TerminalEBIT=$terminalEbit; TerminalInterest=$grossInterest; TerminalTax=($terminalEbit-$grossInterest)*$terminalTaxRate
        TerminalNOPAT=$nopat; TerminalNI=$terminalNi; TerminalInvestment=$terminalInvest
        TerminalCapex=$terminalCapex; TerminalDA=$terminalDA; TerminalWC=$terminalWC; TerminalOther=$terminalOther
        TerminalCapital=$last.OperatingAssets-$last.OperatingLiabilities+$terminalInvest
        TerminalDebt=$last.Debt+$terminalBorrow; TerminalEquity=$last.BookEquity+$terminalInvest-$terminalBorrow
        TerminalBorrow=$terminalBorrow; TerminalOwner=$terminalOwner; TerminalValue=$terminalValue
        TerminalPV=$terminalPV; ExplicitPV=$explicitPV; Liquid=$liquid; Portfolio=$portfolio; Excess=$excess
        Unfloored=$unfloored; Price=[math]::Max($unfloored,0d)
    }
}

function Get-Weighted($Adjustments, [decimal]$Discount) {
    $value = 0d
    foreach ($id in $Probabilities.Keys) {
        $price = (Get-OutcomeValue $id $Adjustments $Discount).Price
        $value += $Probabilities[$id] * $price
    }
    return $value
}

$discount = $Rates.Treasury + $Rates.ERP
$config = @{}
if (-not $Original) { $config = $Revisions.Clone() }
if ($Assumption) {
    if (-not $Tests.Contains($Assumption)) { throw "Unknown assumption $Assumption" }
    $config[$Assumption] = $Endpoint
    [pscustomobject]@{ Assumption=$Assumption; Endpoint=$Endpoint; Weighted=(Get-Weighted $config $discount) }
    return
}

$base = foreach ($id in $Probabilities.Keys) { Get-OutcomeValue $id $config $discount }
$sensitivities = foreach ($case in $base) {
    $id = $case.Id
    [pscustomobject]@{
        Id=$id; Probability=$Probabilities[$id]; Price=$case.Price; Unfloored=$case.Unfloored
        Minus100=(Get-OutcomeValue $id $config ($discount - 0.01d)).Price
        Plus100=(Get-OutcomeValue $id $config ($discount + 0.01d)).Price
        NoNewBorrowing=(Get-OutcomeValue $id $config $discount $true).Price
        FreezeP5=(Get-OutcomeValue $id $config $discount $false $true).Price
    }
}
$rankedTests = foreach ($name in $Tests.Keys) {
    $start = $Tests[$name][0]
    $end = $Tests[$name][1]
    $lowAdjustment = $config.Clone()
    $highAdjustment = $config.Clone()
    $lowAdjustment[$name] = $start
    $highAdjustment[$name] = $end
    $lowValue = Get-Weighted $lowAdjustment $discount
    $highValue = Get-Weighted $highAdjustment $discount
    [pscustomobject]@{ Assumption=$name; Low=$start; High=$end; LowValue=$lowValue; HighValue=$highValue; Span=[math]::Abs($lowValue-$highValue) }
}
$rankedTests = $rankedTests | Sort-Object Span -Descending
$forecastRows = $base | ForEach-Object { $_.Forecast }
$valuation = $base | Select-Object * -ExcludeProperty Forecast
$weighted = 0d
foreach ($case in $base) { $weighted += $Probabilities[$case.Id] * $case.Price }
$probabilitySum = 0d
foreach ($probability in $Probabilities.Values) { $probabilitySum += [decimal]$probability }
if ($probabilitySum -ne 1d) { throw 'Probabilities do not sum to one.' }
if ($Export) {
    $forecastRows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-forecast.csv') -NoTypeInformation
    $valuation | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-valuations.csv') -NoTypeInformation
    $sensitivities | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-sensitivities.csv') -NoTypeInformation
    $rankedTests | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-tests.csv') -NoTypeInformation
}
$riskSummary = [pscustomobject]@{ Treasury=$Rates.Treasury; ERP=$Rates.ERP; Discount=$discount; OpeningDebtBook=$State.DebtBook
    OperatingCapital=$State.Capital; DebtShare=$State.DebtShare; WorkingCapital=$State.Working; WeightedValue=$weighted }
$riskSummary | Format-List
$sensitivities | Format-Table -AutoSize
$forecastRows | Select-Object Case,P,@{n='Revenue';e={[decimal]::Round($_.Revenue,2)}},
    @{n='Margin';e={[decimal]::Round($_.Margin*100d,2)}},@{n='OwnerFCFE';e={[decimal]::Round($_.Owner,2)}} | Format-Table -AutoSize
$rankedTests | Format-Table -AutoSize




