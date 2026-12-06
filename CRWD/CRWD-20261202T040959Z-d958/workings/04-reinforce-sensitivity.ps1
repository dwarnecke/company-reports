param([switch]$Screen, [switch]$PrintModel, [switch]$Log)

$ErrorActionPreference = 'Stop'
$modelPath = Join-Path $PSScriptRoot '03-model-owner-cash-flow.ps1'

# Values are decimal fractions unless the unit is dollars or years.
# Additive inputs are adjustments to the A-D paths in the model.
$ranges = [ordered]@{
    FalconDeployments = @(-0.045d, 0.036d, 'Post-P1 deployments and paid usage. Prior ARR and revenue growth versus slower renewal cohorts.')
    FalconPrice = @(-0.018d, 0.012d, 'Realized price adjustment. Bundled/free transition alternatives versus renewal continuity.')
    ZscalerDeployments = @(-0.038d, 0.030d, 'Network deployments and usage. Filed 20.5% quarter growth versus split buying and competitive displacement.')
    ZscalerPrice = @(-0.014d, 0.010d, 'Realized network price adjustment. Separate products limit uniform premium; switching costs can protect price.')
    ZscalerEntrySales = @(-0.37d, 0.40d, 'P2 revenue adjustment in USD billions, spanning slower and faster compounding from filed TTM sales.')
    ServicesGrowth = @(-0.022d, 0.033d, 'Professional services utilization and attach versus reported contribution and managed service growth.')
    DeliveryMargin = @(-0.032d, 0.021d, 'Mature subscription gross margin; cheap rival bundles and underused capacity versus joint delivery efficiencies.')
    ServiceMargin = @(0.12d, 0.24d, 'Service gross margin. Recent labor-intensive economics versus earlier filed higher profitability.')
    SellingCost = @(-0.032d, 0.042d, 'Mature sales cost at unchanged SBC. Shared selling and renewal efficiency versus continued duplicate selling.')
    ResearchCost = @(-0.022d, 0.028d, 'Mature R&D at unchanged SBC. Shared engineering versus separate products and security investment.')
    AdminCost = @(-0.016d, 0.019d, 'Mature G&A at unchanged SBC. Scale versus ongoing compliance and duplicate administration.')
    EquityPay = @(-0.025d, 0.050d, 'Mature expense ratio adjustment to SBC at unchanged cash pay; historical 23% versus smaller mature grants.')
    EventCharges = @(0.62d, 1.65d, 'Multiplier on finite incident and deal costs. Historical finite outage costs and uncertain deal scope.')
    Capex = @(-0.016d, 0.024d, 'Cash capex/share of revenue through P9. FY26 cash capex intensity and October TTM capacity ramp.')
    Depreciation = @(-0.011d, 0.013d, 'D&A share of revenue; pre-ramp and later equipment/software additions and useful lives.')
    BoltOns = @(0.55d, 1.55d, 'Multiplier on recurring bolt-ons, bounded by purchase history and lower mature acquisition needs.')
    Fiddler = @(0d, 0.43d, 'Pending separate purchase, lapse or filed $0.4bn base plus potential adjustments.')
    CashRatio = @(-0.013d, 0.016d, 'Minimum projected operating cash/sales; one-month costs anchor for two payment profiles.')
    Receivables = @(-0.026d, 0.033d, 'Trade receivables/sales; October book versus longer collection terms in the displacement path.')
    Commissions = @(-0.027d, 0.025d, 'Deferred contract costs/sales; five-year commissions and more or less renewal rather than new business.')
    OtherOperating = @(-0.015d, 0.019d, 'Other net operating assets/sales; lease balances versus installment-financing receivables.')
    DeferredRevenue = @(-0.065d, 0.060d, 'Deferred revenue/sales. Multi-year prepayments versus flexible terms and billing duration.')
    GrowthForever = @(0.0305d, 0.041d, 'Perpetual nominal growth; sub-GDP mature share erosion versus Fed real GDP plus PCE medians.')
    IncrementalReturn = @(0d, 1d, 'Terminal new-capital returns bound by hurdle and software sector normalized returns; case endpoints documented below.')
    BlendedTax = @(0.215d, 0.275d, 'Blended statutory and mature cash taxes between mostly US and higher geographic mix.')
    TaxFloor = @(0.0048d, 0.0107d, 'Filed annual cash tax ratios in FY25 and FY26.')
    UsTaxShare = @(0.57d, 0.73d, 'Taxable income mix around reported revenue geography; foreign profitability undisclosed.')
    TaxLosses = @(1.35d, 2.60d, 'Usable US NOL balance, statutory reported maximum versus ownership and realization limits.')
    TaxCredits = @(0d, 0.227d, 'Usable federal research credits, subject to expiry and realization.')
    Funding = @(0.60d, 1d, 'Share of L-rule positive draws available absent a committed revolver, with refinancing preserved.')
    RefiCoupon = @(-0.008d, 0.013d, 'New debt coupon adjustment around BBB index anchored rate and more stressed D pricing.')
    DLeverage = @(2.5d, 5.5d, 'Gross debt/EBITDA capacity in D; stressed proxy to old secured facility initial covenant.')
    DCoverage = @(2.5d, 4d, 'D coverage threshold around old facility minimum covenant and stress buffer.')
    PeriodOneSales = @(5.78d, 6.61d, 'Feb-Nov FY28 total sales in USD billions; Oct growth and contracted base set the near-term band.')
    QuarterStub = @(0.61d, 0.72d, 'December-January portion of FY27 Q4 sales around two-thirds, refunds/seasonality unknown.')
    PeriodOneServices = @(0.267d, 0.318d, 'February-November FY28 services in USD billions based on prior services and growth.')
    LegacyOwnership = @(0.83334d, 0.865d, 'Nasdaq issuance ceiling versus a smaller earned award count around filed terms.')
    ShareCapCash = @(0d, 0.40d, 'Cash consideration under the legal cap. No fallback through a several-million-share deficiency.')
    CrwdCashMin = @(0.42d, 0.78d, 'Opening operating cash in USD billions, around cash operating expenses for a month.')
    ZsCashMin = @(0.23d, 0.43d, 'Target operating cash in USD billions, around reported quarterly spending for a month.')
    CrwdCashBridge = @(-0.17d, 0.20d, 'Unreported November ordinary cash flow in USD billions around prior per-month residual and investment.')
    ZsCashBridge = @(-0.65d, 0.78d, 'Target cash change through closing in USD billions; historical trailing cash after SBC plus acquisition outlays.')
    ClosingTiming = @(-0.33d, 0.17d, 'Timing in years for PV of target assets, first to last months of guided fiscal half; operating stub neutral approximation.')
    DilutedShares = @(1.052189d, 1.06449d, 'Filed latest quarterly diluted average and research gross award count proxy, billions.')
    DistressSale = @(0.55d, 2.55d, 'Transferable platform gross sale in USD billions; varies with retention and asset breadth around FireEye transaction.')
    DistressClaims = @(0.65d, 1.55d, 'Multiplier on E net uninsured liabilities, adjacent scenarios around filed unquantifiable exposure.')
    DistressDate = @(2d, 7d, 'Resolution year in E after first trust/renewal and refinancing shock or later litigation.')
}
$lowerReturn = @{ A = 0.12d; B = 0.105d; C = 0.11d }
$upperReturn = @{ A = 0.21d; B = 0.17d; C = 0.19d }
$growthFade = @(1d, 1d, 1d, 0.9d, 0.75d, 0.60d, 0.45d, 0.30d, 0.10d)
$costRamp = @(0.12d, 0.22d, 0.34d, 0.48d, 0.62d, 0.75d, 0.85d, 0.94d, 1d)

# Final P10 changes per evidence row, reached gradually from P2.
$sbcRevisions = @{ A = 0.0125d; B = 0.0125d; C = 0.0125d; D = 0.005d }
$rdRevisions = @{ A = 0.010d; B = 0.015d; C = 0.0125d; D = 0.0075d }

function Shift-Path($path, [decimal]$change, $weights) {
    for ($position = 0; $position -lt $path.Count; $position++) {
        $path[$position] + $change * $weights[$position]
    }
}

$configure = {
    switch ($scenario) {
        'FalconDeployments' {
            foreach ($caseId in $cases.Keys) {
                $scale = if ($caseId -eq 'D') { 0.6d } else { 1d }
                $cases[$caseId].FalconVolume = @(Shift-Path $cases[$caseId].FalconVolume ($endpoint * $scale) $growthFade)
            }
        }
        'FalconPrice' { foreach ($item in $cases.Values) { $item.FalconPrice = @(Shift-Path $item.FalconPrice $endpoint $growthFade) } }
        'ZscalerDeployments' { foreach ($item in $cases.Values | Where-Object Close) { $item.ZsVolume = @(Shift-Path $item.ZsVolume $endpoint $growthFade) } }
        'ZscalerPrice' { foreach ($item in $cases.Values | Where-Object Close) { $item.ZsPrice = @(Shift-Path $item.ZsPrice $endpoint $growthFade) } }
        'ZscalerEntrySales' { foreach ($item in $cases.Values | Where-Object Close) { $item.ZsStart += $endpoint } }
        'ServicesGrowth' { foreach ($item in $cases.Values) { $item.Services = @(Shift-Path $item.Services $endpoint $growthFade) } }
        'DeliveryMargin' {
            foreach ($item in $cases.Values) {
                $item.SubGross = @(Shift-Path $item.SubGross $endpoint $costRamp)
                if ($item.Close) { $item.ZsGross = @(Shift-Path $item.ZsGross $endpoint $costRamp) }
            }
        }
        'ServiceMargin' { $first.ServiceGross = $endpoint }
        'SellingCost' { foreach ($item in $cases.Values) { $item.Sales = @(Shift-Path $item.Sales $endpoint $costRamp) } }
        'ResearchCost' { foreach ($item in $cases.Values) { $item.Research = @(Shift-Path $item.Research $endpoint $costRamp) } }
        'AdminCost' { foreach ($item in $cases.Values) { $item.Admin = @(Shift-Path $item.Admin $endpoint $costRamp) } }
        'EquityPay' { foreach ($item in $cases.Values) { $item.SbcExpenseDelta = @($costRamp | ForEach-Object { $_ * $endpoint }) } }
        'EventCharges' {
            $first.Charges *= $endpoint
            foreach ($item in $cases.Values) { $item.Charges = @($item.Charges | ForEach-Object { $_ * $endpoint }) }
        }
        'Capex' {
            $first.Capex += $endpoint
            foreach ($item in $cases.Values) { $item.Capex = @($item.Capex | ForEach-Object { $_ + $endpoint }) }
        }
        'Depreciation' {
            $first.Da += $endpoint
            foreach ($item in $cases.Values) { $item.Da = @($item.Da | ForEach-Object { $_ + $endpoint }) }
        }
        'BoltOns' {
            $first.BoltOn *= $endpoint
            foreach ($item in $cases.Values) { $item.BoltOn = @($item.BoltOn | ForEach-Object { $_ * $endpoint }) }
        }
        'Fiddler' { $fiddlerCash = $endpoint }
        'CashRatio' { foreach ($item in $cases.Values) { $item.Cash = @(Shift-Path $item.Cash $endpoint $costRamp) } }
        'Receivables' { foreach ($item in $cases.Values) { $item.Receivables = @(Shift-Path $item.Receivables $endpoint $costRamp) } }
        'Commissions' { foreach ($item in $cases.Values) { $item.Contracts = @(Shift-Path $item.Contracts $endpoint $costRamp) } }
        'OtherOperating' { foreach ($item in $cases.Values) { $item.OtherNet = @(Shift-Path $item.OtherNet $endpoint $costRamp) } }
        'DeferredRevenue' { foreach ($item in $cases.Values) { $item.Deferred = @(Shift-Path $item.Deferred $endpoint $costRamp) } }
        'GrowthForever' { $g = $endpoint }
        'IncrementalReturn' {
            $selectedReturn = if ($endpoint -eq 0d) { $lowerReturn } else { $upperReturn }
            foreach ($caseId in @('A','B','C')) { $cases[$caseId].Return = $selectedReturn[$caseId] }
        }
        'BlendedTax' { $blendedTax = $endpoint }
        'TaxFloor' { $taxFloor = $endpoint }
        'UsTaxShare' { $usTaxableShare = $endpoint }
        'TaxLosses' { $openingNol = $endpoint }
        'TaxCredits' { $openingCredits = $endpoint }
        'Funding' { $positiveDebtFundingShare = $endpoint }
        'RefiCoupon' { foreach ($item in $cases.Values) { $item.Coupon += $endpoint } }
        'DLeverage' { $stressedGrossLeverageMaximum = $endpoint }
        'DCoverage' { $stressedCoverageMinimum = $endpoint }
        'PeriodOneSales' {
            $fy28NovemberRevenue = $endpoint * 0.670d / 6.220d
            $fy28NineMonthRevenue = $endpoint - $fy28NovemberRevenue
        }
        'QuarterStub' { $postValuationQ4Share = $endpoint }
        'PeriodOneServices' { $fy28TenMonthServices = $endpoint }
        'LegacyOwnership' { $stockDealOwnership = $endpoint }
        'ShareCapCash' { $shareCapCash = $endpoint }
        'CrwdCashMin' { $crwd.CashMin = $endpoint }
        'ZsCashMin' { $zs.CashMin = $endpoint }
        'CrwdCashBridge' { $crwdUnreportedCashBridge = $endpoint }
        'ZsCashBridge' { $zsUnreportedCashBridge = $endpoint }
        'ClosingTiming' { $closingPeriodOffset = $endpoint }
        'DilutedShares' { $shareProxyOverride = $endpoint }
        'DistressSale' { $distress.Platform = $endpoint }
        'DistressClaims' { $distress.UninsuredLiability *= $endpoint }
        'DistressDate' { $distress.Year = [int]$endpoint }
    }
}

function Get-Weighted($output) {
    [decimal](($output[-2..-1] | ConvertFrom-Csv).WeightedValue)
}

function Get-BaseValuations($output) {
    $start = [array]::IndexOf($output, 'VALUATIONS')
    $end = [array]::IndexOf($output, 'RECOVERY AND TOTAL')
    $output[($start + 1)..($end - 1)] | ConvertFrom-Csv | Where-Object Mode -eq 'Base'
}

$applyFindings = {
    foreach ($caseId in $cases.Keys) {
        $increase = $sbcRevisions[$caseId]
        $cases[$caseId].SbcExpenseDelta = @($costRamp | ForEach-Object { $_ * $increase })
        if ($applyResearchCost) {
            $cases[$caseId].Research = @(Shift-Path $cases[$caseId].Research $rdRevisions[$caseId] $costRamp)
        }
    }
}

if ((121d / (1.1d * 1.1d)) -ne 100d) { throw 'Discount check failed.' }
if ($Screen) {
    $opening = & $modelPath -BaseOnly
    $openingValue = Get-Weighted $opening
    if ([Math]::Abs($openingValue - 34.703553451931854597134226369d) -gt 0.000000001d) {
        throw 'Unchanged model does not reproduce the model stage.'
    }
    $rows = foreach ($scenario in $ranges.Keys) {
        $range = $ranges[$scenario]
        $endpoint = $range[0]
        $atLow = Get-Weighted (& $modelPath -BaseOnly -ConfigureInputs $configure)
        $endpoint = $range[1]
        $atHigh = Get-Weighted (& $modelPath -BaseOnly -ConfigureInputs $configure)
        [pscustomobject][ordered]@{
            Assumption = $scenario; LowInput = $range[0]; HighInput = $range[1]; ValueAtLow = $atLow
            ValueAtHigh = $atHigh; Spread = [Math]::Abs($atHigh - $atLow); PriorEvidence = $range[2]
        }
    }
    'SCREEN'
    $rows | Sort-Object Spread -Descending | ConvertTo-Csv -NoTypeInformation
    if (!$PrintModel) { return }
}

# The sequential bridge attributes the valuation change once to each finding.
$applyResearchCost = $true
$finalModel = & $modelPath -ConfigureInputs $applyFindings
if ($Log) {
    $beforeModel = & $modelPath -BaseOnly
    $applyResearchCost = $false
    $afterSbcModel = & $modelPath -BaseOnly -ConfigureInputs $applyFindings
    $models = @($beforeModel, $afterSbcModel, $finalModel)
    $findings = @('N2', 'N5')
    'CHANGE LOG'
    $changes = for ($step = 0; $step -lt $findings.Count; $step++) {
        $before = @(Get-BaseValuations $models[$step])
        $after = @(Get-BaseValuations $models[$step + 1])
        for ($idx = 0; $idx -lt $before.Count; $idx++) {
            [pscustomobject][ordered]@{
                Finding=$findings[$step]; ID=$before[$idx].ID; ProbabilityBefore=$before[$idx].Probability
                ProbabilityAfter=$after[$idx].Probability; ValueBefore=$before[$idx].Value; ValueAfter=$after[$idx].Value
            }
        }
        [pscustomobject][ordered]@{
            Finding=$findings[$step]; ID='Weighted'; ProbabilityBefore=1d; ProbabilityAfter=1d
            ValueBefore=(Get-Weighted $models[$step]); ValueAfter=(Get-Weighted $models[$step + 1])
        }
    }
    $changes | ConvertTo-Csv -NoTypeInformation
    if (!$PrintModel) { return }
}
$finalModel
