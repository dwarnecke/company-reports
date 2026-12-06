$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# USD billion other than shares in billions, rates and per-share values.
# MarketScreener Company Valuation, December 2026-28 estimates.
$street = @(
    @{ Year=2026; Revenue=[decimal]419.517; Income=[decimal]60.242; EpsA=[decimal]40562 }
    @{ Year=2027; Revenue=[decimal]422.998; Income=[decimal]46.748; EpsA=[decimal]33121 }
    @{ Year=2028; Revenue=[decimal]434.180; Income=[decimal]45.231; EpsA=[decimal]30655 }
)
[decimal]$sharesB = (480476*[decimal]1500 + [decimal]1403805594)/1000000000
[decimal]$septSharesB = (481584*[decimal]1500 + [decimal]1405974025)/1000000000
[decimal]$classRatio = 1500
[decimal]$baseRate = 0.0934
[decimal]$morningstarRate = 0.09
[decimal]$tax = 0.235
[decimal]$loanShare = [decimal]130.783/[decimal]776.536
[decimal]$baseCoupon = 0.041
[decimal]$refiCoupon = 0.048
[decimal]$utilitySpread = 0.0025
[decimal]$sbcRate = 0.0005
[decimal]$cashYieldFirst = 0.043
[decimal]$cashYieldLast = 0.035
[decimal]$retainedOtherCash = 30
[decimal]$excludedSeptCash = [decimal]136.739-$retainedOtherCash
[decimal]$geicoSwap = 0.330
[decimal]$fpiCash = [decimal]230.941-[decimal]15.400-$geicoSwap+$retainedOtherCash
[decimal]$fpiEquities = [decimal]333.359+$geicoSwap
[decimal]$dividends = 4.4
[decimal]$dividendGrowth = 0.035
[decimal]$dividendTaxRelief = 0.42
[decimal]$eDividendHaircut = 0.12
[decimal]$levinRailMultiple = 19
[decimal]$levinUtilityMultiple = 17
[decimal]$levinManufacturingMultiple = 16
[decimal]$levinUnderwritingMultiple = 10
# Berkshire 10-Q pp. 2, 10–11, 38 and 48–49, and Levin recap p. 3.
[decimal]$levinCash = [decimal]352.280 + [decimal]16.933
[decimal]$levinMarketableAfterTax = [decimal]335.515 + [decimal]22.055 - [decimal]0.21*([decimal]335.515-[decimal]108.462)
[decimal]$parentDebt = 20.4
[decimal]$railDebt = 23.5
[decimal]$utilityDebt = 61.5
[decimal]$energyCreditsP1 = 2.20
# Berkshire Nov. 7 operating earnings reconciliation, p. 2, and Stage 03 Q4.
$filedNineMonthNet = @{ Rail=[decimal]4.664; Utility=[decimal]3.617
    Manufacturing=[decimal]11.711; Underwriting=[decimal]4.800 }
[decimal]$energyCreditsQ4 = 0.55
$q4Rates = @{
    BNSF=[decimal]0.350; BHE=[decimal]0.165; Manufacturing=[decimal]0.171
    ServiceRetail=[decimal]0.111; McLane=[decimal]0.014; Pilot=[decimal]0.014
    GEICO=[decimal]0.095; Primary=[decimal]0.040; Reinsurance=[decimal]0.080
}
$caseParameters = @{
    A=@([decimal]0.0275,[decimal]0.10); B=@([decimal]0.0300,[decimal]0.10)
    C=@([decimal]0.0300,[decimal]0.10); D=@([decimal]0.0275,[decimal]0.10)
    E=@([decimal]0.0250,[decimal]0.10); F=@([decimal]0.0250,[decimal]0.0975)
    G=@([decimal]0.0250,[decimal]0.10); H=@([decimal]0.0265,[decimal]0.10)
}
$values = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot '04-refute-values.csv'))
$annual = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot '04-refute-annual.csv'))
$segments = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-model-segments.csv') | Where-Object Period -eq '1')
$quarter = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-model-period-one.csv') | Where-Object ID -eq 'A')
function Compound([decimal]$r,[int]$n) {
    [decimal]$product = 1
    for ($i=0; $i -lt $n; $i++) { $product *= 1+$r }
    $product
}
function MonthlyBlend([decimal]$previous,[decimal]$current) { ($previous+11*$current)/12 }
function Near([decimal]$actual,[decimal]$target,[string]$test) {
    if ([math]::Abs($actual-$target) -gt [decimal]0.000001) { throw "$test : $actual differs from $target" }
}
Near ([decimal]121/(Compound ([decimal]0.10) 2)) 100 'Known decimal test'
Write-Output 'Known decimal test passed: 121 / 1.10 / 1.10 = 100.'

$weight = @{}
[decimal]$totalProb = 0
[decimal]$distressProb = 0
[decimal]$original = 0
foreach ($case in $values) {
    $weight[$case.ID] = [decimal]$case.Probability
    $totalProb += $weight[$case.ID]
    $original += $weight[$case.ID]*[decimal]$case.Value
    if ($case.ID -eq 'I') { $distressProb = $weight.I }
}
Near $totalProb 1 'Total probability'
$surviving = $totalProb-$distressProb

foreach ($i in 1..2) {
    $previous = $street[$i-1]
    $current = $street[$i]
    $streetRevenue = MonthlyBlend $previous.Revenue $current.Revenue
    $streetNet = MonthlyBlend $previous.Income $current.Income
    $streetEps = $streetNet/$sharesB
    $nativeEps = (MonthlyBlend $previous.EpsA $current.EpsA)/$classRatio
    $impliedB = $streetNet/$nativeEps
    [decimal]$averageRevenue = 0
    [decimal]$averageNet = 0
    $rows = @($annual | Where-Object Period -eq ([string]$i))
    $caseA = $rows | Where-Object ID -eq A
    foreach ($row in $rows) {
        $averageRevenue += $weight[$row.ID]*[decimal]$row.Revenue/$surviving
        $averageNet += $weight[$row.ID]*[decimal]$row.NetCommon/$surviving
    }
    $caseRevenue = [decimal]$caseA.Revenue
    $caseNet = [decimal]$caseA.NetCommon
    $gap = $streetNet-$caseNet
    $scale = ($streetRevenue-$caseRevenue)*$caseNet/$caseRevenue
    $basisAndMargin = $gap-$scale
    $grossCashInterest = $excludedSeptCash*($cashYieldFirst+($cashYieldLast-$cashYieldFirst)*($i-1)/9)
    Write-Output ('P{0} consensus revenue {1:F6}, NI {2:F6}, fixed-share EPS {3:F6}, native converted EPS {4:F6}, implied B share count {5:F6}' -f
        $i,$streetRevenue,$streetNet,$streetEps,$nativeEps,$impliedB)
    Write-Output ('P{0} conditional weighted revenue {1:F6}, NI {2:F6}, EPS {3:F6}; A revenue {4:F6}, NI {5:F6}, EPS {6:F6}' -f
        $i,$averageRevenue,$averageNet,($averageNet/$sharesB),$caseRevenue,$caseNet,($caseNet/$sharesB))
    Write-Output ('P{0} NI gap {1:F6}; scale {2:F6}; unallocated basis plus margin {3:F6}; indicative foregone cash interest pre-/after-tax {4:F6}/{5:F6}' -f
        $i,$gap,$scale,$basisAndMargin,$grossCashInterest,($grossCashInterest*(1-$tax)))
}
foreach ($fiscal in $street) {
    Write-Output ('FY{0} source EPS B {1:F6}; fixed-share NI EPS {2:F6}; implied Class B share count {3:F6}' -f
        $fiscal.Year,($fiscal.EpsA/$classRatio),($fiscal.Income/$sharesB),($fiscal.Income*$classRatio/$fiscal.EpsA))
}

# Apply a single presentation convention at a time to the fixed operating paths.
# Portfolio carve-outs remove related income, preserve float and claims forecasts,
# and recalculate the affected reinvestment, borrowing and interest.
function Reprice([decimal]$rate,[bool]$competitivePerpetuity,[bool]$stripCash,[bool]$stripEquity) {
    [decimal]$weighted = 0
    foreach ($case in $values) {
        $id = $case.ID
        if ($id -eq 'I') { continue }
        $g,$returnOnCapital = $caseParameters[$id]
        [decimal]$fadeReturn = $returnOnCapital
        if ($competitivePerpetuity) { $fadeReturn = $rate }
        [decimal]$excess = $case.Excess
        if ($stripCash) { $excess += $fpiCash }
        if ($stripEquity) { $excess += $fpiEquities }
        [decimal]$pv = 0
        [decimal]$factor = 1
        [decimal]$deltaDebt = 0
        [decimal]$lostNet = 0
        $rows = @($annual | Where-Object ID -eq $id | Sort-Object {[int]$_.Period})
        foreach ($row in $rows) {
            $t = [int]$row.Period
            [decimal]$lostRevenue = 0
            [decimal]$lostRelief = 0
            if ($stripCash) { $lostRevenue = $fpiCash*($cashYieldFirst+($cashYieldLast-$cashYieldFirst)*($t-1)/9) }
            if ($stripEquity) {
                $dividend = $dividends*(Compound $dividendGrowth ($t-1))
                if ($id -eq 'E' -and $t -gt 1) { $dividend *= 1-$eDividendHaircut }
                $lostRevenue += $dividend
                $lostRelief = $dividendTaxRelief*$dividend/$dividends
            }
            $lostNet = $lostRevenue*(1-$sbcRate)*(1-$tax)+$lostRelief
            [decimal]$opexInvestment = $row.NetInvestment
            if (($stripCash -or $stripEquity) -and $t -ge 7) {
                $rawInvestment = $opexInvestment-[decimal]$row.GrowthInvestmentAdjustment
                $required = ($g/$returnOnCapital)*([decimal]$row.NOPAT-$lostNet)
                $opexInvestment = $rawInvestment+[math]::Max([decimal]0,$required-$rawInvestment)*($t-6)/4
            }
            $coupon = $baseCoupon+($refiCoupon-$baseCoupon)*($t-1)/10
            if ($id -eq 'G' -and $t -gt 1) { $coupon += $utilitySpread }
            $net = [decimal]$row.NetCommon-$lostNet-$deltaDebt*$coupon*(1-$tax)
            $borrowing = $opexInvestment*$loanShare
            $deltaDebt += $borrowing-[decimal]$row.NewDebt
            $factor *= 1+$rate
            $pv += ($net-$opexInvestment+$borrowing)/$factor
        }
        $couponTerminal = $refiCoupon
        if ($id -eq 'G') { $couponTerminal += $utilitySpread }
        $terminalNet = [decimal]$case.TerminalNet-$lostNet*(1+$g)-$deltaDebt*$couponTerminal*(1-$tax)
        $terminalNopat = [decimal]$case.TerminalNOPAT-$lostNet*(1+$g)
        $terminalCash = $terminalNet-($g/$fadeReturn)*$terminalNopat*(1-$loanShare)
        $equity = $excess+$pv+($terminalCash/($rate-$g))/$factor
        $weighted += $weight[$id]*[math]::Max($equity,[decimal]0)/$sharesB
    }
    $weighted
}
$replay = Reprice $baseRate $false $false $false
Near $replay $original 'Refute cash flow and terminal replay'
$morningstarRerate = Reprice $morningstarRate $false $false $false
$morningstarTerminal = Reprice $morningstarRate $true $false $false
$fpiCarveCash = Reprice $baseRate $false $true $false
$fpiCarveEquity = Reprice $baseRate $false $true $true
Write-Output ('Base {0:F8}; Morningstar rate {1:F8} effect {2:F8}; competitive endpoint {3:F8} effect {4:F8}' -f
    $original,$morningstarRerate,($morningstarRerate-$original),$morningstarTerminal,($morningstarTerminal-$morningstarRerate))
Write-Output ('FPI cash {0:F8} effect {1:F8}; equity {2:F8} effect {3:F8}. Added cash {4}, added stock {5}.' -f
    $fpiCarveCash,($fpiCarveCash-$original),$fpiCarveEquity,($fpiCarveEquity-$fpiCarveCash),$fpiCash,$fpiEquities)

# Levin: apply documented SOTP multiples to run-generated P1 earnings only.
# Segment EBIT is unaffected by refute changes R1-R4. Use filed segment debt
# and the model base interest rate to estimate the basis of segment earnings.
$levinShareOnly = $original*$sharesB/$septSharesB
[decimal]$levinOperatingReplacement = 0
[decimal]$levinPortfolioReplacement = 0
foreach ($case in $values) {
    $id = $case.ID
    if ($id -eq 'I') { continue }
    $rows = @($segments | Where-Object ID -eq $id)
    $ebit = @{}
    foreach ($row in $rows) { $ebit[$row.Segment] = [decimal]$row.EBIT }
    $railNet = ($ebit.BNSF-$railDebt*$baseCoupon)*(1-$tax)
    $utilityNet = ($ebit.BHE-$utilityDebt*$baseCoupon)*(1-$tax)+$energyCreditsP1
    $manufacturingNet = ($ebit.Manufacturing+$ebit.ServiceRetail+$ebit.McLane+$ebit.Pilot)*(1-$tax)
    $underwritingNet = ($ebit.GEICO+$ebit.Primary+$ebit.Reinsurance)*(1-$tax)
    $operations = $railNet*$levinRailMultiple+$utilityNet*$levinUtilityMultiple+
        $manufacturingNet*$levinManufacturingMultiple+$underwritingNet*$levinUnderwritingMultiple
    $levinOperatingReplacement += $weight[$id]*($operations+[decimal]$case.Excess)/$septSharesB
    $levinPortfolioReplacement += $weight[$id]*($operations+$levinCash+$levinMarketableAfterTax-$parentDebt)/$septSharesB
    Write-Output ('Levin diagnostic {0} P1 rail {1:F3}, utility {2:F3}, manufacturing etc. {3:F3}, underwriting {4:F3}, operating SOTP {5:F3}.' -f
        $id,$railNet,$utilityNet,$manufacturingNet,$underwritingNet,$operations)
}
Write-Output ('Levin shares {0:F8} effect {1:F8}; operations {2:F8} effect {3:F8}; portfolio {4:F8} effect {5:F8}; cash/bonds {6}; post-tax stocks and affiliates {7}; parent debt {8}.' -f
    $levinShareOnly,($levinShareOnly-$original),$levinOperatingReplacement,($levinOperatingReplacement-$levinShareOnly),
    $levinPortfolioReplacement,($levinPortfolioReplacement-$levinOperatingReplacement),$levinCash,$levinMarketableAfterTax,$parentDebt)
$quarterEbit = @{}
foreach ($row in $quarter) { $quarterEbit[$row.Segment] = [decimal]$row.Q4*$q4Rates[$row.Segment] }
$calRailNet = $filedNineMonthNet.Rail+($quarterEbit.BNSF-$railDebt*$baseCoupon/4)*(1-$tax)
$calUtilityNet = $filedNineMonthNet.Utility+($quarterEbit.BHE-$utilityDebt*$baseCoupon/4)*(1-$tax)+$energyCreditsQ4
$calManufacturingNet = $filedNineMonthNet.Manufacturing+
    ($quarterEbit.Manufacturing+$quarterEbit.ServiceRetail+$quarterEbit.McLane+$quarterEbit.Pilot)*(1-$tax)
$calUnderwritingNet = $filedNineMonthNet.Underwriting+
    ($quarterEbit.GEICO+$quarterEbit.Primary+$quarterEbit.Reinsurance)*(1-$tax)
$calendarOperations = $calRailNet*$levinRailMultiple+$calUtilityNet*$levinUtilityMultiple+
    $calManufacturingNet*$levinManufacturingMultiple+$calUnderwritingNet*$levinUnderwritingMultiple
$levinCalendar = $surviving*($calendarOperations+$levinCash+$levinMarketableAfterTax-$parentDebt)/$septSharesB
Write-Output ('Levin FY26 rail {0:F6}, utility {1:F6}, manufacturing etc. {2:F6}, underwriting {3:F6}; calendar value {4:F8}, effect {5:F8}.' -f
    $calRailNet,$calUtilityNet,$calManufacturingNet,$calUnderwritingNet,$levinCalendar,($levinCalendar-$levinPortfolioReplacement))
