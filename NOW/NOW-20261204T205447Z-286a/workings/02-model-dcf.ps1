param(
    [string]$Only = '',
    [string]$Assumption = '',
    [decimal]$Value = 0,
    [decimal]$RateShift = 0,
    [switch]$NoNewDebt,
    [switch]$HoldPreFade,
    [switch]$Screen,
    [switch]$WriteSchedules
)
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# USD billions, shares billions, rates decimal. Original dated inputs in the analyst notes.
$treasury = [decimal]0.0508
$premium = [decimal]0.0462
$shares = [decimal]1.045986
$valuationDate = [datetime]'2026-12-04'
$baseRate = $treasury + $premium
$refinance = [decimal]0.057
$debt = [decimal]7.600
$bookEquity = [decimal]13.096
$liquid = [decimal]6.961
$strategic = [decimal]2.050
$cashTarget = [decimal]0.04
$stock = [decimal]0.105
$g = [decimal]0.03
$moatReturn = [decimal]0.20
$tax = [decimal]0.24
$paidGrowthDelta = [decimal]0
$logoMultiplier = [decimal]1
$meterMultiplier = [decimal]1
$deliveryDelta = [decimal]0
$salesDelta = [decimal]0.007
$researchDelta = [decimal]0
$adminDelta = [decimal]0
$paidCost = [decimal]0.52
$advanceDelta = [decimal]0
$maMultiplier = [decimal]1
$capexDelta = [decimal]0
$strategicRealizable = [decimal]0.65
$stubCollections = [decimal]0.40
$taxAsset = [decimal]0.450
$recovery = [decimal]0
$recoveryYear = 4
$creditShape = @([decimal]0.38, [decimal]0.29, [decimal]0.20, [decimal]0.13)

# Each value is a rate at the indicated year. Interpolate between knots.
# Gross logos and customer attrition are distinct from dollar retention.
$paths = @{
    A = @{
        Name='Embedded Workflows'; Prob=[decimal]0.50; Years=10; Fade=5; Moat=$true; P5=30; P10=45
        New=@{1=0.110;5=0.092;10=0.070}; LogoLoss=@{1=0.037;5=0.034;10=0.031}
        Churn=@{1=0.020;5=0.020;10=0.020}; Down=@{1=0.012;5=0.015;10=0.017}
        Expand=@{1=0.135;3=0.092;5=0.075;7=0.061;9=0.040;10=0.014}
        Meter=@{1=0.018;5=0.034;10=0.047}; Service=@{1=0.027;5=0.026;10=0.025}
        Host=@{1=0.100;5=0.111;10=0.117}; Support=@{1=0.048;5=0.044;10=0.038}
        Sell=@{1=0.225;5=0.200;10=0.175}; RD=@{1=0.154;5=0.145;10=0.138}; GA=@{1=0.056;5=0.047;10=0.041}
        SBCDelta=@{1=0;10=0}; CashCharges=@{1=0.008;3=0.004;10=0.002}; ServiceCost=@{1=1.17;5=1.09;10=1.04}
        Capex=@{1=0.035;5=0.036;10=0.036}; Upfront=@{1=0.49;5=0.51;10=0.525}; MA=@{1=0.006;5=0.008;10=0.006}
    }
    B = @{
        Name='Governance Standard'; Prob=[decimal]0.25; Years=20; Fade=10; Moat=$true; P5=38; P10=69
        New=@{1=0.120;5=0.115;10=0.088;15=0.070;20=0.055}; LogoLoss=@{1=0.035;5=0.027;10=0.027;20=0.029}
        Churn=@{1=0.020;5=0.015;10=0.016;20=0.018}; Down=@{1=0.011;5=0.012;10=0.014;20=0.017}
        Expand=@{1=0.151;4=0.118;7=0.087;10=0.062;15=0.052;19=0.039;20=0.036}
        Meter=@{1=0.023;5=0.082;10=0.140;15=0.177;20=0.192}; Service=@{1=0.028;5=0.028;10=0.025;20=0.024}
        Host=@{1=0.103;5=0.104;10=0.109;20=0.108}; Support=@{1=0.048;5=0.040;10=0.034;20=0.028}
        Sell=@{1=0.226;5=0.187;10=0.161;20=0.151}; RD=@{1=0.158;5=0.153;10=0.147;20=0.137}; GA=@{1=0.057;5=0.044;10=0.039;20=0.035}
        SBCDelta=@{1=0;5=-0.004;10=-0.008;20=-0.012}; CashCharges=@{1=0.009;5=0.006;20=0.003}; ServiceCost=@{1=1.18;5=1.10;20=1.04}
        Capex=@{1=0.036;5=0.041;10=0.041;20=0.038}; Upfront=@{1=0.495;5=0.530;10=0.547;20=0.55}; MA=@{1=0.009;5=0.014;10=0.012;20=0.008}
    }
    C = @{
        Name='Workflow Displacement'; Prob=[decimal]0.20; Years=10; Fade=5; Moat=$false; P5=22; P10=21
        New=@{1=0.100;3=0.068;5=0.055;8=0.053;10=0.061}; LogoLoss=@{1=0.040;3=0.052;5=0.064;8=0.062;10=0.054}
        Churn=@{1=0.022;3=0.041;5=0.053;8=0.057;10=0.042}; Down=@{1=0.017;3=0.030;5=0.055;8=0.059;10=0.038}
        Expand=@{1=0.128;3=0.079;5=0.047;8=0.052;10=0.068}
        Meter=@{1=0.015;5=0.019;10=0.020}; Service=@{1=0.028;5=0.027;10=0.024}
        Host=@{1=0.106;5=0.151;8=0.159;10=0.145}; Support=@{1=0.050;5=0.051;10=0.042}
        Sell=@{1=0.231;5=0.247;10=0.218}; RD=@{1=0.155;5=0.162;10=0.157}; GA=@{1=0.057;5=0.057;10=0.051}
        SBCDelta=@{1=0;5=0.020;10=0.014}; CashCharges=@{1=0.010;5=0.014;10=0.004}; ServiceCost=@{1=1.18;5=1.21;10=1.10}
        Capex=@{1=0.033;5=0.029;10=0.032}; Upfront=@{1=0.486;5=0.447;10=0.435}; MA=@{1=0.004;5=0.002;10=0.002}
    }
    D = @{
        Name='Procurement Restriction'; Prob=[decimal]0.04; Years=10; Fade=5; Moat=$true; P5=27; P10=42
        New=@{1=0.107;3=0.076;5=0.086;7=0.093;10=0.068}; LogoLoss=@{1=0.045;3=0.051;5=0.044;10=0.032}
        Churn=@{1=0.037;2=0.062;3=0.047;5=0.027;10=0.021}; Down=@{1=0.016;3=0.022;5=0.018;10=0.017}
        Expand=@{1=0.130;3=0.106;5=0.092;7=0.076;9=0.045;10=0.014}
        Meter=@{1=0.016;5=0.038;10=0.047}; Service=@{1=0.028;5=0.027;10=0.025}
        Host=@{1=0.104;4=0.130;7=0.119;10=0.118}; Support=@{1=0.050;5=0.048;10=0.039}
        Sell=@{1=0.229;5=0.206;10=0.180}; RD=@{1=0.156;5=0.146;10=0.140}; GA=@{1=0.061;5=0.054;10=0.043}
        SBCDelta=@{1=0;5=0.007;10=0.002}; CashCharges=@{1=0.014;2=0.030;4=0.020;6=0.008;10=0.003}; ServiceCost=@{1=1.20;5=1.12;10=1.05}
        Capex=@{1=0.035;5=0.036;10=0.036}; Upfront=@{1=0.485;4=0.474;8=0.52;10=0.522}; MA=@{1=0.003;5=0.005;10=0.006}
    }
}
$stockPath = @{1=0.145;3=0.121;5=0.109;8=0.100;10=0.095;20=0.095}
$bookPpa = @([decimal]0.197,[decimal]0.783,[decimal]0.730,[decimal]0.702,[decimal]0.649,[decimal]0.370,[decimal]0.135,[decimal]0.028)
$notes = @(
    @{ Face=0.750; Rate=0.0425; Refi=2 }, @{ Face=1.50; Rate=0.014; Refi=4 },
    @{ Face=0.600; Rate=0.047; Refi=5 }, @{ Face=0.650; Rate=0.0505; Refi=7 },
    @{ Face=1.250; Rate=0.054; Refi=10 }, @{ Face=0.750; Rate=0.063; Refi=30 }
)
$openingCoreACV = [decimal]16.25
$openingLogos = [decimal]9200
$entryACVFraction = [decimal]0.73
$q4Subscription = [decimal]4.250
$q4Services = [decimal]0.120
$q4Share = [decimal]0.27
$decStub = [decimal]27 / 92
$interim = 1 - $decStub
$fy26Revenue = [decimal]11.863 + $q4Subscription + $q4Services
$legacyAmortizationRate = [decimal]0.30
$commissionRateBase = [decimal]0.037
$commissionRateNew = [decimal]0.12
$commissionOpeningAmort = [decimal]0.34
$commissionNewAmort = [decimal]0.10
$deprRate = [decimal]0.30
$acqIntangibleShare = [decimal]0.70
$arRatio = [decimal]0.15
$prepaidRatio = [decimal]0.066
$payableRatio = [decimal]0.127

# Ranges in native units, recorded before targeted primary-source checks.
$ranges = [ordered]@{
    Expansion = @(0, -0.026, 0.024, 'A-D', 'More paid renewal scope and production go-lives raise it. Broad downsell, shorter commitments or rival implementation wins lower it.')
    Logos = @(1, 0.85, 1.12, 'A-D', 'Persistent enterprise wins and faster deployment raise acquisition. Saturation or bundled rivals lower it.')
    Meter = @(1, 0.65, 1.24, 'A-D', 'Production conversion and payable overages raise the share. Included credits, pilots and other AI vendors lower it.')
    Growth = @(0.03, 0.018, 0.039, 'A-D', 'Higher sustained real activity and workflow units support a higher rate. Labor-linked unit contraction and persistent price declines lower it.')
    Delivery = @(0, -0.025, 0.035, 'A-D', 'Higher minimum cloud charges or dedicated deployments raise costs. Repeatable efficiency gains and lower realized serving prices lower them.')
    Sales = @($salesDelta, -0.028, 0.036, 'A-D', 'Rising partner incentives or vendor replacement costs raise selling cost. Measurable installed-account productivity and sales automation lower it.')
    Research = @(0, -0.018, 0.024, 'A-D', 'More platform releases, security and regulatory engineering raise expense. Observed product reuse and persisted engineering productivity lower it.')
    Admin = @(0, -0.009, 0.016, 'A-D', 'Dispersed regulated deployments and claims raise overhead. Scalable shared controls lower it.')
    SBC = @($stock, 0.071, 0.130, 'A-D', 'New grant commitments or competition for talent raise it. Observed award expense dilution and sustained expense reduction lower it.')
    PaidCost = @(0.52, 0.34, 0.75, 'A-D', 'Higher GPU, context and human escalation costs raise expense per paid dollar. Cheap inference, higher effective prices or efficient routing lower it.')
    Return = @(0.20, 0.135, 0.285, 'A B D', 'High incremental after-tax earnings on full invested capital including acquisitions raise it. Evidence of price pressure or high recurring acquisition capital lowers it.')
    Tax = @(0.24, 0.21, 0.29, 'A-D', 'Persistent SBC shortfalls or more high-tax income raise it. Sustainable tax credits and documented low-tax mix lower it.')
    Advance = @(0, -0.09, 0.07, 'A-D', 'Persistent annual upfront commitments raise deferred revenue intensity. Monthly metering and acceptance-based billing lower it.')
    MAndA = @(1, 0, 2.2, 'A-D', 'Repeat purchases needed for the capabilities raise the budget. Internal launches and integration without repeat deals lower it.')
    Capex = @(0, -0.010, 0.019, 'A-D', 'Dedicated hardware commitments and sovereign build-out raise capex. Vendor-funded delivery and longer-lived hardware lower it.')
    Strategic = @(0.65, 0.30, 0.95, 'A-D', 'Cash exits near carrying value increase realizability. Restrictions, failed rounds or issuer concentration lower it.')
    Stub = @(0.40, 0.22, 0.63, 'A-D', 'Collections disclosures and unusually early renewals raise realization by Dec 4. More late-quarter billing or fewer collections lower it.')
    MinimumCash = @($cashTarget, 0.028, 0.061, 'A-D', 'More payroll, working-capital variability and near-term service commitments raise the reserve. Stable prebilling lowers it.')
    Refinance = @($refinance, 0.047, 0.075, 'A-D', 'Widening credit spreads raise borrowing costs. Stable ratings and lower real yields lower them.')
    TaxAsset = @(0.450, 0.150, 0.675, 'A-D', 'Jurisdiction-specific taxable income and credit approvals raise realizability. Annual limits and valuation allowances lower it.')
    Recovery = @(0, 0, 0.50, 'E', 'Substantial realizations above creditor claims would raise recovery. Continued customer loss and runoff costs favor zero.')
}

if (([decimal]110 / ([decimal]1 + [decimal]0.10)) -ne [decimal]100) { throw 'Decimal check failed' }
$adjustments = @{
    Expansion='paidGrowthDelta'; Logos='logoMultiplier'; Meter='meterMultiplier'
    Growth='g'; Delivery='deliveryDelta'; Sales='salesDelta'; Research='researchDelta'; Admin='adminDelta'
    SBC='stock'; PaidCost='paidCost'; Return='moatReturn'; Tax='tax'; Advance='advanceDelta'
    MAndA='maMultiplier'; Capex='capexDelta'; Strategic='strategicRealizable'; Stub='stubCollections'
    TaxAsset='taxAsset'; Recovery='recovery'; MinimumCash='cashTarget'; Refinance='refinance'
}

function Get-Rate($knots, [int]$year) {
    $prior = 1
    foreach ($next in @($knots.Keys | Sort-Object)) {
        if ($year -eq $next) { return [decimal]$knots[$next] }
        if ($year -lt $next) {
            return [decimal]$knots[$prior] + ([decimal]$knots[$next] - [decimal]$knots[$prior]) * ($year - $prior) / ($next - $prior)
        }
        $prior = $next
    }
    return [decimal]$knots[$prior]
}

function Get-NetCurrent($state) {
    $state.AR + $state.Prepaid - $state.Payable - $state.Advances
}

function Get-Assets($state) {
    $state.Cash + $state.AR + $state.Prepaid + $state.Commission + $state.PPE +
        $state.Intangible + $state.Goodwill + $state.FixedAssets + $state.Shield
}

function Get-OpLiabilities($state) {
    $state.Payable + $state.Advances + $state.FixedLiab
}

function Get-Interest([decimal]$openingDebt, [int]$year) {
    $interest = ($openingDebt - [decimal]5.5) * $(if ($year -eq 1) { [decimal]0.0405 } else { $refinance })
    foreach ($note in $notes) {
        $coupon = [decimal]$note.Rate
        if ($year -gt $note.Refi) { $coupon = $refinance }
        if ($year -eq $note.Refi) { $coupon = ($coupon + $refinance) / 2 }
        $interest += [decimal]$note.Face * $coupon
    }
    $interest
}

function Get-Opening {
    $s = @{
        Cash=$cashTarget*$fy26Revenue; AR=[decimal]2.222; Prepaid=[decimal]1.042
        Payable=[decimal]1.991; Advances=[decimal]7.733; Commission=[decimal]1.764
        PPE=[decimal]2.145; Intangible=[decimal]3.594; Goodwill=[decimal]10.012
        FixedAssets=[decimal]1.236 + ([decimal]0.804 - $taxAsset)
        FixedLiab=[decimal]1.486; Debt=$debt; Shield=$taxAsset
    }
    $revStub = ($q4Subscription + $q4Services) * $interim
    $reportedCfo = ($fy26Revenue * [decimal]0.37 - [decimal]3.096) * $stubCollections
    $cashCapex = ($fy26Revenue * [decimal]0.03 - [decimal]0.346) * $interim
    $cashWithholding = [decimal]0.100
    $cashOtherFinancing = [decimal]0.030
    $liquidAtValue = $liquid + $reportedCfo - $cashCapex - $cashWithholding + $cashOtherFinancing
    $pbt = $revStub * [decimal]0.12 + ([decimal]0.069 - [decimal]0.081) * $interim
    $ppa = $bookPpa[0] * $interim
    $depr = [decimal]0.162 * $interim
    $otherNoncash = [decimal]0.030 * $interim
    $netCommission = [decimal]0.072
    $s.Advances += $reportedCfo - ($pbt * (1 - $tax) + $ppa + $depr + $revStub * [decimal]0.14 + $otherNoncash - $netCommission)
    $s.Commission += $netCommission
    $s.PPE += $cashCapex - $depr
    $s.Intangible -= $ppa
    $s.Equity = (Get-Assets $s) - (Get-OpLiabilities $s) - $s.Debt
    $s.Excess = $liquidAtValue - $s.Cash + $strategic * $strategicRealizable
    $s.LiquidAtValue = $liquidAtValue
    $s.CfoStub = $reportedCfo
    $s.CapexStub = $cashCapex
    $s
}

function Invoke-Path([string]$id, [decimal]$rate, [decimal]$leverage, [bool]$hold) {
    $p = $paths[$id]
    $old = Get-Opening
    $acv = $openingCoreACV
    $logos = $openingLogos
    $prevCore = $q4Subscription * $decStub * [decimal]0.99
    $prevMeter = $q4Subscription * $decStub * [decimal]0.01
    $prevServices = $q4Services * $decStub
    $prevPpa = $bookPpa[0] * $decStub
    $prevRevenue = $fy26Revenue
    $newIntangible = [decimal]0
    $multiplier = [decimal]1
    $flowValue = [decimal]0
    $rows = [System.Collections.Generic.List[object]]::new()
    $frozen = @{}
    for ($y=1; $y -le $p.Years; $y++) {
        $rowDate = $valuationDate.AddYears($y)
        $year = $rowDate.Year
        $n = @{}
        foreach ($key in @('New','LogoLoss','Churn','Down','Expand','Meter','Service','Host','Support','Sell','RD','GA','SBCDelta','CashCharges','ServiceCost','Capex','Upfront','MA')) {
            $n[$key] = Get-Rate $p[$key] $y
        }
        $ramp = [decimal][Math]::Min($y - 1, 6) / 6
        $n.Expand += $paidGrowthDelta * $ramp
        $newLogos = $logos * $n.New * (1 + ($logoMultiplier - 1) * $ramp)
        $lostLogos = $logos * $n.LogoLoss
        $newACV = $newLogos * ($acv / $logos) * $entryACVFraction
        $lostACV = $acv * $n.Churn
        $downsells = $acv * $n.Down
        $expansions = $acv * $n.Expand
        $nextACV = $acv + $newACV - $lostACV - $downsells + $expansions
        $annualCore = ($acv + $nextACV) / 2
        $annualMeter = $annualCore * $n.Meter * (1 + ($meterMultiplier - 1) * $ramp)
        $annualServices = ($annualCore + $annualMeter) * $n.Service
        $cut = $q4Share * $decStub
        $core = $annualCore * (1 - $cut) + $prevCore
        $meter = $annualMeter * (1 - $cut) + $prevMeter
        $services = $annualServices * (1 - $cut) + $prevServices
        $sub = $core + $meter
        $revenue = $sub + $services
        $prevCore = $annualCore * $cut
        $prevMeter = $annualMeter * $cut
        $prevServices = $annualServices * $cut
        $annualPpa = if ($y -lt $bookPpa.Length) { $bookPpa[$y] } else { [decimal]0 }
        $oldPpa = $annualPpa * (1 - $decStub / 4) + $prevPpa
        $prevPpa = $annualPpa * $decStub / 4

        $state = $old.Clone()
        $state.Cash = $revenue * $cashTarget
        $state.AR = $revenue * $arRatio
        $state.Prepaid = $revenue * $prepaidRatio
        $state.Payable = $revenue * $payableRatio
        if ($hold -and $y -gt $p.Fade) {
            $n.Host = $frozen.Host
            $n.Support = $frozen.Support
            $n.Sell = $frozen.Sell
            $n.RD = $frozen.RD
            $n.GA = $frozen.GA
            $n.ServiceCost = $frozen.ServiceCost
            $n.Capex = $frozen.Capex
            $n.Upfront = $frozen.Upfront
            $n.MA = $frozen.MA
            $n.CashCharges = $frozen.CashCharges
        }
        $state.Advances = ($acv + ($nextACV - $acv) * (1 - $cut)) * ($n.Upfront + $advanceDelta * $ramp)
        $commPaid = $core * $commissionRateBase + ($newACV + $expansions) * $commissionRateNew
        $commAmort = $old.Commission * $commissionOpeningAmort + $commPaid * $commissionNewAmort
        $capex = $revenue * ($n.Capex + $capexDelta * $ramp)
        $depr = ($old.PPE + $capex / 2) * $deprRate
        $ma = $revenue * $n.MA * $maMultiplier
        $newPpa = ($newIntangible + $ma * $acqIntangibleShare / 2) * [decimal]0.20
        $newIntangible += $ma * $acqIntangibleShare - $newPpa
        $ppa = $oldPpa + $newPpa
        $sbcRate = (Get-Rate $stockPath $y) + $n.SBCDelta + ($stock - [decimal]0.095) * $ramp
        if ($hold -and $y -gt $p.Fade) {
            $commPaid = $revenue * $frozen.CommPaidRatio
            $commAmort = $revenue * $frozen.CommRatio
            $depr = $revenue * $frozen.DeprRatio
            $ppa = $revenue * $frozen.PpaRatio
            $sbcRate = $frozen.StockRatio
        }
        $state.Commission += $commPaid - $commAmort
        $state.PPE += $capex - $depr
        # Keep the reported intangibles run-off. Under the hold sensitivity, residual
        # amortization of the pre-fade burden is cash replacement expense once book assets run out.
        $ppaBook = [decimal][Math]::Min($ppa, $state.Intangible + $ma * $acqIntangibleShare)
        $state.Intangible += $ma * $acqIntangibleShare - $ppaBook
        $state.Goodwill += $ma * (1 - $acqIntangibleShare)
        $hosting = $core * ($n.Host + $deliveryDelta * $ramp) + $meter * $paidCost
        $support = $core * $n.Support
        $serviceCost = $services * $n.ServiceCost
        $sell = $revenue * ($n.Sell + $salesDelta * $ramp)
        $rd = $revenue * ($n.RD + $researchDelta * $ramp)
        $ga = $revenue * ($n.GA + $adminDelta * $ramp)
        $sbc = $revenue * $sbcRate
        $charges = $revenue * $n.CashCharges
        if ($hold -and $y -gt $p.Fade) {
            $hosting = $revenue * $frozen.HostingRatio
            $support = $revenue * $frozen.SupportRatio
            $serviceCost = $revenue * $frozen.ServiceRatio
            $sell = $revenue * $frozen.SellRatio
        }
        if ($y -eq 1) {
            # Replace the pro rata estimate for the remaining 2026 stub with guided GAAP operating income.
            $stubRevenue = ($q4Subscription + $q4Services) * $decStub
            $currentEbit = $revenue - $hosting - $support - $serviceCost - $sell - $rd - $ga - $sbc - $charges - $commAmort - $depr - $ppa
            $charges += ($currentEbit / $revenue - [decimal]0.12) * $stubRevenue
        }
        $ebit = $revenue - $hosting - $support - $serviceCost - $sell - $rd - $ga - $sbc - $charges - $commAmort - $depr - $ppa
        $interest = Get-Interest $old.Debt $y
        $pretax = $ebit - $interest
        $bookTax = [decimal][Math]::Max([decimal]0, $pretax * $tax)
        $shield = [decimal]0
        if ($y -le $creditShape.Length) {
            $shield = [decimal][Math]::Min($bookTax, $taxAsset * $creditShape[$y-1])
        }
        $state.Shield -= $shield
        $netIncome = $pretax - $bookTax
        $taxCash = $bookTax - $shield
        $changeWC = (Get-NetCurrent $state) - (Get-NetCurrent $old)
        $changeCash = $state.Cash - $old.Cash
        $investment = $capex - $depr + $ma - $ppaBook + $commPaid - $commAmort + $changeWC + $changeCash
        $netBorrow = $leverage * $investment
        $state.Debt += $netBorrow
        $owner = $netIncome + $shield - $investment + $netBorrow
        $state.Equity += $netIncome - $owner
        $assets = Get-Assets $state
        $liabs = Get-OpLiabilities $state
        $check = $assets - $liabs - $state.Debt - $state.Equity
        if ([Math]::Abs($check) -gt [decimal]0.000000001) { throw "Balance failed for $id year $y" }
        $multiplier *= 1 + $rate
        $pv = $owner / $multiplier
        $flowValue += $pv
        if ($y -eq $p.Fade) {
            $frozen = $n.Clone()
            $frozen.CommPaidRatio = $commPaid / $revenue
            $frozen.CommRatio = $commAmort / $revenue
            $frozen.DeprRatio = $depr / $revenue
            $frozen.PpaRatio = $ppa / $revenue
            $frozen.StockRatio = $sbcRate
            $frozen.HostingRatio = $hosting / $revenue
            $frozen.SupportRatio = $support / $revenue
            $frozen.ServiceRatio = $serviceCost / $revenue
            $frozen.SellRatio = $sell / $revenue
        }
        $rows.Add([pscustomobject][ordered]@{
            ID=$id; Period=$y; Date=$rowDate.ToString('yyyy-MM-dd'); OpeningLogos=$logos; NewLogos=$newLogos; LostLogos=$lostLogos
            ClosingLogos=$logos+$newLogos-$lostLogos; OpeningCoreACV=$acv; NewACV=$newACV; LostACV=$lostACV; Downsells=$downsells; Expansions=$expansions; ClosingCoreACV=$nextACV
            Core=$core; Meter=$meter; Subscription=$sub; Services=$services; Revenue=$revenue; Growth=$revenue/$prevRevenue-1
            HostingInference=$hosting; Support=$support; ServiceCost=$serviceCost; Sales=$sell; RD=$rd; GA=$ga
            SBC=$sbc; Charges=$charges; CommissionAmort=$commAmort; Depreciation=$depr; PurchasedAmort=$ppa; EBIT=$ebit; Margin=$ebit/$revenue
            Interest=$interest; Pretax=$pretax; BookTax=$bookTax; CashTax=$taxCash; NetIncome=$netIncome; TaxShield=$shield
            Capex=$capex; Acquisitions=$ma; CommissionPaid=$commPaid; ChangeWC=$changeWC; ChangeMinCash=$changeCash; NetInvestment=$investment
            NetBorrow=$netBorrow; OwnerCash=$owner; DiscountDenominator=$multiplier; PV=$pv
            OpCash=$state.Cash; AR=$state.AR; Prepaid=$state.Prepaid; Commissions=$state.Commission; PPE=$state.PPE
            Intangibles=$state.Intangible; Goodwill=$state.Goodwill; OtherOpAssets=$state.FixedAssets; TaxAsset=$state.Shield
            OperatingAssets=$assets; APAndAccrual=$state.Payable; DeferredRevenue=$state.Advances; OtherOpLiabs=$state.FixedLiab
            OperatingLiabilities=$liabs; Debt=$state.Debt; OperatingEquity=$state.Equity; BSCheck=$check
        })
        $old = $state
        $acv = $nextACV
        $logos += $newLogos - $lostLogos
        $prevRevenue = $revenue
    }
    $last = $rows[$rows.Count - 1]
    $terminalRevenue = $last.Revenue * (1 + $g)
    $terminalEbit = $terminalRevenue * $last.Margin
    $terminalInterest = Get-Interest $last.Debt ($p.Years + 1)
    $terminalPbt = $terminalEbit - $terminalInterest
    $terminalNetIncome = $terminalPbt - [Math]::Max([decimal]0, $terminalPbt * $tax)
    $terminalNopat = $terminalEbit * (1 - $tax)
    $return = if ($p.Moat) { $moatReturn } else { $rate }
    $terminalInvestment = $g / $return * $terminalNopat
    $terminalBorrow = $leverage * $terminalInvestment
    $terminalCash = $terminalNetIncome - $terminalInvestment + $terminalBorrow
    $terminalValue = $terminalCash / ($rate - $g)
    $pvTerminal = $terminalValue / $multiplier
    $equity = $flowValue + $pvTerminal + $old.Excess
    [pscustomobject]@{
        ID=$id; Name=$p.Name; Prob=$p.Prob; Years=$p.Years; Fade=$p.Fade
        Rows=$rows.ToArray(); R=$return; Growth=$g; Excess=$old.Excess; PVFlows=$flowValue
        TermRevenue=$terminalRevenue; TermEbit=$terminalEbit; TermInterest=$terminalInterest; TermNI=$terminalNetIncome; NOPAT=$terminalNopat
        TermInvestment=$terminalInvestment; TermBorrow=$terminalBorrow; TermCash=$terminalCash; TermValue=$terminalValue; PVTerm=$pvTerminal
        Equity=$equity; PerShare=[Math]::Max([decimal]0, $equity) / $shares
    }
}

function Invoke-Valuation([string]$key, [decimal]$setting, [decimal]$shift, [bool]$noBorrow, [bool]$freeze) {
    if ($key) { Set-Variable -Scope Local -Name $adjustments[$key] -Value $setting }
    $rate = $baseRate + $shift
    if ($rate -le $g) { throw 'Discount rate must exceed growth' }
    $netDebt = $debt - $liquid
    $leverage = if ($noBorrow) { [decimal]0 } else { $netDebt / ($netDebt + $bookEquity) }
    $scenarios = [ordered]@{}
    $weighted = [decimal]0
    foreach ($id in @('A','B','C','D')) {
        $result = Invoke-Path $id $rate $leverage $freeze
        $scenarios[$id] = $result
        $weighted += $result.Prob * $result.PerShare
    }
    $discount = [decimal]1
    for ($y=1; $y -le $recoveryYear; $y++) { $discount *= 1 + $rate }
    $scenarios.E = [pscustomobject]@{ ID='E'; Name='Balance Sheet Failure'; Prob=[decimal]0.01; PerShare=$recovery/$discount }
    $weighted += $scenarios.E.Prob * $scenarios.E.PerShare
    if (($scenarios.A.Prob + $scenarios.B.Prob + $scenarios.C.Prob + $scenarios.D.Prob + $scenarios.E.Prob) -ne 1) { throw 'Probabilities do not sum to one' }
    [pscustomobject]@{ Rate=$rate; Growth=$g; Leverage=$leverage; Weighted=$weighted; Outcomes=$scenarios; Opening=(Get-Opening) }
}

if ($Assumption -and -not $adjustments.ContainsKey($Assumption)) { throw "Unknown assumption $Assumption" }
$base = Invoke-Valuation $Assumption $Value $RateShift $NoNewDebt.IsPresent $HoldPreFade.IsPresent
'Constants r={0} g={1} shares={2} L={3} excess={4} liquidDec={5} stubCFO={6} stubCapex={7} openingAdvances={8}' -f $base.Rate,$base.Growth,$shares,$base.Leverage,$base.Opening.Excess,$base.Opening.LiquidAtValue,$base.Opening.CfoStub,$base.Opening.CapexStub,$base.Opening.Advances
'Weighted USD/share {0:N4}' -f $base.Weighted
if ($Only) {
    if (!$base.Outcomes.Contains($Only)) { throw "Unknown outcome $Only" }
    $ids = @($Only)
} else {
    $ids = @('A','B','C','D','E')
}
foreach ($id in $ids) {
    $result = $base.Outcomes[$id]
    '{0} | {1} | P={2:N2} | USD/share={3:N4}' -f $id,$result.Name,$result.Prob,$result.PerShare
    if ($id -eq 'E') { continue }
    $last = $result.Rows[$result.Years-1]
    '  P1={0:N3} P5={1:N3} P10={2:N3} last={3:N3} lastGrowth={4:P2} margin={5:P2} R={6:P2} PV cash={7:N3} PV term={8:N3}' -f $result.Rows[0].Revenue,$result.Rows[4].Revenue,$result.Rows[9].Revenue,$last.Revenue,$last.Growth,$last.Margin,$result.R,$result.PVFlows,$result.PVTerm
    '  Terminal sales={0:N3} EBIT={1:N3} interest={2:N3} NI={3:N3} NOPAT={4:N3} invest={5:N3} debt={6:N3} FCFE={7:N3} TV={8:N3} equity={9:N3}' -f $result.TermRevenue,$result.TermEbit,$result.TermInterest,$result.TermNI,$result.NOPAT,$result.TermInvestment,$result.TermBorrow,$result.TermCash,$result.TermValue,$result.Equity
    if ($WriteSchedules) {
        $result.Rows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-$id.csv") -NoTypeInformation -Encoding UTF8
    }
}
if ($WriteSchedules) {
    $base.Opening.GetEnumerator() | Sort-Object Key | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-opening.csv') -NoTypeInformation -Encoding UTF8
}
if ($Screen) {
    $sweep = foreach ($key in $ranges.Keys) {
        $tested = $ranges[$key]
        $low = (Invoke-Valuation $key ([decimal]$tested[1]) 0 $false $false).Weighted
        $high = (Invoke-Valuation $key ([decimal]$tested[2]) 0 $false $false).Weighted
        [pscustomobject]@{ Key=$key; Base=$tested[0]; Low=$tested[1]; High=$tested[2]; LowValue=$low; HighValue=$high
            Swing=[Math]::Abs($high-$low); Paths=$tested[3]; Test=$tested[4] }
    }
    $sweep | Sort-Object Swing -Descending | Format-Table Key,Base,Low,High,LowValue,HighValue,Swing -AutoSize
    if ($WriteSchedules) { $sweep | Sort-Object Swing -Descending | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-assumptions.csv') -NoTypeInformation -Encoding UTF8 }
    $less = (Invoke-Valuation '' 0 -0.01 $false $false).Outcomes
    $more = (Invoke-Valuation '' 0 0.01 $false $false).Outcomes
    $no = (Invoke-Valuation '' 0 0 $true $false).Outcomes
    $held = (Invoke-Valuation '' 0 0 $false $true).Outcomes
    foreach ($id in @('A','B','C','D','E')) {
        'Sensitivity | {0} | {1:N4} | {2:N4} | {3:N4} | {4:N4}' -f $id,$less[$id].PerShare,$more[$id].PerShare,$no[$id].PerShare,$held[$id].PerShare
    }
}
