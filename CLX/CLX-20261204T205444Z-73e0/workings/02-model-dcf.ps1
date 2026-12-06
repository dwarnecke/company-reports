param(
    [ValidateSet('Screen','Final','Detail')][string]$Mode = 'Final',
    [string]$Assumption,
    [decimal]$Value,
    [switch]$WriteSchedules
)

$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

function Get-DiscountFactor([decimal]$Rate, [int]$Periods) {
    $denominator = [decimal]1
    for ($period = 1; $period -le $Periods; $period++) {
        $denominator *= [decimal]1 + $Rate
    }
    [decimal]1 / $denominator
}

if ([decimal]100 * (Get-DiscountFactor ([decimal]'0.10') 2) -le [decimal]'82.64' -or
    [decimal]100 * (Get-DiscountFactor ([decimal]'0.10') 2) -ge [decimal]'82.65') {
    throw 'Known two-period discount check failed.'
}

function Get-Ramp([decimal]$Start, [decimal]$Middle, [decimal]$End, [int]$Year) {
    if ($Year -le 5) { return $Start + ($Middle - $Start) * [decimal]($Year - 1) / [decimal]4 }
    $Middle + ($End - $Middle) * [decimal]($Year - 5) / [decimal]5
}

function Get-BorrowingInterest([decimal]$OpeningDebt, [decimal]$NewRate, [int]$Year) {
    if ($Year -eq 1) { return $OpeningDebt * ($q1Interest * [decimal]4 / $latestDebt) }
    $remainingFixed = [decimal]0
    $fixedInterest = [decimal]0
    for ($bond = 0; $bond -lt $bondAmounts.Count; $bond++) {
        if ($bondEndPeriods[$bond] -ge $Year) {
            $remainingFixed += $bondAmounts[$bond]
            $fixedInterest += $bondAmounts[$bond] * $bondCoupons[$bond]
        }
    }
    $fixedInterest + ($OpeningDebt - $remainingFixed) * $NewRate
}

$discountRate = $treasury + $premium
$latestExcess = [math]::Max($latestCash - $minimumCash, [decimal]0)
$latestInvestedCapital = $latestDebt + $latestEquity + $declaredDividendLiability - $latestExcess
$debtShare = $latestDebt / $latestInvestedCapital
$otherOperatingNetAssets = $latestDebt + $latestEquity - $latestNwc - $latestCash -
    $latestPPE - $latestIntangibles - $latestLeasesNet
$volToFY28 = @{ R='0.007'; P='0.015'; J='0.028'; I='0.008' }

function Get-Opening([System.Collections.IDictionary]$Settings) {
    $fy27Sales = [decimal]0
    $fy27Q1Sales = [decimal]0
    $rawGross = [decimal]0
    foreach ($product in $products) {
        $fy27Sales += [decimal]$product.FY27 * ([decimal]1 + $Settings.FY27SalesShift)
        $fy27Q1Sales += [decimal]$product.Q1
        $rawGross += [decimal]$product.FY27 * ([decimal]1 + $Settings.FY27SalesShift) * [decimal]$product.P1Gross
    }
    $q2ResidualShare = $q2FY26 / ($q2FY26 + $h2FY26)
    $q2Sales = ($fy27Sales - $fy27Q1Sales) * $q2ResidualShare
    $fy27EBIT = $fy27Sales * ($Settings.FY27Gross - [decimal]'0.151' - [decimal]'0.100' - [decimal]'0.0165')
    $stubRevenue = $q2Sales * $stubFraction
    $stubEbit = (($fy27EBIT - $fy27Q1AdjustedEbit) * $q2ResidualShare - $fy27Q2Integration) * $stubFraction
    $stubDandA = ($fy27DA - [decimal]74) * $q2ResidualShare * $stubFraction
    $stubCapex = ($fy27Capex - [decimal]38) * $q2ResidualShare * $stubFraction
    $stubAmort = $fy27FiniteAmort / [decimal]4 * $stubFraction
    $stubInterest = $q1Interest * $stubFraction
    $stubCommon = ($stubEbit - $stubInterest) * ([decimal]1 - $fy27Tax) - $q2NciIncome * $stubFraction
    $dividend = $basicShares * $dividendPaid
    $cashAtDate = $latestCash + $stubCommon + $stubDandA - $stubCapex - $Settings.StubTradeCashUse - $dividend
    $excess = [math]::Max($cashAtDate - $Settings.OperatingCashFloor, [decimal]0)
    $operatingCash = $cashAtDate - $excess
    $ppe = $latestPPE + $stubCapex - ($stubDandA - $stubAmort)
    $intangibles = $latestIntangibles - $stubAmort
    # November payment settles the common dividend declared before Sept 30.
    # Exclude that payable from operating working capital and avoid a second
    # equity debit when the already-declared distribution is paid.
    $nwc = $latestNwc + $declaredDividendLiability + $Settings.StubTradeCashUse
    $openingCommon = $latestEquity - $latestNci + $stubCommon - $excess
    $capital = $operatingCash + $ppe + $intangibles + $nwc + $latestLeasesNet + $otherOperatingNetAssets
    if ([math]::Abs($capital - $latestDebt - $latestNci - $openingCommon) -gt [decimal]'0.000001') {
        throw 'Valuation-date operating balance sheet failed to balance.'
    }
    [pscustomobject]@{
        FY27 = $fy27Sales; FY27Q1 = $fy27Q1Sales; Q2 = $q2Sales; Q2Share = $q2ResidualShare
        StubSales = $stubRevenue; StubEbit = $stubEbit; StubInterest = $stubInterest
        StubCommon = $stubCommon; StubDA = $stubDandA; StubCapex = $stubCapex
        Dividend = $dividend; Cash = $operatingCash; Excess = $excess; PPE = $ppe
        Intangibles = $intangibles; Nwc = $nwc; Common = $openingCommon; Capital = $capital
        GrossCalibration = $Settings.FY27Gross - $rawGross / $fy27Sales
    }
}

function Get-Scenario($Case, [System.Collections.IDictionary]$Settings, [decimal]$Rate,
                      [bool]$WithoutBorrowing, [bool]$HoldRatios) {
    $id = $Case.ID
    if ($id -eq 'F') {
        $assets = $cappedRecovery.Current * $recoveryRates[0] + $cappedRecovery.PPE * $recoveryRates[1] +
            $cappedRecovery.IP * $recoveryRates[2] + $cappedRecovery.Other * $recoveryRates[3]
        $unfloored = ($assets - $cappedRecovery.Claims - $latestNci) / $shares * (Get-DiscountFactor $Rate 2)
        return [pscustomobject]@{ID=$id; Name=$Case.Name; Probability=[decimal]$Case.Prob; Value=[math]::Max($unfloored,[decimal]0);
            Unfloored=$unfloored; RecoveryAssets=$assets; Rows=@()}
    }
    $opening = Get-Opening $Settings
    $salesByProduct = [decimal[]]::new($products.Count)
    $unitIndex = [decimal[]]::new($products.Count)
    $priceIndex = [decimal[]]::new($products.Count)
    $rows = [System.Collections.Generic.List[object]]::new()
    $productRows = [System.Collections.Generic.List[object]]::new()
    $debt = $latestDebt
    $cash = $opening.Cash
    $nwc = $opening.Nwc
    $ppe = $opening.PPE
    $intangibles = $opening.Intangibles
    $commonEquity = $opening.Common
    $leaseNet = $latestLeasesNet
    $otherNet = $otherOperatingNetAssets
    $leaseBaseRatio = $latestLeasesNet / [decimal]7196
    $excessAtLatest = [math]::Max($latestCash - $Settings.OperatingCashFloor, [decimal]0)
    $activeDebtShare = $latestDebt / ($latestDebt + $latestEquity + $declaredDividendLiability - $excessAtLatest)
    if ($WithoutBorrowing) { $activeDebtShare = [decimal]0 }
    $lastSales = [decimal]0
    $pvFlow = [decimal]0
    $preFade = $null
    for ($year = 1; $year -le 10; $year++) {
        $segment = @{ H=[decimal]0; Hh=[decimal]0; Ls=[decimal]0; I=[decimal]0 }
        $gross = [decimal]0
        $sales = [decimal]0
        $p1FY27Tail = [decimal]0
        $p1FY28Head = [decimal]0
        $gojoSales = [decimal]0
        for ($index = 0; $index -lt $products.Count; $index++) {
            $product = $products[$index]
            $family = $product.Family
            $familyPosition = $familyIndex[$family]
            $price = [decimal]$product.Price
            $units = [decimal]$volToFY28[$family]
            if ($year -eq 1) {
                $fy27 = [decimal]$product.FY27 * ([decimal]1 + $Settings.FY27SalesShift)
                $tail = ($fy27 - [decimal]$product.Q1) * ([decimal]1 - $opening.Q2Share * $stubFraction)
                $head = $fy27 * ([decimal]1 + $units) * ([decimal]1 + $price) *
                    ([decimal]$product.Q1Weight + [decimal]$product.Q2Weight * $stubFraction)
                $lineRevenue = $tail + $head
                $unitIndex[$index] = [decimal]100
                $priceIndex[$index] = [decimal]100
                $p1FY27Tail += $tail
                $p1FY28Head += $head
            } else {
                $units = [decimal]$Case.Vol5[$familyPosition]
                if ($year -ge 6) { $units = [decimal]$Case.Vol10[$familyPosition] }
                if ($family -eq 'R') {
                    $units += ([decimal]$product.Weight - [decimal]'0.20') * [decimal]'0.025' + $Settings.RetailRepeatVolume
                    if ($id -in @('C','E')) {
                        $price -= [decimal]'0.006'
                        if ($year -le 5) { $units -= [decimal]$product.Weight * [decimal]'0.010' }
                    }
                    if ($id -eq 'B') { $price += [decimal]'0.0015' }
                }
                if ($family -eq 'J') {
                    $units += $Settings.MatchedRefillVolume * [decimal]$product.Weight
                    if ($id -in @('D','E')) {
                        $price -= [decimal]'0.010'
                        if ($year -le 5) { $units -= ([decimal]$product.Weight - [decimal]'0.50') * [decimal]'0.07' }
                    }
                }
                $growth = ([decimal]1 + $units) * ([decimal]1 + $price) - [decimal]1
                if ($year -ge 8) {
                    $blend = [decimal]($year - 7) / [decimal]4
                    $growth += ($Settings.TerminalGrowth - $growth) * $blend
                    $units = ([decimal]1 + $growth) / ([decimal]1 + $price) - [decimal]1
                }
                $lineRevenue = $salesByProduct[$index] * ([decimal]1 + $growth)
                $unitIndex[$index] *= [decimal]1 + $units
                $priceIndex[$index] *= [decimal]1 + $price
            }
            $salesByProduct[$index] = $lineRevenue
            $grossChange = Get-Ramp 0 ([decimal]$Case.GP5[$familyPosition]) ([decimal]$Case.GP10[$familyPosition]) $year
            $grossChange *= ([decimal]'0.95' + [decimal]$product.Weight * [decimal]'0.25')
            $channelShift = [decimal]0
            if ($family -eq 'R') { $channelShift = $Settings.RetainedRetailCost }
            if ($family -in @('P','J')) { $channelShift = $Settings.ProfessionalCost }
            $grossChange += $channelShift * [math]::Min([decimal]($year - 1) / [decimal]4, [decimal]1)
            # Current cost surprises partly normalize. Structural channel
            # economics are handled by the independently stressed cost drivers.
            $nearTermDeparture = $Settings.FY27Gross - [decimal]'0.417'
            $nearTermPersistence = Get-Ramp 1 ([decimal]'0.35') ([decimal]'0.20') $year
            $grossRate = [decimal]$product.P1Gross + $opening.GrossCalibration -
                $nearTermDeparture * ([decimal]1 - $nearTermPersistence) + $grossChange
            $segment[$product.Segment] += $lineRevenue
            $gross += $lineRevenue * $grossRate
            $sales += $lineRevenue
            if ($family -eq 'J') { $gojoSales += $lineRevenue }
            $productRows.Add([pscustomobject]@{ID=$id; Year=$year; Product=$product.Name; Segment=$product.Segment;
                Sales=$lineRevenue; NetPriceMix=$price; UnitsAndShare=$units; PriceIndex=$priceIndex[$index];
                UnitIndex=$unitIndex[$index]; GrossRate=$grossRate})
        }

        $grossPct = $gross / $sales
        $overheadShift = $Settings.SharedOverhead * [math]::Min([decimal]($year - 1) / [decimal]4, [decimal]1)
        $sgaRate = (Get-Ramp ([decimal]'0.151') ([decimal]$Case.Sga5) ([decimal]$Case.Sga10) $year) - $overheadShift
        $adRate = (Get-Ramp ([decimal]'0.100') ([decimal]$Case.Ad5) ([decimal]$Case.Ad10) $year) +
            $Settings.BrandSpendShift * [math]::Min([decimal]($year - 1) / [decimal]4, [decimal]1)
        $rdRate = Get-Ramp ([decimal]'0.0165') ([decimal]'0.017') ([decimal]'0.017') $year
        $sbcRate = Get-Ramp ([decimal]'0.0065') ([decimal]'0.0075') ([decimal]'0.0075') $year
        $capexRate = (Get-Ramp ([decimal]'0.032') ([decimal]$Case.Cap5) ([decimal]$Case.Cap10) $year) +
            $Settings.CapitalIntensity + $annualFinanceLeaseAssetReinvestment / $opening.FY27
        $daRate = Get-Ramp ([decimal]'0.037') ([decimal]'0.0335') ([decimal]'0.0315') $year
        $nwcRate = (Get-Ramp ([decimal]'0.011') ([decimal]$Case.Nwc5) ([decimal]$Case.Nwc10) $year) + $Settings.NwcRatio
        if ($year -eq 5) {
            $preFade = @{ Gross=$grossPct; Sga=$sgaRate; Ad=$adRate; Rd=$rdRate; Capex=$capexRate; DA=$daRate; Nwc=$nwcRate }
        }
        if ($HoldRatios -and $year -gt 5) {
            $grossPct = $preFade.Gross; $sgaRate = $preFade.Sga; $adRate = $preFade.Ad; $rdRate = $preFade.Rd
            $capexRate = $preFade.Capex; $daRate = $preFade.DA; $nwcRate = $preFade.Nwc
        }
        $integration = [decimal]0
        if ($year -eq 1) { $integration = $fy27RemainingIntegration - $fy27Q2Integration * $stubFraction }
        $cogs = $sales * ([decimal]1 - $grossPct)
        $sga = $sales * $sgaRate
        $ad = $sales * $adRate
        $rd = $sales * $rdRate
        $sbc = $sales * $sbcRate
        $ebit = $sales - $cogs - $sga - $ad - $rd - $integration
        $openingDebt = $debt
        $newRate = $Settings.RefinanceRate + [decimal]$Case.DebtSpread
        $interest = Get-BorrowingInterest $openingDebt $newRate $year
        $taxRate = $Settings.NormalTax
        $taxBenefit = [decimal]0
        if ($year -eq 1) { $taxRate = ($fy27Tax + $Settings.NormalTax) / [decimal]2 }
        if ($year -le 5) { $taxBenefit = $Settings.NearTermTaxBenefit }
        $pretax = $ebit - $interest
        $tax = [math]::Max($pretax * $taxRate - $taxBenefit, [decimal]0)
        $nciIncome = [decimal]14 * $sales / $opening.FY27
        $commonIncome = $pretax - $tax - $nciIncome
        $capex = $sales * $capexRate
        $dAndA = $sales * $daRate
        $intAmort = $fy27FiniteAmort
        if ($year -gt 6) { $intAmort -= [decimal]($year - 6) * [decimal]2 }
        $newCash = $Settings.OperatingCashFloor * $sales / $opening.FY27
        $newNwc = $sales * $nwcRate
        # Lease cost stays in operating earnings. Hold the matching net
        # operating ROU/lease position constant after the opening balance.
        $wcInvestment = ($newNwc + $newCash) - ($nwc + $cash)
        $otherInvestment = [decimal]0
        $netInvestment = $capex - $dAndA + $wcInvestment + $otherInvestment
        $netBorrowing = $activeDebtShare * $netInvestment
        $ownerCash = $commonIncome - $netInvestment + $netBorrowing
        $discountFactor = Get-DiscountFactor $Rate $year
        $pv = $ownerCash * $discountFactor
        $pvFlow += $pv
        $cash = $newCash
        $nwc = $newNwc
        $ppe += $capex - ($dAndA - $intAmort)
        $intangibles -= $intAmort
        $debt += $netBorrowing
        $commonEquity += $commonIncome - $ownerCash
        $investedCapital = $cash + $nwc + $ppe + $intangibles + $leaseNet + $otherNet
        $balanceDifference = $investedCapital - $debt - $commonEquity - $latestNci
        if ([math]::Abs($balanceDifference) -gt [decimal]'0.000001') {
            throw "Operating balance sheet failed to balance in $id/$year."
        }
        $annualGrowth = $null
        if ($year -gt 1) { $annualGrowth = $sales / $lastSales - [decimal]1 }
        $lastSales = $sales
        $rows.Add([pscustomobject]@{
            ID=$id; Year=$year; HealthWellness=$segment.H; Household=$segment.Hh; Lifestyle=$segment.Ls; International=$segment.I
            Sales=$sales; Gojo=$gojoSales; Growth=$annualGrowth; COGS=$cogs; GrossRate=$grossPct
            SGA=$sga; Advertising=$ad; RD=$rd; SBC=$sbc; Integration=$integration; EBIT=$ebit; Margin=$ebit/$sales
            OpeningDebt=$openingDebt; Interest=$interest; Tax=$tax; IncomeNCI=$nciIncome; NetIncome=$commonIncome
            DA=$dAndA; Capex=$capex; WCInvestment=$wcInvestment; OtherInvestment=$otherInvestment; NetInvestment=$netInvestment
            Borrowing=$netBorrowing; OwnerCash=$ownerCash; DiscountFactor=$discountFactor; PV=$pv
            Cash=$cash; TradeWC=$nwc; PPE=$ppe; Intangibles=$intangibles; LeaseAndOtherNet=$leaseNet+$otherNet
            InvestedCapital=$investedCapital; Debt=$debt; NCI=$latestNci; CommonEquity=$commonEquity; BalanceDiff=$balanceDifference
            FY27Tail=$p1FY27Tail; FY28Head=$p1FY28Head; TaxBenefit=$taxBenefit; CapexRate=$capexRate; DARate=$daRate; WCRate=$nwcRate
        })
    }
    $last = $rows[9]
    $g = $Settings.TerminalGrowth
    if ($g -ge $Rate) { throw 'Terminal growth must be below cost of equity.' }
    $return = $Rate
    if ($Case.Moat) { $return = $Settings.TerminalReturn }
    $terminalSales = $last.Sales * ([decimal]1 + $g)
    $terminalEbit = $last.Margin * $terminalSales
    $terminalInterest = Get-BorrowingInterest $last.Debt $newRate 11
    $terminalNci = $last.IncomeNCI * ([decimal]1 + $g)
    $terminalIncome = ($terminalEbit - $terminalInterest) * ([decimal]1 - $Settings.NormalTax) - $terminalNci
    $terminalNopat = $terminalEbit * ([decimal]1 - $Settings.NormalTax)
    $terminalInvestment = $g / $return * $terminalNopat
    $terminalBorrowing = $activeDebtShare * $terminalInvestment
    $terminalCash = $terminalIncome - $terminalInvestment + $terminalBorrowing
    $tv = $terminalCash / ($Rate - $g)
    $pvTerminal = $tv * (Get-DiscountFactor $Rate 10)
    $unfloored = ($pvFlow + $pvTerminal + $opening.Excess) / $shares
    [pscustomobject]@{
        ID=$id; Name=$Case.Name; Probability=[decimal]$Case.Prob; Value=[math]::Max($unfloored,[decimal]0); Unfloored=$unfloored
        PVExplicit=$pvFlow; PVTerminal=$pvTerminal; TerminalSales=$terminalSales; TerminalEBIT=$terminalEbit
        TerminalNOPAT=$terminalNopat; TerminalInterest=$terminalInterest; TerminalNI=$terminalIncome
        TerminalInvestment=$terminalInvestment; TerminalBorrowing=$terminalBorrowing; TerminalCash=$terminalCash
        TerminalValue=$tv; R=$return; ReinvestmentShare=$g/$return; Open=$opening; Rows=$rows; Products=$productRows
    }
}

function Get-Book([System.Collections.IDictionary]$Settings, [decimal]$Rate, [bool]$NoDebt=$false, [bool]$Hold=$false) {
    $results = @(foreach ($case in $cases) { Get-Scenario $case $Settings $Rate $NoDebt $Hold })
    $weighted = [decimal]0
    $probability = [decimal]0
    foreach ($result in $results) {
        $weighted += $result.Value * $result.Probability
        $probability += $result.Probability
    }
    if ($probability -ne [decimal]1) { throw 'The scenario probabilities must add to one.' }
    [pscustomobject]@{ Results=$results; Weighted=$weighted }
}

if ($Assumption) {
    if (-not $base.Contains($Assumption)) { throw "Unknown assumption: $Assumption" }
    $base[$Assumption] = $Value
}

# Incremental evidence changes take effect only after the original screening.
$initial = [ordered]@{}
foreach ($key in $base.Keys) { $initial[$key] = $base[$key] }
$changesFile = Join-Path $PSScriptRoot '02-model-evidence-changes.ps1'
if ($Mode -ne 'Screen' -and (Test-Path -LiteralPath $changesFile)) {
    . $changesFile
}
if ($Assumption) { $base[$Assumption] = $Value }

function Get-Screens([System.Collections.IDictionary]$Settings) {
    $screen = @(foreach ($name in $ranges.Keys) {
        $low = [ordered]@{}
        $high = [ordered]@{}
        foreach ($key in $Settings.Keys) { $low[$key]=$Settings[$key]; $high[$key]=$Settings[$key] }
        $low[$name] = [decimal]$ranges[$name][0]
        $high[$name] = [decimal]$ranges[$name][1]
        $lowValue = (Get-Book $low $discountRate).Weighted
        $highValue = (Get-Book $high $discountRate).Weighted
        [pscustomobject]@{Driver=$name; Base=$Settings[$name]; Low=$low[$name]; High=$high[$name];
            LowValue=$lowValue; HighValue=$highValue; Span=[math]::Abs($highValue - $lowValue)}
    })
    $screen | Sort-Object Span -Descending
}

$book = Get-Book $base $discountRate
$opening = $book.Results[0].Open
"Rate=$discountRate DebtShare=$debtShare LatestInvestedCapital=$latestInvestedCapital Shares=$shares Excess=$($opening.Excess) Weighted=$($book.Weighted)"
$opening | Format-List | Out-String
if ($Mode -eq 'Screen') {
    Get-Screens $base | Format-Table Driver,Base,Low,High,@{n='Low value';e={[decimal]::Round($_.LowValue,2)}},
        @{n='High value';e={[decimal]::Round($_.HighValue,2)}},@{n='Span';e={[decimal]::Round($_.Span,2)}} -AutoSize
    return
}

$minus = Get-Book $base ($discountRate - [decimal]'0.01')
$plus = Get-Book $base ($discountRate + [decimal]'0.01')
$noDebt = Get-Book $base $discountRate $true
$hold = Get-Book $base $discountRate $false $true
$summaries = @(for ($index = 0; $index -lt $book.Results.Count; $index++) {
    $result = $book.Results[$index]
    $row5 = $null
    $row10 = $null
    if ($result.Rows.Count -gt 0) {
        $row5 = $result.Rows[4]
        $row10 = $result.Rows[9]
        $targets = $retailTargets[$result.ID]
        if ([math]::Abs($row5.Sales / ([decimal]1000 * [decimal]$targets[0]) - 1) -gt [decimal]'0.25' -or
            [math]::Abs($row10.Sales / ([decimal]1000 * [decimal]$targets[1]) - 1) -gt [decimal]'0.25') {
            throw "Revenue sizing reconciliation exceeded tolerance in $($result.ID)."
        }
        if ([math]::Abs($row10.Growth - $base.TerminalGrowth) -gt [decimal]'0.02') {
            throw "Final-period growth is outside terminal convergence tolerance in $($result.ID)."
        }
    }
    [pscustomobject]@{
        ID=$result.ID; Name=$result.Name; Probability=$result.Probability; Value=$result.Value; Unfloored=$result.Unfloored
        Minus100=$minus.Results[$index].Value; Plus100=$plus.Results[$index].Value
        NoBorrow=$noDebt.Results[$index].Value; HoldRatios=$hold.Results[$index].Value
        PVExplicit=$result.PVExplicit; PVTerminal=$result.PVTerminal
        TerminalSales=$result.TerminalSales; TerminalEBIT=$result.TerminalEBIT; TerminalNOPAT=$result.TerminalNOPAT
        TerminalInterest=$result.TerminalInterest; TerminalNI=$result.TerminalNI; TerminalInvestment=$result.TerminalInvestment
        TerminalBorrowing=$result.TerminalBorrowing; TerminalCash=$result.TerminalCash; TerminalValue=$result.TerminalValue
        R=$result.R; ReinvestmentShare=$result.ReinvestmentShare
        P5Sales=$row5.Sales; P10Sales=$row10.Sales; P10Margin=$row10.Margin; P10Growth=$row10.Growth
        P10CapexRate=$row10.CapexRate; P10DARate=$row10.DARate; P10TradeWCRate=$row10.WCRate
    }
})
$summaries | Format-Table ID,Probability,@{n='Value';e={[decimal]::Round($_.Value,2)}},
    @{n='Unfloored';e={[decimal]::Round($_.Unfloored,2)}},
    @{n='r-100';e={[decimal]::Round($_.Minus100,2)}},@{n='r+100';e={[decimal]::Round($_.Plus100,2)}},
    @{n='No borrow';e={[decimal]::Round($_.NoBorrow,2)}},@{n='Hold P5';e={[decimal]::Round($_.HoldRatios,2)}} -AutoSize
"Weighted sensitivities: $($minus.Weighted) | $($plus.Weighted) | $($noDebt.Weighted) | $($hold.Weighted)"

if ($Mode -eq 'Detail' -or $WriteSchedules) {
    $allRows = @($book.Results | ForEach-Object { $_.Rows })
    $allProducts = @($book.Results | Where-Object ID -ne 'F' | ForEach-Object { $_.Products })
    $priorBook = Get-Book $initial $discountRate
    $screenRows = @(Get-Screens $initial)
    $before = @(foreach ($result in $priorBook.Results) {
        [pscustomobject]@{ ID=$result.ID; Value=$result.Value; Weighted=$priorBook.Weighted }
    })
    "Before incremental research: $($priorBook.Weighted)"
    $before | Format-Table -AutoSize
    $screenRows | Select-Object -First 5 | Format-Table -AutoSize
    if ($WriteSchedules) {
        $allRows | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.csv')
        $allProducts | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-product-schedules.csv')
        $summaries | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv')
        $screenRows | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-screen.csv')
        $opening | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-opening.csv')
        $before | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-before-evidence.csv')
    }
}

