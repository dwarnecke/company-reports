param([switch]$WriteSchedules, [switch]$Screen)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

function Get-Curve($anchors, [int]$year) {
    if ($year -le $anchors[0][0]) { return ,([decimal[]]$anchors[0]) }
    for ($i = 1; $i -lt $anchors.Count; $i++) {
        if ($year -le $anchors[$i][0]) {
            $before = [decimal[]]$anchors[$i - 1]
            $after = [decimal[]]$anchors[$i]
            $progress = ([decimal]$year - $before[0]) / ($after[0] - $before[0])
            $row = [decimal[]]::new($before.Count)
            $row[0] = $year
            for ($j = 1; $j -lt $row.Count; $j++) { $row[$j] = $before[$j] + $progress * ($after[$j] - $before[$j]) }
            return ,$row
        }
    }
    throw "Missing driver inputs for period $year"
}

function Get-Setting($changes, [string]$name, [decimal]$default = 0) {
    if ($changes.ContainsKey($name)) { return [decimal]$changes[$name] }
    $default
}

function Get-GeoUnits([string]$activity, [int]$year) {
    $progress = [decimal]([Math]::Min(10,$year) - 1) / [decimal]9
    for ($k = 0; $k -lt 4; $k++) {
        $GeoFirst[$activity][$k] + $progress * ($GeoLater[$activity][$k] - $GeoFirst[$activity][$k])
    }
}

function Get-YieldWeights([decimal[]]$shares, [decimal[]]$relativeYield) {
    $total = [decimal]0
    for ($k = 0; $k -lt 4; $k++) { $total += $shares[$k] * $relativeYield[$k] }
    for ($k = 0; $k -lt 4; $k++) { $relativeYield[$k] / $total }
}

function Get-OperatingForecast($case, [int]$year, [decimal]$openingGross, $changes) {
    $v = Get-Curve $Volumes[$case.ID] $year
    $p = Get-Curve $Prices[$case.ID] $year
    $c = Get-Curve $Costs[$case.ID] $year
    $t = Get-Curve $Capital[$case.ID] $year
    $build = [decimal]([Math]::Min($year,5)) / [decimal]5
    $v[1] *= 1 + (Get-Setting $changes 'Buyers') * $build
    $v[4] *= 1 + (Get-Setting $changes 'PayVolume') * $build
    $v[5] *= 1 + (Get-Setting $changes 'CreditBalance') * $build
    $v[6] += (Get-Setting $changes 'CreditYield') * $build
    $p[1] += (Get-Setting $changes 'FirstPartyMix') * $build
    $p[2] += (Get-Setting $changes 'CommerceFee') * $build
    $p[3] += (Get-Setting $changes 'AdsYield') * $build
    $p[4] += (Get-Setting $changes 'ShippingYield') * $build
    $p[6] += (Get-Setting $changes 'PaymentYield') * $build
    $c[2] += (Get-Setting $changes 'Parcel') * $build
    $c[5] += (Get-Setting $changes 'PaymentCost') * $build
    $c[7] += (Get-Setting $changes 'CreditLoss') * $build
    $t[1] += (Get-Setting $changes 'Central') * $build
    $t[2] += (Get-Setting $changes 'DA') * $build
    $t[3] += (Get-Setting $changes 'Capex') * $build
    $t[4] += (Get-Setting $changes 'CoreWC') * $build
    $t[6] += (Get-Setting $changes 'TiedFunding') * $build
    $commerceByGeo = @(Get-GeoUnits 'Commerce' $year)
    $paymentsByGeo = @(Get-GeoUnits 'Payments' $year)
    $creditByGeo = @(Get-GeoUnits 'Credit' $year)
    $itemPrices = @(Get-YieldWeights $commerceByGeo $GeoItemPrice)
    $gmvShares = @(for ($k=0; $k -lt 4; $k++) { $commerceByGeo[$k] * $itemPrices[$k] })
    $commerceYield = @(Get-YieldWeights $gmvShares $GeoServiceYield)
    $paymentYield = @(Get-YieldWeights $paymentsByGeo $GeoPaymentYield)
    $creditYield = @(Get-YieldWeights $creditByGeo $GeoCreditYield)
    $creditLossWeight = @(Get-YieldWeights $creditByGeo $CreditLossWeights)
    $retail = $fees = $advertising = $shipping = $subscriptions = $pay = $credit = [decimal]0
    $items = $gmv = $tpv = $merchandise = $parcel = $direct = $promos = $digitalLevy = [decimal]0
    $averageGross = ($openingGross + $v[5]) / 2
    $levyFraction = [decimal]1
    $levyRetention = Get-Setting $changes 'CideRetained' $CideRetainedShare
    $calendarCreditAverage = ($openingGross + $v[5]) / 2
    if ($year -eq 1) {
        $calendarEndingCredit = $v[5] + ($v[5] - $DecimalOpenGross) * [decimal]16 / [decimal]365
        $calendarCreditAverage = ($DecemberCreditFY26 + $calendarEndingCredit) / 2
        $levyFraction = $CideFirstYearFraction
    }
    $geos = for ($k = 0; $k -lt 4; $k++) {
        $localBuyers = $v[1] * $commerceByGeo[$k]
        $localItems = $localBuyers * $v[2] / 1000
        $price = $v[3] * $itemPrices[$k]
        $localGMV = $localItems * $price
        $localTPV = $v[4] * $paymentsByGeo[$k]
        $localRetail = $localGMV * $p[1]
        $localFees = ($localGMV - $localRetail) * $p[2] * $commerceYield[$k]
        $localAds = $localGMV * $p[3] * $commerceYield[$k]
        $localShipping = $localGMV * $p[4] * $commerceYield[$k]
        $localOther = $localGMV * $p[5] * $commerceYield[$k]
        $localPay = $localTPV * $p[6] * $paymentYield[$k]
        $localCredit = $calendarCreditAverage * $creditByGeo[$k] * $v[6] * $creditYield[$k]
        if ($year -eq 1) {
            $fy27GMV = $localGMV
            $localGMV = $fy27GMV * (1 - $DecemberStub * $FY27Q4Weight[0]) + ($Q4Forecast[0] / $CommerceQ4GMVRatio) * $DecemberStub * $gmvShares[$k]
            $localItems = $localGMV / $price
            $scale = $localGMV / ($localBuyers * $v[2] / 1000 * $price)
            $localRetail *= $scale
            $localFees *= $scale
            $localAds *= $scale
            $localShipping *= $scale
            $localOther *= $scale
            $localTPV = $localTPV * (1 - $DecemberStub * $FY27Q4Weight[1]) + $Q4Forecast[1] / $PaymentsQ4TPVRatio * $DecemberStub * $paymentsByGeo[$k]
            $localPay = $localTPV * $p[6] * $paymentYield[$k]
            $localCredit = $localCredit * (1 - $DecemberStub * $FY27Q4Weight[2]) + $Q4Forecast[2] * $DecemberStub * $creditByGeo[$k]
        }
        $localCommerce = $localRetail + $localFees + $localAds + $localShipping + $localOther
        $localMerchandise = $localRetail * $c[1]
        # At a given basket mix, shipping cost is per parcel. Consolidated parcel observations are unavailable.
        $parcelCost = $price * $c[2] / $ParcelsPerItem
        $localParcel = $localItems * $ParcelsPerItem * $parcelCost
        $localDirect = $localCommerce * $c[3]
        $localPromos = $localCommerce * $c[4]
        $localLevy = [decimal]0
        if ($k -eq 0) { $localLevy = ($localFees + $localAds) * $CideLevyRate * $levyRetention * $levyFraction }
        $localFunding = $averageGross * $c[6] * $creditByGeo[$k]
        $localLoss = $averageGross * $c[7] * $creditByGeo[$k] * $creditLossWeight[$k]
        $localDirectProfit = $localCommerce + $localPay + $localCredit - $localMerchandise - $localParcel - $localDirect - $localPromos - $localLevy - $localPay * $c[5] - $localFunding - $localLoss - $localCredit * $c[8]
        $items += $localItems
        $gmv += $localGMV
        $tpv += $localTPV
        $retail += $localRetail
        $fees += $localFees
        $advertising += $localAds
        $shipping += $localShipping
        $subscriptions += $localOther
        $pay += $localPay
        $credit += $localCredit
        $merchandise += $localMerchandise
        $parcel += $localParcel
        $direct += $localDirect
        $promos += $localPromos
        $digitalLevy += $localLevy
        [pscustomobject]@{ Geography=$GeoNames[$k]; Buyers=$localBuyers; Items=$localItems; ItemPrice=$price; GMV=$localGMV; Commerce=$localCommerce; AcquiringTPV=$localTPV; Payments=$localPay; GrossLoans=$v[5]*$creditByGeo[$k]; Credit=$localCredit; Revenue=$localCommerce+$localPay+$localCredit; Merchandise=$localMerchandise; Parcel=$localParcel; DirectCommerce=$localDirect; Marketing=$localPromos; CIDE=$localLevy; PaymentCost=$localPay*$c[5]; CreditFunding=$localFunding; CreditLoss=$localLoss; CreditServicing=$localCredit*$c[8]; ContributionBeforeCentralAndDA=$localDirectProfit }
    }
    $commerce = $retail + $fees + $advertising + $shipping + $subscriptions
    $revenue = $commerce + $pay + $credit
    $payCost = $pay * $c[5]
    $creditFunding = $averageGross * $c[6]
    $creditLoss = $averageGross * $c[7]
    $creditService = $credit * $c[8]
    $central = $revenue * $t[1]
    $da = $revenue * $t[2]
    $ebit = $revenue - $merchandise - $parcel - $direct - $promos - $digitalLevy - $payCost - $creditFunding - $creditLoss - $creditService - $central - $da
    [pscustomobject]@{
        Geos=$geos; Buyers=$v[1]; Items=$items; GMV=$gmv; Commerce=$commerce; Retail=$retail; Fees=$fees; Ads=$advertising; Shipping=$shipping; Subscriptions=$subscriptions
        TPV=$tpv; Payments=$pay; Gross=$v[5]; AverageGross=$averageGross; Credit=$credit; Revenue=$revenue; Merchandise=$merchandise; Parcel=$parcel; Direct=$direct; Promos=$promos
        PaymentCost=$payCost; CreditFunding=$creditFunding; CreditLoss=$creditLoss; CreditService=$creditService; CIDE=$digitalLevy; Central=$central; SBC=$revenue*([decimal]0.001/[decimal]38.523); DandA=$da; EBIT=$ebit
        DandARatio=$t[2]; CapexRatio=$t[3]; WCRatio=$t[4]; AllowanceRatio=$t[5]; FundingRatio=$t[6]; LiquidityRatio=$t[7]
    }
}

function Get-AOTotal($balance) {
    [decimal]($balance.Liquid + $balance.SettlementA + $balance.NetCredit + $balance.CoreA + $balance.Fixed + $balance.LeaseA + $balance.StaticA)
}
function Get-OLTotal($balance) {
    [decimal]($balance.SettlementL + $balance.TiedFunding + $balance.CoreL + $balance.LeaseL + $balance.StaticL)
}
function Get-OpeningBalance {
    $b = [ordered]@{
        Liquid=$SeptemberLiquidAssets; SettlementA=$SeptemberSettlementAssets; SettlementL=$SeptemberSettlementLiab
        Gross=$SeptemberGrossCredit; NetCredit=$SeptemberNetCredit; TiedFunding=$SeptemberTiedFunding
        CoreA=$SeptemberCoreAssets; CoreL=$SeptemberCoreLiab; Fixed=$SeptemberFixedAssets
        LeaseA=$SeptemberLeaseAsset; LeaseL=$SeptemberLeaseLiab; StaticA=$SeptemberStaticAsset; StaticL=$SeptemberStaticLiab
        Debt=$SeptemberDebt-$SeptemberTiedFunding; Equity=$SeptemberEquity-$ExcessCash
    }
    if ((Get-AOTotal $b) - (Get-OLTotal $b) - $b.Debt - $b.Equity -ne 0) { throw 'The September balance does not balance.' }
    $volumeDelta = ($DecemberAcquiringRunRate - $SeptemberAcquiringRunRate) * $QuarterBridgeFraction
    $runRateDelta = ($DecemberRevenueRunRate - $SeptemberRevenueRunRate) * $QuarterBridgeFraction
    $creditDelta = ($DecemberCreditFY26 - $SeptemberGrossCredit) * $QuarterBridgeFraction
    $b.Liquid += $runRateDelta * .016
    $b.SettlementA += $SeptemberSettlementAssets * $volumeDelta / $SeptemberAcquiringRunRate
    $b.SettlementL = $b.SettlementA - ($SeptemberSettlementAssets - $SeptemberSettlementLiab + $SettlementReinvestmentRate * $volumeDelta)
    $b.Gross += $creditDelta
    $b.NetCredit += $creditDelta * .73
    $b.TiedFunding += $creditDelta * .415
    $b.CoreA += $SeptemberCoreAssets * $runRateDelta / $SeptemberRevenueRunRate
    $b.CoreL = $b.CoreA - ($SeptemberCoreAssets - $SeptemberCoreLiab + .026 * $runRateDelta)
    $b.Fixed += ($DecemberCashCapex - $DecemberDA) * $QuarterBridgeFraction
    $b.Equity = (Get-AOTotal $b) - (Get-OLTotal $b) - $b.Debt
    $b
}

function Invoke-Case($case, [decimal]$discount, $changes, [bool]$noBorrow, [bool]$holdRatios) {
    $b = Get-OpeningBalance
    $start = $b
    $g = Get-Setting $changes 'Growth' $Growth
    $taxRate = Get-Setting $changes 'Tax' $BaseTax
    $interestRate = Get-Setting $changes 'DebtRate' $CorporateRate
    $assetAddition = Get-Setting $changes 'Cash' $ExcessCash
    $newBorrowingRatio = $DebtShare
    if ($noBorrow) { $newBorrowingRatio = [decimal]0 }
    $return = $discount
    if ($case.Moat) { $return = Get-Setting $changes 'Return' $ReplacementReturn }
    $priorRevenue = [decimal]($FY26NineMonths[0] + $FY26NineMonths[1] + $FY26NineMonths[2] + $Q4Forecast[0] + $Q4Forecast[1] + $Q4Forecast[2])
    $priorTPV = [decimal]($SeptemberAcquiringRunRate + ($DecemberAcquiringRunRate - $SeptemberAcquiringRunRate) * $QuarterBridgeFraction)
    $priorCommerce = [decimal]($FY26NineMonths[0] + $Q4Forecast[0])
    $factor = [decimal]1
    $pv = [decimal]0
    $preFade = $null
    $rows = for ($year = 1; $year -le $case.Years; $year++) {
        $o = Get-OperatingForecast $case $year $b.Gross $changes
        $margin = $o.EBIT / $o.Revenue
        $capexRatio = $o.CapexRatio
        $daRatio = $o.DandARatio
        $wcRatio = $o.WCRatio
        if ($year -eq $case.Freeze) { $preFade = @($margin,$capexRatio,$daRatio,$wcRatio) }
        if ($holdRatios -and $year -gt $case.Freeze) {
            $margin, $capexRatio, $daRatio, $wcRatio = $preFade
        }
        $ebit = $o.Revenue * $margin
        $depreciation = $o.Revenue * $daRatio
        $capex = $o.Revenue * $capexRatio
        $interest = $b.Debt * $interestRate
        $fx = $o.Revenue * $FXExpense
        $pretax = $ebit - $interest - $fx
        $relief = [decimal]0
        if ($year -le $TaxBenefit.Count) { $relief = $TaxBenefit[$year - 1] }
        $tax = [Math]::Max([decimal]0, $pretax * $taxRate - $relief)
        $netIncome = $pretax - $tax
        $workingCapital = ($o.Revenue - $priorRevenue) * $wcRatio
        $liquidityInvestment = ($o.Revenue - $priorRevenue) * $o.LiquidityRatio
        $settlementInvestment = ($o.TPV - $priorTPV) * $SettlementReinvestmentRate
        $endingNetCredit = $o.Gross * (1 - $o.AllowanceRatio)
        $endingTiedFunding = $o.Gross * $o.FundingRatio
        $creditInvestment = $endingNetCredit - $endingTiedFunding - ($b.NetCredit - $b.TiedFunding)
        $other = $liquidityInvestment + $settlementInvestment + $creditInvestment
        $netInvestment = $capex - $depreciation + $workingCapital + $other
        $newDebt = $netInvestment * $newBorrowingRatio
        $ownerCash = $netIncome - $netInvestment + $newDebt
        $settlementChange = $b.SettlementA * ($o.TPV - $priorTPV) / $priorTPV
        $leaseChange = $b.LeaseA * ($o.Commerce - $priorCommerce) / $priorCommerce
        $coreAssetChange = $b.CoreA * ($o.Revenue - $priorRevenue) / $priorRevenue
        $next = [ordered]@{
            Liquid=$b.Liquid+$liquidityInvestment; SettlementA=$b.SettlementA+$settlementChange; SettlementL=$b.SettlementL+$settlementChange-$settlementInvestment
            Gross=$o.Gross; NetCredit=$endingNetCredit; TiedFunding=$endingTiedFunding
            CoreA=$b.CoreA+$coreAssetChange; CoreL=$b.CoreL+$coreAssetChange-$workingCapital; Fixed=$b.Fixed+$capex-$depreciation
            LeaseA=$b.LeaseA+$leaseChange; LeaseL=$b.LeaseL+$leaseChange; StaticA=$b.StaticA; StaticL=$b.StaticL
            Debt=$b.Debt+$newDebt; Equity=$b.Equity+$netIncome-$ownerCash
        }
        $assets = Get-AOTotal $next
        $opLiab = Get-OLTotal $next
        $check = $assets - $opLiab - $next.Debt - $next.Equity
        if ([Math]::Abs($check) -gt [decimal]0.0000001) { throw "Balance sheet failure in $($case.ID) at year $year" }
        $factor *= 1 + $discount
        $presentCash = $ownerCash / $factor
        $pv += $presentCash
        [pscustomobject]@{
            ID=$case.ID; Year=$year; Revenue=$o.Revenue; Growth=$o.Revenue/$priorRevenue-1; Commerce=$o.Commerce; Payments=$o.Payments; Credit=$o.Credit
            GMV=$o.GMV; Items=$o.Items; Buyers=$o.Buyers; TPV=$o.TPV; GrossLoans=$o.Gross; Allowance=$o.Gross-$endingNetCredit; TiedFunding=$endingTiedFunding
            Brazil=$o.Geos[0].Revenue; Mexico=$o.Geos[1].Revenue; Argentina=$o.Geos[2].Revenue; OtherGeo=$o.Geos[3].Revenue
            Retail=$o.Retail; Fees=$o.Fees; Ads=$o.Ads; Shipping=$o.Shipping; Subs=$o.Subscriptions; Merchandise=$o.Merchandise; Parcel=$o.Parcel; Direct=$o.Direct; Promos=$o.Promos
            PaymentCost=$o.PaymentCost; CreditFunding=$o.CreditFunding; CreditLoss=$o.CreditLoss; CreditService=$o.CreditService; CIDE=$o.CIDE; Central=$o.Central; SBC=$o.SBC
            EBIT=$ebit; Margin=$margin; Interest=$interest; FX=$fx; Pretax=$pretax; Tax=$tax; NI=$netIncome; DandA=$depreciation; Capex=$capex; WC=$workingCapital
            CreditInvestment=$creditInvestment; LiquidityInvestment=$liquidityInvestment; SettlementInvestment=$settlementInvestment; Other=$other; NetInvestment=$netInvestment
            Borrow=$newDebt; OwnerCash=$ownerCash; Assets=$assets; OpLiab=$opLiab; Debt=$next.Debt; Equity=$next.Equity; Check=$check; PVCash=$presentCash
            NIMAL=($o.Credit-$o.CreditFunding-$o.CreditLoss)/$o.AverageGross; Geos=$o.Geos; Balance=$next
        }
        $b = $next
        $priorRevenue = $o.Revenue
        $priorTPV = $o.TPV
        $priorCommerce = $o.Commerce
    }
    $last = $rows[-1]
    $terminalRevenue = $last.Revenue * (1 + $g)
    $terminalEBIT = $terminalRevenue * $last.Margin
    $terminalInterest = $last.Debt * $interestRate
    $terminalPretax = $terminalEBIT - $terminalInterest - $terminalRevenue * $FXExpense
    $terminalTax = [Math]::Max([decimal]0, $terminalPretax * $taxRate)
    $terminalNetIncome = $terminalPretax - $terminalTax
    $nopat = $terminalEBIT * (1 - $taxRate)
    $terminalInvestment = $g / $return * $nopat
    $terminalNewDebt = $terminalInvestment * $newBorrowingRatio
    $terminalCash = $terminalNetIncome - $terminalInvestment + $terminalNewDebt
    $terminalValue = $terminalCash / ($discount - $g)
    $pvTerminal = $terminalValue / $factor
    $unfloored = ($pv + $pvTerminal + $assetAddition) * 1000 / $Shares
    [pscustomobject]@{
        ID=$case.ID; Rows=$rows; P=$case.P; Opening=$start; R=$return; G=$g; LastMargin=$last.Margin; P5=$rows[4].Revenue; P10=$rows[9].Revenue
        TerminalRevenue=$terminalRevenue; TerminalEBIT=$terminalEBIT; TerminalInterest=$terminalInterest; TerminalTax=$terminalTax; TerminalNI=$terminalNetIncome
        NOPAT=$nopat; TerminalInvestment=$terminalInvestment; TerminalNewDebt=$terminalNewDebt; TerminalCash=$terminalCash; TerminalValue=$terminalValue
        PVExplicit=$pv; PVTerminal=$pvTerminal; Excess=$assetAddition; Unfloored=$unfloored; Value=[Math]::Max([decimal]0,$unfloored)
    }
}

function Get-DefaultCase([decimal]$discount) {
    $realized = [decimal]0
    foreach ($asset in $RecoveryAssets) { $realized += [decimal]$asset[0] * [decimal]$asset[1] }
    $residual = $realized - $DistressCost - $AllowedClaims
    $unfloored = ($residual / (1 + $discount)) * 1000 / $Shares
    [pscustomobject]@{ ID='E'; P=$DefaultProbability; Realized=$realized; Costs=$DistressCost; Claims=$AllowedClaims; Residual=$residual; Unfloored=$unfloored; Value=[Math]::Max([decimal]0,$unfloored) }
}

function Get-Weighted($results) {
    $weighted = [decimal]0
    foreach ($outcome in $results) { $weighted += $outcome.Value * $outcome.P }
    $weighted
}

if (([decimal]121 / ((1 + [decimal]0.10) * (1 + [decimal]0.10))) -ne 100) { throw 'Known present-value check failed.' }
$DecimalOpenGross = (Get-OpeningBalance).Gross
$r = $Treasury + $ERP
$base = @(foreach ($case in $Cases) { Invoke-Case $case $r $FinalAdjustments $false $false })
$failure = Get-DefaultCase $r
$probability = $failure.P
foreach ($case in $base) { $probability += $case.P }
if ($probability -ne 1) { throw 'Probabilities must sum to one.' }

"Rate {0:P2} | Debt share {1:P4} | Excess {2:N3} | Opening debt {3:N3} | Opening operating invested capital {4:N3}" -f $r,$DebtShare,$ExcessCash,$base[0].Opening.Debt,((Get-AOTotal $base[0].Opening) - (Get-OLTotal $base[0].Opening))
"ID | P5 revenue | P10 revenue | Last growth | Last EBIT margin | PV explicit | PV terminal | R | Terminal investment | Terminal CF | Base unfloored | Base value"
foreach ($outcome in $base) {
    "{0} | {1:N2} | {2:N2} | {3:P2} | {4:P2} | {5:N2} | {6:N2} | {7:P2} | {8:N2} | {9:N2} | {10:N2} | {11:N2}" -f $outcome.ID,$outcome.P5,$outcome.P10,$outcome.Rows[-1].Growth,$outcome.LastMargin,$outcome.PVExplicit,$outcome.PVTerminal,$outcome.R,$outcome.TerminalInvestment,$outcome.TerminalCash,$outcome.Unfloored,$outcome.Value
}
"E realized {0:N2} | claims {1:N2} | costs {2:N2} | residual {3:N2} | unfloored {4:N2} | base {5:N2}" -f $failure.Realized,$failure.Claims,$failure.Costs,$failure.Residual,$failure.Unfloored,$failure.Value
"Weighted value {0:N2}" -f (Get-Weighted ($base + @($failure)))

if ($WriteSchedules) {
    $flat = foreach ($outcome in $base) { $outcome.Rows | Select-Object * -ExcludeProperty Geos,Balance }
    $flat | Export-Csv (Join-Path $PSScriptRoot '02-model-annual.csv') -NoTypeInformation
    $geo = foreach ($outcome in $base) { foreach ($row in $outcome.Rows) { foreach ($region in $row.Geos) { $region | Select-Object @{N='ID';E={$row.ID}},@{N='Year';E={$row.Year}},* } } }
    $geo | Export-Csv (Join-Path $PSScriptRoot '02-model-geography.csv') -NoTypeInformation
    $balances = foreach ($outcome in $base) { foreach ($row in $outcome.Rows) { [pscustomobject](@{ID=$row.ID; Year=$row.Year}+$row.Balance) } }
    $balances | Export-Csv (Join-Path $PSScriptRoot '02-model-balance-sheets.csv') -NoTypeInformation
    $base | Select-Object * -ExcludeProperty Rows,Opening | Export-Csv (Join-Path $PSScriptRoot '02-model-terminal.csv') -NoTypeInformation
}

"ID | Minus 100 bp | Plus 100 bp | Without new borrowing | At pre-fade ratios"
$sensitivities = foreach ($case in $Cases) {
    $lo = Invoke-Case $case ($r - .01) $FinalAdjustments $false $false
    $hi = Invoke-Case $case ($r + .01) $FinalAdjustments $false $false
    $without = Invoke-Case $case $r $FinalAdjustments $true $false
    $hold = Invoke-Case $case $r $FinalAdjustments $false $true
    [pscustomobject]@{ID=$case.ID; Minus100=$lo.Value; Plus100=$hi.Value; NoNewBorrowing=$without.Value; HeldRatios=$hold.Value}
}
$sensitivities += [pscustomobject]@{ID='E'; Minus100=(Get-DefaultCase ($r-.01)).Value; Plus100=(Get-DefaultCase ($r+.01)).Value; NoNewBorrowing=$failure.Value; HeldRatios=$failure.Value}
foreach ($result in $sensitivities) { "{0} | {1:N2} | {2:N2} | {3:N2} | {4:N2}" -f $result.ID,$result.Minus100,$result.Plus100,$result.NoNewBorrowing,$result.HeldRatios }
if ($WriteSchedules) { $sensitivities | Export-Csv (Join-Path $PSScriptRoot '02-model-sensitivities.csv') -NoTypeInformation }

if ($Screen) {
    $screening = foreach ($test in $Tests) {
        $lo = $FinalAdjustments.Clone()
        $hi = $FinalAdjustments.Clone()
        $lo[$test[0]] = [decimal]$test[1]
        $hi[$test[0]] = [decimal]$test[2]
        $lower = Get-Weighted (@(foreach ($case in $Cases) { Invoke-Case $case $r $lo $false $false }) + @($failure))
        $upper = Get-Weighted (@(foreach ($case in $Cases) { Invoke-Case $case $r $hi $false $false }) + @($failure))
        [pscustomobject]@{Assumption=$test[0]; LowInput=$test[1]; HighInput=$test[2]; WeightedLow=[Math]::Round($lower,2); WeightedHigh=[Math]::Round($upper,2); Range=[Math]::Round([Math]::Abs($upper-$lower),2)}
    }
    $ranked = $screening | Sort-Object Range -Descending
    $ranked | Format-Table -AutoSize
    if ($WriteSchedules) { $ranked | Export-Csv (Join-Path $PSScriptRoot '02-model-screen.csv') -NoTypeInformation }
}
