param([switch]$Details)
$ErrorActionPreference = 'Stop'

# Consensus observations, diagnostic only. MarketScreener Projected Income
# Statement and Financial Ratios; SEC 10-Q actuals through September 2026.
$consRevenue = [decimal[]]@(32.87,66.89,275.7)
$consNI = [decimal[]]@(-896.2,-704.5,-613.1)
$consPublishedEPS = [decimal[]]@(-2.789,-2.586,-2.143)
$fy27QuarterRevenue = [decimal[]]@(11.43,13.62,17.34,22.87)
$fy28Q1toQ3Revenue = [decimal[]]@(33.12,46.95,73.00)
$fy26Q4QuotedNI = [decimal]-201.7
$fy27QuarterNI = [decimal[]]@(-170.1,-171.1,-167.9,-172.1)

# Mirae Asset Securities, Nov 3 2026, printed pp. 42-43, Tables 21-23.
$outsideShares = [decimal]265.3
$outsideRates = [decimal[]]@(0.171,0.171,0.171,0.161,0.151,0.141,0.139,0.137,0.135,0.133)
$outsideG = [decimal]0.03
$outsideEndYears = 9
$outsideStubMonths = 1
$outsideEndFCFF = [decimal]3042.6
$outsideEndDiscountFactor = [decimal]0.245
$outsideEndCapex = [decimal]263.4
$outsideEndDA = [decimal]30
$outsideEndWCI = [decimal]-541.4

# Simply Wall St 27 Nov platform DCF. The published P10 FCFE and terminal
# value are rounded; infer the growth convention only for this diagnostic.
$swsDiscount = [decimal]0.0923
$swsClosingFCFE = [decimal]4500
$swsTerminal = [decimal]88700
$swsLegalUnits = [decimal]265.816057
# 9 Nov community Valuator and the range in Hilo's 29 Jun report interpretation.
$communityDiscount = [decimal]0.0906
$communityShares = [decimal]34.84
$communityPE = [decimal]68.62
$bernsteinMultipleLow = [decimal]25
$bernsteinMultipleHigh = [decimal]30

$controlFactor = [decimal]1
foreach ($i in 1..2) { $controlFactor *= [decimal]1.25 }
if ([decimal]100 / $controlFactor -ne [decimal]64) { throw 'Decimal PV control failed.' }

# Reuse the verified Refute driver inputs and calculation engine. No outside
# observation enters that engine. All convention changes are applied below.
$null = . (Join-Path $PSScriptRoot '05-refute-independent.ps1')
$paths = [ordered]@{}
$survivalMass = [decimal]0
foreach ($id in $scenarios.Keys) {
    $paths[$id] = Calculate-Path $id $rate $leverage $verifiedProtectedReturn
    $survivalMass += $scenarios[$id].Probability
}

# Use the filed YTD actual to isolate Q4 2026. Scale the FY27 quarterly
# revenue profile to its separately published annual mean. Forecast NI is
# prorated from the annual means because the quarterly earnings bases differ.
$q4_26Rev = $consRevenue[0] - $nine26[0]
$q4_27Rev = $consRevenue[1] * $fy27QuarterRevenue[3] / (Sum-Money $fy27QuarterRevenue)
$q4_28Rev = $consRevenue[2] - (Sum-Money $fy28Q1toQ3Revenue)
$q4_26NI = $consNI[0] - $nine26[2]
$monthlyP1 = @(
    @{ Revenue = ($q4_26Rev - $q4_27Rev) / 3 + $consRevenue[1]
       NI = $q4_26NI / 3 + $consNI[1] * 11 / 12 }
    @{ Revenue = ($q4_27Rev - $q4_28Rev) / 3 + $consRevenue[2]
       NI = $consNI[1] / 12 + $consNI[2] * 11 / 12 }
)
Write-Output "Q4 revenue FY26/FY27/FY28 $q4_26Rev / $q4_27Rev / $q4_28Rev."
Write-Output "FY26 Q4 net income annual residual $q4_26NI vs direct quarterly $fy26Q4QuotedNI; FY27 direct quarterly net sum $(Sum-Money $fy27QuarterNI)."
for ($i = 0; $i -lt 3; $i++) {
    Write-Output ('FY{0} implied shares if matching numerator and EPS {1:F3}m' -f (26+$i),($consNI[$i] / $consPublishedEPS[$i]))
}
for ($i = 0; $i -lt 2; $i++) {
    $wr = [decimal]0
    $wn = [decimal]0
    foreach ($id in $paths.Keys) {
        $wr += $scenarios[$id].Probability * $paths[$id].Rows[$i].Revenue
        $wn += $scenarios[$id].Probability * $paths[$id].Rows[$i].NI
    }
    $likely = $paths.R.Rows[$i]
    $outside = $monthlyP1[$i]
    $incomeGap = $outside.NI - $likely.NI
    $scale = ($outside.Revenue - $likely.Revenue) * ($likely.NI / $likely.Revenue)
    Write-Output ('P{0} consensus {1:F6} / {2:F6} / {3:F6}; conditional weighted {4:F6} / {5:F6} / {6:F6}; R {7:F6} / {8:F6} / {9:F6}' -f ($i+1),$outside.Revenue,$outside.NI,($outside.NI/$diluted),($wr/$survivalMass),($wn/$survivalMass),($wn/$survivalMass/$diluted),$likely.Revenue,$likely.NI,($likely.NI/$diluted))
    Write-Output ('P{0} unconditional covered subtotal {1:F6} / {2:F6} / {3:F6}; NI gap {4:F6}; scale {5:F6}; combined basis and margin {6:F6}' -f ($i+1),$wr,$wn,($wn/$diluted),$incomeGap,$scale,($incomeGap-$scale))
}
Write-Output ('Mirae diagnostic only: last-year FCFF convention implies terminal PV {0:F3}m; last-year net reinvestment {1:F3}m.' -f ($outsideEndFCFF * (1+$outsideG)/($outsideRates[-1]-$outsideG)*$outsideEndDiscountFactor),($outsideEndCapex-$outsideEndDA+$outsideEndWCI))

# Decimal monthly equivalent, using Newton updates and repeated multiplication.
# This keeps the 30-day December stub on the same effective annual rate.
function Get-MonthlyFactor([decimal]$AnnualRate) {
    $target = 1 + $AnnualRate
    $root = 1 + $AnnualRate / 12
    foreach ($iteration in 1..12) {
        $power = [decimal]1
        foreach ($month in 1..11) { $power *= $root }
        $root -= ($power * $root - $target) / (12 * $power)
    }
    return $root
}

function Measure-BridgeValue {
    param([hashtable]$Choice)
    $valuation = [decimal]0
    $values = [ordered]@{}
    foreach ($id in $scenarios.Keys) {
        $selected = !$Choice.EarlyIds -or $id -in $Choice.EarlyIds
        $yearCount = 10
        $stubMonths = 0
        if ($selected) {
            $yearCount = [int]$Choice.Years
            $stubMonths = [int]$Choice.StubMonths
        }
        $stub = [decimal]$stubMonths / 12
        $forecast = $paths[$id]
        $paidDebt = [decimal]0
        if ($Choice.Unlevered) {
            # Zero financing debt in the projection also recalculates annual loss
            # banks without an interest deduction. Opening net debt is then
            # reconciled as a financing claim outside the FCFF.
            $forecast = & {
                $dateEquity = $dateEquity + $openingDebt
                $openingDebt = [decimal]0
                Calculate-Path $id $rate 0 $verifiedProtectedReturn
            }
            if ($Choice.DeductDebt) { $paidDebt = $openingDebt }
        }

        $runOffUS = [decimal]0
        $runOffUK = $initialUKNOL
        $pvFactor = [decimal]1
        $explicitPV = [decimal]0
        foreach ($i in 1..$yearCount) {
            $row = $forecast.Rows[$i-1]
            $periodRate = $rate
            if ($Choice.ConstantDiscount) { $periodRate = $Choice.ConstantDiscount }
            if ($Choice.OutsideDiscount) {
                # P1 ends in FY27 and P9 in FY35. FY26 already elapsed except
                # for the opening December, which is included in P1.
                $periodRate = $outsideRates[[math]::Min($i,$outsideRates.Count-1)]
            }
            $pvFactor /= 1 + $periodRate
            $explicitPV += $row.OwnerCash * $pvFactor
            $runOffUS = (Tax-Ledger ($row.EBIT * $usFraction - $row.Interest) $runOffUS $usTaxRate $usUse).Balance
            $runOffUK = (Tax-Ledger ($row.EBIT * (1-$usFraction)) $runOffUK $ukTaxRate $ukUse).Balance
        }
        $last = $forecast.Rows[$yearCount-1]
        $closingEBIT = $last.EBIT
        $closingInvestment = $last.Investment
        $closingDebt = $last.Debt
        $closingRevenue = $last.Revenue
        $closingNI = $last.NI
        $terminalRate = $rate
        if ($Choice.ConstantDiscount) { $terminalRate = $Choice.ConstantDiscount }
        if ($Choice.OutsideDiscount) { $terminalRate = $outsideRates[-1] }
        if ($stub -gt 0) {
            $next = $forecast.Rows[$yearCount]
            $monthlyFactor = Get-MonthlyFactor $terminalRate
            foreach ($month in 1..$stubMonths) { $pvFactor /= $monthlyFactor }
            $explicitPV += $next.OwnerCash * $stub * $pvFactor
            $runOffUS = (Tax-Ledger (($next.EBIT * $usFraction - $next.Interest) * $stub) $runOffUS $usTaxRate $usUse).Balance
            $runOffUK = (Tax-Ledger ($next.EBIT * (1-$usFraction) * $stub) $runOffUK $ukTaxRate $ukUse).Balance
            $closingEBIT = $last.EBIT * (1-$stub) + $next.EBIT * $stub
            $closingInvestment = $last.Investment * (1-$stub) + $next.Investment * $stub
            $closingDebt += $next.Borrowing * $stub
            $closingRevenue = $last.Revenue * (1-$stub) + $next.Revenue * $stub
            $closingNI = $last.NI * (1-$stub) + $next.NI * $stub
        }

        $g = $scenarios[$id].Growth
        if ($Choice.OutsideGrowth) { $g = $outsideG }
        if ($Choice.GrowthOverride) { $g = $Choice.GrowthOverride }
        $nextEBIT = $closingEBIT * (1 + $g)
        $nextInterest = $closingDebt * $debtRate
        $nopat = $nextEBIT * (1 - $taxRate)
        $investment = $nopat * $g / $rate
        if ($Choice.LastFlowReinvestment) { $investment = $closingInvestment * (1 + $g) }
        $nextBorrowing = [decimal]0
        if (!$Choice.Unlevered) { $nextBorrowing = $investment * $leverage }
        $terminalCF = $nopat - $nextInterest * (1-$usTaxRate) - $investment + $nextBorrowing
        $terminalPV = $terminalCF / ($terminalRate-$g) * $pvFactor
        $taxAsset = Get-FiniteTaxPV ($nextEBIT * $usFraction - $nextInterest) ($nextEBIT * (1-$usFraction)) $runOffUS $runOffUK $g $terminalRate $pvFactor
        $cash = $valueCash
        if (!$Choice.ExcessOnly) { $cash += $reserve }
        if ($Choice.GrowEndOwnerCash) {
            $terminalPV = $last.OwnerCash * (1+$g) / ($terminalRate-$g) * $pvFactor
            $taxAsset = [decimal]0
        }
        if ($Choice.NoCash) { $cash = [decimal]0 }
        if ($selected -and $Choice.ExitEVSales) {
            $terminalPV = $Choice.ExitEVSales * $closingRevenue * $pvFactor
            $taxAsset = [decimal]0
        }
        if ($Choice.ExitPE) {
            # The community method values equity solely at the discounted
            # exit multiple, with no separate interim or balance sheet PV.
            $terminalPV = $Choice.ExitPE * $closingNI * $pvFactor
            $explicitPV = [decimal]0
            $taxAsset = [decimal]0
            $cash = [decimal]0
        }
        $raw = ($explicitPV + $terminalPV + $taxAsset + $cash - $paidDebt) / $Choice.Shares
        $floored = [math]::Max([decimal]0,$raw)
        $valuation += $scenarios[$id].Probability * $floored
        $values[$id] = $floored
    }
    # F's original nominal recovery is negative, so its floored value is zero
    # under any of the positive discount factor and share count conventions.
    if ($failureProceeds -gt 0) { throw 'Update the F bridge for positive distress recovery.' }
    return [pscustomobject]@{ Value=$valuation; ByOutcome=$values }
}

function New-BridgeInputs {
    return @{ Shares=$diluted; Years=10; StubMonths=0; Unlevered=$false; OutsideDiscount=$false
        OutsideGrowth=$false; LastFlowReinvestment=$false; ExcessOnly=$true; DeductDebt=$true }
}

function Write-Bridge([string]$Name,[array]$Steps) {
    Write-Output "Bridge: $Name"
    $c = New-BridgeInputs
    $result = Measure-BridgeValue $c
    foreach ($step in $Steps) {
        foreach ($key in $step.Set.Keys) { $c[$key]=$step.Set[$key] }
        $nextResult = Measure-BridgeValue $c
        Write-Output ('{0} | delta {1:F9} | running {2:F9}' -f $step.Label,($nextResult.Value-$result.Value),$nextResult.Value)
        if ($Details) { Write-Output ($nextResult.ByOutcome | ConvertTo-Json -Compress) }
        $result = $nextResult
    }
}

$result = Measure-BridgeValue (New-BridgeInputs)
if ([math]::Abs($result.Value - $after) -gt [decimal]0.000000001) { throw "Bridge base failed: $($result.Value)." }
Write-Output ('Base weighted {0:F9}' -f $result.Value)
$miraeSteps = @(
    @{ Label='June-plus-Commerce published denominator'; Set=@{ Shares=$outsideShares } }
    @{ Label='Cash flow to firm and net equity bridge'; Set=@{ Unlevered=$true } }
    @{ Label='Explicit horizon through December 2035'; Set=@{ Years=$outsideEndYears; StubMonths=$outsideStubMonths } }
    @{ Label='Fiscal-year WACC schedule'; Set=@{ OutsideDiscount=$true } }
    @{ Label='Three percent terminal growth'; Set=@{ OutsideGrowth=$true } }
    @{ Label='Grow last-year reinvestment with revenue'; Set=@{ LastFlowReinvestment=$true } }
    @{ Label='Gross instead of excess liquidity'; Set=@{ ExcessOnly=$false } }
    @{ Label='Zero financing debt in equity bridge'; Set=@{ DeductDebt=$false } }
)
Write-Bridge 'Mirae Asset' $miraeSteps
$swsGrowth = ($swsDiscount*$swsTerminal - $swsClosingFCFE) / ($swsTerminal+$swsClosingFCFE)
Write-Output "Approximate Simply Wall St terminal growth inferred from rounded FCFE and terminal value: $swsGrowth"
Write-Bridge 'Simply Wall St platform DCF' @(
    @{ Label='Constant 9.23 percent cost of equity'; Set=@{ ConstantDiscount=$swsDiscount } }
    @{ Label='Approximate platform terminal growth'; Set=@{ GrowthOverride=$swsGrowth } }
    @{ Label='Terminal capitalizes last-year FCFE'; Set=@{ GrowEndOwnerCash=$true } }
    @{ Label='Approximate shares-on-issue basis'; Set=@{ Shares=$swsLegalUnits } }
    @{ Label='No separate excess cash in equity bridge'; Set=@{ NoCash=$true } }
)
Write-Bridge 'Simply Wall St November 9 community Valuator' @(
    @{ Label='Three-year explicit horizon'; Set=@{ Years=3 } }
    @{ Label='9.06 percent rate from calculation'; Set=@{ ConstantDiscount=$communityDiscount } }
    @{ Label='Published community share count'; Set=@{ Shares=$communityShares } }
    @{ Label='Discounted exit PE becomes sole equity value'; Set=@{ ExitPE=$communityPE } }
)
foreach ($multiple in @($bernsteinMultipleLow,$bernsteinMultipleHigh)) {
    Write-Bridge "Hilo account of Bernstein, $multiple times case" @(
        @{ Label='Cash flow to firm and equity reconciliation'; Set=@{ Unlevered=$true } }
        @{ Label='C and U end in December 2030'; Set=@{ EarlyIds=@('C','U'); Years=4; StubMonths=1 } }
        @{ Label="C and U terminal at $multiple times EV to sales"; Set=@{ ExitEVSales=$multiple } }
    )
}

