[CmdletBinding()]
param(
    [ValidateSet('Summary','Schedules','Ranges')][string]$Mode = 'Summary',
    [string]$Assumption,
    [decimal]$Value
)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
if ($Assumption) {
    if (!$Assumptions.Contains($Assumption) -or !$PSBoundParameters.ContainsKey('Value')) { throw 'Specify a known assumption and a value.' }
    $Assumptions[$Assumption] = $Value
}

function Sum-Decimal($Items) {
    $total = [decimal]0
    foreach ($item in $Items) { $total += [decimal]$item }
    $total
}

function Interpolate([decimal]$Start, [decimal]$End, [decimal]$Fraction) {
    $Start + ($End - $Start) * $Fraction
}

function Get-Factor([decimal]$Rate, [int]$Periods) {
    $factor = [decimal]1
    for ($i = 0; $i -lt $Periods; $i++) { $factor *= 1 + $Rate }
    $factor
}

function Get-Cagr([decimal]$Start, [decimal]$End, [int]$Periods) {
    $low = [decimal]-0.99
    $high = [decimal]2
    for ($i = 0; $i -lt 40; $i++) {
        $mid = ($low + $high) / 2
        if ((Get-Factor $mid $Periods) * $Start -lt $End) { $low = $mid }
        else { $high = $mid }
    }
    ($low + $high) / 2
}

if ([decimal]::Round(100 / (Get-Factor 0.10 2), 6) -ne [decimal]82.644628) { throw 'Discount check failed.' }
if ([decimal]::Round((Get-Cagr 100 121 2),7) -ne 0.1d) { throw 'Growth check failed.' }
if ((Sum-Decimal @($Cases.Values.P)) + $Recovery.Probability -ne 1d) { throw 'Probability check failed.' }

$Rate = $TreasuryRate + $ERP
$Q4Capex = $FY26GuidedCapex - $ActualCapex9M26
$OpenGrossNewDebt = $WaymoDebt + $NovemberEurFace*$UsdPerEur + $NovemberCadFace*$UsdPerEur/$CadPerEur
$OpenReportedDebt = $Published.Debt + $Published.FinanceLeases
$SeptemberIC = $Published.Equity + $OpenReportedDebt - ($Published.CashSecurities-$MinCash) - $Published.PrivateSecurities - $Published.FiberHeldForSale + $FinancialAssetDTL + $Published.Fines + $Published.TaxReserve
$DebtShare = $OpenReportedDebt / $SeptemberIC
$OpenDebt = $OpenReportedDebt + $OpenGrossNewDebt + $EstimatedQ4FinanceLeaseAssetsThroughDate - $Q4FinanceLeasePrincipalThroughDate
$OpeningStubOperatingCash = ($EstimatedQ426OperatingCash-$Q4Capex)*$ElapsedQ4
$OpeningCashChange = $OpeningStubOperatingCash + $OpenGrossNewDebt-$NewDebtIssuanceCost-$Q4CommonDistributionsThroughDate-$Q4PreferredDistributionsThroughDate-$Q4FinanceLeasePrincipalThroughDate
$OpeningCoreCapex = ($Q4Capex-$EstimatedQ426DA)*$ElapsedQ4+$EstimatedQ4FinanceLeaseAssetsThroughDate
$OpeningIC = $SeptemberIC + $OpeningCoreCapex + $OpeningAccrualBuildup
$OpeningProductiveAssets = $Published.PPENet - $Published.CapitalPayables + $OpeningCoreCapex
$OperatingOtherCurrentLiabilities = $Published.OtherCurrentLiabilities - $Published.Fines - $Published.CurrentOpLease - $Published.CurrentDebt - $Published.CurrentFinLease - $Published.CapitalPayables - $Published.UnsettledTrades - $Published.CurrentTax
$OpeningWcExCash = $Published.Receivables + $Published.Inventory + $Published.CurrentOther - $Published.FiberHeldForSale - $Published.AccountsPayable - $Published.AccruedComp - $Published.AccruedShare - $Published.DeferredRevenue - $OperatingOtherCurrentLiabilities + $OpeningAccrualBuildup
$OpeningLeaseNet = $Published.OpLeaseAsset-$Published.OpLeaseDebt
$OpeningOtherOperating = $OpeningIC-$OpeningWcExCash-$MinCash-$OpeningProductiveAssets-$OpeningLeaseNet
$OpeningRevenue = 357.269d + (Sum-Decimal $Q426)
$OpeningCoreEquity = $OpeningIC - $OpenDebt
$FixedAssetCapexP1 = $FY27CashCapex + ($Q4Capex-$Q427CashCapex)*$StubWeight - $P1CapitalizedInterestExcluded + $P1NewFinanceLeaseAssets
$PreferredDividend = $PreferredFace * $PreferredCoupon
$RevenueP1 = [ordered]@{}
for ($j = 0; $j -lt $Products.Count; $j++) {
    $RevenueP1[$Products[$j]] = $FY27[$j] + ($Q426[$j] - $Q427[$j]) * $StubWeight
}

function Get-Excess($A) {
    $Published.CashSecurities + $OpeningCashChange - $MinCash - $Published.RestrictedSpaceX*$SpaceXHaircut +
        $Published.PrivateSecurities*(1-$A.PrivateHaircut) - $FinancialAssetDTL - $Published.Fines - $Published.TaxReserve - $Published.NCI + $GFiberCash + $GFiberNoteFace*$GFiberNoteValueFraction
}

function Get-PriceRate([string]$Product, $Case) {
    switch ($Product) {
        Search { $Case.SearchPrice }
        YouTubeAds { .025d }
        Network { .019d }
        Subscriptions { .026d }
        Platforms { 0d }
        Devices { .010d }
        CloudUse { $Case.CloudPrice }
        CloudApps { .024d }
        TPU { -.042d }
        Waymo { -.015d }
        Other { .020d }
    }
}

function Get-ProductSeries([string]$ID, $Case, $A) {
    $series = [ordered]@{}
    for ($j = 0; $j -lt $Products.Count; $j++) {
        $product = $Products[$j]
        $priceRate = Get-PriceRate $product $Case
        $scale = 1d
        if ($product -eq 'Search') { $scale = $A.SearchScale }
        elseif ($CloudProducts -contains $product) { $scale = $A.CloudScale }
        elseif ($ID -eq 'F' -and $product -eq 'Waymo') { $scale = $A.WaymoScale }
        $size5 = [decimal]$Case.End5[$j]*$scale
        $size10 = [decimal]$Case.End10[$j]*$scale
        $revenue2 = [decimal]$RevenueP1[$product]*1.115d
        if ($AdProducts -contains $product) {
            $revenue2 = $RevenueP1[$product]*(1d-$A.CycleDecline)
            if ($product -eq 'Search') { $revenue2 *= 1d-$Case.SearchExtraTrough }
        }
        if ($CloudProducts -contains $product) {
            $growth2 = switch ($ID) { E { -.08d } B { .16d } C { .20d } D { .32d } default { .26d } }
            $revenue2 = $RevenueP1[$product]*(1d+$growth2)
        }
        if ($ID -eq 'F' -and $product -eq 'Waymo') { $revenue2 = $RevenueP1[$product]*1.8d }
        if ($product -eq 'Other') { $revenue2 = $RevenueP1[$product]+.18d }
        $growth10 = $LastGrowth[$j]
        if ($product -eq 'Search' -and $ID -eq 'B') { $growth10 = .015d }
        if ($product -eq 'Waymo' -and $ID -eq 'F') { $growth10 = .115d }

        $units2 = $revenue2 / (Get-Factor $priceRate 1)
        $units5 = $size5 / (Get-Factor $priceRate 4)
        $units9 = $size10 / (1d+$growth10) / (Get-Factor $priceRate 8)
        $units10 = $size10 / (Get-Factor $priceRate 9)

        $series[$product] = @(for ($t=1; $t -le 10; $t++) {
            $units = switch ($t) {
                1 { $RevenueP1[$product] }
                2 { $units2 }
                3 { Interpolate $units2 $units5 .31d }
                4 { Interpolate $units2 $units5 .65d }
                5 { $units5 }
                6 { Interpolate $units5 $units9 .30d }
                7 { Interpolate $units5 $units9 .57d }
                8 { Interpolate $units5 $units9 .80d }
                9 { $units9 }
                10 { $units10 }
            }
            $price = Get-Factor $priceRate ($t-1)
            [pscustomobject]@{Units=$units; Price=$price; Revenue=$units*$price}
        })
    }
    $series
}

function Get-Faded([decimal]$Start,[decimal]$Mid,[decimal]$End,[int]$Period) {
    if ($Period -le 5) { return Interpolate $Start $Mid (([decimal]$Period-1)/4) }
    Interpolate $Mid $End (([decimal]$Period-5)/5)
}

function Get-OperatingCost($Rev, [int]$Period, [string]$ID, $Case, $A) {
    $beginningAdjustment = ([decimal]$Period-1)/9
    $searchTac = Get-Faded $P1Cost.SearchTac $Case.Tac5 $Case.Tac10 $Period
    $networkTac = Get-Faded $P1Cost.NetworkTac .657d .650d $Period
    $searchCost = (Get-Faded $P1Cost.Search $Case.Search5 $Case.Search10 $Period) + $A.SearchCostShift*$beginningAdjustment
    $cloudCost = (Get-Faded $P1Cost.CloudUse $Case.Cloud5 $Case.Cloud10 $Period) + $A.CloudCostShift*$beginningAdjustment
    if ($Period -eq 2) { $searchCost += .020d }
    $revenue = Sum-Decimal $Rev.Values
    $rentMid = .025d
    if ($ID -eq 'B' -or $ID -eq 'E') { $rentMid = .038d }
    $rent = $revenue*(Get-Faded $P1Cost.Rent $rentMid $Case.Rent10 $Period)
    $shared = $revenue*(Get-Faded $P1Cost.Shared .064d .058d $Period)
    $sbc = $revenue*((Get-Faded $P1Cost.SBC .067d $Case.Sbc10 $Period)+$A.SbcShift*$beginningAdjustment)
    $tac = $Rev.Search*$searchTac + $Rev.Network*$networkTac
    $video = ($P1Cost.YouTubeAds + $A.VideoCostShift*$beginningAdjustment)*$Rev.YouTubeAds
    $consumer = $video + $Rev.Subscriptions*$P1Cost.Subscriptions + $Rev.Platforms*$P1Cost.Platforms + $Rev.Devices*$P1Cost.Devices
    $cloud = $Rev.CloudUse*$cloudCost + $Rev.CloudApps*$P1Cost.CloudApps + $Rev.TPU*$P1Cost.TPU
    $waymoFixed = Get-Faded $P1Cost.WaymoFixed $Case.Waymo5 $Case.Waymo10 $Period
    $waymoRate = Get-Faded $P1Cost.Waymo .74d .67d $Period
    if ($ID -eq 'F') { $waymoRate = Get-Faded $P1Cost.Waymo .68d .53d $Period }
    $other = $Rev.Waymo*$waymoRate + $Rev.Other*$P1Cost.Other + $waymoFixed
    $searchAndNetwork = $Rev.Search*$searchCost + $Rev.Network*$P1Cost.Network
    [pscustomobject]@{Tac=$tac; Search=$searchAndNetwork; Consumer=$consumer; Cloud=$cloud; Rent=$rent; Other=$other; Shared=$shared; SBC=$sbc;
        BeforeDA=$revenue-$tac-$searchAndNetwork-$consumer-$cloud-$rent-$other-$shared-$sbc}
}

function Get-OperatingWorkingCapital($Rev, [int]$Period, $A) {
    $revenue = Sum-Decimal $Rev.Values
    $ads = $Rev.Search+$Rev.YouTubeAds+$Rev.Network
    $cloud = $Rev.CloudUse+$Rev.CloudApps+$Rev.TPU
    $cash = $MinCash + ($revenue-$OpeningRevenue)*$IncrementalCashRate
    $receivables = $revenue*(Get-Faded .157d .143d .136d $Period)
    $inventory = $Rev.TPU*(Get-Faded .46d .38d .32d $Period)+$Rev.Devices*.18d
    $prepaid = $revenue*((Get-Faded .038d .033d .028d $Period)+$A.WcShift*((([decimal]$Period)-1)/9))
    $supplierAndEmployee = $revenue*(.045d+.032d+.052d)
    $partnerAndCustomer = $ads*.033d + $cloud*.047d + $Rev.Subscriptions*.085d
    [pscustomobject]@{Cash=$cash; NWC=$receivables+$inventory+$prepaid-$supplierAndEmployee-$partnerAndCustomer}
}

function Get-Depreciation([int]$Period, $EarlierCaps, $A) {
    $da = $OpeningLegacyDA[$Period-1]
    for ($vintage=0; $vintage -lt $EarlierCaps.Count; $vintage++) {
        $age = $Period-$vintage-1
        $fastUse = [math]::Min(1d,[math]::Max(0d,$A.HardwareLife-$age+1d))
        $charge = $NewFastAssetShare*$fastUse/$A.HardwareLife+(1d-$NewFastAssetShare)/$NewSlowLife
        $da += $EarlierCaps[$vintage]*$charge
    }
    $da
}

function Get-CaseValue([string]$ID, $Case, $A, [decimal]$Discount, [bool]$NoBorrow, [bool]$Freeze) {
    $series = Get-ProductSeries $ID $Case $A
    $return = $Discount
    if ($Case.Return -gt 0) { $return = [math]::Max($Discount,$Case.Return+$A.TerminalReturnShift) }
    $leverage = $DebtShare
    if ($NoBorrow) { $leverage = 0d }
    $cash = $MinCash
    $nwc = $OpeningWcExCash
    $productiveAssets = $OpeningProductiveAssets
    $otherOperation = $OpeningOtherOperating
    $opLeaseLiability = $Published.OpLeaseDebt
    $debt = $OpenDebt
    $equity = $OpeningCoreEquity
    $lastRevenue = $OpeningRevenue
    $caps = [System.Collections.Generic.List[decimal]]::new()
    $rows = [System.Collections.Generic.List[object]]::new()
    $discountFactor = [decimal]1
    $pvFlow = [decimal]0
    $buildP2 = switch ($ID) { E { .76d } B { .83d } C { .93d } D { 1.07d } default { .99d } }
    for ($t=1; $t -le 10; $t++) {
        $rev = [ordered]@{}
        foreach ($product in $Products) { $rev[$product] = $series[$product][$t-1].Revenue }
        $ads = $rev.Search+$rev.YouTubeAds+$rev.Network
        $consumer = $rev.Subscriptions+$rev.Platforms+$rev.Devices
        $cloud = $rev.CloudUse+$rev.CloudApps+$rev.TPU
        $total = Sum-Decimal $rev.Values
        $cost = Get-OperatingCost $rev $t $ID $Case $A
        $working = Get-OperatingWorkingCapital $rev $t $A
        $da = Get-Depreciation $t $caps $A
        $taxRate = $Tax[$t-1]+$A.TaxShift
        $interestRate = $FundingRates[$t-1]+$A.InterestShift
        $interest = $debt*$interestRate
        if ($debt -gt 0d -and $interest -le 0d) { throw "Opening debt lacks an interest charge in $ID period $t." }
        $preferred = 0d
        if ($t -le 2) { $preferred = $PreferredDividend }
        elseif ($t -eq 3) { $preferred = $PreferredDividend*$PreferredThirdYearFraction }
        $other = $total*$AcquisitionRatio
        $cashNew = $working.Cash
        $nwcNew = $working.NWC
        $ebit = $cost.BeforeDA-$da
        $capex = switch ($t) {
            1 { $FixedAssetCapexP1*$A.BuildScale }
            2 { $FixedAssetCapexP1*$buildP2*$A.BuildScale }
            3 { (Interpolate ($FixedAssetCapexP1*$buildP2) ($Case.MidCap*(Sum-Decimal $Case.End5)) .35d)*$A.BuildScale }
            4 { (Interpolate ($FixedAssetCapexP1*$buildP2) ($Case.MidCap*(Sum-Decimal $Case.End5)) .70d)*$A.BuildScale }
            5 { $Case.MidCap*$total*$A.BuildScale }
            10 { $da+($A.Growth/$return)*$ebit*(1d-$taxRate)-($cashNew+$nwcNew-$cash-$nwc)-$other }
            default {
                $capScale = Interpolate $A.BuildScale 1d (([decimal]$t-5)/5)
                $total*(Interpolate $Case.MidCap $Case.LateCap (([decimal]$t-5)/4))*$capScale
            }
        }
        if ($Freeze -and $t -gt 5) {
            $steady = $rows[4]
            $da = $steady.DA/$steady.Revenue*$total
            $capex = $steady.Capex/$steady.Revenue*$total
            $cashNew = $steady.Cash/$steady.Revenue*$total
            $nwcNew = $steady.NWC/$steady.Revenue*$total
            $ebit = $steady.Margin*$total
        }
        if ($capex -lt 0d) { throw "Negative physical capex in $ID period $t." }
        $taxExpense = ($ebit-$interest)*$taxRate
        $income = $ebit-$interest-$taxExpense-$preferred
        $wcInvestment = $cashNew+$nwcNew-$cash-$nwc
        $netInvestment = $capex-$da+$wcInvestment+$other
        $borrowing = $leverage*$netInvestment
        $ownerFlow = $income-$netInvestment+$borrowing
        $debt += $borrowing
        $productiveAssets += $capex-$da
        $otherOperation += $other
        $opLeaseLiability += $cost.Rent*.5d - $opLeaseLiability*.025d
        $opLeaseAsset = $opLeaseLiability+$OpeningLeaseNet
        $cash = $cashNew
        $nwc = $nwcNew
        $equity += $income-$ownerFlow
        $capital = $productiveAssets+$otherOperation+$cash+$nwc+$opLeaseAsset-$opLeaseLiability
        $residual = $capital - $debt - $equity
        if ([math]::Abs($residual) -gt .0000001d) { throw "Balance sheet fails in $ID period $t." }
        $discountFactor *= 1d+$Discount
        $pvFlow += $ownerFlow/$discountFactor
        $caps.Add($capex)
        $rows.Add([pscustomobject]@{
            Period=$t; End=$ValuationDate.AddYears($t); Revenue=$total; Growth=$total/$lastRevenue-1d; Ads=$ads;
            Search=$rev.Search; YouTubeAds=$rev.YouTubeAds; Network=$rev.Network; Consumer=$consumer; Subscriptions=$rev.Subscriptions;
            Platforms=$rev.Platforms; Devices=$rev.Devices; Cloud=$cloud; CloudUse=$rev.CloudUse; CloudApps=$rev.CloudApps;
            TPU=$rev.TPU; Waymo=$rev.Waymo; Other=$rev.Waymo+$rev.Other; Cost=$cost; EBIT=$ebit; Margin=$ebit/$total;
            TaxRate=$taxRate; InterestRate=$interestRate; Interest=$interest; CashTax=$taxExpense; Preferred=$preferred;
            NI=$income; DA=$da; Capex=$capex; WC=$wcInvestment; OtherInvestment=$other; NetInvestment=$netInvestment;
            Borrow=$borrowing; Flow=$ownerFlow; Cash=$cash; NWC=$nwc; PPE=$productiveAssets; OtherOperating=$otherOperation;
            OpLeaseAsset=$opLeaseAsset; OpLeaseLiability=$opLeaseLiability; IC=$capital; Debt=$debt; Equity=$equity; Residual=$residual
        })
        $lastRevenue = $total
    }

    $last = $rows[9]
    $terminalRevenue = $last.Revenue*(1d+$A.Growth)
    $terminalEbit = $terminalRevenue*$last.Margin
    $terminalNopat = $terminalEbit*(1d-$last.TaxRate)
    $terminalInterest = $last.Debt*$last.InterestRate
    $terminalNI = $terminalNopat-$terminalInterest*(1d-$last.TaxRate)
    $terminalInvestment = ($A.Growth/$return)*$terminalNopat
    if ($Freeze) {
        $terminalInvestment = ($last.Capex-$last.DA+$last.OtherInvestment)*(1d+$A.Growth)+($last.Cash+$last.NWC)*$A.Growth
    }
    $terminalFCFE = $terminalNI - $terminalInvestment + $leverage*$terminalInvestment
    $terminalValue = $terminalFCFE/($Discount-$A.Growth)
    $pvTerminal = $terminalValue/$discountFactor
    $excess = Get-Excess $A
    [pscustomobject]@{ID=$ID; Name=$Case.Name; Probability=$Case.P; Rows=$rows; Series=$series; Excess=$excess;
        R=$return; Reinvest=$terminalInvestment/$terminalNopat; PVFlows=$pvFlow; PVTerminal=$pvTerminal;
        TV=$terminalValue; TerminalNOPAT=$terminalNopat; TerminalNI=$terminalNI; TerminalInterest=$terminalInterest; TerminalBorrow=$leverage*$terminalInvestment;
        TerminalInvestment=$terminalInvestment; TerminalFCFE=$terminalFCFE; TerminalRevenue=$terminalRevenue;
        IncrementalMinority=0d; GrossOperatingValue=$pvFlow+$pvTerminal; Unfloored=($pvFlow+$pvTerminal+$excess)/$Shares;
        Value=[math]::Max(0d,($pvFlow+$pvTerminal+$excess)/$Shares)}
}

function Evaluate($A,[decimal]$Discount,[bool]$NoBorrow=$false,[bool]$Freeze=$false) {
    if ($Discount -le $A.Growth) { throw 'Terminal growth exceeds the discount rate.' }
    $results = [ordered]@{}
    foreach ($id in $Cases.Keys) { $results[$id] = Get-CaseValue $id $Cases[$id] $A $Discount $NoBorrow $Freeze }
    $waymo = $results.F
    $waymo.IncrementalMinority = [math]::Max(0d,($waymo.GrossOperatingValue-$results.A.GrossOperatingValue)*$PrivateIncrementalNciF)
    $waymo.Unfloored -= $waymo.IncrementalMinority/$Shares
    $waymo.Value = [math]::Max(0d,$waymo.Unfloored)
    $distressedAssets = $Recovery.Cash+$Recovery.InvestmentSales+$Recovery.OperatingSales
    $distressedClaims = $Recovery.SeniorDebt+$Recovery.RescueFunding+$Recovery.NetContractClaims+$Recovery.TaxesAndCosts+$Recovery.Preferred
    $recoveryUnfloored = ($distressedAssets-$distressedClaims)/(Get-Factor $Discount $Recovery.Period)/$Shares
    $results.G = [pscustomobject]@{ID='G'; Name='Capital Restructuring'; Probability=$Recovery.Probability;
        Unfloored=$recoveryUnfloored; Value=[math]::Max(0d,$recoveryUnfloored); Assets=$distressedAssets; Claims=$distressedClaims}
    $weighted = 0d
    foreach ($result in $results.Values) { $weighted += $result.Probability*$result.Value }
    [pscustomobject]@{Results=$results; Weighted=$weighted; Rate=$Discount}
}

function Write-Constants($base) {
    'Valuation {0:yyyy-MM-dd} | Treasury {1:P2} | ERP {2:P2} | r {3:P2} | g {4:P2} | shares {5:N3} billion' -f $ValuationDate,$TreasuryRate,$ERP,$Rate,$Assumptions.Growth,$Shares
    'September debt {0:N3} | invested capital {1:N3} | L {2:P6} | opening debt {3:N3} | opening invested capital {4:N3} | excess {5:N3}' -f $OpenReportedDebt,$SeptemberIC,$DebtShare,$OpenDebt,$OpeningIC,$base.Results.A.Excess
    'Q4 2026 revenue {0:N3} | FY27 {1:N3} | Q4 2027 {2:N3} | P1 revenue {3:N3} | P1 capital additions ex capitalized interest {4:N3} | cash change through valuation {5:N3}' -f (Sum-Decimal $Q426),(Sum-Decimal $FY27),(Sum-Decimal $Q427),(Sum-Decimal $RevenueP1.Values),$base.Results.A.Rows[0].Capex,$OpeningCashChange
    'Opening operating balance sheet | minimum cash {0:N3} | net WC ex cash {1:N3} | productive assets net of capital payables {2:N3} | other operating assets net {3:N3} | lease assets net of liabilities {4:N3} | debt {5:N3} | equity {6:N3}' -f $MinCash,$OpeningWcExCash,$OpeningProductiveAssets,$OpeningOtherOperating,$OpeningLeaseNet,$OpenDebt,$OpeningCoreEquity
    # Historical matching equity bridge. Security-related DT liabilities FY2024/25 are
    # indicated components of the tax note; open 2026 uses the allocation input above.
    $ic24 = 325.084d+11.882d+1.677d-(95.657d-$MinCash)-37.982d+2.978d+9.830d+8.782d
    $ic25 = 415.265d+48.543d+2.5d-(126.843d-$MinCash)-68.687d+8.242d+15.594d+9.531d
    $roic25 = (129.039d+3.5d+1.4d+2.1d)*(1d-.205d)/((($ic24+$ic25)/2))
    $roicTtm = (156.976d+2.1d+2.1d+1d)*(1d-.205d)/((($ic25+$SeptemberIC)/2))
    'Historical IC FY24/FY25 {0:N3}/{1:N3} | adjusted operating ROIC FY25 / TTM {2:P2}/{3:P2} (TTM denominator proxies opening with FY25)' -f $ic24,$ic25,$roic25,$roicTtm
}

$base = Evaluate $Assumptions $Rate

if ($Mode -eq 'Ranges') {
    '| Assumption | Low | High | Weighted at low | Weighted at high | Swing |'
    '|---|---:|---:|---:|---:|---:|'
    $tests = foreach ($parameter in $Ranges.Keys) {
        $original = $Assumptions[$parameter]
        $Assumptions[$parameter] = $Ranges[$parameter][0]
        $low = (Evaluate $Assumptions $Rate).Weighted
        $Assumptions[$parameter] = $Ranges[$parameter][1]
        $high = (Evaluate $Assumptions $Rate).Weighted
        $Assumptions[$parameter] = $original
        [pscustomobject]@{Key=$parameter; LowInput=$Ranges[$parameter][0]; HighInput=$Ranges[$parameter][1]; Low=$low; High=$high; Span=[math]::Abs($high-$low)}
    }
    foreach ($row in $tests | Sort-Object Span -Descending) {
        '| {0} | {1} | {2} | {3:N2} | {4:N2} | {5:N2} |' -f $row.Key,$row.LowInput,$row.HighInput,$row.Low,$row.High,$row.Span
    }
    return
}

Write-Constants $base
$lowerRate = Evaluate $Assumptions ($Rate-.01d)
$higherRate = Evaluate $Assumptions ($Rate+.01d)
$unleveredGrowth = Evaluate $Assumptions $Rate $true
$frozen = Evaluate $Assumptions $Rate $false $true
'| ID | P1 revenue | P5 revenue | P10 revenue | P10 growth | P10 margin | R | Reinvest/NOPAT | PV explicit | Terminal revenue | Terminal NOPAT | Terminal NI | Terminal investment | Term. borrow | Terminal FCFE | TV | PV terminal | Incremental NCI | Unfloored/share | Value/share | -100bp | +100bp | No new debt | P5 ratios held |'
'|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($id in $Cases.Keys) {
    $r = $base.Results[$id]
    '| {0} | {1:N1} | {2:N1} | {3:N1} | {4:P2} | {5:P2} | {6:P2} | {7:P2} | {8:N1} | {9:N1} | {10:N1} | {11:N1} | {12:N1} | {13:N1} | {14:N1} | {15:N1} | {16:N1} | {17:N1} | {18:N2} | {19:N2} | {20:N2} | {21:N2} | {22:N2} | {23:N2} |' -f $id,$r.Rows[0].Revenue,$r.Rows[4].Revenue,$r.Rows[9].Revenue,$r.Rows[9].Growth,$r.Rows[9].Margin,$r.R,$r.Reinvest,$r.PVFlows,$r.TerminalRevenue,$r.TerminalNOPAT,$r.TerminalNI,$r.TerminalInvestment,$r.TerminalBorrow,$r.TerminalFCFE,$r.TV,$r.PVTerminal,$r.IncrementalMinority,$r.Unfloored,$r.Value,$lowerRate.Results[$id].Value,$higherRate.Results[$id].Value,$unleveredGrowth.Results[$id].Value,$frozen.Results[$id].Value
}
'G recovery assets {0:N2} | claims {1:N2} | unfloored/share {2:N2} | value/share {3:N2}' -f $base.Results.G.Assets,$base.Results.G.Claims,$base.Results.G.Unfloored,$base.Results.G.Value
'Weighted base {0:N2} | lower rate {1:N2} | higher rate {2:N2} | no new borrowing {3:N2} | frozen ratios {4:N2}' -f $base.Weighted,$lowerRate.Weighted,$higherRate.Weighted,$unleveredGrowth.Weighted,$frozen.Weighted

if ($Mode -eq 'Schedules') {
    foreach ($id in $Cases.Keys) {
        $scenario = $base.Results[$id]
        ''
        '## '+$id+' '+$scenario.Name
        ''
        '| P | Search | YT ads | Network | Subs | Play & platforms | Devices | Cloud use | Apps | TPU | Waymo | Other Bets ex Waymo | Sales | TAC | Search/net operations | Consumer costs | Cloud costs | Other costs | Rent | Shared | SBC | D&A | EBIT | Interest | Tax | Pref. | Common NI | Capex | WC invest. | Other invest. | Borrowing | Owner CF |'
        '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($r in $scenario.Rows) {
            '| {0} | {1:N1} | {2:N1} | {3:N1} | {4:N1} | {5:N1} | {6:N1} | {7:N1} | {8:N1} | {9:N1} | {10:N1} | {11:N1} | {12:N1} | {13:N1} | {14:N1} | {15:N1} | {16:N1} | {17:N1} | {18:N1} | {19:N1} | {20:N1} | {21:N1} | {22:N1} | {23:N1} | {24:N1} | {25:N2} | {26:N1} | {27:N1} | {28:N1} | {29:N1} | {30:N1} | {31:N1} |' -f $r.Period,$r.Search,$r.YouTubeAds,$r.Network,$r.Subscriptions,$r.Platforms,$r.Devices,$r.CloudUse,$r.CloudApps,$r.TPU,$r.Waymo,($r.Other-$r.Waymo),$r.Revenue,$r.Cost.Tac,$r.Cost.Search,$r.Cost.Consumer,$r.Cost.Cloud,$r.Cost.Other,$r.Cost.Rent,$r.Cost.Shared,$r.Cost.SBC,$r.DA,$r.EBIT,$r.Interest,$r.CashTax,$r.Preferred,$r.NI,$r.Capex,$r.WC,$r.OtherInvestment,$r.Borrow,$r.Flow
        }
        ''
        '| P | Operating cash | WC ex cash | Productive assets | Other operating net | Op lease assets | Op lease liabilities | Invested capital | Debt | Equity | Balance difference |'
        '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($r in $scenario.Rows) {
            '| {0} | {1:N1} | {2:N1} | {3:N1} | {4:N1} | {5:N1} | {6:N1} | {7:N1} | {8:N1} | {9:N1} | {10:N6} |' -f $r.Period,$r.Cash,$r.NWC,$r.PPE,$r.OtherOperating,$r.OpLeaseAsset,$r.OpLeaseLiability,$r.IC,$r.Debt,$r.Equity,$r.Residual
        }
    }
}
