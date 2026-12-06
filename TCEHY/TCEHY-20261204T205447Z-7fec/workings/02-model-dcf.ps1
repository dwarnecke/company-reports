param(
    [string]$Inputs = (Join-Path $PSScriptRoot '02-model-inputs.psd1'),
    [hashtable]$Override = @{},
    [string]$Prefix = '02-model',
    [switch]$NoFiles,
    [switch]$SkipRanges
)
$ErrorActionPreference = 'Stop'
$inputData = Import-PowerShellDataFile -LiteralPath $Inputs
foreach ($key in $Override.Keys) {
    if (-not $inputData.ContainsKey($key)) { throw "Unknown input: $key" }
    $inputData[$key] = $Override[$key]
}

function Get-Total($Numbers) {
    $result = [decimal]0
    foreach ($number in $Numbers) { $result += [decimal]$number }
    return $result
}

function Get-Fade([decimal]$Start, [decimal]$End, [int]$Step, [int]$Steps) {
    return $Start + ($End - $Start) * $Step / $Steps
}

function Get-Ratio($Start, $Middle, $End, [int]$Period, [int]$FreezeAt = 10) {
    $usePeriod = $Period
    if ($usePeriod -gt $FreezeAt) { $usePeriod = $FreezeAt }
    if ($usePeriod -le 5) { return (Get-Fade $Start $Middle ($usePeriod - 1) 4) }
    return (Get-Fade $Middle $End ($usePeriod - 5) 5)
}

function Get-DiscountFactor([decimal]$Rate, [int]$Period) {
    $denominator = [decimal]1
    for ($n = 0; $n -lt $Period; $n++) { $denominator *= 1 + $Rate }
    return [decimal]1 / $denominator
}

if (([decimal]'121' * (Get-DiscountFactor ([decimal]'.1') 2)) -ne [decimal]100) {
    throw 'Known discount factor check failed'
}
$probability = Get-Total $inputData.Distributions.Values
if ($probability -ne [decimal]1) { throw 'Probabilities must sum to one' }

$segmentNames = @('Domestic games','Overseas games','Social VAS','Marketing','FinTech','Business','Others')
$variableCostNames = @('Platform fees and royalties','Platform fees and royalties','Content and creators','Inventory and content','Bank clearing and losses','Power, network and hosting','Content and distribution')
$balanceCostNames = @('Studio live operations','Studio live operations','Delivery and support','Inference and sales delivery','Operations and compliance','Compute depreciation and service labor','Production and administration')
$variableCostFractions = @('.58','.57','.72','.54','.68','.47','.70')
$researchSize = @{
    A=@(187,257); B=@(208,330); C=@(155,178); D=@(168,228); E=@(83,107)
}

function Get-Opening($cfg) {
    $filed = $cfg.Opening
    $fx = [decimal]$cfg.Fx
    $debt = (([decimal]$filed.BankAndNotes + [decimal]$filed.FinanceLeases) / $fx)
    $treasury = [decimal]$filed.CashAndTreasury / $fx
    $portfolioBook = (Get-Total $filed.PortfolioBook) / $fx
    $minimumCash = [decimal]$cfg.MinimumCash
    $totalEquity = [decimal]$filed.TotalEquity / $fx
    $invested = $totalEquity + $debt - ($treasury - $minimumCash) - $portfolioBook
    $shareOfFunding = $debt / $invested
    $wc = ((Get-Total $filed.OrdinaryOperatingAssets) - (Get-Total $filed.OrdinaryOperatingLiabilities)) / $fx
    $pool = [decimal]$filed.ComputePrepayments / $fx
    $openingNonPrepaidWc = $wc - $pool
    $quarter = $cfg.Q426Operating
    $q4Revenue = (Get-Total $cfg.Q426) / $fx
    $preStubFraction = [decimal]$filed.PreValuationQuarterDays / [decimal]$filed.QuarterEndingDays
    $october = [decimal]$filed.OctoberNotesUSD + [decimal]$filed.OctoberNotesRMB / $fx
    $stubDA = [decimal]$quarter.DA * $preStubFraction
    $stubCapex = [decimal]$quarter.Capex * $preStubFraction
    $stubOther = [decimal]$quarter.Other * $preStubFraction
    $stubRegWc = [decimal]$quarter.RegularWC * $preStubFraction
    $stubPrepaid = [decimal]$quarter.PrepaidWC * $preStubFraction
    $stubInterest = ($debt * $filed.PreValuationQuarterDays + $october * 43) / [decimal]365 * [decimal]$cfg.Interest
    $stubIncome = ($q4Revenue * [decimal]$quarter.Margin * $preStubFraction - $stubInterest) * (1 - [decimal]$cfg.Tax)
    $stubCashWithoutIssuance = $stubIncome + $stubDA - $stubCapex - $stubOther - $stubRegWc - $stubPrepaid - [decimal]$cfg.StubBuybacksAndDistributions
    $newCash = $treasury + $october + $stubCashWithoutIssuance
    $listed = [decimal]$filed.ListedFairValue / $fx
    $unlisted = [decimal]$filed.UnlistedBook / $fx
    $commonCash = ($newCash - $minimumCash - [decimal]$cfg.TrappedCash) * (1 - [decimal]$cfg.Minority)
    $excess = $commonCash + $listed * [decimal]$cfg.ListedRecovery + $unlisted * [decimal]$cfg.UnlistedRecovery

    return [pscustomobject]@{
        FiledDebt=$debt; FiledK=$invested; L=$shareOfFunding; FiledEquity=$totalEquity; PortfolioBook=$portfolioBook
        FiledCash=$treasury; FiledWC=$wc; MinimumCash=$minimumCash; Listed=$listed; Unlisted=$unlisted
        StubCashWithoutIssuance=$stubCashWithoutIssuance; Q4Revenue=$q4Revenue; October=$october
        Debt=$debt+$october; Treasury=$newCash; ExcessCash=$commonCash; Excess=$excess
        RegularWC=$openingNonPrepaidWc+$stubRegWc; Compute=$pool+$stubPrepaid
        FixedAndOther=$invested-$wc-$minimumCash+$stubCapex+$stubOther-$stubDA
    }
}

function Get-Path($cfg, $opening, [string]$Id, [decimal]$Rate, [string]$Mode) {
    if ($Id -eq 'F') {
        $rec = $cfg.Recovery
        $residual = [decimal]$rec.Cash + [decimal]$rec.Portfolio + [decimal]$rec.OperatingAssets - [decimal]$rec.SeniorClaims - [decimal]$rec.OtherClaimsAndCosts
        $unfloored = $residual * (Get-DiscountFactor $Rate $rec.Period) / [decimal]$cfg.Shares
        return [pscustomobject]@{
            Id=$Id; Name='Financial restructuring'; Rows=@(); Detail=@(); Value=[decimal]0; Unfloored=$unfloored
            InterimPV=0; TerminalPV=0; BridgePV=0; Recovery=$residual; Period=$rec.Period
        }
    }

    $path = $cfg.Paths[$Id]
    $g = [decimal]$cfg.G
    if ($g -ge $Rate) { throw 'Terminal growth must be below the discount rate' }
    $gForExplicitYears = [decimal]'.03'
    $years = 10
    $isMoat = $path.Moat
    $runoffRate = $Rate
    if ($isMoat) { $runoffRate = [decimal]$cfg.MoatReturn }
    if ($isMoat -and $runoffRate -le $Rate) { throw 'The benchmark return must exceed r in a moat outcome' }
    $netInvestmentDebtShare = [decimal]$opening.L
    if ($Mode -eq 'NoBorrow') { $netInvestmentDebtShare = [decimal]0 }
    $freezeAt = 10
    if ($Mode -eq 'Freeze') { $freezeAt = 5 }
    $ownerShare = 1 - [decimal]$cfg.Minority
    $stubWeight = [decimal]$cfg.Opening.PostValuationQuarterDays / [decimal]$cfg.Opening.QuarterEndingDays
    $volumeIndex = @([decimal]1,[decimal]1,[decimal]1,[decimal]1,[decimal]1,[decimal]1,[decimal]1)
    $yieldBasis = @(for ($j=0; $j -lt 7; $j++) {
        $fy26 = ([decimal]$cfg.FY26NineMonths[$j] + [decimal]$cfg.Q426[$j]) / [decimal]$cfg.Fx
        $fy27 = $fy26 * (1 + [decimal]$cfg.FY27Volume[$j]) * (1 + [decimal]$cfg.FY27Yield[$j])
        $q426 = [decimal]$cfg.Q426[$j] / [decimal]$cfg.Fx
        $q427 = $q426 * (1 + [decimal]$cfg.FY27Volume[$j]) * (1 + [decimal]$cfg.FY27Yield[$j])
        $fy27 + $stubWeight * ($q426 - $q427)
    })
    $yieldIndex = @([decimal]1,[decimal]1,[decimal]1,[decimal]1,[decimal]1,[decimal]1,[decimal]1)

    $rows = [System.Collections.Generic.List[object]]::new()
    $detail = [System.Collections.Generic.List[object]]::new()
    $prevDebt = [decimal]$opening.Debt
    $prevFixed = [decimal]$opening.FixedAndOther
    $prevCash = [decimal]$opening.MinimumCash
    $prevOrdinaryWC = [decimal]$opening.RegularWC
    $prevPrepaid = [decimal]$opening.Compute
    $prevRevenue = [decimal]0
    $prevRevenueParts = @()
    $interimPV = [decimal]0
    $bridgePV = [decimal]$opening.Excess
    $frozenEbitMargin = [decimal]0

    for ($y = 1; $y -le $years; $y++) {
        $eventCapital = [decimal]0
        $eventDebt = [decimal]0
        $eventCash = [decimal]0
        $eventOrdinaryWC = [decimal]0
        $eventPrepaid = [decimal]0
        if ($y -eq 2) {
            $eventCapital = [decimal]$path.AssetWriteOff
            $eventDebt = [decimal]$path.DebtTransferred
            $eventOrdinaryWC = [decimal]$path.WorkingCapitalTransfer
            $eventPrepaid = [decimal]$path.PrepaidTransfer
            $eventCash = [decimal]$path.Proceeds - [decimal]$path.PortfolioLoss - [decimal]$path.CashLoss
            $bridgePV += $eventCash * (Get-DiscountFactor $Rate $y)
        }

        $openingDebt = $prevDebt - $eventDebt
        $openCapital = $prevFixed + $prevCash + $prevOrdinaryWC + $prevPrepaid - $eventCapital
        $openEquity = $openCapital - $openingDebt
        $segmentRevenue = [System.Collections.Generic.List[decimal]]::new()
        $grossProfit = [decimal]0
        $stubSales = [decimal]0
        for ($j = 0; $j -lt 7; $j++) {
            $volume = [decimal]0
            $yield = [decimal]0
            if ($y -gt 1) {
                $volume = [decimal]$path.Volume[$j]
                $yield = [decimal]$path.Yield[$j]
                $shock = [decimal]0
                if ($j -le 1) { $shock = [decimal]$cfg.FifthYearGamesYieldShift }
                if ($j -eq 3) { $shock = [decimal]$cfg.FifthYearAdsYieldShift }
                if ($j -eq 5) { $shock = [decimal]$cfg.FifthYearCloudYieldShift }
                $yield += $shock
                if ($y -gt 5) {
                    $volume = Get-Fade $volume ([decimal]'.012') ($y - 5) 5
                    $yield = Get-Fade $yield (($gForExplicitYears + [decimal]'.01' - [decimal]'.012') / [decimal]'1.012') ($y - 5) 5
                }
                $volumeIndex[$j] *= 1 + $volume
                $yieldIndex[$j] *= 1 + $yield
            }
            if ($y -eq 2) { $volumeIndex[$j] *= [decimal]$path.EventMultipliers[$j] }
            $baselineRevenue = $yieldBasis[$j] * $volumeIndex[$j] * $yieldIndex[$j]
            $sales = $baselineRevenue
            if ($y -eq 3 -and $j -eq 0) { $sales = $prevRevenueParts[$j] * (1 - [decimal]$cfg.P3DomesticDrop) }
            if ($y -eq 3 -and $j -eq 3) { $sales = $prevRevenueParts[$j] * (1 - [decimal]$cfg.P3MarketingDrop) }
            if ($y -eq 4 -and $j -eq 0) { $sales *= 1 - [decimal]$cfg.P4DomesticGap }
            if ($y -eq 4 -and $j -eq 3) { $sales *= 1 - [decimal]$cfg.P4MarketingGap }
            if ($y -eq 5 -and $j -eq 0) { $sales *= 1 - [decimal]$cfg.P5DomesticGap }
            if ($y -eq 5 -and $j -eq 3) { $sales *= 1 - [decimal]$cfg.P5MarketingGap }

            $grossStart = [decimal]$cfg.Gross1[$j]
            $grossMiddle = [decimal]$path.Gross5[$j]
            $grossEnd = [decimal]$path.Gross10[$j]
            if ($j -eq 3) {
                $grossMiddle += [decimal]$cfg.FifthYearAdMarginShift
                $grossEnd += [decimal]$cfg.FifthYearAdMarginShift
            }
            $grossRatio = Get-Ratio $grossStart $grossMiddle $grossEnd $y $freezeAt
            $directCost = $sales * (1 - $grossRatio)
            if ($y -eq 1) {
                $segmentStub = $stubWeight * [decimal]$cfg.Q426[$j] / [decimal]$cfg.Fx
                $stubSales += $segmentStub
                $directCost += $segmentStub * ($grossRatio - [decimal]$cfg.Q426Gross[$j])
            }
            $variableCost = $directCost * [decimal]$variableCostFractions[$j]
            $otherDirectCost = $directCost - $variableCost
            if ($y -eq 3 -and ($j -eq 0 -or $j -eq 3)) {
                # Studio, sales, content and infrastructure spending remain partly committed in the trough.
                $otherDirectCost += ($baselineRevenue - $sales) * [decimal]'.12'
            }
            $grossProfit += $sales - $variableCost - $otherDirectCost
            $segmentRevenue.Add($sales)
            $detail.Add([pscustomobject]@{
                ID=$Id; Period=$y; Segment=$segmentNames[$j]; UnitGrowth=$volume; YieldGrowth=$yield
                UnitIndex=$volumeIndex[$j]; YieldIndex=$yieldIndex[$j]; BaseRevenue=$baselineRevenue
                Revenue=$sales; GrossProfit=$sales-$variableCost-$otherDirectCost
                FirstCostName=$variableCostNames[$j]; FirstCost=$variableCost
                SecondCostName=$balanceCostNames[$j]; SecondCost=$otherDirectCost
            })
        }

        $revenue = Get-Total $segmentRevenue
        $selling = $revenue * (Get-Ratio $cfg.Overhead1[0] $path.Overhead5[0] $path.Overhead10[0] $y $freezeAt)
        $rd = $revenue * (Get-Ratio $cfg.Overhead1[1] $path.Overhead5[1] $path.Overhead10[1] $y $freezeAt)
        $general = $revenue * (Get-Ratio $cfg.Overhead1[2] $path.Overhead5[2] $path.Overhead10[2] $y $freezeAt)
        if ($y -eq 1) {
            $selling += $stubSales * ([decimal]$cfg.Q426Overhead[0] - [decimal]$cfg.Overhead1[0])
            $rd += $stubSales * ([decimal]$cfg.Q426Overhead[1] - [decimal]$cfg.Overhead1[1])
            $general += $stubSales * ([decimal]$cfg.Q426Overhead[2] - [decimal]$cfg.Overhead1[2])
        }
        if ($Id -eq 'D' -and $y -le 4 -and $y -gt 1) { $general += [decimal]'.70' }
        if ($Id -eq 'E' -and $y -le 4 -and $y -gt 1) { $general += [decimal]'1.8' }
        $ebit = $grossProfit - $selling - $rd - $general
        if ($y -eq 5) { $frozenEbitMargin = $ebit / $revenue }
        if ($Mode -eq 'Freeze' -and $y -gt 5) { $ebit = $frozenEbitMargin * $revenue }

        $interestRate = [decimal]$cfg.Interest
        if ($y -ge 2 -and $Id -eq 'D') { $interestRate += [decimal]'.004' }
        if ($y -ge 2 -and $Id -eq 'E') { $interestRate += [decimal]'.012' }
        $interest = $openingDebt * $interestRate
        $taxRate = Get-Ratio $cfg.Tax ([decimal]'.205') $cfg.TerminalTax $y
        $cashTax = ($ebit - $interest) * $taxRate
        if ($cashTax -lt 0) { $cashTax = 0 }
        $groupIncome = $ebit - $interest - $cashTax
        $commonIncome = $groupIncome * $ownerShare

        $earlyCapex = [decimal]$cfg.EarlyCapexRatio + [decimal]$cfg.EarlyCapexShift
        $lateCapex = [decimal]$path.Capex10 + [decimal]$cfg.TerminalCapexShift
        $capex = $revenue * (Get-Ratio $earlyCapex $path.Capex5 $lateCapex $y $freezeAt)
        if ($Id -eq 'B' -and $y -ge 2 -and $y -lt 5) { $capex += $revenue * [decimal]'.025' }
        $da = $revenue * (Get-Ratio $cfg.EarlyDARatio $path.DA5 $path.DA10 $y $freezeAt)
        $other = $revenue * (Get-Ratio $cfg.EarlyOtherRatio $path.Other5 $path.Other10 $y)
        if ($y -eq 1) {
            $capex += $stubWeight * [decimal]$cfg.Q426Operating.Capex - $stubSales * $earlyCapex
            $da += $stubWeight * [decimal]$cfg.Q426Operating.DA - $stubSales * [decimal]$cfg.EarlyDARatio
            $other += $stubWeight * [decimal]$cfg.Q426Operating.Other - $stubSales * [decimal]$cfg.EarlyOtherRatio
        }
        $ordinaryWC = $revenue * (Get-Ratio $cfg.EarlyNetWCRatio $path.Wc5 $path.Wc10 $y $freezeAt)
        $operatingCash = $revenue * [decimal]$cfg.OperatingCashRatio
        $prepaidBase = [decimal]$path.Prepaid[[math]::Min($y-1,4)]
        if ($y -gt 1 -and ($Id -eq 'A' -or $Id -eq 'B')) {
            $prepaidBase = [math]::Max([decimal]0, ($prepaidBase + [decimal]$cfg.PrepaidPersistentShift))
        }
        if ($y -le 5) {
            $prepaid = $prepaidBase
        } else {
            $prepaid = [decimal]$rows[4].ComputePrepaid / [decimal]$rows[4].Revenue * $revenue
        }
        $wcInvestment = $ordinaryWC + $operatingCash + $prepaid - ($prevOrdinaryWC - $eventOrdinaryWC) - $prevCash - ($prevPrepaid - $eventPrepaid)
        $netInvestment = $capex - $da + $wcInvestment + $other
        $borrowing = $netInvestmentDebtShare * $netInvestment
        if ($openingDebt + $borrowing -lt 0) { $borrowing = -$openingDebt }
        $ownerCash = $commonIncome + ($da - $capex - $wcInvestment - $other + $borrowing) * $ownerShare
        $groupOwnerCash = $groupIncome - $netInvestment + $borrowing
        $endDebt = $openingDebt + $borrowing
        $endFixed = $prevFixed - ($eventCapital - $eventOrdinaryWC - $eventPrepaid) + $capex + $other - $da
        $endCapital = $endFixed + $ordinaryWC + $operatingCash + $prepaid
        $endEquity = $openEquity + $groupIncome - $groupOwnerCash
        $balanceError = $endCapital - $endDebt - $endEquity
        if ([math]::Abs($balanceError) -gt [decimal]'.00000001') { throw "Balance sheet mismatch in $Id year $y" }
        $discount = Get-DiscountFactor $Rate $y
        $interimPV += $ownerCash * $discount
        $growth = [decimal]0
        if ($prevRevenue -ne 0) { $growth = $revenue / $prevRevenue - 1 }
        $rows.Add([pscustomobject]@{
            ID=$Id; Period=$y; Revenue=$revenue; Growth=$growth; Domestic=$segmentRevenue[0]; International=$segmentRevenue[1]
            Social=$segmentRevenue[2]; Advertising=$segmentRevenue[3]; FinTech=$segmentRevenue[4]; Business=$segmentRevenue[5]
            Others=$segmentRevenue[6]; GP=$grossProfit; Selling=$selling; RD=$rd; GA=$general; EBIT=$ebit; Margin=$ebit/$revenue
            Interest=$interest; Tax=$cashTax; ETR=$taxRate; NCI=$groupIncome-$commonIncome; NetCommon=$commonIncome
            DA=$da; Capex=$capex; WCInvestment=$wcInvestment; Other=$other; NetInvestment=$netInvestment
            Borrow=$borrowing; OwnerCash=$ownerCash; Factor=$discount; PV=$ownerCash*$discount; OpeningDebt=$openingDebt
            FixedOther=$endFixed; OrdinaryWC=$ordinaryWC; ComputePrepaid=$prepaid; OperatingCash=$operatingCash
            InvestedCapital=$endCapital; EndingDebt=$endDebt; OperatingEquity=$endEquity; BalanceCheck=$balanceError
            EventCapital=$eventCapital; EventDebt=$eventDebt; EventCash=$eventCash
        })
        $prevRevenueParts = $segmentRevenue.ToArray()
        $prevRevenue = $revenue
        $prevDebt = $endDebt
        $prevFixed = $endFixed
        $prevCash = $operatingCash
        $prevOrdinaryWC = $ordinaryWC
        $prevPrepaid = $prepaid
    }

    $last = $rows[$years-1]
    $terminalRevenue = $last.Revenue * (1 + $g)
    $terminalEbit = $terminalRevenue * $last.Margin
    $terminalNopat = $terminalEbit * (1 - [decimal]$cfg.TerminalTax) * $ownerShare
    $terminalInterest = $last.EndingDebt * $interestRate
    $terminalNI = ($terminalEbit - $terminalInterest) * (1 - [decimal]$cfg.TerminalTax) * $ownerShare
    $terminalInvestment = $g / $runoffRate * $terminalNopat
    $terminalBorrow = $netInvestmentDebtShare * $terminalInvestment
    $terminalFCFE = $terminalNI - $terminalInvestment + $terminalBorrow
    $terminalValue = $terminalFCFE / ($Rate - $g)
    $terminalPV = $terminalValue * (Get-DiscountFactor $Rate $years)
    $unfloored = ($terminalPV + $interimPV + $bridgePV) / [decimal]$cfg.Shares
    $value = [math]::Max([decimal]0,$unfloored)
    return [pscustomobject]@{
        Id=$Id; Name=$path.Name; Rows=$rows.ToArray(); Detail=$detail.ToArray(); Value=$value; Unfloored=$unfloored
        InterimPV=$interimPV; TerminalPV=$terminalPV; BridgePV=$bridgePV; R=$runoffRate; Reinvest=$g/$runoffRate
        TerminalRevenue=$terminalRevenue; TerminalEBIT=$terminalEbit; TerminalNI=$terminalNI; TerminalNopat=$terminalNopat
        TerminalInvestment=$terminalInvestment; TerminalBorrow=$terminalBorrow; TerminalFCFE=$terminalFCFE
    }
}

function Invoke-Valuation($cfg, [string]$mode = 'Base', [decimal]$rateShift = 0) {
    $data = Get-Opening $cfg
    $rate = [decimal]$cfg.Treasury + [decimal]$cfg.ERP + $rateShift
    $cases = @{}
    $weighted = [decimal]0
    foreach ($id in @('A','B','C','D','E','F')) {
        $case = Get-Path $cfg $data $id $rate $mode
        $cases[$id] = $case
        $weighted += [decimal]$cfg.Distributions[$id] * $case.Value
    }
    return [pscustomobject]@{ Opening=$data; Rate=$rate; Cases=$cases; Weighted=$weighted }
}

$base = Invoke-Valuation $inputData
$lowerDiscount = Invoke-Valuation $inputData Base ([decimal]'-.01')
$higherDiscount = Invoke-Valuation $inputData Base ([decimal]'.01')
$noBorrow = Invoke-Valuation $inputData NoBorrow
$freeze = Invoke-Valuation $inputData Freeze
$sensitivity = foreach ($id in @('A','B','C','D','E','F')) {
    $c = $base.Cases[$id]
    [pscustomobject]@{
        ID=$id; Name=$c.Name; Probability=[decimal]$inputData.Distributions[$id]; Value=$c.Value; Unfloored=$c.Unfloored
        PVForecast=$c.InterimPV; PVTerminal=$c.TerminalPV; PVBridge=$c.BridgePV
        Minus100=$lowerDiscount.Cases[$id].Value; Plus100=$higherDiscount.Cases[$id].Value
        NoBorrow=$noBorrow.Cases[$id].Value; Freeze=$freeze.Cases[$id].Value
    }
}
$ranking = @()
if (-not $SkipRanges) {
    $ranking = @(foreach ($key in $inputData.Tests.Keys) {
        $lo = $inputData.Clone()
        $hi = $inputData.Clone()
        $lo[$key] = $inputData.Tests[$key][0]
        $hi[$key] = $inputData.Tests[$key][1]
        $lv = (Invoke-Valuation $lo).Weighted
        $hv = (Invoke-Valuation $hi).Weighted
        [pscustomobject]@{ Input=$key; Low=$lo[$key]; High=$hi[$key]; WeightedLow=$lv; WeightedHigh=$hv; Move=[math]::Abs($hv-$lv) }
    }) | Sort-Object -Property Move -Descending
}

if (-not $NoFiles) {
    $stem = Join-Path $PSScriptRoot ([IO.Path]::GetFileName($Prefix))
    $sensitivity | Export-Csv -NoTypeInformation -Encoding utf8 -Path "$stem-values.csv"
    if ($ranking.Count -gt 0) { $ranking | Export-Csv -NoTypeInformation -Encoding utf8 -Path "$stem-evidence.csv" }
    $annual = foreach ($id in @('A','B','C','D','E')) { $base.Cases[$id].Rows }
    $annual | Export-Csv -NoTypeInformation -Encoding utf8 -Path "$stem-schedules.csv"
    $segments = foreach ($id in @('A','B','C','D','E')) { $base.Cases[$id].Detail }
    $segments | Export-Csv -NoTypeInformation -Encoding utf8 -Path "$stem-segments.csv"
    $terminals = foreach ($id in @('A','B','C','D','E')) {
        $base.Cases[$id] | Select-Object Id,R,Reinvest,TerminalRevenue,TerminalEBIT,TerminalNI,TerminalNopat,TerminalInvestment,TerminalBorrow,TerminalFCFE
    }
    $terminals | Export-Csv -NoTypeInformation -Encoding utf8 -Path "$stem-terminal.csv"
}

'USD billions, except rate, weights and USD per ADS. Known check: 121 discounted two years at 10% equals 100.'
'r {0:P4}, weighted value {1:F4}, L {2:P4}, opening excess assets {3:F4}' -f $base.Rate,$base.Weighted,$base.Opening.L,$base.Opening.Excess
$base.Opening | Format-List | Out-String
$sensitivity | Format-Table ID,Probability,@{n='Value';e={'{0:F2}' -f $_.Value}},@{n='Unfloored';e={'{0:F2}' -f $_.Unfloored}},@{n='PV Forecast';e={'{0:F2}' -f $_.PVForecast}},@{n='PV Terminal';e={'{0:F2}' -f $_.PVTerminal}},@{n='PV Bridge';e={'{0:F2}' -f $_.PVBridge}} | Out-String
foreach ($id in @('A','B','C','D','E')) {
    $one = $base.Cases[$id]
    $p5 = $one.Rows[4]
    $p10 = $one.Rows[9]
    $target = $researchSize[$id]
    '{0}: P5 {1:F2} ({2:P1} vs research), P10 {3:F2} ({4:P1}), P10 growth {5:P1}, EBIT margin {6:P1}, terminal NOPAT {7:F2}, reinvestment {8:F2}, FCFE {9:F2}' -f $id,$p5.Revenue,($p5.Revenue/$target[0]-1),$p10.Revenue,($p10.Revenue/$target[1]-1),$p10.Growth,$p10.Margin,$one.TerminalNopat,$one.TerminalInvestment,$one.TerminalFCFE
}
$ranking | Format-Table Input,Low,High,@{n='Weighted at low';e={'{0:F4}' -f $_.WeightedLow}},@{n='Weighted at high';e={'{0:F4}' -f $_.WeightedHigh}},@{n='Move';e={'{0:F4}' -f $_.Move}} -AutoSize | Out-String
'Weighted sensitivities: {0:F2} at -100 bp, {1:F2} at +100 bp, {2:F2} without borrowing, {3:F2} at pre-fade ratios.' -f $lowerDiscount.Weighted,$higherDiscount.Weighted,$noBorrow.Weighted,$freeze.Weighted
