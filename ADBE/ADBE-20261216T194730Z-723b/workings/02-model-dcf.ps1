[CmdletBinding()]
param(
    [string]$Inputs = (Join-Path $PSScriptRoot '02-model-inputs.json'),
    [string]$EvidenceInputs = (Join-Path $PSScriptRoot '02-model-evidence-inputs.json'),
    [string]$OutputPrefix = '02-model-final',
    [switch]$WriteSchedules,
    [switch]$SkipEvidence
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$culture = [System.Globalization.CultureInfo]::InvariantCulture
$config = Get-Content -LiteralPath $Inputs -Raw | ConvertFrom-Json
$constants = $config.shared
$caseIds = @('A','B','C')

function Sum-Decimal {
    param([decimal[]]$Amounts)
    [decimal]$sum = 0
    foreach ($amount in $Amounts) { $sum += $amount }
    return $sum
}

function Get-DiscountDenominator {
    param([decimal]$Rate, [int]$Periods)
    [decimal]$factor = 1
    for ($period = 0; $period -lt $Periods; $period++) { $factor *= (1 + $Rate) }
    return $factor
}

if (([decimal]121 / (Get-DiscountDenominator -Rate ([decimal]0.10) -Periods 2)) -ne 100) {
    throw 'Known present value failed.'
}

function Get-OpeningBalance {
    param($Shared)
    $bs = $Shared.open
    [decimal]$reserve = [decimal]$bs.reserve + [decimal]$Shared.reserveShift
    [decimal]$totalCash = [decimal]$bs.cash + [decimal]$bs.shortInvest
    [decimal]$excess = $totalCash - $reserve
    [decimal]$tradeLiabilities = [decimal]$bs.payables + [decimal]$bs.accrued
    [decimal]$otherLiabilities = [decimal]$bs.taxPayable + [decimal]$bs.operatingLeases + [decimal]$bs.otherLiab
    [decimal]$fixedOtherAssets = [decimal]$bs.goodwill + [decimal]$bs.rou + [decimal]$bs.dta + [decimal]$bs.deferredCompAssets
    [decimal]$ppe = $bs.ppe
    [decimal]$intangibleAndOther = [decimal]$bs.intangibles + [decimal]$bs.otherAssets - [decimal]$bs.deferredCompAssets
    [decimal]$wc = $reserve + [decimal]$bs.receivables + [decimal]$bs.prepaid - $tradeLiabilities - [decimal]$bs.deferred
    [decimal]$netOperating = $wc + $fixedOtherAssets + $ppe + $intangibleAndOther - $otherLiabilities
    [decimal]$debt = $bs.debt
    [decimal]$equity = [decimal]$bs.equity - $excess
    if ($netOperating -ne ($debt + $equity)) { throw "Opening balance fails: $netOperating vs $($debt + $equity)" }
    return [pscustomobject]@{
        OperatingCash=$reserve; Excess=$excess; Receivables=[decimal]$bs.receivables
        Prepaid=[decimal]$bs.prepaid; TradeLiab=$tradeLiabilities; Deferred=[decimal]$bs.deferred
        WorkingCapital=$wc; FixedOtherAssets=$fixedOtherAssets; Ppe=$ppe; IntangibleAndOther=$intangibleAndOther
        OtherLiab=$otherLiabilities; InvestedCapital=$netOperating; Debt=$debt; Equity=$equity
        L=($debt / $netOperating); OperatingAssets=($netOperating + $tradeLiabilities + [decimal]$bs.deferred + $otherLiabilities)
    }
}

function Get-GroupRevenue {
    param(
        [decimal]$PriorTotal, [decimal]$PriorMeter, $Drivers, [string]$Group,
        [int]$Index, $Shared, [decimal]$Acquired = 0
    )
    [decimal]$priorCore = $PriorTotal - $PriorMeter
    [decimal]$adds = $Drivers.adds[$Index]
    [decimal]$price = $Drivers.price[$Index]
    [decimal]$meterAttach = $Drivers.meter[$Index]
    [decimal]$meterRenewal = [decimal]$Shared.meterRenewal + [decimal]$Shared.meterRenewalShift
    if ($Group -eq 'creative' -and $Index -gt 0 -and $Index -lt 8) {
        $adds += [decimal]$Shared.creativeSeatShift
    }
    if ($Group -eq 'cxo' -and $Index -gt 0) {
        $meterAttach *= [decimal]$Shared.enterpriseUsageScale
    }
    if ($Group -eq 'productivity' -and $Index -ge 5) {
        $price += [decimal]$Shared.terminalProductivityPriceShift * ($Index - 4) / 5
    }
    [decimal]$retained = $priorCore * (1 - [decimal]$Drivers.loss)
    [decimal]$added = $priorCore * $adds
    [decimal]$meter = $PriorMeter * $meterRenewal + $priorCore * $meterAttach
    return [pscustomobject]@{
        Total=(($retained + $added) * (1 + $price) + $meter + $Acquired)
        Meter=$meter; Retained=$retained; Added=$added; Price=$price; NewMeter=($priorCore * $meterAttach)
    }
}

function Get-RevenueSchedule {
    param($Case, $Shared)
    $groups = @('creative','productivity','cxo')
    [decimal[]]$prior = $Shared.fy26
    [decimal[]]$priorMeter = $Shared.fy26Meter
    [decimal]$q1Total = Sum-Decimal $Shared.oldQuarter
    [decimal]$oldDays = $Shared.oldStub
    [decimal]$newDays = $Shared.newStub
    [decimal]$oldQuarterDays = $Shared.q1Days
    [decimal]$nextQuarterDays = $Shared.nextQuarterDays
    [decimal[]]$weekShare = @(
        foreach ($amount in $Shared.oldQuarter) { [decimal]$amount * [decimal]$Shared.oldWeek / $q1Total }
    )
    for ($i = 0; $i -lt 10; $i++) {
        [decimal[]]$totals = @(0,0,0,0)
        [decimal[]]$meters = @(0,0,0)
        [decimal[]]$fiscal27 = @(0,0,0,0)
        [decimal[]]$removed = @(0,0,0,0)
        [decimal[]]$added = @(0,0,0,0)
        [decimal[]]$retained = @(0,0,0)
        [decimal[]]$newPaid = @(0,0,0)
        [decimal[]]$price = @(0,0,0)
        [decimal[]]$newMeter = @(0,0,0)
        for ($groupIdx = 0; $groupIdx -lt 3; $groupIdx++) {
            $group = $groups[$groupIdx]
            [decimal]$acquired = 0
            if ($i -eq 0 -and $group -eq 'cxo') { $acquired = $Shared.semrushAnnualization }
            $build = Get-GroupRevenue $prior[$groupIdx] $priorMeter[$groupIdx] $Case.$group $group $i $Shared $acquired
            $totals[$groupIdx] = $build.Total
            $meters[$groupIdx] = $build.Meter
            $retained[$groupIdx] = $build.Retained
            $newPaid[$groupIdx] = $build.Added
            $price[$groupIdx] = $build.Price
            $newMeter[$groupIdx] = $build.NewMeter
            if ($i -eq 0) {
                [decimal]$oldQ1 = $Shared.oldQuarter[$groupIdx]
                $fiscal27[$groupIdx] = $build.Total + $weekShare[$groupIdx]
                $removed[$groupIdx] = $oldQ1 * $oldDays / $oldQuarterDays
                $nextBuild = Get-GroupRevenue $build.Total $build.Meter $Case.$group $group 1 $Shared
                $added[$groupIdx] = ($oldQ1 - $weekShare[$groupIdx]) * ($nextBuild.Total / $build.Total) * $newDays / $nextQuarterDays
                $totals[$groupIdx] = $fiscal27[$groupIdx] - $removed[$groupIdx] + $added[$groupIdx]
                $meters[$groupIdx] *= ($totals[$groupIdx] / $build.Total)
            }
        }
        $totals[3] = $prior[3] * (1 + [decimal]$Case.remainder[$i])
        if ($i -eq 0) {
            [decimal]$oldQ1 = $Shared.oldQuarter[3]
            $fiscal27[3] = $totals[3] + $weekShare[3]
            $removed[3] = $oldQ1 * $oldDays / $oldQuarterDays
            $added[3] = ($oldQ1 - $weekShare[3]) * (1 + [decimal]$Case.remainder[1]) * $newDays / $nextQuarterDays
            $totals[3] = $fiscal27[3] - $removed[3] + $added[3]
        }
        [decimal]$revenue = Sum-Decimal $totals
        [decimal]$previous = Sum-Decimal $prior
        if ($i -eq 1) { $previous += [decimal]$Shared.oldWeek }
        $row = [pscustomobject]@{
            Creative=$totals[0]; Productivity=$totals[1]; Cxo=$totals[2]; Legacy=$totals[3]; Revenue=$revenue
            Growth=($revenue / $previous - 1); Meter=(Sum-Decimal $meters)
            CreativeMeter=$meters[0]; ProductivityMeter=$meters[1]; CxoMeter=$meters[2]
            CoreRetained=$retained; CoreNew=$newPaid; Price=$price; MeterNew=$newMeter
            FY27=$fiscal27; StubRemoved=$removed; StubAdded=$added
        }
        $row
        $prior = $totals.Clone()
        $priorMeter = $meters.Clone()
        if ($i -eq 0) {
            for ($groupIdx = 0; $groupIdx -lt 4; $groupIdx++) {
                $prior[$groupIdx] -= $weekShare[$groupIdx]
                if ($groupIdx -lt 3) { $priorMeter[$groupIdx] *= ($prior[$groupIdx] / $totals[$groupIdx]) }
            }
        }
    }
}

function Get-CaseValue {
    param(
        [string]$Id, $Case, $Shared,
        [decimal]$DiscountShift = 0,
        [switch]$NoNewBorrowing,
        [switch]$HoldPreFade
    )

    $open = Get-OpeningBalance $Shared
    $revenues = @(Get-RevenueSchedule $Case $Shared)
    [decimal]$r = [decimal]$Shared.treasury + [decimal]$Shared.erp + $DiscountShift
    [decimal]$g = $Shared.g
    [decimal]$Rnew = $r
    if ($Case.moat) { $Rnew = $Shared.RMoat }
    if (($g -ge $r) -or ($g -ge $Rnew)) { throw 'Terminal growth must be below discount rate and return on new capital.' }

    [decimal]$debtShare = $open.L
    if ($NoNewBorrowing) { $debtShare = 0 }
    [decimal]$debt = $open.Debt
    [decimal]$equity = $open.Equity
    [decimal]$working = $open.WorkingCapital
    [decimal]$otherAssets = $open.FixedOtherAssets
    [decimal]$ppe = $open.Ppe
    [decimal]$intangibles = $open.IntangibleAndOther
    [decimal]$discount = 1
    [decimal]$pvFlows = 0
    [decimal]$preFadeMargin = 0
    [int]$lastUnfaded = [int]$Shared.preFade - 1
    $rows = @(
        for ($i = 0; $i -lt 10; $i++) {
            $rev = $revenues[$i]
            [int]$ratioIndex = $i
            if ($HoldPreFade -and $i -gt $lastUnfaded) { $ratioIndex = $lastUnfaded }
            [decimal]$phase = 0
            [decimal]$ratioPhase = 0
            if ($i -ge 4) { $phase = ([decimal]$i - 3) / 6 }
            if ($ratioIndex -ge 4) { $ratioPhase = ([decimal]$ratioIndex - 3) / 6 }

            [decimal]$dedicatedDelivery = $rev.Meter * [decimal]$Shared.meterCost
            [decimal]$creativeDelivery = $rev.Creative * [decimal]$Case.deliveryCreative[$i]
            [decimal]$productDelivery = $rev.Productivity * [decimal]$Case.deliveryProd[$i]
            [decimal]$cxoDelivery = $rev.Cxo * [decimal]$Case.deliveryCxo[$i]
            [decimal]$otherDelivery = $rev.Legacy * [decimal]$Case.otherDelivery
            [decimal]$delivery = $creativeDelivery + $productDelivery + $cxoDelivery + $otherDelivery + $dedicatedDelivery
            $delivery += $rev.Revenue * [decimal]$Shared.terminalDeliveryDelta * $phase

            [decimal]$rd = $rev.Revenue * ([decimal]$Case.rd[$i] + [decimal]$Shared.opTrainingShift)
            [decimal]$sales = $rev.Revenue * ([decimal]$Case.sales[$i] + [decimal]$Shared.terminalSalesDelta * $phase)
            [decimal]$ga = $rev.Revenue * [decimal]$Case.ga[$i]
            [decimal]$capex = $rev.Revenue * [decimal]$Case.capex[$ratioIndex] * [decimal]$Shared.capexScale
            [decimal]$otherInv = $rev.Revenue * [decimal]$Case.otherInv[$i] * [decimal]$Shared.otherInvestScale
            [decimal]$daPpe = [math]::Min($rev.Revenue * [decimal]$Case.ppeDA[$ratioIndex], $ppe + $capex)
            [decimal]$daOther = [math]::Min($rev.Revenue * [decimal]$Case.otherDA[$ratioIndex], $intangibles + $otherInv)
            [decimal]$amortSeparate = $daOther * [decimal]0.35
            [decimal]$da = $daPpe + $daOther
            [decimal]$ebit = $rev.Revenue - $delivery - $rd - $sales - $ga - $amortSeparate
            if ($i -eq $lastUnfaded) { $preFadeMargin = $ebit / $rev.Revenue }
            if ($HoldPreFade -and $i -gt $lastUnfaded) {
                $ga += $ebit - ($rev.Revenue * $preFadeMargin)
                $ebit = $rev.Revenue * $preFadeMargin
            }

            [decimal]$interestRate = [decimal]$Shared.baseDebtRate[$i] + [decimal]$Case.spread[$i] + [decimal]$Shared.refinancingShift
            [decimal]$openingDebt = $debt
            [decimal]$interest = $openingDebt * $interestRate
            [decimal]$pretax = $ebit - $interest
            [decimal]$taxRate = [decimal]$Shared.tax[$i] + [decimal]$Shared.taxShift
            [decimal]$tax = $pretax * $taxRate
            [decimal]$ni = $pretax - $tax
            [decimal]$taxCredit = $Shared.taxCreditDraw[$i]
            [decimal]$cashTax = $tax - $taxCredit
            [decimal]$sbc = $rev.Revenue * [decimal]$Case.sbc[$i]

            [decimal]$opCash = $rev.Revenue * [decimal]$Shared.cashTarget
            [decimal]$ar = $rev.Revenue * [decimal]$Case.ar[$ratioIndex]
            [decimal]$prepaid = $rev.Revenue * [decimal]$Case.prepaid[$ratioIndex]
            [decimal]$tradeLiab = $rev.Revenue * [decimal]$Case.tradeLiab[$ratioIndex]
            [decimal]$deferred = $rev.Revenue * ([decimal]$Case.deferred[$ratioIndex] + [decimal]$Shared.deferredEndShift * $ratioPhase)
            [decimal]$closeWc = $opCash + $ar + $prepaid - $tradeLiab - $deferred
            [decimal]$wcInvestment = $closeWc - $working - $taxCredit
            $working = $closeWc
            $otherAssets -= $taxCredit
            $ppe += $capex - $daPpe
            $intangibles += $otherInv - $daOther
            if ($ppe -lt 0 -or $intangibles -lt 0) { throw "Negative productive book assets in $Id period $($i+1)" }
            [decimal]$netInvest = $capex - $da + $wcInvestment + $otherInv
            [decimal]$newDebt = $debtShare * $netInvest
            $debt += $newDebt
            if ($debt -lt 0) { throw "Negative funded debt in $Id period $($i+1)" }
            [decimal]$owner = $ni - $netInvest + $newDebt
            $equity += $ni - $owner
            [decimal]$grossAssets = $opCash + $ar + $prepaid + $ppe + $intangibles + $otherAssets
            [decimal]$grossOperatingLiab = $tradeLiab + $deferred + $open.OtherLiab
            [decimal]$balanceError = $grossAssets - $grossOperatingLiab - $debt - $equity
            if ([math]::Abs($balanceError) -gt [decimal]0.000000001) { throw "Balance fails for $Id period $($i + 1)." }

            $discount *= (1 + $r)
            [decimal]$pv = $owner / $discount
            $pvFlows += $pv
            [pscustomobject]@{
                ID=$Id; Period=($i+1); End=(Get-Date -Date $Shared.valuationDate).AddYears($i+1).ToString('yyyy-MM-dd')
                Creative=$rev.Creative; Productivity=$rev.Productivity; CXO=$rev.Cxo; Legacy=$rev.Legacy; Revenue=$rev.Revenue
                Growth=$rev.Growth; AIMeter=$rev.Meter; CreativeMeter=$rev.CreativeMeter
                ProductivityMeter=$rev.ProductivityMeter; CXOMeter=$rev.CXOMeter
                CreativeDelivery=$creativeDelivery; ProductivityDelivery=$productDelivery; CXODelivery=$cxoDelivery
                OtherDelivery=$otherDelivery; AIDelivery=$dedicatedDelivery; Delivery=$delivery
                RD=$rd; Sales=$sales; GA=$ga; SeparateAmortization=$amortSeparate; SBCIncluded=$sbc; EBIT=$ebit
                EBITMargin=($ebit/$rev.Revenue); InterestRate=$interestRate; Interest=$interest; Pretax=$pretax
                TaxRate=$taxRate; Tax=$tax; CashTax=$cashTax; TaxCreditDraw=$taxCredit
                NOPAT=($ebit*(1-$taxRate)); NetIncome=$ni; DA=$da; Capex=$capex; WCInvestment=$wcInvestment
                OtherInvestment=$otherInv; NetInvestment=$netInvest; NetBorrowing=$newDebt; OwnerCash=$owner
                DiscountDenominator=$discount; PV=$pv; OperatingCash=$opCash; Receivables=$ar; Prepaid=$prepaid
                Ppe=$ppe; IntangiblesAndOther=$intangibles; OtherFixedAssets=$otherAssets; OperatingAssets=$grossAssets
                PayablesAndAccruals=$tradeLiab; DeferredRevenue=$deferred; OtherOperationalLiabilities=$open.OtherLiab
                OperatingLiabilities=$grossOperatingLiab; OpeningDebt=$openingDebt; Debt=$debt
                OperatingEquity=$equity; BalanceError=$balanceError
            }
        }
    )

    $last = $rows[-1]
    [decimal]$terminalRev = $last.Revenue * (1 + $g)
    [decimal]$termEbit = $terminalRev * $last.EBITMargin
    [decimal]$termInterest = $last.Debt * $last.InterestRate
    [decimal]$termPretax = $termEbit - $termInterest
    [decimal]$termNet = $termPretax * (1 - $last.TaxRate)
    [decimal]$termNopat = $termEbit * (1 - $last.TaxRate)
    [decimal]$termInvestment = ($g / $Rnew) * $termNopat
    [decimal]$termBorrowing = $debtShare * $termInvestment
    [decimal]$termCash = $termNet - $termInvestment + $termBorrowing
    [decimal]$terminalValue = $termCash / ($r - $g)
    [decimal]$pvTerminal = $terminalValue / $discount
    [decimal]$rawEquity = $pvFlows + $pvTerminal + $open.Excess
    [decimal]$rawPerShare = $rawEquity / [decimal]$Shared.shares
    [decimal]$floored = $rawPerShare
    if ($floored -lt 0) { $floored = 0 }

    return [pscustomobject]@{
        ID=$Id; Name=$Case.name; Probability=[decimal]$Case.p; Rate=$r; g=$g; R=$Rnew; L=$open.L
        P1=$rows[0].Revenue; P5=$rows[4].Revenue; P10=$last.Revenue; P10Growth=$last.Growth
        P10Margin=$last.EBITMargin; P7Margin=$rows[$lastUnfaded].EBITMargin
        P10NetInvestment=$last.NetInvestment; P10NetInvestmentRate=($last.NetInvestment/$last.NOPAT)
        Size5Difference=($rows[4].Revenue/[decimal]$Case.size[0]-1)
        Size10Difference=($last.Revenue/[decimal]$Case.size[1]-1)
        TerminalRevenue=$terminalRev; TerminalEBIT=$termEbit; TerminalInterest=$termInterest
        TerminalTax=($termPretax*$last.TaxRate); TerminalNetIncome=$termNet; TerminalNOPAT=$termNopat
        TerminalReinvestPct=($g/$Rnew); TerminalInvestment=$termInvestment; TerminalBorrowing=$termBorrowing
        TerminalOwnerCash=$termCash; TerminalValue=$terminalValue; PVExplicit=$pvFlows
        PVTerminal=$pvTerminal; Excess=$open.Excess; EquityUnfloored=$rawEquity; UnflooredPerShare=$rawPerShare
        PerShare=$floored; Rows=$rows; RevenueRows=$revenues; Opening=$open
    }
}

function Get-WeightedValue {
    param($ModelConfig)
    [decimal]$weighted = 0
    foreach ($id in $caseIds) {
        $result = Get-CaseValue $id $ModelConfig.cases.$id $ModelConfig.shared
        $weighted += $result.Probability * $result.PerShare
    }
    return $weighted
}

[decimal]$probability = Sum-Decimal @($caseIds | ForEach-Object { [decimal]$config.cases.$_.p })
if ($probability -ne 1) { throw 'Case probabilities must sum to one.' }

$base = @($caseIds | ForEach-Object { Get-CaseValue $_ $config.cases.$_ $constants })
foreach ($case in $base) {
    if ([math]::Abs($case.Size5Difference) -gt [decimal]0.25 -or [math]::Abs($case.Size10Difference) -gt [decimal]0.25) {
        throw "Research sizing drift beyond 25% in case $($case.ID)."
    }
    if ([math]::Abs($case.P10Growth-$case.g) -gt [decimal]0.02) {
        throw "Terminal growth gap in case $($case.ID): explicit $($case.P10Growth), terminal $($case.g)."
    }
}
[decimal]$weighted = Sum-Decimal @($base | ForEach-Object { $_.Probability * $_.PerShare })
$sensitivity = @(foreach ($id in $caseIds) {
    $case = $config.cases.$id
    [pscustomobject]@{
        ID=$id
        Minus100=(Get-CaseValue $id $case $constants -DiscountShift ([decimal](-0.01))).PerShare
        Plus100=(Get-CaseValue $id $case $constants -DiscountShift ([decimal]0.01)).PerShare
        WithoutNewBorrowing=(Get-CaseValue $id $case $constants -NoNewBorrowing).PerShare
        PreFade=(Get-CaseValue $id $case $constants -HoldPreFade).PerShare
    }
})
$base | Select-Object ID,Probability,Rate,L,g,R,P1,P5,P10,P10Growth,P10Margin,P10NetInvestment,PVExplicit,PVTerminal,Excess,EquityUnfloored,PerShare | Format-Table -AutoSize
"Weighted dollars per share: $($weighted.ToString('F2',$culture))"
$sensitivity | Format-Table -AutoSize

if ($WriteSchedules) {
    foreach ($case in $base) {
        $case.Rows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "$OutputPrefix-$($case.ID).csv") -NoTypeInformation -Encoding utf8
        $lineItems = @('Creative','Productivity','CXO','Legacy')
        $i = 0
        $bridge = @(foreach ($item in $lineItems) {
            [pscustomobject]@{
                ID=$case.ID; Group=$item; FY27=$case.RevenueRows[0].FY27[$i]
                LessFY27Stub=$case.RevenueRows[0].StubRemoved[$i]
                PlusFY28Stub=$case.RevenueRows[0].StubAdded[$i]; Period1=$case.Rows[0].$item
            }
            $i++
        })
        $bridge | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "$OutputPrefix-$($case.ID)-bridge.csv") -NoTypeInformation -Encoding utf8
    }
    $base | Select-Object -Property * -ExcludeProperty Rows,RevenueRows,Opening |
        Export-Csv -LiteralPath (Join-Path $PSScriptRoot "$OutputPrefix-valuation.csv") -NoTypeInformation -Encoding utf8
    $sensitivity | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "$OutputPrefix-sensitivities.csv") -NoTypeInformation -Encoding utf8
}

if (-not $SkipEvidence) {
    $tests = Get-Content -LiteralPath $EvidenceInputs -Raw | ConvertFrom-Json
    $results = @(foreach ($inputTest in $tests) {
        $key = $inputTest.key
        $original = $constants.$key
        try {
            $constants.$key = [decimal]$inputTest.low
            [decimal]$low = Get-WeightedValue $config
            $constants.$key = [decimal]$inputTest.high
            [decimal]$high = Get-WeightedValue $config
            [pscustomobject]@{
                Key=$key; Scope=$inputTest.scope; Base=$original; InputLow=$inputTest.low; InputHigh=$inputTest.high
                ValueLow=$low; ValueHigh=$high; Span=[math]::Abs($high-$low); Test=$inputTest.test
            }
        } finally {
            $constants.$key = $original
        }
    })
    $ranked = @($results | Sort-Object Span -Descending)
    $ranked | Select-Object Key,Base,InputLow,InputHigh,ValueLow,ValueHigh,Span | Format-Table -AutoSize
    if ($WriteSchedules) {
        $ranked | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "$OutputPrefix-evidence.csv") -NoTypeInformation -Encoding utf8
    }
}



