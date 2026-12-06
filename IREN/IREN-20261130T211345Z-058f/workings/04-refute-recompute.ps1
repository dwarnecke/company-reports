param([switch]$Annual)

$ErrorActionPreference = 'Stop'

# Use the stated forecast drivers only. This script does not load model schedules or calculations.
. (Join-Path $PSScriptRoot '03-model-inputs.ps1')

# Published inputs, USD billions except rates and counts. IREN FY27 Q1 10-Q Notes 8, 11, 15-22, 25.
$r = [decimal]0.0493 + [decimal]0.0441
$leverage = [decimal]10.352 / [decimal]15.468
$shares = [decimal](424357381 + 34206417 + 6000440) / 1000000000
$issuedDebt = [decimal]0.388 + [decimal]0.700 - [decimal]0.180
$cash = [decimal]3.522 + [decimal]0.525 + [decimal]0.630 - [decimal]0.008 + [decimal]0.050 + $issuedDebt -
    [decimal]3.250 - [decimal]0.080 + [decimal]0.350 - [decimal]0.450 + [decimal]0.320 - [decimal]0.140
$reserved = [decimal]2.256 - [decimal]0.525
$openingPpe = [decimal]12.344 + [decimal]3.250 - [decimal]0.320
$openingDebt = [decimal]10.041 + [decimal]0.311 + $issuedDebt
$startCoreWc = [decimal]0.192 + [decimal]0.141 + [decimal]0.156 - [decimal]0.050 - [decimal]0.004 -
    [decimal]0.090 - [decimal]0.079 + [decimal]0.140
$startAdvances = [decimal]2.544 + [decimal]0.350
$startDeposits = [decimal]0.569 + [decimal]0.080
$startIntangibles = [decimal]0.456
$startAp = [decimal]2.493
$fixedNetAssets = [decimal]0.750 + [decimal]0.450 - [decimal]0.042
$assetsForSale = [decimal]0.070 * [decimal]0.60
$excess = $cash - [decimal]0.750 + $assetsForSale
$siteCip = $openingPpe - $GpuInUseAtNovember - $BuildingInUseAtNovember - $GpuCipAtNovember

# Gross face (carrying value plus issuance costs) and stated coupons by maturity, FY26 10-K Note 23.
# The FY27 Q1 10-Q Note 19 reports no change in terms and rounds the face amounts to millions.
$convertFace = [decimal[]](0.233389, 0.212310, 1.000, 1.150, 1.150, 3.000)
$convertRates = [decimal[]](0.035, 0.0325, 0, 0.0025, 0.0100, 0.0100)
$convertLastPeriod = @(4, 4, 5, 6, 7, 8)
$weights = [ordered]@{ A=[decimal]0.25; B=[decimal]0.35; C=[decimal]0.25; D=[decimal]0.05; E=[decimal]0.10 }
$published = [ordered]@{ A=[decimal]31.92; B=[decimal]0; C=[decimal]0; D=[decimal]0; E=[decimal]0 }

# Restated source rows in USD millions, FY26, September 2026 and September 2025. Latest 10-K F-7/F-10
# and the comparative 10-Q cash flow and income statements. Working capital rows are derived below.
$history = [ordered]@{
    Sales=[decimal[]](707.007,228,240.295); IntegratedAi=[decimal[]](128.795,200,7.347)
    Bitcoin=[decimal[]](578.212,28,232.948); Ebit=[decimal[]](-1046.714,-186,-76.405)
    Net=[decimal[]](-702.621,-263,384.611); Da=[decimal[]](417.729,148,85.226)
    Sbc=[decimal[]](205.023,106,72.405); Ppe=[decimal[]](4333.087,4824,280.611)
    SoftwareAndRights=[decimal[]](107.573,65,0); InvestingDeposits=[decimal[]](203.439,337,0.266)
    LeasedAssetDeposits=[decimal[]](10.184,0,0); CashAcquisitions=[decimal[]](92.483,-13,0)
    Receivables=[decimal[]](-29.434,-205,-13.090); OtherAssets=[decimal[]](0.494,4,0.169)
    Ap=[decimal[]](38.017,-11,3.489); OtherLiabilities=[decimal[]](49.506,53,48.679)
    Prepaids=[decimal[]](-67.727,-1,-12.647); Advances=[decimal[]](1841.662,645,22.457)
    Cfo=[decimal[]](2100.418,529,142.353); Impairments=[decimal[]](638.805,2,16.257)
    NetDisposalLoss=[decimal[]](24.908,-8,0.013)
}

# Check known 10% two-year discount before running the calculation.
$testDiscount = [decimal]1
foreach ($p in 1..2) { $testDiscount /= [decimal]1.10 }
if ([math]::Abs($testDiscount * 121 - 100) -gt [decimal]0.00000000000001) { throw 'Discount test failed' }

$trailing = [ordered]@{}
foreach ($key in $history.Keys) {
    $row = $history[$key]
    $trailing[$key] = $row[0] + $row[1] - $row[2]
}
$trailing['CoreWc'] = -($trailing.Receivables + $trailing.OtherAssets + $trailing.Ap + $trailing.OtherLiabilities + $trailing.Prepaids)
$trailing['WcAfterAdvances'] = $trailing.CoreWc - $trailing.Advances
$trailing['EbitExImpairmentDisposal'] = $trailing.Ebit + $trailing.Impairments + $trailing.NetDisposalLoss
$trailing['OwnerFlowBeforeFinancingAndNormalization'] = $trailing.Net + $trailing.Da - $trailing.Ppe - $trailing.WcAfterAdvances -
    $trailing.SoftwareAndRights - $trailing.InvestingDeposits - $trailing.LeasedAssetDeposits - $trailing.CashAcquisitions
if (($trailing.IntegratedAi + $trailing.Bitcoin) -ne $trailing.Sales) { throw 'Trailing sales do not reconcile.' }

function Get-CohortCharge([decimal]$Cost, [decimal]$Life, [decimal]$Elapsed) {
    if ($Elapsed -le 0 -or $Elapsed -ge $Life + 1) { return [decimal]0 }
    $start = [math]::Max([decimal]0, $Elapsed - 1)
    $years = [math]::Max([decimal]0, [math]::Min($Elapsed, $Life) - $start)
    $Cost * $years / $Life
}

function Get-RefuteForecast($Path, [decimal]$Rate, [bool]$CorrectCoupon, [bool]$RequireSupportedReturn,
    [bool]$NoNewDebt = $false, $Freeze = $null) {
    $prevPpe = $openingPpe
    $prevInt = $startIntangibles
    $prevAp = $startAp
    $prevWc = $startCoreWc - $startAdvances
    $prevDeposits = $startDeposits
    $prevRestricted = $reserved
    $prevDebt = $openingDebt
    $prevAssets = $prevPpe + $prevInt + $prevWc + $prevDeposits + $prevRestricted - $prevAp + $fixedNetAssets
    $prevEquity = $prevAssets - $prevDebt
    $prevSales = [decimal]0
    $nol = [decimal]1
    $interestCarry = [decimal]0
    $discount = [decimal]1
    $pvFlows = [decimal]0
    $hostUnitPrice = [decimal]1.55
    $gpuAdds = [decimal[]]::new(10)
    $siteAdds = [decimal[]]::new(10)
    $softwareAdds = [decimal[]]::new(10)

    $annualRows = for ($p = 1; $p -le 10; $p++) {
        $i = $p - 1
        $ms = $Path.Ms[$i]
        $nv = $Path.Nv[$i]
        $otherMw = $Path.Mw[$i]
        $capex = $Path.Capex[$i]
        $mining = [decimal]0
        if ($p -eq 1) {
            $ms = $Path.P1Ms[0] + $Path.P1Ms[1]
            $nv = $Path.P1Nv[0] + $Path.P1Nv[1]
            $otherMw = ($Path.P1Mw[0] * 7 + $Path.P1Mw[1] * 5) / 12
            $capex = $Path.P1Capex[0] + $Path.P1Capex[1]
            $mining = [decimal]0.012
        }
        $integratedAi = $ms + $nv + $otherMw * $Path.Price[$i] / 1000
        $hostingSales = $Path.Hosting[$i] * $hostUnitPrice / 1000
        $hostUnitPrice *= [decimal]1.02
        $sales = $integratedAi + $hostingSales + $mining
        $grossProfit = $sales - $integratedAi * $Path.Direct[$i] - $hostingSales * [decimal]0.25 - $mining * [decimal]0.70
        $sbc = [math]::Max($SbcFloor[$i], $sales * $Path.Sbc)
        $ebitda = $grossProfit - $sbc - $Path.Fixed[$i] - $sales * ($Path.Variable + $Path.Rd)
        $softwareAdds[$i] = $sales * $Path.Software
        $core = $sales * $Path.CoreWc[$i]
        $advance = $Path.Advances[$i]
        if ($null -ne $Freeze -and $p -gt 6) {
            $capex = $Freeze.Capex / $Freeze.Sales * $sales
            $core = $Freeze.CoreWc / $Freeze.Sales * $sales
            $advance = $Freeze.Advances / $Freeze.Sales * $sales
        }
        $ap = $capex * [decimal]0.12
        $plantAdds = $capex + $ap - $prevAp
        $cipAllocation = [decimal]0
        if ($p -eq 1) { $cipAllocation = $Path.CipFirstYear }
        if ($p -eq 2) { $cipAllocation = 1 - $Path.CipFirstYear }
        $gpuAdds[$i] = $plantAdds * $Path.GpuMix[$i] + $GpuCipAtNovember * $cipAllocation
        $siteAdds[$i] = $plantAdds * (1 - $Path.GpuMix[$i]) + $siteCip * $cipAllocation
        $plantDep = (Get-CohortCharge $GpuInUseAtNovember 4.5 $p) + (Get-CohortCharge $BuildingInUseAtNovember 18 $p)
        $amort = $OpeningIntangibleAmortization[$i]
        for ($vintage = 0; $vintage -le $i; $vintage++) {
            $age = [decimal]($i - $vintage) + [decimal]0.5
            $plantDep += (Get-CohortCharge $gpuAdds[$vintage] 5 $age) + (Get-CohortCharge $siteAdds[$vintage] 20 $age)
            $amort += Get-CohortCharge $softwareAdds[$vintage] 6 $age
        }
        $da = $plantDep + $amort
        $ebit = $ebitda - $da
        if ($null -ne $Freeze -and $p -gt 6) {
            $da = $Freeze.Da / $Freeze.Sales * $sales
            $plantDep = $da - $amort
            $ebit = $Freeze.Ebit / $Freeze.Sales * $sales
        }
        $lowCouponFace = [decimal]0
        $contractualCoupon = [decimal]0
        for ($j = 0; $j -lt $convertFace.Length; $j++) {
            if ($p -le $convertLastPeriod[$j]) {
                $lowCouponFace += $convertFace[$j]
                $contractualCoupon += $convertFace[$j] * $convertRates[$j]
            }
        }
        $coupon = $lowCouponFace * [decimal]0.0088
        if ($CorrectCoupon) { $coupon = $contractualCoupon }
        elseif ($p -le 4) {
            # Original model uses the reported total rounded to $0.1m.
            $lowCouponFace = [decimal]6.7457
            $coupon = $lowCouponFace * [decimal]0.0088
        }
        $interest = ($prevDebt - $lowCouponFace) * $Path.LoanRate + $coupon
        $claimable = $interestCarry + $interest
        $deduction = [math]::Min($claimable, [math]::Max([decimal]0, ($ebit + $da) * [decimal]0.30))
        $interestCarry = $claimable - $deduction
        $taxable = $ebit - $deduction
        $tax = [decimal]0
        if ($taxable -gt 0) {
            $use = [math]::Min($nol, $taxable * [decimal]0.80)
            $nol -= $use
            $tax = ($taxable - $use) * [decimal]0.25
        } else { $nol -= $taxable * [decimal]0.70 }
        $net = $ebit - $interest - $tax
        $wc = $core - $advance
        $wcInvest = $wc - $prevWc
        $restricted = $prevRestricted - $Path.CashRelease[$i]
        $other = $softwareAdds[$i] + $Path.Deposits[$i] - $prevDeposits + $restricted - $prevRestricted
        $invest = $capex + $wcInvest + $other - $da
        $borrow = [math]::Min($Path.LoanLimit[$i], $invest * $leverage)
        if ($NoNewDebt) { $borrow = [decimal]0 }
        $flow = $net - $invest + $borrow
        $debt = $prevDebt + $borrow
        $ppe = $prevPpe + $plantAdds - $plantDep
        $intangibles = $prevInt + $softwareAdds[$i] - $amort
        $assets = $ppe + $intangibles + $fixedNetAssets + $wc + $Path.Deposits[$i] + $restricted - $ap
        $equity = $prevEquity + $net - $flow
        $gap = $assets - $debt - $equity
        if ([math]::Abs($gap) -gt [decimal]0.000000000001) { throw "Unbalanced at $($Path.Name) P$p" }
        if ([math]::Abs($assets - $prevAssets - $invest) -gt [decimal]0.000000000001) { throw 'Net investment bridge failed' }
        $discount /= 1 + $Rate
        $pvFlows += $flow * $discount
        $growth = [decimal]0
        $incrementalMargin = [decimal]0
        if ($p -gt 1) {
            $growth = $sales / $prevSales - 1
            $incrementalMargin = ($ebit - $prevEbit) / ($sales - $prevSales)
        }
        [pscustomobject]@{
            P=$p; Date=([datetime]'2026-11-30').AddYears($p).ToString('yyyy-MM-dd'); Sales=$sales; Direct=$sales-$grossProfit; Sbc=$sbc;
            Ebit=$ebit; Da=$da; Interest=$interest; Tax=$tax; Net=$net; Capex=$capex; CoreWc=$core; Advances=$advance;
            WcInvestment=$wcInvest; Other=$other; Debt=$debt; Borrow=$borrow; CashFlow=$flow; Pv=$flow*$discount; Assets=$assets;
            Equity=$equity; Gap=$gap; Growth=$growth; IncrementalMargin=$incrementalMargin; Reinvestment=$invest;
            Nol=$nol; InterestCarry=$interestCarry
        }
        $prevPpe = $ppe
        $prevInt = $intangibles
        $prevWc = $wc
        $prevAp = $ap
        $prevDeposits = $Path.Deposits[$i]
        $prevRestricted = $restricted
        $prevAssets = $assets
        $prevDebt = $debt
        $prevEquity = $equity
        $prevSales = $sales
        $prevEbit = $ebit
    }

    $g = $Path.Growth
    $return = $Rate
    if ($Path.Return -gt 0 -and -not $RequireSupportedReturn) { $return = $Path.Return }
    $p11Ebit = $ebit * (1 + $g)
    $p11Nopat = $p11Ebit * [decimal]0.75
    $p11Interest = $prevDebt * $Path.LoanRate
    $p11Deduction = [math]::Min($p11Interest, ($p11Ebit + $da * (1 + $g)) * [decimal]0.30)
    $p11Tax = [math]::Max([decimal]0, $p11Ebit - $p11Deduction) * [decimal]0.25
    $p11Net = $p11Ebit - $p11Interest - $p11Tax
    $p11Invest = $p11Nopat * $g / $return
    $p11Borrow = $leverage * $p11Invest
    if ($NoNewDebt) { $p11Borrow = [decimal]0 }
    $p11Flow = $p11Net - $p11Invest + $p11Borrow
    $terminal = $p11Flow / ($Rate - $g)
    $raw = ($pvFlows + $terminal * $discount + $excess) / $shares
    [pscustomobject]@{
        Annual=$annualRows; PvFlow=$pvFlows; Terminal=$terminal; PvTerminal=$terminal*$discount;
        Nopat=$p11Nopat; Reinvest=$p11Invest; TermBorrow=$p11Borrow; TermFlow=$p11Flow; R=$return; G=$g;
        Value=[math]::Max([decimal]0,$raw); Raw=$raw
    }
}

$weightTotal = [decimal]0
foreach ($probability in $weights.Values) { $weightTotal += $probability }
if ($weightTotal -ne 1) { throw 'Weights do not sum to 1.' }

$recovery = $cash * [decimal]0.50 + $reserved * [decimal]0.90 + $GpuInUseAtNovember * [decimal]0.55 +
    $GpuCipAtNovember * [decimal]0.45 + $BuildingInUseAtNovember * [decimal]0.70 + $siteCip * [decimal]0.42 +
    ($startCoreWc + [decimal]0.169) * [decimal]0.40 + $startDeposits * [decimal]0.50 +
    $startIntangibles * [decimal]0.15 + $assetsForSale
$claims = $openingDebt + $startAp + [decimal]0.169 + $startAdvances * [decimal]0.55 + [decimal]0.10 + [decimal]0.35
$eRaw = ($recovery - $claims) / (1 + $r) / $shares
$plantRecovery = $GpuInUseAtNovember * [decimal]0.55 + $GpuCipAtNovember * [decimal]0.45 +
    $BuildingInUseAtNovember * [decimal]0.70 + $siteCip * [decimal]0.42

'Verified source constants and September trailing baseline (USD millions for baseline)'
[pscustomobject]@{ Rate=$r; L=$leverage; SharesBn=$shares; ExcessAssets=$excess; OpeningDebt=$openingDebt; WeightTotal=$weightTotal }
[pscustomobject]$trailing | Format-List | Out-String
$weighted = [decimal[]](0, 0, 0)
foreach ($id in $Paths.Keys) {
    $path = $Paths[$id]
    $legacy = Get-RefuteForecast $path $r $false $false
    $coupon = Get-RefuteForecast $path $r $true $false
    $fixed = Get-RefuteForecast $path $r $true $true
    if ([math]::Round($legacy.Value, 2) -ne $published[$id]) { throw "Published per-share value failed reproduction, $id." }
    $legacyFrozen = Get-RefuteForecast $path $r $false $false $false $legacy.Annual[5]
    $minus = Get-RefuteForecast $path ($r - [decimal]0.01) $true $true
    $plus = Get-RefuteForecast $path ($r + [decimal]0.01) $true $true
    $noDebt = Get-RefuteForecast $path $r $true $true $true
    $frozen = Get-RefuteForecast $path $r $true $true $false $fixed.Annual[5]
    $weighted[0] += $legacy.Value * $weights[$id]
    $weighted[1] += $coupon.Value * $weights[$id]
    $weighted[2] += $fixed.Value * $weights[$id]
    $p1 = $fixed.Annual[0]
    $p6 = $fixed.Annual[5]
    $p10 = $fixed.Annual[9]
    $early = $path.P1Ms[0] + $path.P1Nv[0] + $path.P1Mw[0] * $path.Price[0] / 1000 * 7 / 12 + [decimal]0.012
    $late = $path.P1Ms[1] + $path.P1Nv[1] + $path.P1Mw[1] * $path.Price[0] / 1000 * 5 / 12
    if ([math]::Abs($early + $late - $p1.Sales) -gt [decimal]0.000000000001) { throw 'P1 slices do not total.' }
    [pscustomobject]@{
        ID=$id; Rebuilt=$legacy.Value; RawRebuilt=$legacy.Raw; AfterCoupon=$coupon.Value; Corrected=$fixed.Value; Raw=$fixed.Raw;
        RebuiltFrozen=$legacyFrozen.Raw; RateMinus=$minus.Raw; RatePlus=$plus.Raw; WithoutNewDebt=$noDebt.Raw; FreezeP6=$frozen.Raw;
        DecJun=$early; JulNov=$late; P1OwnerFlow=$p1.CashFlow; P1Interest=$p1.Interest; P1CashCapex=$p1.Capex;
        P6Margin=$p6.Ebit/$p6.Sales; P6DaRatio=$p6.Da/$p6.Sales; P6CapexRatio=$p6.Capex/$p6.Sales;
        P6CoreRatio=$p6.CoreWc/$p6.Sales; P6AdvanceRatio=$p6.Advances/$p6.Sales;
        P10Margin=$p10.Ebit/$p10.Sales; P10Growth=$p10.Growth; P10IncrementalMargin=$p10.IncrementalMargin;
        P10GpuSpendPerAddedOrReplacedMw=$path.Capex[9] * $path.GpuMix[9] * 1000 /
            ($path.Mw[9] / $GpuLife + $path.Mw[9] - $path.Mw[8]);
        P10Reinvestment=$p10.Reinvestment; P10Debt=$p10.Debt; P10OperatingAssets=$p10.Assets; P10OperatingEquity=$p10.Equity;
        PVExplicit=$fixed.PvFlow; Nopat11=$fixed.Nopat; Reinvest11=$fixed.Reinvest; Borrow11=$fixed.TermBorrow;
        Flow11=$fixed.TermFlow; Terminal=$fixed.Terminal; PVTerminal=$fixed.PvTerminal
    } | Format-List | Out-String
    if ($Annual) {
        $fixed.Annual | ConvertTo-Csv -NoTypeInformation
    }
}
[pscustomobject]@{
    ID='E'; Assets=$recovery; Claims=$claims; Raw=$eRaw; Value=[math]::Max([decimal]0,$eRaw);
    BreakEvenPpeRecovery=($claims - $recovery + $plantRecovery) / $openingPpe
} | Format-List | Out-String
$steadySales = $Paths.A.Mw[9] * $Paths.A.Price[9] / 1000
$p10CashCostRatio = $Paths.A.Direct[9] + $Paths.A.Variable + $Paths.A.Fixed[9] / $steadySales + $Paths.A.Rd + $Paths.A.Sbc
$p10AdvanceAndCapexPayable = ($Paths.A.Advances[9] + $Paths.A.Capex[9] * [decimal]0.12) * 1000 / $Paths.A.Mw[9]
$representativeNetCap = 60 - $p10AdvanceAndCapexPayable
[pscustomobject]@{
    RebuiltWeighted=$weighted[0]; CouponWeighted=$weighted[1]; CorrectedWeighted=$weighted[2];
    CouponEffect=$weighted[1]-$weighted[0]; ReturnEffect=$weighted[2]-$weighted[1];
    EquinixCashReturn=([decimal]5.341-[decimal]0.139)/[decimal]19.965;
    IrenIllustrativeNewMoneyReturn=([decimal]20 * (1 - $p10CashCostRatio) - [decimal]40 / 5 - [decimal]20 / 20) * [decimal]0.75 / 60;
    IrenIllustrativeReturnNetOfFunding=([decimal]20 * (1 - $p10CashCostRatio) - [decimal]40 / 5 - [decimal]20 / 20) *
        [decimal]0.75 / $representativeNetCap;
    IrenPublished22mReturnNetOfFunding=([decimal]22 * (1 - $p10CashCostRatio) - [decimal]40 / 5 - [decimal]20 / 20) *
        [decimal]0.75 / $representativeNetCap
} | Format-List | Out-String
