param([switch]$Json)

$ErrorActionPreference = 'Stop'
function Decimals([string]$List) {
    foreach ($field in ($List -split ' ')) { [decimal]::Parse($field, [cultureinfo]::InvariantCulture) }
}

# FY2025 Form 10-K and Q3 2026 Form 10-Q. USD billions. Re-entered from
# the primary statements in FY2025, 9M2025, 9M2026 order.
$history = [ordered]@{
    Revenue = (Decimals '45.183036 33.132274 37.683871')
    EBIT = (Decimals '13.326603 10.369940 12.608207')
    NetIncome = (Decimals '10.981201 8.562680 12.348132')
    Interest = (Decimals '0.776510 0.542115 0.622463')
    EBITDAContent = (Decimals '16.422166 11.657930 12.764663')
    OrdinaryDA = (Decimals '0.333389 0.247406 0.306205')
    Capex = (Decimals '0.688220 0.448885 0.693540')
    ContentAdditions = (Decimals '17.096617 12.039405 14.934230')
    ContentLiabilityCashUse = (Decimals '0.610838 0.601043 0.043070')
    CurrentAssetMovement = (Decimals '-0.790661 -0.477647 -0.729342')
    PayableMovement = (Decimals '-0.008039 -0.125929 -0.111032')
    AccruedMovement = (Decimals '0.881218 0.746329 0.131620')
    DeferredRevenueMovement = (Decimals '0.254917 0.203862 0.003903')
    OtherOperatingUse = (Decimals '0.793655 0.550473 0.699372')
    SBC = (Decimals '0.368449 0.233825 0.405440')
    Acquisition = (Decimals '0.017194 0 0.585744')
    CFO = (Decimals '10.149273 8.037631 10.196296')
    CostOfRevenue = (Decimals '23.275329 16.752708 18.004219')
    Selling = (Decimals '3.301306 2.187930 2.503106')
    Tech = (Decimals '3.391390 2.501090 3.000513')
    GA = (Decimals '1.888408 1.320606 1.567826')
}
# Annual statements of operations and balance sheets, fiscal 2022–25.
# Funded capital is book debt plus equity less cash and short-term investments.
$priorDebt = Decimals '14.353076 14.543261 15.582804 14.462836'
$priorEquity = Decimals '20.777401 20.588313 24.743567 26.615488'
$priorCash = Decimals '6.058452 7.137886 9.583739 9.062359'
$priorEBIT = Decimals '6.954003 10.417614 13.326603'
$liquidSep = [decimal]8.194275 + [decimal]0.028678
$faceDebtSep = [decimal]15.337
$debtSep = [decimal]2.474796 + [decimal]12.657598
$stockholdersSep = [decimal]29.286253
$sepContent = [decimal]34.605477
$sepContentPayable = [decimal]3.885069 + [decimal]1.723034
$sepPPE = [decimal]2.560619
$sepROU = [decimal]1.969057
$sepCurrentLease = [decimal]0.435730
$sepLongLease = [decimal]1.816507
$sepOperatingLease = $sepCurrentLease + $sepLongLease
$sepOtherCurrentAssets = [decimal]4.999384
$sepAccountsPayable = [decimal]0.860098
$sepAccrued = [decimal]3.301264
$sepDeferredRevenue = [decimal]1.779633
$sepOtherLongAssets = [decimal]8.293521
$sepOtherLongLiabilities = [decimal]2.714209
$swapReceivable = [decimal]0.001123
$swapPayable = [decimal]0.145158

# Q3 shareholder letter and stated forecast assumptions, from model prose.
$q4Sales = [decimal]13.442
$q4EBIT = [decimal]3.500
$q4Ads = [decimal]0.850
$yearAds = [decimal]2.700
$yearCashFlow = [decimal]12.000
$q4ContentDA = [decimal]5.200
$q4ContentCash = [decimal]5.100
$q4OrdinaryDA = [decimal]0.105
$q4RegularCapex = [decimal]0.350
$q4Studio = [decimal]0.400
$q4Interest = [decimal]0.185
$q4SBC = [decimal]0.150
$q4Selling = [decimal]1.150
$q4Tech = [decimal]1.060
$q4GA = [decimal]0.620
$q4Severance = $q4Sales * [decimal]0.012
$noteMaturity = [decimal]1
$coupon = $noteMaturity * [decimal]0.04375 / [decimal]2
$minimumCash = [decimal]3
$dtaOpening = [decimal]0.900
$bookRates = Decimals '0.170 0.175 0.180 0.185 0.190 0.192 0.195 0.198 0.200 0.200'
$dtaUses = Decimals '0.17 0.18 0.16 0.14 0.12 0.08 0.05 0 0 0'
$q3Buybacks = [decimal]4.800
$shares = [decimal]4.147835440
$treasury = [decimal]0.0493
$erp = [decimal]0.0462
$olderErp = [decimal]0.0441
$weights = [ordered]@{ A=[decimal]0.65; B=[decimal]0.08; C=[decimal]0.25; D=[decimal]0.02 }

# Anchor years 1, 3, 6, 10. Cost order is content amortization, other cost of
# revenue, selling, technology, G&A; capital order is capex, D&A, trade WC.
$coreScale = @{
    Accounts=(Decimals '.055 .05 .046 .041 .034 .028 .023 .019 .016 .014')
    Yield=(Decimals '.045 .041 .038 .034 .032 .028 .026 .024 .022 .021')
    Ads=(Decimals '.35 .28 .22 .17 .13 .10 .08 .065 .055 .045')
    Rates=(Decimals '.0495 .0515 .0535 .0555 .0568 .0568 .0568 .0568 .0568 .0568')
    Cost=@('.334 .139 .075 .077 .039','.324 .140 .073 .074 .037','.316 .140 .071 .071 .035','.312 .138 .070 .070 .034')
    Capital=@('.0185 .0082 -.010','.0180 .0088 -.010','.0175 .0095 -.010','.0175 .0102 -.010')
    CashContent=(Decimals '1.12 1.13 1.13'); G=[decimal]0.03; R=[decimal]0.14
}
$coreFragment = @{
    Accounts=(Decimals '.035 .022 .010 .001 -.005 -.006 -.004 0 .003 .005')
    Yield=(Decimals '.038 .028 .022 .020 .019 .018 .018 .019 .019 .020')
    Ads=(Decimals '.30 .20 .14 .10 .07 .05 .04 .03 .03 .03')
    Rates=(Decimals '.0495 .0526 .055 .0595 .0643 .0643 .0643 .0643 .0643 .0643')
    Cost=@('.346 .146 .078 .079 .040','.360 .149 .078 .076 .040','.393 .153 .083 .074 .043','.412 .155 .083 .074 .044')
    Capital=@('.0180 .0082 -.007','.0175 .0088 -.004','.0165 .0094 0','.0160 .0098 .003')
    CashContent=(Decimals '1.12 1.14 1.15'); G=[decimal]0.02; R=[decimal]0
}
$partnerCount = Decimals '0 4 10 18 29 40 50 59 66 72'
$partnerYield = Decimals '0 30 36 42 46 49 52 54 56 58'
$partnerCost = Decimals '0 .225 .055 .070 .030'
$partnerCapital = Decimals '.04 .03 .06'
$gates = @(1,3,6,10)
$recoveryYear = 5
$recoveryAssets = Decimals '1.50 1.50 7.00'
$recoveryCosts = [decimal]2.50

function Sum-Exact($Values) {
    $sum = [decimal]0
    foreach ($value in $Values) { $sum += [decimal]$value }
    $sum
}

function Assert-Close([decimal]$Actual, [decimal]$Expected, [string]$Label) {
    if ([math]::Abs([decimal]($Actual - $Expected)) -gt [decimal]0.0000001) {
        throw "$Label mismatch ($Actual versus $Expected)."
    }
}

function Get-Factor([decimal]$Rate, [int]$Periods) {
    $factor = [decimal]1
    for ($i = 0; $i -lt $Periods; $i++) { $factor *= [decimal]1 + $Rate }
    $factor
}

Assert-Close ([decimal]121 / (Get-Factor ([decimal]0.10) 2)) ([decimal]100) 'Known discount calculation'
Assert-Close (Sum-Exact $weights.Values) ([decimal]1) 'Probability weights'
$discountRate = $treasury + $erp
$trailing = [ordered]@{}
foreach ($line in $history.Keys) { $trailing[$line] = $history[$line][0] - $history[$line][1] + $history[$line][2] }
$trailing.ContentCash = $trailing.ContentAdditions + $trailing.ContentLiabilityCashUse
$trailing.TradeCashUse = -($trailing.CurrentAssetMovement + $trailing.PayableMovement + $trailing.AccruedMovement + $trailing.DeferredRevenueMovement)
$trailing.FCF = $trailing.CFO - $trailing.Capex
$trailing.FreeCashFlowExGrossFeeAndPriorTax = $trailing.FCF - [decimal]2.800 + [decimal]0.729
$trailing.OtherCOGS = $trailing.CostOfRevenue - $trailing.EBITDAContent
Assert-Close ($trailing.Revenue - $trailing.CostOfRevenue - $trailing.Selling - $trailing.Tech - $trailing.GA) $trailing.EBIT 'Source EBIT bridge'
$funded = for ($i = 0; $i -lt 4; $i++) { $priorDebt[$i] + $priorEquity[$i] - $priorCash[$i] }
$historicROIC = for ($i = 0; $i -lt 3; $i++) {
    $priorEBIT[$i] * [decimal]0.79 * [decimal]2 / ($funded[$i] + $funded[$i + 1])
}
$q4FCF = $yearCashFlow - ($history.CFO[2] - $history.Capex[2])
$preFCF = (($q4FCF + $q4Studio) * [decimal]2 - $coupon) / [decimal]3
$novCash = $liquidSep + $preFCF - $noteMaturity - $q3Buybacks * [decimal]2 / [decimal]3
$excess = $novCash - $minimumCash
$finSwap = $swapPayable - $swapReceivable
$capitalSep = $stockholdersSep + $debtSep + $finSwap - ($liquidSep - $minimumCash)
$L = $debtSep / $capitalSep
$yearSales = $history.Revenue[2] + $q4Sales
$q4WC = ($q4EBIT - $q4Interest) * ([decimal]1 - $bookRates[0]) + $q4SBC + $q4OrdinaryDA -
    $q4RegularCapex - $q4Studio - $q4ContentCash + $q4ContentDA - $q4FCF
$baseTrade = $sepOtherCurrentAssets - $sepAccountsPayable - $sepAccrued - $sepDeferredRevenue + $sepCurrentLease
$baseOther = $sepOtherLongAssets - $sepROU - $dtaOpening - $sepOtherLongLiabilities + $sepLongLease + $swapPayable
$stubContent = $sepContent + ($q4ContentCash - $q4ContentDA) * [decimal]2 / [decimal]3
$stubPPE = $sepPPE + ($q4RegularCapex - $q4OrdinaryDA) * [decimal]2 / [decimal]3
$decExpense = @($q4ContentDA,($q4Sales - $q4EBIT - $q4ContentDA - $q4Selling - $q4Tech - $q4GA),$q4Selling,$q4Tech,($q4GA - $q4Severance))
$severancePaid = $q4Severance * ([decimal]1 - $bookRates[0]) / [decimal]3

function Get-Anchor([int]$Period, $AnchorData) {
    $segment = 0
    while ($Period -gt $gates[$segment + 1]) { $segment++ }
    $first = Decimals $AnchorData[$segment]
    $last = Decimals $AnchorData[$segment + 1]
    $t = [decimal]($Period - $gates[$segment]) / [decimal]($gates[$segment + 1] - $gates[$segment])
    for ($index = 0; $index -lt $first.Count; $index++) { $first[$index] + $t * ($last[$index] - $first[$index]) }
}

function Get-Rebuilt([string]$Id, [decimal]$Rate, [bool]$SwapCurrent, [bool]$UnleverSeverance, [bool]$NoDebt, [bool]$Freeze) {
    $core = $coreScale
    if ($Id -eq 'C') { $core = $coreFragment }
    $return = $core.R
    if ($Id -eq 'C') { $return = $Rate }
    $targetReturnInForecast = $core.R
    if ($Id -eq 'C') { $targetReturnInForecast = $discountRate }
    $sepTrade = $baseTrade
    $sepOther = $baseOther - $swapReceivable
    if ($SwapCurrent) { $sepTrade -= $swapReceivable; $sepOther += $swapReceivable }
    Assert-Close ($minimumCash + $sepTrade + $sepContent - $sepContentPayable + $sepPPE + $sepOther + $dtaOpening + $sepROU - $sepOperatingLease) $capitalSep 'Filed September funded capital'

    $sub = $yearSales - $yearAds
    $ads = $yearAds
    $periods = @(
        for ($i = 0; $i -lt 10; $i++) {
            $period = $i + 1
            $sub *= ([decimal]1 + $core.Accounts[$i]) * ([decimal]1 + $core.Yield[$i])
            $ads *= [decimal]1 + $core.Ads[$i]
            $partners = [decimal]0
            if ($Id -eq 'B') { $partners = $partnerCount[$i] * $partnerYield[$i] / [decimal]1000 }
            $cost = @(Get-Anchor $period $core.Cost)
            $capital = @(Get-Anchor $period $core.Capital)
            $coreSales = $sub + $ads
            $expenses = @(
                for ($j = 0; $j -lt 5; $j++) {
                    $line = $cost[$j] * $coreSales + $partnerCost[$j] * $partners
                    if ($period -eq 1) { $line = ($line * [decimal]11 + $decExpense[$j] * [decimal]4) / [decimal]12 }
                    $line
                }
            )
            $properties = $capital[0] * $coreSales + $partnerCapital[0] * $partners
            $ordinaryDA = $capital[1] * $coreSales + $partnerCapital[1] * $partners
            if ($period -eq 1) {
                $properties = ($properties * [decimal]11 + $q4RegularCapex * [decimal]4) / [decimal]12 + $q4Studio
                $ordinaryDA = ($ordinaryDA * [decimal]11 + $q4OrdinaryDA * [decimal]4) / [decimal]12
                $sub = ($sub * [decimal]11 + ($q4Sales - $q4Ads) * [decimal]4) / [decimal]12
                $ads = ($ads * [decimal]11 + $q4Ads * [decimal]4) / [decimal]12
                $coreSales = $sub + $ads
            }
            $sales = $coreSales + $partners
            [pscustomobject]@{
                Number=$period; Revenue=$sales; Sub=$sub; Ads=$ads; Partners=$partners; Expenses=$expenses
                Capex=$properties; OrdinaryDA=$ordinaryDA; Cash=$minimumCash*$sales/$yearSales
                Trade=$capital[2]*$coreSales+$partnerCapital[2]*$partners
                Other=$sepOther*$sales/$yearSales; ROU=$sepROU*$coreSales/$yearSales
                Lease=$sepOperatingLease*$coreSales/$yearSales; ContentPayable=$sepContentPayable*$coreSales/$yearSales
            }
        }
    )
    if ($Freeze) {
        $p3 = $periods[2]
        foreach ($row in $periods[3..9]) {
            $relativeSales = $row.Revenue / $p3.Revenue
            $row.Expenses = @($p3.Expenses | ForEach-Object { [decimal]$_ * $relativeSales })
            $row.Capex = $p3.Capex * $relativeSales
            $row.OrdinaryDA = $p3.OrdinaryDA * $relativeSales
            $row.Trade = $p3.Trade * $relativeSales
        }
    }
    $ten = $periods[-1]
    $growth = $core.G
    $next = [decimal]1 + $growth
    $terminalNOPAT = ($ten.Revenue - (Sum-Exact $ten.Expenses)) * $next * ([decimal]1 - $bookRates[-1])
    $terminalOtherInvestment = ($ten.Capex - $ten.OrdinaryDA) * $next + $growth * ($ten.Cash + $ten.Trade + $ten.Other + $ten.ROU - $ten.Lease)
    $contentNetCashP10 = (($growth / $targetReturnInForecast) * $terminalNOPAT - $terminalOtherInvestment) / $next
    $endRatio = [decimal]1 + $contentNetCashP10 / $ten.Expenses[0]

    $debt = $debtSep - $noteMaturity
    $content = $stubContent
    $oldContentPayable = $sepContentPayable
    $ppe = $stubPPE
    $taxAsset = $dtaOpening
    $oldWorking = $minimumCash + $sepTrade + [decimal]2 / [decimal]3 * $q4WC
    $oldOther = $sepOther + $sepROU - $sepOperatingLease
    $bookEquity = $oldWorking + $oldOther + $content - $oldContentPayable + $ppe + $taxAsset - $debt - $finSwap
    $pv = [decimal]0
    $rows = @(
        for ($i = 0; $i -lt 10; $i++) {
            $row = $periods[$i]
            $da = $row.Expenses[0] + $row.OrdinaryDA
            $ebit = $row.Revenue - (Sum-Exact $row.Expenses)
            $interest = $core.Rates[$i] * $debt
            $income = ($ebit - $interest) * ([decimal]1 - $bookRates[$i])
            if ($i -lt 3) { $paidRatio = $core.CashContent[$i] }
            else { $paidRatio = $core.CashContent[2] + ($endRatio - $core.CashContent[2]) * [decimal]($i - 2) / [decimal]7 }
            $contentPaid = $row.Expenses[0] * $paidRatio
            $oneOff = [decimal]0
            if ($i -eq 0) {
                $contentPaid += ($q4ContentCash - $q4ContentDA * $paidRatio) / [decimal]3
                $oneOff = $severancePaid
            }
            $closingWorking = $row.Cash + $row.Trade
            $closingOther = $row.Other + $row.ROU - $row.Lease
            $operatingInvestment = $row.Capex - $da + $closingWorking - $oldWorking + $closingOther - $oldOther + $contentPaid - $dtaUses[$i]
            $borrowableInvestment = $operatingInvestment
            if (!$UnleverSeverance) { $borrowableInvestment += $oneOff }
            $borrow = [decimal]0
            if (!$NoDebt) { $borrow = $borrowableInvestment * $L }
            $owner = $income - $oneOff - $operatingInvestment + $borrow
            $debt += $borrow
            $content += $contentPaid - $row.Expenses[0] + $row.ContentPayable - $oldContentPayable
            $ppe += $row.Capex - $row.OrdinaryDA
            $taxAsset -= $dtaUses[$i]
            $bookEquity += $income - $oneOff - $owner
            $assets = $closingWorking + $closingOther + $content - $row.ContentPayable + $ppe + $taxAsset
            Assert-Close $assets ($bookEquity + $debt + $finSwap) "$Id period $($row.Number) balance sheet"
            $pv += $owner / (Get-Factor $Rate $row.Number)
            [pscustomobject]@{
                Period=$row.Number; Revenue=$row.Revenue; Sub=$row.Sub; Ads=$row.Ads; Partners=$row.Partners
                Costs=$row.Expenses; EBIT=$ebit; Interest=$interest; NetIncome=$income; CashDA=$da
                Capex=$row.Capex; CashContent=$contentPaid; CapitalMove=$operatingInvestment
                NonrecurringCash=$oneOff; Borrow=$borrow; Owner=$owner; NetAssets=$assets; Equity=$bookEquity; Debt=$debt
                OpCash=$row.Cash; Trade=$row.Trade; Other=$row.Other; DeferredTax=$taxAsset
                Content=$content; ContentPayable=$row.ContentPayable; PPE=$ppe; ROU=$row.ROU; Lease=$row.Lease
            }
            $oldWorking = $closingWorking
            $oldOther = $closingOther
            $oldContentPayable = $row.ContentPayable
        }
    )
    $inv = ($growth / $return) * $terminalNOPAT
    if ($Rate -eq $discountRate) { Assert-Close ($contentNetCashP10 * $next + $terminalOtherInvestment) $inv "$Id matched terminal ratios" }
    $t11 = $terminalNOPAT - $debt * $core.Rates[-1] * ([decimal]1 - $bookRates[-1]) - $inv
    if (!$NoDebt) { $t11 += $inv * $L }
    $terminal = $t11 / ($Rate - $growth)
    $pvTerminal = $terminal / (Get-Factor $Rate 10)
    $raw = ($pv + $pvTerminal + $excess) / $shares
    [pscustomobject]@{
        Rows=$rows; TerminalOwner=$t11; Terminal=$terminal; Invest11=$inv; NOPAT11=$terminalNOPAT
        PVExplicit=$pv; PVTerminal=$pvTerminal; Raw=$raw; Value=[math]::Max([decimal]0,$raw)
    }
}

$result = [ordered]@{}
$weighted = [ordered]@{ Rebuilt=[decimal]0; Swap=[decimal]0; Corrected=[decimal]0; Cutoff=[decimal]0 }
foreach ($case in @('A','B','C')) {
    $asWritten = Get-Rebuilt $case $discountRate $false $false $false $false
    $swapOnly = Get-Rebuilt $case $discountRate $true $false $false $false
    $corrected = Get-Rebuilt $case $discountRate $true $true $false $false
    $cutoff = Get-Rebuilt $case ($treasury + $olderErp) $true $true $false $false
    $result[$case] = [pscustomobject]@{
        AsWritten=$asWritten; SwapOnly=$swapOnly; Corrected=$corrected; Cutoff=$cutoff.Value
        Low=(Get-Rebuilt $case ($discountRate - [decimal]0.01) $true $true $false $false).Value
        High=(Get-Rebuilt $case ($discountRate + [decimal]0.01) $true $true $false $false).Value
        NoBorrow=(Get-Rebuilt $case $discountRate $true $true $true $false).Value
        Freeze=(Get-Rebuilt $case $discountRate $true $true $false $true).Value
        IncrementalEBIT10=($corrected.Rows[-1].EBIT - $corrected.Rows[-2].EBIT) / ($corrected.Rows[-1].Revenue - $corrected.Rows[-2].Revenue)
        EBITInterestCoverage10=$corrected.Rows[-1].EBIT / $corrected.Rows[-1].Interest
    }
    $weighted.Rebuilt += $asWritten.Value * $weights[$case]
    $weighted.Swap += $swapOnly.Value * $weights[$case]
    $weighted.Corrected += $corrected.Value * $weights[$case]
    $weighted.Cutoff += $cutoff.Value * $weights[$case]
}
$residual = (Sum-Exact $recoveryAssets) - $recoveryCosts - $faceDebtSep + $noteMaturity
$result['D'] = [pscustomobject]@{
    EstateResidual=$residual; Unfloored=$residual / (Get-Factor $discountRate $recoveryYear) / $shares
    Value=[math]::Max([decimal]0, $residual) / (Get-Factor $discountRate $recoveryYear) / $shares
}
$output = [pscustomobject]@{ History=$trailing; HistoricalROIC=$historicROIC; Excess=$excess; L=$L; Results=$result; Weighted=$weighted }
if ($Json) { $output | ConvertTo-Json -Compress -Depth 18 }
else {
    $trailing.GetEnumerator() | Format-Table -AutoSize
    'Historical returns on funded capital, fiscal 2023–25'
    $historicROIC
    $weighted.GetEnumerator() | Format-Table -AutoSize
    foreach ($case in @('A','B','C')) {
        [pscustomobject]@{ ID=$case; Rebuilt=$result[$case].AsWritten.Value; Swap=$result[$case].SwapOnly.Value
            Corrected=$result[$case].Corrected.Value; Low=$result[$case].Low; High=$result[$case].High
            NoBorrow=$result[$case].NoBorrow; Freeze=$result[$case].Freeze } | Format-List
        $result[$case].Corrected.Rows | Format-List
    }
    $result['D'] | Format-List
}
