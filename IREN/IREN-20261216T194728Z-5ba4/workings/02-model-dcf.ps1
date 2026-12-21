param(
    [switch]$WriteFiles,
    [switch]$Screen,
    [ValidateSet('Initial','Final')][string]$Version = 'Final'
)

$ErrorActionPreference = 'Stop'

# Money in USD billions, shares in billions, capacity in critical IT GW.
# Valuation-date inputs and the September 30 10-Q balance sheet.
$valuationDate = [datetime]'2026-12-16'
$fiscalYearEnd = [datetime]'2027-06-30'
$treasuryRate = [decimal]0.0484
$equityPremium = [decimal]0.0462
$discountRate = $treasuryRate + $equityPremium
$shares = [decimal]0.464564238
$reported = @{ Assets=20.613; Equity=5.116; Debt=9.897; Leases=.311; Cash=3.522; Restricted=2.256; Derivatives=.410; Fixed=13.257; OperatingAssets=1.168; OperatingLiabs=2.745; Deferred=2.544 }
$stub = @{ EquityProceeds=.630; DebtDraw=.388; EscrowRelease=.525; CashCapex=2.600; DA=.275; OperatingCashBeforePrepay=.250; NetPrepay=.300; HardwarePPandE=7.80; SitePPandE=6.55 }
$recovery = @{ Hardware=7.80; SiteAssets=6.55; HardwareRecovery=.40; SiteRecovery=.72; OtherRecoveries=.26; RecourseClaims=8.061; NonrecourseClaims=1.980; LeaseClaims=.311; PriorityAndOther=1.55; PrepaymentClaims=1.90; WindDown=.55 }

# Sourced benchmarks are documented in the report. The points between benchmarks are judgments.
$common = @{
    Growth=.030; MinCash=.600; CashRevenueRatio=.065; BookedReceivablesDays=42;
    NetOperatingPayablesRatio=.057; NetSupplierCapexDays=38; ContractPrepayRatio=.120;
    FacilityCost=11.75; FacilityLife=20; HardwareCost=26.5; RefreshLife=5.40;
    SpotUtil=.74; SpotDiscount=.76; HallRent=1.71; Tax=.255; OpeningNol=.85;
    TaxLossUsable=.70; NolAnnualLimit=.80; MatureInterest=.070; InitialInterest=.041;
    PowerCost=.65; SupportCost=.76; OverheadScale=1.00; SbcMature=.035;
    DepositScale=1.00; P1FinancialScale=1.00; P1CapexScale=1.00;
    LateGpuRate=1.00; VolumeScale=1.00; BaseReplacement=.93; LaterOther=.017;
    NonHardwareDA=.095; RecurringFixed=.165; NewProjectAdvance=.64; RefiCoverage=1.45; InitialCapexHardwareShare=.60;
    AnchorPremiumRate=22; AnchorPremiumFactor=0; StageCapex=0; MatureFade=0
}
$capacityTerms = @{
    'Competitive Buildout'=@{ DeferralA=1.1; DeferralB=.9; HighRateGpu=.025; EndGpu=1.118; EndHall=.588; EndRate=10.63 }
    'Power Scarcity'=@{ DeferralA=0; DeferralB=0; HighRateGpu=.040; EndGpu=3.813; EndHall=1.270; EndRate=12.70 }
    'In-House Inference'=@{ DeferralA=1.8; DeferralB=0; HighRateGpu=.025; EndGpu=.300; EndHall=1.305; EndRate=7.79 }
    'Campus Impairment'=@{ DeferralA=1.6; DeferralB=0; HighRateGpu=.015; EndGpu=.590; EndHall=.341; EndRate=10.61 }
}
$outcomes = [ordered]@{
    A=@{ Name='Competitive Buildout'; P=.45; Years=10; Hold=5; Gpu1a=.265; Gpu1b=.448; P1CapexA=10.9; P1CapexB=4.6; P1Debt=5.25; P1Mining=.014; P1Disposal=.044; P1Nonrepeat=.02; Hire=.26; Direct=1.00; ReserveEnd=.83; SpotFactor=1.00; Refresh=1.00; CapitalLive=1.00; Size5=7.5; Size10=12.5
        Gpu=@(0,.48,.62,.60,.70,.82,.95,1.03,1.105,1.15); Hall=@(.035,.075,.125,.185,.27,.35,.44,.51,.575,.61); Rate=@(11.25,11.00,10.65,10.00,10.26,10.25,10.30,10.36,10.42,10.49); Software=@(.105,.14,.18,.205,.23,.25,.27,.29,.31,.325); Prepay=@(4.15,4.25,3.85,3.6); Restricted=@(.95,.62,.42,.35); Reserved=@(.98,.96,.94,.87,.86,.86,.85,.85,.84,.83) }
    B=@{ Name='Power Scarcity'; P=.20; Years=20; Hold=10; Gpu1a=.272; Gpu1b=.461; P1CapexA=11.7; P1CapexB=6.3; P1Debt=6.60; P1Mining=.010; P1Disposal=.045; P1Nonrepeat=.015; Hire=.30; Direct=1.10; ReserveEnd=.87; SpotFactor=1.14; Refresh=.96; CapitalLive=1.06; Size5=12; Size10=25
        Gpu=@(0,.55,.72,.88,1.04,1.24,1.44,1.66,1.88,2.10,2.34,2.57,2.78,2.98,3.16,3.32,3.47,3.61,3.75,3.89); Hall=@(.04,.08,.12,.16,.22,.29,.37,.43,.50,.60,.69,.77,.85,.93,1.00,1.07,1.13,1.19,1.25,1.30); Rate=@(11.55,11.65,11.75,11.55,11.75,11.98,12.15,12.28,12.35,12.39,12.42,12.45,12.48,12.51,12.55,12.57,12.55,12.53,12.52,12.50); Software=@(.12,.16,.22,.28,.34,.40,.47,.54,.61,.68,.74,.80,.86,.92,.97,1.02,1.06,1.10,1.14,1.18); Prepay=@(4.50,5.12,5.65,5.90); Restricted=@(1.26,.95,.75,.70); Reserved=@(.98,.97,.96,.95,.94,.94,.94,.94,.94,.94,.93,.92,.91,.90,.89,.88,.88,.88,.87,.87) }
    C=@{ Name='In-House Inference'; P=.15; Years=10; Hold=5; Gpu1a=.265; Gpu1b=.43; P1CapexA=9.2; P1CapexB=3.0; P1Debt=4.10; P1Mining=.018; P1Disposal=.035; P1Nonrepeat=.04; Hire=.21; Direct=.95; ReserveEnd=.65; SpotFactor=.87; Refresh=1.20; CapitalLive=.93; Size5=3.5; Size10=4.5
        Gpu=@(0,.40,.43,.38,.33,.31,.306,.304,.302,.30); Hall=@(.04,.10,.21,.40,.62,.81,1.01,1.15,1.27,1.35); Rate=@(11.20,10.60,9.70,8.40,7.90,7.75,7.65,7.60,7.62,7.67); Software=@(.10,.113,.125,.131,.136,.144,.153,.163,.170,.177); Prepay=@(3.75,3.25,2.37,1.52); Restricted=@(.82,.49,.28,.20); Reserved=@(.98,.95,.88,.78,.72,.70,.68,.66,.65,.65) }
    D=@{ Name='Campus Impairment'; P=.15; Years=10; Hold=5; Gpu1a=.185; Gpu1b=.37; P1CapexA=8.6; P1CapexB=2.9; P1Debt=3.95; P1Mining=.023; P1Disposal=.032; P1Nonrepeat=.19; Hire=.21; Direct=1.06; ReserveEnd=.85; SpotFactor=1.00; Refresh=1.05; CapitalLive=1.02; Size5=4.5; Size10=6.5
        Gpu=@(0,.32,.39,.41,.42,.47,.50,.54,.58,.600); Hall=@(.025,.05,.075,.11,.145,.19,.24,.285,.33,.355); Rate=@(11.25,11.00,10.65,10.00,10.26,10.25,10.30,10.36,10.42,10.49); Software=@(.085,.10,.11,.12,.13,.143,.155,.169,.181,.19); Prepay=@(3.05,2.62,2.38,2.22); Restricted=@(.79,.45,.29,.24); Reserved=@(.97,.94,.91,.87,.86,.86,.85,.85,.85,.85) }
    E=@{ Name='Creditor Restructuring'; P=.05 }
}

# One-at-a-time screening ranges. See dated evidence and prior hypotheses in 02-model-evidence.md.
$ranges = [ordered]@{
    LateGpuRate=@(.82,1.16); HardwareCost=@(24,36); RefreshLife=@(4.5,6.5); P1CapexScale=@(.84,1.18);
    VolumeScale=@(.78,1.16); MatureInterest=@(.0596,.0951); P1FinancialScale=@(.72,1.20);
    FacilityCost=@(10.5,15.0); ContractPrepayRatio=@(.065,.20); DepositScale=@(.75,1.20);
    SupportCost=@(.63,1.04); OverheadScale=@(.83,1.25); SpotUtil=@(.58,.85);
    PowerCost=@(.48,.89); Tax=@(.21,.285); Growth=@(.022,.038); HallRent=@(1.48,2.20);
    SbcMature=@(.023,.052); OpeningNol=@(.30,1.40); NetSupplierCapexDays=@(25,52);
    BookedReceivablesDays=@(30,64); CashCapexStub=@(1.9,3.3); NewProjectAdvance=@(.53,.72); RefiCoverage=@(1.25,1.75)
}
$finalChanges = @{ HardwareCost=28.5; RefreshLife=5.25; FacilityCost=12.25; MatureInterest=.074; LateGpuRate=1.075; AnchorPremiumFactor=1; StageCapex=1; MatureFade=1 }

function MinD([decimal]$x,[decimal]$y) { if ($x -lt $y) { return $x }; return $y }
function MaxD([decimal]$x,[decimal]$y) { if ($x -gt $y) { return $x }; return $y }
function AbsD([decimal]$x) { if ($x -lt 0) { return -$x }; return $x }

$knownPv = [decimal]121 / ([decimal]1.1 * [decimal]1.1)
if ($knownPv -ne [decimal]100) { throw 'Discount factor validation failed.' }
$reportedDebt = [decimal]$reported.Debt + [decimal]$reported.Leases

function Get-Opening($parameters) {
    $initialCore = [decimal]$reported.OperatingAssets - [decimal]$reported.OperatingLiabs
    $bookCapital = [decimal]$reported.Fixed + $initialCore - [decimal]$reported.Deferred + [decimal]$reported.Restricted + [decimal]$parameters.MinCash
    $bookCheck = [decimal]$reported.Equity + $reportedDebt - ([decimal]$reported.Cash - [decimal]$parameters.MinCash) - [decimal]$reported.Derivatives
    if ((AbsD ($bookCheck - $bookCapital)) -gt .004) { throw "September balance-sheet check failed: $bookCapital vs $bookCheck" }

    $stubCapex = [decimal]$stub.CashCapex
    if ($parameters.ContainsKey('CashCapexStub')) { $stubCapex = [decimal]$parameters.CashCapexStub }
    $cash = [decimal]$reported.Cash + [decimal]$stub.EquityProceeds + [decimal]$stub.DebtDraw + [decimal]$stub.EscrowRelease - $stubCapex + [decimal]$stub.OperatingCashBeforePrepay + [decimal]$stub.NetPrepay
    $fixed = [decimal]$reported.Fixed + $stubCapex - [decimal]$stub.DA
    $debt = $reportedDebt + [decimal]$stub.DebtDraw
    $restricted = [decimal]$reported.Restricted - [decimal]$stub.EscrowRelease
    $deferred = [decimal]$reported.Deferred + [decimal]$stub.NetPrepay
    $capital = $fixed + $initialCore - $deferred + $restricted + [decimal]$parameters.MinCash
    # Only the capped-call premium is omitted from excess assets because the base values the notes as debt;
    # the qualifying interest-rate hedges are embedded in the interest path.
    $excess = MaxD 0 ($cash - [decimal]$parameters.MinCash)
    return @{ Capital=$capital; Fixed=$fixed; Cash=$cash; Minimum=[decimal]$parameters.MinCash; Excess=$excess; L=$reportedDebt / $bookCapital; InitialIC=$bookCapital; Debt=$debt; Restricted=$restricted; Deferred=$deferred; Core=$initialCore; Payables=[decimal]2.493 }
}

function Get-OperatingInputs($scenario,$parameters) {
    $rows = [System.Collections.Generic.List[object]]::new()
    $firstDays = ($fiscalYearEnd - $valuationDate).Days
    $periodDays = ($valuationDate.AddYears(1) - $valuationDate).Days
    $firstWeight = [decimal]$firstDays / [decimal]$periodDays
    $scope = $capacityTerms[$scenario.Name]
    $initialCapex = ([decimal]$scenario.P1CapexA + [decimal]$scenario.P1CapexB - [decimal]$parameters.StageCapex * ([decimal]$scope.DeferralA + [decimal]$scope.DeferralB)) * [decimal]$parameters.P1CapexScale
    $fundedGpu = ([decimal]$stub.HardwarePPandE + $initialCapex * [decimal]$parameters.InitialCapexHardwareShare) / [decimal]26.5
    $fundedFacility = ([decimal]$stub.SitePPandE + $initialCapex * (1 - [decimal]$parameters.InitialCapexHardwareShare)) / [decimal]$parameters.FacilityCost
    if ($scenario.Name -eq 'Campus Impairment') {
        $fundedFacility *= [decimal]0.80
        $fundedGpu *= [decimal]0.87
    }
    for ($index = 0; $index -lt $scenario.Years; $index++) {
        $year = $index + 1
        $gpu = [decimal]$scenario.Gpu[$index]
        if ($year -eq 1) { $gpu = [decimal]$scenario.Gpu1a * $firstWeight + [decimal]$scenario.Gpu1b * (1 - $firstWeight) }
        $hall = [decimal]$scenario.Hall[$index]
        $baseRate = [decimal]$scenario.Rate[$index]
        # At maturity, more of the nominal growth is a price increase on the installed base.
        # The slower addition of halls and GPUs reduces the jump between final-year and terminal investment.
        if ($year -eq $scenario.Years -and $parameters.MatureFade -eq 1) {
            $gpu = [decimal]$scope.EndGpu
            $hall = [decimal]$scope.EndHall
            $baseRate = [decimal]$scope.EndRate
        }
        $ramp = MinD 1 ((MaxD 0 ($year - 2)) / 4)
        $volume = 1 + $ramp * ([decimal]$parameters.VolumeScale - 1)
        $gpu *= $volume
        $hall *= $volume
        $rate = $baseRate * (1 + $ramp * ([decimal]$parameters.LateGpuRate - 1))
        $reserved = [decimal]$scenario.Reserved[$index]
        $utilization = MinD .93 ([decimal]$parameters.SpotUtil * [decimal]$scenario.SpotFactor)
        $gpuRevenue = $gpu * $rate * ($reserved + (1 - $reserved) * [decimal]$parameters.SpotDiscount * $utilization)
        if ($year -le 5) {
            $anchorWeight = [decimal]1
            if ($year -eq 1) { $anchorWeight = [decimal]0.55 }
            $gpuRevenue += [decimal]$parameters.AnchorPremiumFactor * [decimal]$scope.HighRateGpu * $anchorWeight * ([decimal]$parameters.AnchorPremiumRate - $rate)
        }
        $leaseGpuShare = MaxD .43 (.64 - .024 * ($year - 1))
        if ($scenario.Name -eq 'In-House Inference') { $leaseGpuShare = MaxD .32 (.64 - .041 * ($year - 1)) }
        $hallRevenue = $hall * [decimal]$parameters.HallRent
        $services = $gpuRevenue * (1 - $leaseGpuShare) + [decimal]$scenario.Software[$index]
        $lease = $gpuRevenue * $leaseGpuShare + $hallRevenue
        $mining = [decimal]0
        if ($year -eq 1) { $mining = [decimal]$scenario.P1Mining }
        $revenue = $services + $lease + $mining

        $facilityCost = [decimal]$parameters.FacilityCost * [decimal]$scenario.CapitalLive
        $hardwareCost = 26.5 + $ramp * ([decimal]$parameters.HardwareCost - [decimal]26.5)
        $life = [decimal]$parameters.RefreshLife * [decimal]$scenario.Refresh
        $power = [decimal]$parameters.PowerCost * ($gpu + $hall * [decimal]0.18) * [decimal]$scenario.Direct
        $support = [decimal]$parameters.SupportCost * $gpu * [decimal]$scenario.Direct + $hallRevenue * [decimal]0.13 + [decimal]$scenario.Software[$index] * [decimal]0.31 + $mining * [decimal]0.72
        $overhead = [decimal]$parameters.OverheadScale * ([decimal]$parameters.RecurringFixed + $revenue * [decimal]0.081 + [decimal]$scenario.Hire * (MaxD 0 (1 - [decimal]0.14 * ($year - 1))))
        if ($year -eq 1) { $overhead += [decimal]$scenario.P1Nonrepeat }
        $sbc = $revenue * ([decimal]$parameters.SbcMature + (MaxD 0 ([decimal]0.058 - [decimal]0.009 * ($year - 1))))
        $depreciation = $gpu * $hardwareCost / $life + ($gpu + $hall) * $facilityCost / [decimal]$parameters.FacilityLife + [decimal]$parameters.NonHardwareDA
        $ebit = $revenue - $power - $support - $overhead - $sbc - $depreciation

        $replacements = MinD 1 ([decimal]0.25 + [decimal]0.15 * ($year - 2))
        $hardwareCapex = (MaxD 0 ($gpu - $fundedGpu)) * $hardwareCost + $gpu * $hardwareCost / $life * $replacements * [decimal]$parameters.BaseReplacement
        $siteCapex = (MaxD 0 ($gpu + $hall - $fundedFacility)) * $facilityCost + ($gpu + $hall) * $facilityCost / [decimal]$parameters.FacilityLife
        $capex = $hardwareCapex + $siteCapex
        if ($year -eq 1) { $capex = $initialCapex }
        $fundedGpu = MaxD $fundedGpu $gpu
        $fundedFacility = MaxD $fundedFacility ($gpu + $hall)
        $supplierPayable = $capex * [decimal]$parameters.NetSupplierCapexDays / 365
        $tradeCore = $revenue * ([decimal]$parameters.BookedReceivablesDays / 365 - [decimal]$parameters.NetOperatingPayablesRatio)
        $minimum = MaxD ([decimal]$parameters.MinCash) ($revenue * [decimal]$parameters.CashRevenueRatio)
        $prepay = $revenue * [decimal]$parameters.ContractPrepayRatio
        $restricted = $revenue * [decimal]0.036
        if ($year -le 4) {
            $prepay = [decimal]$scenario.Prepay[$index] * [decimal]$parameters.DepositScale
            $restricted = [decimal]$scenario.Restricted[$index]
        } elseif ($year -le 7) {
            $oldAdvanceWeight = (8 - $year) / [decimal]4
            $prepay = $oldAdvanceWeight * [decimal]$scenario.Prepay[3] * [decimal]$parameters.DepositScale + (1 - $oldAdvanceWeight) * $prepay
        }
        $operatingWc = $tradeCore - $supplierPayable + $minimum - $prepay + $restricted - [decimal]0.043
        $other = $revenue * [decimal]$parameters.LaterOther + [decimal]0.032
        if ($year -eq 1) { $other += [decimal]0.070 - [decimal]$scenario.P1Disposal }
        $maintenance = $gpu * $hardwareCost / $life * [decimal]$parameters.BaseReplacement + ($gpu + $hall) * $facilityCost / [decimal]$parameters.FacilityLife
        $rows.Add([pscustomobject]@{ Year=$year; GPU=$gpu; Hall=$hall; Rate=$rate; Services=$services; Lease=$lease; Mining=$mining; Revenue=$revenue; Power=$power; Support=$support; Overhead=$overhead; SBC=$sbc; DA=$depreciation; EBIT=$ebit; Capex=$capex; Other=$other; NWC=$operatingWc; Prepay=$prepay; Restricted=$restricted; Supplier=$supplierPayable; Maintenance=$maintenance })
    }
    return $rows.ToArray()
}

function Get-DCF($scenario,$parameters,$opening,[decimal]$rate,[bool]$noBorrow,[bool]$holdRatios) {
    $g = [decimal]$parameters.Growth
    $R = $rate
    $L = [decimal]$opening.L
    if ($noBorrow) { $L = [decimal]0 }
    if ($rate -le $g) { throw 'Discount rate must exceed perpetual growth.' }
    $rows = @(Get-OperatingInputs $scenario $parameters)
    $hold = $rows[$scenario.Hold - 1]
    $debt = [decimal]$opening.Debt
    $fixed = [decimal]$opening.Fixed
    $capital = [decimal]$opening.Capital
    $equity = $capital - $debt
    $nwc = $capital - $fixed
    $nol = [decimal]$parameters.OpeningNol
    $discount = [decimal]1
    $explicit = [decimal]0
    $lastRevenue = [decimal]0
    foreach ($row in $rows) {
        $yr = $row.Year
        $revenue = [decimal]$row.Revenue
        if ($holdRatios -and $yr -gt $scenario.Hold) {
            $ratio = $revenue / [decimal]$hold.Revenue
            $row.EBIT = [decimal]$hold.EBIT * $ratio
            $row.DA = [decimal]$hold.DA * $ratio
            $row.Capex = [decimal]$hold.Capex * $ratio
            $row.NWC = [decimal]$hold.NWC * $ratio
        }
        $growth = [decimal]0
        if ($yr -gt 1) { $growth = $revenue / $lastRevenue - 1 }
        $wcInvestment = [decimal]$row.NWC - $nwc
        $investment = [decimal]$row.Capex - [decimal]$row.DA + $wcInvestment + [decimal]$row.Other
        $interestRate = [decimal]$parameters.InitialInterest + ([decimal]$parameters.MatureInterest - [decimal]$parameters.InitialInterest) * (MinD 1 (($yr - 1) / [decimal]7))
        $borrowing = [decimal]0
        if (-not $noBorrow) {
            if ($yr -eq 1) {
                $borrowing = MinD ($L * (MaxD 0 $investment)) ([decimal]$scenario.P1Debt * [decimal]$parameters.P1FinancialScale)
            } else {
                $newProjectDebt = MinD ($L * $investment) ([decimal]$parameters.NewProjectAdvance * (MaxD 0 $investment))
                $serviceable = MaxD 0 ([decimal]$row.EBIT + [decimal]$row.DA - [decimal]$row.Maintenance)
                $refinanceLimit = $serviceable / ([decimal]$parameters.RefiCoverage * [decimal]$parameters.MatureInterest)
                # Existing signed facilities support construction before cash flow is seasoned.
                # Run off this bridge as delivery programs amortize and parent notes reach maturity.
                $legacySupport = ([decimal]$opening.Debt + [decimal]$scenario.P1Debt) * (MaxD 0 (1 - [decimal]0.17 * ($yr - 2)))
                $underwrittenDebt = MaxD $refinanceLimit $legacySupport
                $borrowing = MaxD (-$debt) (MinD $newProjectDebt ($underwrittenDebt - $debt))
            }
        }
        $interest = $debt * $interestRate
        $pretax = [decimal]$row.EBIT - $interest
        $taxBase = $pretax + [decimal]$row.SBC * [decimal]0.18
        $tax = [decimal]0.002
        if ($taxBase -gt 0) {
            $used = MinD $nol ($taxBase * [decimal]$parameters.NolAnnualLimit)
            $tax = MaxD .002 (($taxBase - $used) * [decimal]$parameters.Tax)
            $nol -= $used
        } else { $nol -= $taxBase * [decimal]$parameters.TaxLossUsable }
        $netIncome = $pretax - $tax
        $fcfe = $netIncome - $investment + $borrowing
        $discount /= (1 + $rate)
        $pv = $fcfe * $discount
        $explicit += $pv
        $fixed += [decimal]$row.Capex - [decimal]$row.DA + [decimal]$row.Other
        $nwc = [decimal]$row.NWC
        $debt += $borrowing
        $capital = $fixed + $nwc
        $equity += $netIncome - $fcfe
        $balanceResidual = $capital - $debt - $equity
        if ((AbsD $balanceResidual) -gt [decimal]0.000001) { throw "Year $yr did not balance by $balanceResidual. Capital $capital, debt $debt, equity $equity, net investment $investment, borrowing $borrowing, net income $netIncome, owner cash flow $fcfe." }
        $lastRevenue = $revenue
        $row | Add-Member -NotePropertyMembers @{ Growth=$growth; Margin=([decimal]$row.EBIT / $revenue); Interest=$interest; Tax=$tax; NI=$netIncome; WCInvestment=$wcInvestment; NIvestment=$investment; Borrowing=$borrowing; FCFE=$fcfe; DF=$discount; PV=$pv; Fixed=$fixed; Debt=$debt; Capital=$capital; Equity=$equity; NOL=$nol }
    }
    $end = $rows[-1]
    $termRevenue = [decimal]$end.Revenue * (1 + $g)
    $termEbit = [decimal]$end.EBIT * (1 + $g)
    $nopat = $termEbit * (1 - [decimal]$parameters.Tax)
    $termInterest = [decimal]$end.Debt * [decimal]$parameters.MatureInterest
    $termNI = $termEbit - $termInterest - ((MaxD 0 ($termEbit - $termInterest + [decimal]$end.SBC * (1 + $g) * [decimal]0.18)) * [decimal]$parameters.Tax)
    $termInvestment = $g / $R * $nopat
    $termBorrow = $L * $termInvestment
    $termCF = $termNI - $termInvestment + $termBorrow
    $terminal = $termCF / ($rate - $g)
    $terminalPV = $terminal * $discount
    $unfloored = ($explicit + $terminalPV + [decimal]$opening.Excess) / $shares
    return [pscustomobject]@{ Rows=$rows; R=$R; Reinvest=($g / $R); TerminalRevenue=$termRevenue; TerminalEbit=$termEbit; NOPAT=$nopat; TerminalInterest=$termInterest; TerminalNI=$termNI; TerminalInvestment=$termInvestment; TerminalBorrowing=$termBorrow; TerminalCF=$termCF; TV=$terminal; TerminalPV=$terminalPV; ExplicitPV=$explicit; Raw=$unfloored; Price=(MaxD 0 $unfloored) }
}

function Get-Recovery($opening) {
    $value = [decimal]$recovery.Hardware * [decimal]$recovery.HardwareRecovery + [decimal]$recovery.SiteAssets * [decimal]$recovery.SiteRecovery + [decimal]$recovery.OtherRecoveries + [decimal]$opening.Cash + [decimal]$opening.Restricted
    $liabilities = [decimal]$recovery.RecourseClaims + [decimal]$recovery.NonrecourseClaims + [decimal]$stub.DebtDraw + [decimal]$recovery.LeaseClaims + [decimal]$recovery.PriorityAndOther + [decimal]$recovery.PrepaymentClaims + [decimal]$recovery.WindDown
    $raw = ($value - $liabilities) / $shares
    return [pscustomobject]@{ Proceeds=$value; Claims=$liabilities; Raw=$raw; Price=(MaxD 0 $raw) }
}

function Get-Weighted($params) {
    $open = Get-Opening $params
    $total = [decimal]0
    foreach ($entry in $outcomes.GetEnumerator()) {
        if ($entry.Key -eq 'E') { $result = Get-Recovery $open }
        else { $result = Get-DCF $entry.Value $params $open $discountRate $false $false }
        $total += [decimal]$entry.Value.P * [decimal]$result.Price
    }
    return $total
}

$parameters = $common.Clone()
if ($Version -eq 'Final') { foreach ($key in $finalChanges.Keys) { $parameters[$key] = $finalChanges[$key] } }
$opening = Get-Opening $parameters
$pTotal = [decimal]0
foreach ($item in $outcomes.Values) { $pTotal += [decimal]$item.P }
if ($pTotal -ne 1) { throw 'Invalid scenario probability sum.' }
'Date {0:yyyy-MM-dd} | r {1:P2} | g {2:P2} | L {3:P4} | shares {4:F9} | excess {5:F3} | Sep IC {6:F3} | opening IC {7:F3} | cash {8:F3} | debt {9:F3}' -f $valuationDate,$discountRate,[decimal]$parameters.Growth,$opening.L,$shares,$opening.Excess,$opening.InitialIC,$opening.Capital,$opening.Cash,$opening.Debt
$weighted = [decimal]0
foreach ($item in $outcomes.GetEnumerator()) {
    $id = $item.Key
    $scenario = $item.Value
    if ($id -eq 'E') {
        $result = Get-Recovery $opening
        'E | proceeds {0:F3} | claims {1:F3} | raw {2:F4} | price {3:F4}' -f $result.Proceeds,$result.Claims,$result.Raw,$result.Price
    } else {
        $result = Get-DCF $scenario $parameters $opening $discountRate $false $false
        $lower = Get-DCF $scenario $parameters $opening ($discountRate - [decimal]0.01) $false $false
        $higher = Get-DCF $scenario $parameters $opening ($discountRate + [decimal]0.01) $false $false
        $unlevered = Get-DCF $scenario $parameters $opening $discountRate $true $false
        $held = Get-DCF $scenario $parameters $opening $discountRate $false $true
        '{0} | P5 {1:F3} | P10 {2:F3} | last growth {3:P1} margin {4:P1} | explicit {5:F3} | terminal PV {6:F3} | raw {7:F4} | price {8:F4} | sensitivity {9:F4} {10:F4} {11:F4} {12:F4}' -f $id,$result.Rows[4].Revenue,$result.Rows[9].Revenue,$result.Rows[-1].Growth,$result.Rows[-1].Margin,$result.ExplicitPV,$result.TerminalPV,$result.Raw,$result.Price,$lower.Price,$higher.Price,$unlevered.Price,$held.Price
        'Terminal {0} | revenue {1:F3} | EBIT {2:F3} | NOPAT {3:F3} | interest {4:F3} | NI {5:F3} | reinvest {6:F3} | borrow {7:F3} | FCFE {8:F3} | TV {9:F3} | R {10:P2} | reinvest % {11:P2}' -f $id,$result.TerminalRevenue,$result.TerminalEbit,$result.NOPAT,$result.TerminalInterest,$result.TerminalNI,$result.TerminalInvestment,$result.TerminalBorrowing,$result.TerminalCF,$result.TV,$result.R,$result.Reinvest
        'Sensitivity raw {0} | {1:F4} | {2:F4} | {3:F4} | {4:F4}' -f $id,$lower.Raw,$higher.Raw,$unlevered.Raw,$held.Raw
        if ($WriteFiles) { $result.Rows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot ('02-model-' + $id + '.csv')) -NoTypeInformation }
    }
    $weighted += [decimal]$scenario.P * [decimal]$result.Price
}
'Weighted price | {0:F6}' -f $weighted

if ($Screen) {
    $ranking = foreach ($entry in $ranges.GetEnumerator()) {
        $name = $entry.Key
        $low, $high = $entry.Value
        $trial = $parameters.Clone()
        $trial[$name] = $low
        $atLow = Get-Weighted $trial
        $trial[$name] = $high
        $atHigh = Get-Weighted $trial
        [pscustomobject]@{ Assumption=$name; Low=$low; High=$high; ValueLow=$atLow; ValueHigh=$atHigh; Span=(AbsD ($atHigh-$atLow)) }
    }
    $ranking = $ranking | Sort-Object Span -Descending
    $ranking | ForEach-Object { '{0} | {1} to {2} | {3:F4} | {4:F4} | {5:F4}' -f $_.Assumption,$_.Low,$_.High,$_.ValueLow,$_.ValueHigh,$_.Span }
    if ($WriteFiles) { $ranking | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-screen.csv') -NoTypeInformation }
}
