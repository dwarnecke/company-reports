param(
    [switch]$WriteOutputs
)
$ErrorActionPreference = 'Stop'

# Read only the declared inputs. The valuation and accounting below are independent.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
. (Join-Path $PSScriptRoot '02-model-evidence-changes.ps1')

$valuation = [datetime]'2026-12-04'
$recordedBasic = [decimal]'121.147396'
$dilution = [decimal]'122.027' - [decimal]'121.619'
$commonShares = $recordedBasic + $dilution
$discountRate = [decimal]'0.0508' + [decimal]'0.0462'
$decisionWeights = @([decimal]'.50',[decimal]'.20',[decimal]'.20',[decimal]'.05',[decimal]'.04',[decimal]'.01')
$fiscalSales = [decimal]6720 * ([decimal]1 + ([decimal]'.13' + [decimal]'.14') / 2)
$grossFunding = [decimal](1175 + 1 + 3982 + 16 + 62)
$settledDividend = $recordedBasic * [decimal]'1.25'
$openingCapitalSeptember = $grossFunding + [decimal]121 + $settledDividend - [decimal](184 - 175)
$leverage = $grossFunding / $openingCapitalSeptember
$futureGoodwillBasis = [decimal]716
$goodwillTaxYears = [decimal]15
$goodwillTaxRate = [decimal]'.21'
$goodwillMonthsLeft = 172
# Populate using the actual maturity dates in the filed securities terms.
$maturities = @([datetime]'2027-10-01',[datetime]'2028-05-15',[datetime]'2029-05-01',
    [datetime]'2030-05-15',[datetime]'2031-05-15',[datetime]'2032-05-01',
    [datetime]'2033-05-15',[datetime]'2036-05-15')

function Discount([decimal]$Amount, [decimal]$Rate, [int]$Year) {
    for ($index = 1; $index -le $Year; $index++) { $Amount /= (1 + $Rate) }
    $Amount
}
if ((Discount 121 ([decimal]'.10') 2) -ne [decimal]100) { throw 'Known discount check failed.' }

function Segment-Line([decimal]$Initial, [decimal]$Middle, [decimal]$Final, [int]$Year) {
    if ($Year -le 5) {
        $time = [decimal]($Year - 1) / 4
        return (1 - $time) * $Initial + $time * $Middle
    }
    $time = [decimal]($Year - 5) / 5
    (1 - $time) * $Middle + $time * $Final
}

function Interest([decimal]$Principal, [decimal]$Reset, [int]$Year, [bool]$DateAware) {
    $interestExpense = $Reset * $Principal
    if ($Year -eq 1) { $interestExpense = [decimal]52 * 4 }
    for ($bond = 0; $bond -lt 8; $bond++) {
        $maturityYear = $bondEndPeriods[$bond]
        $couponDelta = $bondAmounts[$bond] * ($bondCoupons[$bond] - $Reset)
        if ($Year -gt 1 -and $Year -le $maturityYear) {
            $interestExpense += $couponDelta
        }
        if ($DateAware -and $Year -eq $maturityYear) {
            $start = $valuation.AddYears($Year - 1)
            $finish = $valuation.AddYears($Year)
            $refinancedFraction = [decimal]($finish - $maturities[$bond]).Days / [decimal]($finish - $start).Days
            $interestExpense -= $couponDelta * $refinancedFraction
        }
    }
    $interestExpense
}

function Goodwill-Shield([int]$Year) {
    $months = [math]::Min(12, [math]::Max(0, $goodwillMonthsLeft - 12 * ($Year - 1)))
    $futureGoodwillBasis / $goodwillTaxYears * $goodwillTaxRate * [decimal]$months / 12
}

function CalculateCase($Case, [decimal]$Rate, [bool]$Shield, [bool]$DateAware, [bool]$NoBorrow, [bool]$Freeze) {
    $caseId = $Case.ID
    if ($caseId -eq 'F') {
        $proceeds = [decimal]1931 * [decimal]'.85' + [decimal]1482 * [decimal]'.65' +
            [decimal]3525 * [decimal]'.60' + [decimal](7832-1931-1482-3525) * [decimal]'.35'
        $beforeFloor = (Discount ($proceeds - 7711 - 160) $Rate 2) / $commonShares
        return [pscustomobject]@{ID=$caseId; Value=[math]::Max([decimal]0,$beforeFloor); Raw=$beforeFloor; Rows=@()}
    }

    $passedQuarter = [decimal]65 / 92
    $secondQuarterShare = [decimal]1673 / (1673+1670+1948)
    $fyEbit = $fiscalSales * ([decimal]'.417' - [decimal]'.151' - [decimal]'.100' - [decimal]'.0165')
    $stubOperating = (($fyEbit - 284) * $secondQuarterShare - 5) * $passedQuarter
    $stubInterestExpense = [decimal]52 * $passedQuarter
    $stubCommonProfit = ($stubOperating - $stubInterestExpense) * [decimal]'.77' - [decimal]'3.5' * $passedQuarter
    $stubDepreciation = [decimal](283-74) * $secondQuarterShare * $passedQuarter
    $stubInvestment = [decimal](235-38) * $secondQuarterShare * $passedQuarter
    $stubIntangible = [decimal]8 * $passedQuarter
    $liquidCash = 184 + $stubCommonProfit + $stubDepreciation - $stubInvestment - $settledDividend
    $couponTiming = [decimal]0
    if ($DateAware) {
        # All eight fixed issues have an October or November coupon. Their
        # estimated pre-valuation accrual settlement reduces cash and the
        # accrued liability together. Other financing cash retains the stub assumption.
        $annualFixedCoupon = [decimal]0
        for ($bond=0; $bond -lt $bondAmounts.Count; $bond++) {
            $annualFixedCoupon += $bondAmounts[$bond] * $bondCoupons[$bond]
        }
        $couponTiming = $annualFixedCoupon * ([decimal]'.5' - [decimal]65/365)
        $liquidCash -= $couponTiming
    }
    $cash = [math]::Min([decimal]175, $liquidCash)
    $excess = $liquidCash - $cash
    $tradeCapital = [decimal](745+774+228-1689+16) + $settledDividend + $couponTiming
    $productiveAssets = [decimal](1482+73) + $stubInvestment - $stubDepreciation + $stubIntangible
    $brands = [decimal](1944+988+593) - $stubIntangible
    $commonBook = [decimal](121-160) + $stubCommonProfit - $excess
    $debt = $grossFunding
    $minorityEquity = [decimal]160
    $otherNet = $grossFunding + 121 - [decimal](745+774+228-1689+16) - 184 - (1482+73) - (1944+988+593)
    $openingBalance = $cash + $tradeCapital + $productiveAssets + $brands + $otherNet - $debt - $commonBook - $minorityEquity
    if ([math]::Abs($openingBalance) -gt [decimal]'.000001') { throw 'Opening balance does not reconcile.' }
    $proceedsFraction = $leverage
    if ($NoBorrow) { $proceedsFraction = [decimal]0 }
    $yieldOnReset = $base.RefinanceRate + [decimal]$Case.DebtSpread

    $firstGrossRaw = [decimal]0
    foreach ($item in $products) { $firstGrossRaw += [decimal]$item.FY27 * [decimal]$item.P1Gross }
    $grossAlignment = [decimal]'.417' - $firstGrossRaw / $fiscalSales
    $priorSales = @{}
    $rows = [System.Collections.Generic.List[object]]::new()
    $presentOperating = [decimal]0
    $valuationCash = $cash
    $valuationTradeAndAccruals = $tradeCapital
    $previousRevenue = [decimal]0
    $fadeState = $null
    $currentRate = @{R=[decimal]'.007'; P=[decimal]'.015'; J=[decimal]'.028'; I=[decimal]'.008'}
    for ($yr = 1; $yr -le 10; $yr++) {
        $revenue = [decimal]0
        $grossProfit = [decimal]0
        $tail27 = [decimal]0
        $head28 = [decimal]0
        $segments = @{H=[decimal]0; Hh=[decimal]0; Ls=[decimal]0; I=[decimal]0}
        foreach ($item in $products) {
            $family = $item.Family
            $index = $familyIndex[$family]
            $mix = [decimal]$item.Price
            $exposure = [decimal]$item.Weight
            if ($yr -eq 1) {
                $fy27Piece = ([decimal]$item.FY27 - [decimal]$item.Q1) * (1 - $passedQuarter * $secondQuarterShare)
                $fy28Piece = [decimal]$item.FY27 * (1+$currentRate[$family]) * (1+$mix) *
                    ([decimal]$item.Q1Weight + [decimal]$item.Q2Weight * $passedQuarter)
                $size = $fy27Piece + $fy28Piece
                $tail27 += $fy27Piece
                $head28 += $fy28Piece
            } else {
                $volume = [decimal]$Case.Vol5[$index]
                if ($yr -ge 6) { $volume = [decimal]$Case.Vol10[$index] }
                if ($family -eq 'R') {
                    $volume += ($exposure - [decimal]'.20') * [decimal]'.025'
                    if ($caseId -in @('C','E')) {
                        $mix -= [decimal]'.006'
                        if ($yr -le 5) { $volume -= $exposure * [decimal]'.010' }
                    }
                    if ($caseId -eq 'B') { $mix += [decimal]'.0015' }
                }
                if ($family -eq 'J' -and $caseId -in @('D','E')) {
                    $mix -= [decimal]'.010'
                    if ($yr -le 5) { $volume -= ($exposure - [decimal]'.50') * [decimal]'.07' }
                }
                $growthFactor = (1+$volume) * (1+$mix)
                if ($yr -ge 8) {
                    $maturity = [decimal]($yr - 7) / 4
                    $growthFactor = (1-$maturity)*$growthFactor + $maturity*(1+$base.TerminalGrowth)
                }
                $size = $priorSales[$item.Name] * $growthFactor
            }
            $priorSales[$item.Name] = $size
            $groupChange = Segment-Line 0 ([decimal]$Case.GP5[$index]) ([decimal]$Case.GP10[$index]) $yr
            $grossProfit += $size * ([decimal]$item.P1Gross + $grossAlignment +
                $groupChange * ([decimal]'.95' + $exposure*[decimal]'.25'))
            $revenue += $size
            $segments[$item.Segment] += $size
        }
        $grossRatio = $grossProfit / $revenue
        $adminRatio = Segment-Line ([decimal]'.151') ([decimal]$Case.Sga5) ([decimal]$Case.Sga10) $yr
        $adRatio = Segment-Line ([decimal]'.100') ([decimal]$Case.Ad5) ([decimal]$Case.Ad10) $yr
        $rdRatio = Segment-Line ([decimal]'.0165') ([decimal]'.017') ([decimal]'.017') $yr
        $capRatio = (Segment-Line ([decimal]'.032') ([decimal]$Case.Cap5) ([decimal]$Case.Cap10) $yr) + 17/$fiscalSales
        $daRatio = Segment-Line ([decimal]'.037') ([decimal]'.0335') ([decimal]'.0315') $yr
        $wcRatio = Segment-Line ([decimal]'.011') ([decimal]$Case.Nwc5) ([decimal]$Case.Nwc10) $yr
        if ($yr -eq 5) { $fadeState = @($grossRatio,$adminRatio,$adRatio,$rdRatio,$capRatio,$daRatio,$wcRatio) }
        if ($Freeze -and $yr -gt 5) { $grossRatio,$adminRatio,$adRatio,$rdRatio,$capRatio,$daRatio,$wcRatio = $fadeState }
        $integration = [decimal]0
        if ($yr -eq 1) { $integration = 15 - 5*$passedQuarter }
        $ebit = ($grossRatio-$adminRatio-$adRatio-$rdRatio)*$revenue - $integration
        $interestExpense = Interest $debt $yieldOnReset $yr $DateAware
        $taxRate = [decimal]'.24'
        if ($yr -eq 1) { $taxRate = [decimal]'.235' }
        $credits = [decimal]0
        if ($yr -le 5) { $credits += [decimal]6 }
        $dealTax = [decimal]0
        if ($Shield) { $dealTax = Goodwill-Shield $yr }
        $taxCharged = [math]::Max([decimal]0, ($ebit-$interestExpense)*$taxRate - $credits - $dealTax)
        $minorityProfit = [decimal]14 * $revenue / $fiscalSales
        $commonIncome = $ebit - $interestExpense - $taxCharged - $minorityProfit
        $capex = $capRatio * $revenue
        $dep = $daRatio * $revenue
        $nextCash = [decimal]175 * $revenue / $fiscalSales
        $nextTrade = $wcRatio * $revenue
        $incrementalWC = $nextCash + $nextTrade - $cash - $tradeCapital
        $investment = $incrementalWC + $capex - $dep
        $loan = $proceedsFraction * $investment
        $cashToCommon = $commonIncome + $dep - $capex - $incrementalWC + $loan
        $pv = Discount $cashToCommon $Rate $yr
        $presentOperating += $pv
        $intangAmort = [decimal](32-2*[math]::Max(0,$yr-6))
        $brands -= $intangAmort
        $productiveAssets += $capex - $dep + $intangAmort
        $commonBook += $commonIncome - $cashToCommon
        $debt += $loan
        $tradeCapital = $nextTrade
        $cash = $nextCash
        $capital = $productiveAssets+$brands+$tradeCapital+$cash+$otherNet
        $difference = $capital-$debt-$minorityEquity-$commonBook
        if ([math]::Abs($difference) -gt [decimal]'.000001') { throw "Unbalanced $caseId / $yr." }
        $growth = $null
        if ($yr -gt 1) { $growth = $revenue/$previousRevenue-1 }
        $previousRevenue = $revenue
        $rows.Add([pscustomobject]@{ID=$caseId;Year=$yr;Sales=$revenue;H=$segments.H;Household=$segments.Hh;
            Lifestyle=$segments.Ls;International=$segments.I;EBIT=$ebit;Margin=$ebit/$revenue;Growth=$growth;
            Interest=$interestExpense;Tax=$taxCharged;NCI=$minorityProfit;NetIncome=$commonIncome;DA=$dep;
            Capex=$capex;WCInvestment=$incrementalWC;Borrowing=$loan;OwnerCash=$cashToCommon;PV=$pv;
            Cash=$cash;TradeWC=$tradeCapital;PPE=$productiveAssets;Intangibles=$brands;Capital=$capital;
            Debt=$debt;CommonEquity=$commonBook;Balance=$difference;GoodwillTax=$dealTax;Tail27=$tail27;Head28=$head28})
    }
    $last = $rows[9]
    $g = $base.TerminalGrowth
    $marginalReturn = $Rate
    if ($Case.Moat) { $marginalReturn = $base.TerminalReturn }
    $terminalNopat = ($last.EBIT*(1+$g)) * [decimal]'.76'
    $terminalInvestment = $terminalNopat * $g / $marginalReturn
    $terminalCommon = $terminalNopat - (Interest $debt $yieldOnReset 11 $DateAware) * [decimal]'.76' -
        $last.NCI*(1+$g)
    $terminalBorrowing = $proceedsFraction * $terminalInvestment
    $terminalCash = $terminalCommon-$terminalInvestment+$terminalBorrowing
    $terminalValue = $terminalCash/($Rate-$g)
    $postHorizonTaxPv = [decimal]0
    if ($Shield) { for ($yr=11; $yr -le 15; $yr++) { $postHorizonTaxPv += Discount (Goodwill-Shield $yr) $Rate $yr } }
    $terminalPv = Discount $terminalValue $Rate 10
    $perShare = ($presentOperating+$terminalPv+$postHorizonTaxPv+$excess)/$commonShares
    [pscustomobject]@{ID=$caseId;Value=[math]::Max([decimal]0,$perShare);Raw=$perShare;Rows=$rows;
        PresentFlows=$presentOperating;TerminalPV=$terminalPv;TailTaxPV=$postHorizonTaxPv;TerminalNOPAT=$terminalNopat;
        TerminalNI=$terminalCommon;TerminalInvestment=$terminalInvestment;TerminalBorrowing=$terminalBorrowing;
        TerminalOwner=$terminalCash;TerminalValue=$terminalValue;R=$marginalReturn;
        OpeningCash=$valuationCash;OpeningTradeAndAccruals=$valuationTradeAndAccruals;Excess=$excess}
}

$baseCases = @(foreach ($case in $cases) { CalculateCase $case $discountRate $false $false $false $false })
$taxCases = @(foreach ($case in $cases) { CalculateCase $case $discountRate $true $false $false $false })
$finalCases = @(foreach ($case in $cases) { CalculateCase $case $discountRate $true $true $false $false })

# Compare only after building the original values independently of model schedules.
$reported = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv')
$modelRows = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.csv')
$columns = @('Sales','EBIT','Interest','Tax','NetIncome','DA','Capex','WCInvestment','Borrowing','OwnerCash','PV','Cash','TradeWC','PPE','Intangibles','Debt','CommonEquity')
$largestScheduleDifference = [decimal]0
$checks = @(for ($index=0; $index -lt $cases.Count; $index++) {
    $case = $cases[$index]
    $old = $baseCases[$index]
    $afterTax = $taxCases[$index]
    $final = $finalCases[$index]
    $match = $reported | Where-Object ID -eq $case.ID
    if ([math]::Abs($old.Value-[decimal]$match.Value) -gt [decimal]'.000001') { throw "Source value mismatch in $($case.ID)" }
    foreach ($row in $old.Rows) {
        $modelRow = $modelRows | Where-Object { $_.ID -eq $row.ID -and [int]$_.Year -eq $row.Year }
        foreach ($column in $columns) {
            $delta = [math]::Abs([decimal]$row.$column-[decimal]$modelRow.$column)
            $largestScheduleDifference = [math]::Max($delta,$largestScheduleDifference)
            if ($delta -gt [decimal]'.000001') { throw "Source schedule mismatch in $($row.ID)/$($row.Year)/$column." }
        }
    }
    $p5 = $null; $p10 = $null
    if ($case.ID -ne 'F') { $p5=$final.Rows[4].Sales; $p10=$final.Rows[9].Sales }
    [pscustomobject]@{ID=$case.ID;Name=$case.Name;Probability=$decisionWeights[$index];Original=$old.Value;Unfloored=$final.Raw;
        AfterTax=$afterTax.Value;Final=$final.Value;P5=$p5;P10=$p10;PresentFlows=$final.PresentFlows;
        TerminalNOPAT=$final.TerminalNOPAT;TerminalInvestment=$final.TerminalInvestment;TerminalNI=$final.TerminalNI;
        TerminalBorrowing=$final.TerminalBorrowing;TerminalOwner=$final.TerminalOwner;TerminalValue=$final.TerminalValue;
        TerminalPV=$final.TerminalPV;TailTaxPV=$final.TailTaxPV;R=$final.R;
        OpeningCash=$final.OpeningCash;OpeningTradeAndAccruals=$final.OpeningTradeAndAccruals;
        Minus100=(CalculateCase $case ($discountRate-[decimal]'.01') $true $true $false $false).Value;
        Plus100=(CalculateCase $case ($discountRate+[decimal]'.01') $true $true $false $false).Value;
        NoBorrow=(CalculateCase $case $discountRate $true $true $true $false).Value;
        Freeze=(CalculateCase $case $discountRate $true $true $false $true).Value}
})

$weightedOriginal=[decimal]0; $weightedTax=[decimal]0; $weightedFinal=[decimal]0; $weightedPrinted=[decimal]0
$mass=[decimal]0
foreach ($row in $checks) {
    $mass += $row.Probability
    $precision = [decimal]'.05'
    if ($row.Probability -lt [decimal]'.10') { $precision = [decimal]'.01' }
    if (($row.Probability % $precision) -ne 0) { throw 'Probability increment.' }
    $weightedOriginal+=$row.Probability*$row.Original
    $weightedTax+=$row.Probability*$row.AfterTax
    $weightedFinal+=$row.Probability*$row.Final
    $weightedPrinted+=$row.Probability*[decimal]::Round($row.Final,2)
}
if ($mass -ne [decimal]1 -or [decimal]::Round($weightedFinal,2) -ne [decimal]::Round($weightedPrinted,2)) {
    throw 'Probability sum or printed-weighted reconciliation failed.'
}
$checks | Format-Table ID,Probability,Original,AfterTax,Final,Minus100,Plus100,NoBorrow,Freeze -AutoSize
"r=$discountRate L=$leverage shares=$commonShares latestIC=$openingCapitalSeptember"
"weighted original=$weightedOriginal after tax=$weightedTax final=$weightedFinal printed=$weightedPrinted"
"Largest separate base schedule difference: $largestScheduleDifference"
if ($WriteOutputs) {
    $checks | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv')
    $finalCases.Rows | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-schedules.csv')
    $changeLog = foreach ($row in $checks | Where-Object ID -ne 'F') {
        [pscustomobject]@{Finding='F1';ID=$row.ID;Probability=$row.Probability;Before=$row.Original;After=$row.AfterTax}
        [pscustomobject]@{Finding='F2';ID=$row.ID;Probability=$row.Probability;Before=$row.AfterTax;After=$row.Final}
    }
    $changeLog | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-change-log.csv')
    $numericJson = @('[')
    for ($index=0; $index -lt $checks.Count; $index++) {
        $item = $checks[$index]
        $suffix = ''
        if ($index -lt $checks.Count-1) { $suffix=',' }
        $jsonName = ConvertTo-Json -InputObject $item.Name -Compress
        $probabilityText = $item.Probability.ToString('F2',[cultureinfo]::InvariantCulture)
        $valueText = $item.Final.ToString('F2',[cultureinfo]::InvariantCulture)
        $numericJson += ('  {"name": ' + $jsonName + ', "probability": ' + $probabilityText + ', "fair_value": ' + $valueText + '}' + $suffix)
    }
    $numericJson += ']'
    $parsed = (($numericJson -join [Environment]::NewLine) | ConvertFrom-Json)
    if ($parsed.Count -ne $checks.Count) { throw 'JSON count.' }
    for ($index=0; $index -lt $parsed.Count; $index++) {
        if (@($parsed[$index].PSObject.Properties).Count -ne 3) { throw 'JSON keys.' }
        if ($parsed[$index].name -cne $checks[$index].Name -or [decimal]$parsed[$index].probability -ne $checks[$index].Probability -or
            [decimal]$parsed[$index].fair_value -ne [decimal]::Round($checks[$index].Final,2)) { throw 'JSON values.' }
    }
    $numericJson | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-checked-outcomes.json') -Encoding UTF8
}
