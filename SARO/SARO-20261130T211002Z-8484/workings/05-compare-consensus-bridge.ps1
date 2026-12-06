$ErrorActionPreference = 'Stop'

# USD millions and millions of NYSE SARO common shares.
# MarketScreener, projected annual and quarterly income statements, November 30, 2026.
$street = @{
    Sales27 = [decimal]7152; Sales28 = [decimal]7794
    Income27 = [decimal]475.2; Income28 = [decimal]572
    SalesQ426 = [decimal]1787; SalesQ427 = [decimal]1939
    IncomeQ426 = [decimal]123.8; IncomeQ427 = [decimal]135.4
    AnnualSales26 = [decimal]6576; AnnualIncome26 = [decimal]395.2
    FiledSales9M = [decimal]4783.999; FiledIncome9M = [decimal]270.007
    Shares = [decimal]322.408
}
# Simply Wall St, SARO Valuation, November 27, 2026 snapshot.
$simplyWall = @{
    Rate = [decimal]0.0881; Year10Pv = [decimal]531.2; TerminalValue = [decimal]26200
}
# MCH Analysis, DCF and evidence ledger, November 27 market data vintage.
$mch = @{
    Rate = [decimal]0.085; Horizon = 5; ExitMultiple = [decimal]19
    Shares = [decimal]335; NetDebt = [decimal]2100; GordonGrowth = [decimal]0.025
}
# Levin Capital Strategies, Q3 earnings recap, November 6, 2026.
$levinMultiple = [decimal]16

# Reuse the approved drivers and calculation functions for diagnostics only.
$refutePath = Join-Path $PSScriptRoot '04-refute-valuation.ps1'
$refute = Get-Content -LiteralPath $refutePath -Raw
$definitions = $refute.Split([string[]]@('# Each step isolates the effect of a correction'), 2,
    [StringSplitOptions]::None)[0]
. ([scriptblock]::Create($definitions)) | Out-Null
$opening = Get-Opening $true $true

function Get-Rebased([decimal]$Q426, [decimal]$Q427, [decimal]$FY27, [decimal]$FY28) {
    @(($Q426 / 3 + ($FY27 - $Q427 / 3)), ($Q427 / 3 + $FY28 * 11 / 12))
}

$knownTest = Get-Rebased 30 60 120 240
if ($knownTest[0] -ne 110 -or $knownTest[1] -ne 240 -or (Get-Factor 0.10 2) -ne 1.21) {
    throw 'Known fiscal splice or compounding check failed.'
}
$valuation = [ordered]@{}
$cases = [ordered]@{}
$baseWeighted = [decimal]0
foreach ($id in @('A', 'B', 'C')) {
    $case = $caseInputs[$id].Clone()
    if ($id -eq 'A') { $case.R = [decimal]0 }
    $cases[$id] = $case
    $valuation[$id] = Measure-Business $case $opening $r 0 $true $false $false
    $baseWeighted += $weights[$id] * $valuation[$id].Value
}
if ([math]::Abs($baseWeighted - [decimal]22.3745911163) -gt [decimal]0.000001) {
    throw 'Corrected opening valuation did not reproduce.'
}

$sales = Get-Rebased $street.SalesQ426 $street.SalesQ427 $street.Sales27 $street.Sales28
$income = Get-Rebased $street.IncomeQ426 $street.IncomeQ427 $street.Income27 $street.Income28
$salesAnnualFallback = $street.AnnualSales26 - $street.FiledSales9M
$incomeAnnualFallback = $street.AnnualIncome26 - $street.FiledIncome9M
$alternativeSales = @(($salesAnnualFallback / 3 + $street.Sales27 * 11 / 12),
    ($street.Sales27 / 12 + $street.Sales28 * 11 / 12))
$alternativeIncome = @(($incomeAnnualFallback / 3 + $street.Income27 * 11 / 12),
    ($street.Income27 / 12 + $street.Income28 * 11 / 12))

$consensusRows = foreach ($index in 0..1) {
    $directSales = [decimal]0
    $directIncome = [decimal]0
    foreach ($id in $cases.Keys) {
        $row = $valuation[$id].Rows[$index]
        $directSales += $weights[$id] * $row.Sales
        $directIncome += $weights[$id] * $row.NI
    }
    $caseA = $valuation.A.Rows[$index]
    $scale = ($sales[$index] - $caseA.Sales) * $caseA.NI / $caseA.Sales
    $gap = $income[$index] - $caseA.NI
    [pscustomobject]@{
        Period = $index + 1; StreetSales = $sales[$index]; StreetNI = $income[$index]
        StreetEPS = $income[$index] / $shares
        StreetEPSAtVendorShares = $income[$index] / $street.Shares
        WeightedSales = $directSales; WeightedNI = $directIncome; WeightedEPS = $directIncome / $shares
        GoingConcernSales = $directSales / (1 - $weights.D)
        GoingConcernNI = $directIncome / (1 - $weights.D)
        GoingConcernEPS = $directIncome / ((1 - $weights.D) * $shares)
        A_Sales = $caseA.Sales; A_NI = $caseA.NI; A_EPS = $caseA.NI / $shares
        Gap = $gap; Scale = $scale; BasisPlusMargin = $gap - $scale
        AlternateSales = $alternativeSales[$index]; AlternateNI = $alternativeIncome[$index]
    }
}
$consensusRows | Format-List | Out-String -Width 160

function Measure-Bridge([hashtable]$settings) {
    $value = [decimal]0
    foreach ($id in $cases.Keys) {
        $case = $cases[$id]
        $refuted = $valuation[$id]
        $rate = $settings.Rate
        $years = $settings.Years
        $last = $refuted.Rows[$years - 1]
        $growth = $case.Growth
        if ($settings.ContainsKey('Growth')) { $growth = $settings.Growth }
        $returnOnNew = $refuted.MarginalReturn
        if ($settings.ReturnAtRate) { $returnOnNew = $rate }
        $pv = [decimal]0
        $lastCash = [decimal]0
        foreach ($row in $refuted.Rows[0..($years - 1)]) {
            $lastCash = $row.FCFE
            if ($settings.Unlevered) { $lastCash = $row.EBIT * (1 - $taxRate) - $row.NetInv }
            $pv += $lastCash / (Get-Factor $rate $row.P)
        }
        $terminal = $refuted.TerminalFlow / ($rate - $growth)
        $deduction = [decimal]0
        if ($settings.Unlevered) {
            $deduction = $openingDebt + $opening.OtherClaims
            $terminalNopat = $last.EBIT * (1 + $growth) * (1 - $taxRate)
            $terminal = ($terminalNopat - $terminalNopat * $growth / $returnOnNew) / ($rate - $growth)
        }
        if ($settings.FlowGordon) { $terminal = $lastCash * (1 + $growth) / ($rate - $growth) }
        if ($settings.ContainsKey('Multiple')) { $terminal = $lastCash * $settings.Multiple }
        $cash = $excess
        if ($settings.NoSeparateCash) { $cash = [decimal]0 }
        if ($settings.ContainsKey('NetDebt')) {
            $deduction = $settings.NetDebt
            $cash = [decimal]0
        }
        $perShare = ($pv + $terminal / (Get-Factor $rate $years) + $cash - $deduction) /
            $settings.Shares
        $value += $weights[$id] * [math]::Max([decimal]0, $perShare)
    }
    return $value
}

function Write-Bridge([string]$Step, [decimal]$Previous, [decimal]$Next) {
    [pscustomobject]@{ Step = $Step; Effect = $Next - $Previous; Weighted = $Next }
}

$bridge = @{ Rate = $r; Years = 10; Shares = $shares }
$firm = $bridge.Clone()
$firm.Unlevered = $true
$firmValue = Measure-Bridge $firm
$msTerminal = $firm.Clone()
$msTerminal.ReturnAtRate = $true
$msTerminalValue = Measure-Bridge $msTerminal
$sws = $bridge.Clone()
$sws.Rate = $simplyWall.Rate
$swsRateValue = Measure-Bridge $sws
$sws.FlowGordon = $true
$swsFlowValue = Measure-Bridge $sws
$displayYear10Cash = $simplyWall.Year10Pv * (Get-Factor $simplyWall.Rate 10)
$impliedGrowth = ($simplyWall.TerminalValue * $simplyWall.Rate - $displayYear10Cash) /
    ($simplyWall.TerminalValue + $displayYear10Cash)
$sws.Growth = [math]::Round($impliedGrowth, 4)
$swsGrowthValue = Measure-Bridge $sws
$sws.NoSeparateCash = $true
$swsCashValue = Measure-Bridge $sws

$mchBridge = $firm.Clone()
$mchBridge.Rate = $mch.Rate
$mchRateValue = Measure-Bridge $mchBridge
$mchBridge.Years = $mch.Horizon
$mchYearsValue = Measure-Bridge $mchBridge
$mchBridge.Multiple = $mch.ExitMultiple
$mchExitValue = Measure-Bridge $mchBridge
$mchBridge.NetDebt = $mch.NetDebt
$mchDebtValue = Measure-Bridge $mchBridge
$mchBridge.Shares = $mch.Shares
$mchShareValue = Measure-Bridge $mchBridge
$mchGordon = $mchBridge.Clone()
$mchGordon.Remove('Multiple')
$mchGordon.FlowGordon = $true
$mchGordonExitValue = Measure-Bridge $mchGordon
$mchGordon.Growth = $mch.GordonGrowth
$mchGordonValue = Measure-Bridge $mchGordon

$levinValue = [decimal]0
$levinWeightedFiscalNI = [decimal]0
foreach ($id in $cases.Keys) {
    $rows = $valuation[$id].Rows
    $fiscalNI = $rows[0].NI * 11 / 12 + $rows[1].NI / 12
    $levinWeightedFiscalNI += $weights[$id] * $fiscalNI
    $levinValue += $weights[$id] * $levinMultiple * $fiscalNI / $shares
}

@(
    Write-Bridge 'Starting value' $baseWeighted $baseWeighted
    Write-Bridge 'Morningstar: unlevered firm cash flow' $baseWeighted $firmValue
    Write-Bridge 'Morningstar: marginal return equals discount rate in perpetuity' $firmValue $msTerminalValue
    Write-Bridge 'SWS: 8.81% discount rate only' $baseWeighted $swsRateValue
    Write-Bridge 'SWS: terminal from period 10 cash flow' $swsRateValue $swsFlowValue
    Write-Bridge 'SWS: terminal growth inferred from rounded PV table' $swsFlowValue $swsGrowthValue
    Write-Bridge 'SWS: remove standalone excess-cash term' $swsGrowthValue $swsCashValue
    Write-Bridge 'MCH: unlevered firm cash flow' $baseWeighted $firmValue
    Write-Bridge 'MCH: 8.5% WACC' $firmValue $mchRateValue
    Write-Bridge 'MCH: five periods' $mchRateValue $mchYearsValue
    Write-Bridge 'MCH: 19 times year-five firm cash flow' $mchYearsValue $mchExitValue
    Write-Bridge 'MCH: 2100m net debt proxy' $mchExitValue $mchDebtValue
    Write-Bridge 'MCH: 335m shares' $mchDebtValue $mchShareValue
    Write-Bridge 'MCH Gordon alternative: replace exit multiple with cash-flow perpetuity' $mchShareValue $mchGordonExitValue
    Write-Bridge 'MCH Gordon alternative: 2.5% growth' $mchGordonExitValue $mchGordonValue
    Write-Bridge 'Levin: 16 times model FY2027 normalized earnings' $baseWeighted $levinValue
) | Format-Table -AutoSize | Out-String -Width 195

[pscustomobject]@{
    StreetQ4AnnualImpliedSales = $salesAnnualFallback; StreetQ4AnnualImpliedNI = $incomeAnnualFallback
    SWSImpliedGrowth = $impliedGrowth; SWSRoundedGrowth = $sws.Growth
    SWSImpliedP10Cash = $displayYear10Cash
    NetClaimsInFirmBridge = $openingDebt + $opening.OtherClaims - $excess
    LevinWeightedCalendar2027Income = $levinWeightedFiscalNI
    LevinHouseValueUnrounded = $levinMultiple * [decimal]1.87
} | Format-List | Out-String -Width 160

