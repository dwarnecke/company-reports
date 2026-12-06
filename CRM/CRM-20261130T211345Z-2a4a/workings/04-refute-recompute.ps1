Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# USD millions, except per-share values and units explicitly marked.
# Treasury Daily Par Yield 11/30/26 and Damodaran adjusted-payout ERP 11/1/26.
$yield = [decimal]0.0493
$erp = [decimal]0.0441
$r = $yield + $erp
$shares = [decimal]824
$weights = [ordered]@{A=[decimal]0.35;B=[decimal]0.55;C=[decimal]0.08;D=[decimal]0.02}
$reportedModel = @{A=[decimal]296.154;B=[decimal]183.092;C=[decimal]83.450;D=[decimal]0}
$maxError = [decimal]0.000001
$reportTolerance = [decimal]0.00051
# Loops closed before the valuation. $50m is a net cash proxy, not a disclosed price.
# Benchmark: Salesforce UK accounts, Note 26, disclosed m3ter consideration $48.799m.
$loopsNetCash = [decimal]50

# Filed FY26, H1 FY27, H1 FY26. Positive numbers for expense and investment outflows.
$historical = [ordered]@{
    Revenue = @(41525,22478,20065)
    Subscription = @(39388,21413,18987)
    Services = @(2137,1065,1078)
    EBIT = @(8331,4678,4274)
    NetIncome = @(7457,5633,3428)
    TotalDA = @(3631,1951,1660)
    AcquisitionDA = @(1687,1083,775)
    CashCapex = @(594,316,314)
    SBCcash = @(3509,1763,1607)
    SBCexpense = @(3509,1786,1607)
    OperatingCash = @(14996,7970,7216)
    CashAcquisitions = @(9268,1504,54)
    ContractInvestment = @(2811,1057,771)
    ContractAmortization = @(2197,1173,1089)
    FinancingPrincipal = @(584,306,278)
    StrategicGains = @(1017,3171,-57)
    Restructuring = @(586,174,40)
}
$workingCash = @(@(-2160,819,1014,2924),@(8035,510,-1006,-5576),@(6349,-513,-1224,-4188))
$july = @{
    Cash=8310; Securities=3093; Strategic=11324; Equity=38378; FundedDebt=39288
    FaceDebt=39500; FinanceLeaseMinimum=684; FinanceLeaseInterest=51
    Receivables=6320; Prepaid=2286; Accrual=7018; AdvanceBilling=18787
    CommissionCurrent=2074; CommissionLong=2870; PPE=3042; ROU=1787
    AcquiredIntangible=6142; Goodwill=59250; OtherAssets=3122; OtherLiabilities=3694
    LeaseCurrent=531; LeaseLong=1924
}
$debtNotes = @(
    @(2,3500,0.045),@(2,1500,0.037),@(2,1000,0.015),@(3,4250,0.0465),
    @(5,6000,0.0424),@(5,1500,0.0195),@(5,3750,0.049),@(7,2750,0.052),
    @(10,4500,0.0555),@(15,1250,0.027),@(20,1500,0.064),@(25,2000,0.029),
    @(30,3750,0.0655),@(35,1250,0.0305),@(40,1000,0.067)
)
$guide = @{
    FY27Low=46100; FY27High=46400; Q3Low=11420; Q3High=11500
    FY27Margin=[decimal]0.201; Q3Proxy=[decimal]0.205; CFOGrowth=[decimal]0.045
    H1Apps=14102; H1Data=7299; OldNineMonthsRevenue=30324; OldNineMonthsCFO=9532
    OldQ3CFO=2316; OldNineMonthsCapex=453; OldQ3Capex=139
}
# Judgment inputs identical to the model stage until a correction is switched on.
$common = @{
    CashReserve=2500; PortfolioFraction=[decimal]0.75; Trapped=0; FinancingCurrent=270
    SeasonalWorkingCapitalUse=1300; PriorFiveMonthSales=200; FullYearSalesFromSeptDeals=480
    ServicesFY27=2120; Q4Services=535; SepCost=5100; ListenCost=1500; ListenAnnual=35
    RuneCost=250; RuneAnnual=25; CrestaCost=2700; CrestaAnnual=150; CrestaMonths=8
    BrazeCost=5660; BrazeAnnual=1120; BrazeMonths=4
    IAportion=[decimal]0.25; AcquisitionAmortizationYears=6
    ContractAssetRatio=[decimal]0.107; InterimTax=[decimal]0.225; StableTax=[decimal]0.23
}
$existingAmortization = @(1499,1189,764,497,270.8,270.8,270.8,270.8,270.8,0)
$existingAmortizationH2 = [decimal]839
$creditSchedule = @(45,35,25,15,0,0,0,0,0,0)

# Reuse only the literal scenario driver inputs. The original model code is not run.
$modelPath = Join-Path $PSScriptRoot '03-model-dcf.ps1'
$tokens = $null
$parseErrors = $null
$modelAst = [System.Management.Automation.Language.Parser]::ParseFile($modelPath,[ref]$tokens,[ref]$parseErrors)
if ($parseErrors.Count -ne 0) { throw 'The prior input file could not be parsed.' }
$driverDefinition = @($modelAst.EndBlock.Statements | Where-Object {
    $_ -is [System.Management.Automation.Language.AssignmentStatementAst] -and
    $_.Left -is [System.Management.Automation.Language.VariableExpressionAst] -and
    $_.Left.VariablePath.UserPath -eq 'cases'
})
if ($driverDefinition.Count -ne 1) { throw 'Expected a single literal driver block.' }
$driverCast = $driverDefinition[0].Right.Find({
    param($node)
    $node -is [System.Management.Automation.Language.ConvertExpressionAst] -and
    $node.Type.TypeName.Name -eq 'ordered'
}, $false)
if ($null -eq $driverCast) { throw 'Expected a literal ordered driver dictionary.' }
$drivers = $driverCast.Child.SafeGetValue()

function Assert-Near([decimal]$actual,[decimal]$expected,[decimal]$tolerance,[string]$check) {
    if ([math]::Abs($actual - $expected) -gt $tolerance) {
        throw "$check failed. Actual $actual; expected $expected."
    }
}
function Get-Factor([decimal]$rate,[int]$period) {
    $denominator = [decimal]1
    for ($i = 1; $i -le $period; $i++) { $denominator *= 1 + $rate }
    1 / $denominator
}
Assert-Near (121 * (Get-Factor 0.10 2)) 100 $maxError 'Discount test'
Assert-Near ($weights.A+$weights.B+$weights.C+$weights.D) 1 0 'Weights'
Assert-Near $r 0.0934 0 'Sourced decimal rate'

$ttm = [ordered]@{}
foreach ($series in $historical.Keys) {
    $amounts = $historical[$series]
    $ttm[$series] = [decimal]$amounts[0] + [decimal]$amounts[1] - [decimal]$amounts[2]
}
$wcHistory = foreach ($set in $workingCash) {
    -([decimal]$set[0] + $set[1] + $set[2] + $set[3])
}
$ttm.WC = $wcHistory[0] + $wcHistory[1] - $wcHistory[2]
$ttm.WCWithCommissions = $ttm.WC + $ttm.ContractInvestment - $ttm.ContractAmortization
Assert-Near $ttm.Revenue ($ttm.Subscription+$ttm.Services) 0 'Revenue classification'

$leases = [decimal]$july.FinanceLeaseMinimum - $july.FinanceLeaseInterest
$bookDebt = [decimal]$july.FundedDebt + $leases
$liquid = [decimal]$july.Cash + $july.Securities
$investedCapital = $july.Equity + $bookDebt - ($liquid - $common.CashReserve) - $july.Strategic
$L = $bookDebt / $investedCapital

$FY27 = ([decimal]$guide.FY27Low+$guide.FY27High)/2
$Q3 = ([decimal]$guide.Q3Low+$guide.Q3High)/2
$Q4 = $FY27-$historical.Revenue[1]-$Q3
$Q4EBIT = $FY27*$guide.FY27Margin-$historical.EBIT[1]-$Q3*$guide.Q3Proxy
$oldQ4 = [decimal]$historical.Revenue[0]-$guide.OldNineMonthsRevenue
$fy28season = ($historical.Revenue[0]-$oldQ4*[decimal]2/3)/$historical.Revenue[0]
$appsMix = [decimal]$guide.H1Apps/($guide.H1Apps+$guide.H1Data)
$fy27Apps = $guide.H1Apps+($FY27-$historical.Revenue[1]-$common.ServicesFY27+$historical.Services[1])*$appsMix
$fy27Data = $FY27-$fy27Apps-$common.ServicesFY27
$stub = $Q4*[decimal]2/3
$stubServices = $common.Q4Services*[decimal]2/3
$stubEBIT = $Q4EBIT*[decimal]2/3
$stubApps = ($stub-$stubServices)*$appsMix
$stubData = $stub-$stubServices-$stubApps
$priorNov = $oldQ4*[decimal]2/3+$historical.Revenue[1]+$Q3+$Q4/3

$augNovCFO = ($guide.OldQ3CFO+([decimal]$historical.OperatingCash[0]-$guide.OldNineMonthsCFO)/3)*(1+$guide.CFOGrowth)
$augNovCapex = $guide.OldQ3Capex+([decimal]$historical.CashCapex[0]-$guide.OldNineMonthsCapex)/3
$paidPrincipal = $ttm.FinancingPrincipal/3
$octoberDividend = [decimal]0.44*823
$excessCash = $liquid+$augNovCFO-$augNovCapex-$paidPrincipal-$octoberDividend-$common.SepCost-
    $common.ListenCost-$common.CashReserve-$common.Trapped
$excess = $excessCash+$july.Strategic*$common.PortfolioFraction

$opening = [ordered]@{
    Cash=[decimal]$common.CashReserve
    WC=[decimal]$july.Receivables+$july.Prepaid-$july.Accrual+$common.FinancingCurrent-
        $july.AdvanceBilling+$common.SeasonalWorkingCapitalUse
    Commission=[decimal]$july.CommissionCurrent+$july.CommissionLong
    PPE=[decimal]$july.PPE+$augNovCapex-400
    Intangible=[decimal]$july.AcquiredIntangible-$existingAmortizationH2*4/6+
        $common.SepCost*$common.IAportion*(1-[decimal]3/72)+$common.ListenCost*$common.IAportion*(1-[decimal]1/72)
    Goodwill=[decimal]$july.Goodwill+($common.SepCost+$common.ListenCost)*(1-$common.IAportion)
    Other=[decimal]$july.OtherAssets-$july.OtherLiabilities+$leases-$common.FinancingCurrent+
        $july.ROU-$july.LeaseCurrent-$july.LeaseLong
    Debt=[decimal]$july.FaceDebt+$leases-$paidPrincipal
}
function Get-Capital($sheet) {
    $sheet.Cash+$sheet.WC+$sheet.Commission+$sheet.PPE+$sheet.Intangible+$sheet.Goodwill+$sheet.Other
}

function Get-Rate($curve,[int]$t) {
    $interval = [math]::Min($t,5) - 1
    $rate = [decimal]$curve[$interval]
    if ($t -gt 5) { $rate += ([decimal]$curve[5] - $rate) * [decimal]($t-5)/5 }
    $rate
}
function Get-Interest([decimal]$principal,[decimal]$newCoupon,[int]$period) {
    $oldPrincipal = [decimal]0
    $oldInterest = [decimal]0
    foreach ($note in $debtNotes) {
        if ($note[0] -ge $period) {
            $oldPrincipal += [decimal]$note[1]
            $oldInterest += [decimal]$note[1]*[decimal]$note[2]
        }
    }
    if ($period -eq 1) {
        $unrepaid = $opening.Debt-$july.FaceDebt
        $oldPrincipal += $unrepaid
        $oldInterest += $unrepaid*[decimal]25/535
    }
    if ($oldPrincipal -eq 0) { return $principal*$newCoupon }
    if ($principal -lt $oldPrincipal) { return $principal*$oldInterest/$oldPrincipal }
    $oldInterest+($principal-$oldPrincipal)*$newCoupon
}
function Get-VintageDA([decimal]$cost,[decimal]$start,[int]$period) {
    # Times are anniversaries after valuation. A cohort amortizes only while in service.
    $inService = [math]::Max([decimal]0,[math]::Min([decimal]$period,$start+$common.AcquisitionAmortizationYears) -
        [math]::Max(([decimal]$period-1),$start))
    $inService*$cost*$common.IAportion/$common.AcquisitionAmortizationYears
}
function Get-PayoutPV($case,[decimal]$rate,[bool]$useFills,[bool]$correctTerm,[bool]$noBorrow,[bool]$hold,[decimal]$loopsCost=0) {
    $segments = [decimal[]]@(0,0,0,0)
    $priorRevenue = $priorNov
    $debt = $opening.Debt
    $prev = [ordered]@{} + $opening
    $prev.Intangible += $loopsCost*$common.IAportion*(1-[decimal]1/72)
    $prev.Goodwill += $loopsCost*(1-$common.IAportion)
    $equity = (Get-Capital $prev)-$debt
    $annual = [System.Collections.Generic.List[object]]::new()
    $newAcquisitions = [System.Collections.Generic.List[object]]::new()
    # Cohorts are [cash basis, opening date relative to 2026-11-30 in annual periods].
    $newAcquisitions.Add(@([decimal]$common.SepCost,[decimal]-0.25))
    $newAcquisitions.Add(@([decimal]$common.ListenCost,-([decimal]1/12)))
    $newAcquisitions.Add(@($loopsCost,-([decimal]1/12)))
    $newAcquisitions.Add(@([decimal]$common.RuneCost,([decimal]1/12)))
    $newAcquisitions.Add(@([decimal]$common.CrestaCost,([decimal]4/12)))
    $newAcquisitions.Add(@([decimal]$common.BrazeCost,([decimal]8/12)))
    $legacyLeft = [decimal]$july.AcquiredIntangible-$existingAmortizationH2*4/6
    $braze = [decimal]$common.BrazeAnnual
    $selling = [decimal]$case.Refinancing
    $pvBeforeTerminal = [decimal]0
    $maxBS = [decimal]0
    $minCoverage = [decimal]100
    $disc = [decimal]1
    $minimumCashRatio = [decimal]$common.CashReserve/$FY27

    for ($t=1;$t -le 10;$t++) {
        $explicitPurchase = [decimal]0
        $postStub = [decimal[]]@(0,0,0,0)
        $incrementalStub = [decimal]0
        if ($t -eq 1) {
            $postStub[0] = (($fy27Apps-$common.PriorFiveMonthSales)*(1+[decimal]$case.AppsFY28)+
                $common.FullYearSalesFromSeptDeals+$common.ListenAnnual+$common.RuneAnnual)*$fy28season+
                [decimal]$common.CrestaAnnual*$common.CrestaMonths/12
            $postStub[1] = $fy27Data*(1+[decimal]$case.DataFY28)*$fy28season
            $postStub[2] = $common.ServicesFY27*(1+[decimal]$case.ProfFY28)*$fy28season
            $postStub[3] = $braze*$common.BrazeMonths/12
            if ($useFills) { $incrementalStub = ([decimal]2*$common.ListenAnnual+$common.RuneAnnual)/12 }
            $segments[0] = $postStub[0]+$stubApps+$incrementalStub
            $segments[1] = $postStub[1]+$stubData
            $segments[2] = $postStub[2]+$stubServices
            $segments[3] = $postStub[3]
            $explicitPurchase = [decimal]$common.BrazeCost+$common.CrestaCost+$common.RuneCost
            $legacyDA = $existingAmortizationH2/3+[decimal]$existingAmortization[0]*5/6
        } else {
            if ($t -eq 2) { $segments[0] += [decimal]$common.CrestaAnnual*(12-$common.CrestaMonths)/12 }
            $segments[0] *= 1+[decimal]$case.AppsGrowth[$t-2]
            $segments[1] *= 1+[decimal]$case.DataGrowth[$t-2]
            $segments[2] *= 1+[decimal]$case.ProfGrowth[$t-2]
            $braze *= 1+[decimal]$case.BrazeGrowth[$t-2]
            $segments[3] = $braze
            $legacyDA = ([decimal]$existingAmortization[$t-2]+5*[decimal]$existingAmortization[$t-1])/6
        }
        $revenue = $segments[0]+$segments[1]+$segments[2]+$segments[3]
        $tuck = $revenue*(Get-Rate $case.Tuck $t)
        $cashPurchase = $explicitPurchase+$tuck
        $newAcquisitions.Add(@($tuck,([decimal]$t-[decimal]0.5)))
        $legacyDA = [math]::Min($legacyLeft,$legacyDA)
        $legacyLeft -= $legacyDA
        $acqDA = $legacyDA
        foreach ($vintage in $newAcquisitions) { $acqDA += Get-VintageDA $vintage[0] $vintage[1] $t }
        $physicalDA = $revenue*(Get-Rate $case.PPEda $t)
        $totalDA = $acqDA+$physicalDA
        $capex = $revenue*(Get-Rate $case.Capex $t)
        $combinedExpense = (Get-Rate $case.SAndM $t)+(Get-Rate $case.RD $t)+
            (Get-Rate $case.GAndA $t)+(Get-Rate $case.Restruct $t)
        $grossRates = @((Get-Rate $case.AppsGM $t),(Get-Rate $case.DataGM $t),
            (Get-Rate $case.ProfGM $t),(Get-Rate $case.BrazeGM $t))
        $integration = Get-Rate $case.Integration $t
        $ebit = -$acqDA-$integration
        if ($t -eq 1) {
            # The guidance stub already contains the amortization assigned to its two months.
            $insideStubDA = $existingAmortizationH2/3+[decimal]$common.SepCost*$common.IAportion/36
            if (-not $useFills) {
                $insideStubDA += [decimal]$common.ListenCost*$common.IAportion/36+$common.RuneCost*$common.IAportion/72
            }
            $ebit += $stubEBIT+$insideStubDA
            for ($i=0;$i -lt 4;$i++) { $ebit += $postStub[$i]*($grossRates[$i]-$combinedExpense) }
            $ebit += $incrementalStub*($grossRates[0]-$combinedExpense)
        } else {
            for ($i=0;$i -lt 4;$i++) { $ebit += $segments[$i]*($grossRates[$i]-$combinedExpense) }
        }
        $tradeWC = $revenue*(Get-Rate $case.WC $t)
        if ($hold -and $t -gt 5) {
            $base = $annual[4]
            $ebit = $revenue*$base.EBIT/$base.Revenue
            $capex = $revenue*$base.Capex/$base.Revenue
            $totalDA = $revenue*$base.DA/$base.Revenue
            $physicalDA = $totalDA-$acqDA
            $tradeWC = $revenue*$base.WC/$base.Revenue
            Assert-Near ($ebit/$revenue) ($base.EBIT/$base.Revenue) $maxError "Held margin P$t"
            Assert-Near ($capex/$revenue) ($base.Capex/$base.Revenue) $maxError "Held capex P$t"
            Assert-Near ($totalDA/$revenue) ($base.DA/$base.Revenue) $maxError "Held amortization P$t"
            Assert-Near ($tradeWC/$revenue) ($base.WC/$base.Revenue) $maxError "Held capital P$t"
        }
        $taxRate = $common.StableTax
        if ($t -le 2) { $taxRate = $common.InterimTax }

        $interest = Get-Interest $debt $selling $t
        $minCoverage = [math]::Min($minCoverage,($ebit/$interest))
        $pretax = $ebit-$interest
        $taxProvision = [math]::Max([decimal]0,($pretax*$taxRate))
        $taxCredit = [math]::Min([decimal]$creditSchedule[$t-1],$taxProvision)
        $netIncome = $pretax-$taxProvision
        $cash = $revenue*$minimumCashRatio
        $commission = $revenue*$common.ContractAssetRatio
        $dWC = ($cash-$prev.Cash)+($tradeWC-$prev.WC)
        $otherInvestment = $cashPurchase+($commission-$prev.Commission)-$taxCredit
        $netInvestment = $capex-$totalDA+$dWC+$otherInvestment
        $netBorrowing = $L*$netInvestment
        if ($noBorrow) { $netBorrowing = [decimal]0 }
        $ownerCash = $netIncome-$netInvestment+$netBorrowing

        $next = [ordered]@{
            Cash=$cash; WC=$tradeWC; Commission=$commission
            PPE=$prev.PPE+$capex-$physicalDA
            Intangible=$prev.Intangible+$cashPurchase*$common.IAportion-$acqDA
            Goodwill=$prev.Goodwill+$cashPurchase*(1-$common.IAportion)
            Other=$prev.Other-$taxCredit
            Debt=$debt+$netBorrowing
        }
        $openingDebtThisPeriod = $debt
        $debt = $next.Debt
        $equity += $netIncome-$ownerCash
        $IC = Get-Capital $next
        $bsError = [math]::Abs($IC-$debt-$equity)
        $maxBS = [math]::Max($maxBS,$bsError)
        Assert-Near $IC ($debt+$equity) $maxError "Operating balance sheet P$t"
        Assert-Near ($IC-(Get-Capital $prev)) $netInvestment $maxError "Capital roll P$t"
        $disc *= 1+$rate
        $pv = $ownerCash/$disc
        $pvBeforeTerminal += $pv
        $annual.Add([pscustomobject]@{
            Year=$t; Apps=$segments[0]; Data=$segments[1]; Services=$segments[2]; Braze=$segments[3]
            Revenue=$revenue; Growth=$revenue/$priorRevenue-1; EBIT=$ebit; Margin=$ebit/$revenue
            Interest=$interest; Tax=$taxProvision; CashTax=$taxProvision-$taxCredit; NI=$netIncome
            DA=$totalDA; Capex=$capex; WC=$tradeWC; dWC=$dWC; OtherInvestment=$otherInvestment
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCF=$ownerCash; PV=$pv
            OpeningDebt=$openingDebtThisPeriod; Debt=$debt; IC=$IC; Equity=$equity
        })
        $prev = $next
        $priorRevenue = $revenue
    }
    $end = $annual[9]
    $g = [decimal]$case.G
    $return = $r+[decimal]$case.Premium
    if ($case.Premium -eq 0) { $return=$rate }
    $nopat = $end.EBIT*(1+$g)*(1-$common.StableTax)
    $reinvestment = ($g/$return)*$nopat
    $borrow = $L*$reinvestment
    if ($noBorrow) { $borrow = [decimal]0 }
    $actualInterest11 = Get-Interest $debt $selling 11
    $fcfe11 = $nopat-$actualInterest11*(1-$common.StableTax)-$reinvestment+$borrow
    $gordon = $fcfe11/($rate-$g)

    # Actual debt after period 10 follows the same L policy applied in the explicit years.
    # It consists of a growing balance supported by recurring net borrowing and a fixed residual.
    $growingDebt = $borrow/$g
    $fixedDebt = $debt-$growingDebt
    $finiteCouponPV = [decimal]0
    foreach ($note in $debtNotes) {
        $remaining = $note[0]-10
        if ($remaining -gt 0) {
            $couponSpread = [decimal]$note[1]*($selling-[decimal]$note[2])*(1-$common.StableTax)
            $finiteCouponPV += $couponSpread*(1-(Get-Factor $rate $remaining))/$rate
        }
    }
    $normalizedOwner11 = $nopat-$growingDebt*$selling*(1-$common.StableTax)-$reinvestment+$borrow
    $fixedPV = -$fixedDebt*$selling*(1-$common.StableTax)/$rate
    $separatedTV = $normalizedOwner11/($rate-$g)+$fixedPV+$finiteCouponPV
    $selected = $gordon
    if ($correctTerm) { $selected = $separatedTV }

    # Independent annual cash-discount check of the financing decomposition.
    # Extend the recurrence 300 years. The residual after that date is immaterial.
    $tailPV = [decimal]0
    if ($correctTerm -and $rate -eq $r -and -not $hold -and -not $noBorrow) {
        $tailDebt = $debt
        $growthFactor = [decimal]1
        $tailDisc = [decimal]1
        for ($j=1;$j -le 300;$j++) {
            $tailInterest = Get-Interest $tailDebt $selling (10+$j)
            $tailCF = ($nopat-$reinvestment+$borrow)*$growthFactor-$tailInterest*(1-$common.StableTax)
            $tailDisc *= 1+$rate
            $tailPV += $tailCF/$tailDisc
            $tailDebt += $borrow*$growthFactor
            $growthFactor *= 1+$g
        }
        Assert-Near $tailPV $separatedTV ([decimal]0.025) 'Independent explicit tail recurrence'
    }
    $value = ($pvBeforeTerminal+$selected/$disc+$excess-$loopsCost)/$shares
    [pscustomobject]@{
        Raw=$value; Value=[math]::Max([decimal]0,$value); Years=$annual; L=$L; G=$g; R=$return
        NOPAT11=$nopat; Reinvestment11=$reinvestment; NetBorrow11=$borrow; Interest11=$actualInterest11
        OwnerCF11=$fcfe11; Gordon=$gordon; CorrectedTV=$separatedTV; TerminalPV=$selected/$disc
        PVCF=$pvBeforeTerminal; CouponPV=$finiteCouponPV; FixedPV=$fixedPV; GrowingDebt=$growingDebt
        FixedDebt=$fixedDebt; CheckedTailPV=$tailPV; MaximumBalanceResidual=$maxBS; MinCoverage=$minCoverage
        Discount10=[decimal]1/$disc
    }
}

'Known discount calculation and probability sum passed.'
$ttm
[pscustomobject]@{
    Yield=$yield; ERP=$erp; Rate=$r; Leverage=$L; InvestedCapital=$investedCapital; Excess=$excess
    InitialOperatingCapital=(Get-Capital $opening); InitialDebt=$opening.Debt
    StubRevenue=$stub; StubEBIT=$stubEBIT; FY28Fraction=$fy28season; PriorNovemberSales=$priorNov
    CashProxy=$liquid+$augNovCFO-$augNovCapex-$paidPrincipal-$octoberDividend-$common.SepCost-$common.ListenCost
    ExtraStubSales=([decimal]2*$common.ListenAnnual+$common.RuneAnnual)/12
    ExtraStubDA=([decimal]2*$common.ListenCost+$common.RuneCost)*$common.IAportion/72
    HalfYearIncrementalMargin=([decimal]4678-4274)/(22478-20065)
    FY24toFY26IncrementalMargin=([decimal]8331-5011)/(41525-34857)
    MicrosoftFY26ROIC=([decimal]155237*(1-[decimal]32185/165934))/(([decimal]322832+436084)/2)
    ServiceNowFY25GrossICROIC=([decimal]1824*(1-[decimal]513/2261))/(([decimal]12964+1491+9609+1489)/2)
    SalesAndServiceFY26RevenueShare=([decimal]9028+9818)/41525
} | Format-List | Out-String

$summary = [System.Collections.Generic.List[object]]::new()
$totals = [decimal[]]@(0,0,0,0)
foreach ($id in @('A','B','C')) {
    $case = $drivers[$id]
    $raw = Get-PayoutPV $case $r $false $false $false $false
    Assert-Near $raw.Value $reportedModel[$id] $reportTolerance "Reproduction $id"
    $stubFixed = Get-PayoutPV $case $r $true $false $false $false
    $terminalFixed = Get-PayoutPV $case $r $true $true $false $false
    $preferred = Get-PayoutPV $case $r $true $true $false $false $loopsNetCash
    $stats = [pscustomobject]@{
        ID=$id; Original=$raw.Value; Timing=$stubFixed.Value; Terminal=$terminalFixed.Value; Revised=$preferred.Value
        RawFade=(Get-PayoutPV $case $r $false $false $false $true).Value
        Minus=(Get-PayoutPV $case ($r-[decimal]0.01) $true $true $false $false $loopsNetCash).Value
        Plus=(Get-PayoutPV $case ($r+[decimal]0.01) $true $true $false $false $loopsNetCash).Value
        NoBorrow=(Get-PayoutPV $case $r $true $true $true $false $loopsNetCash).Value
        Hold=(Get-PayoutPV $case $r $true $true $false $true $loopsNetCash).Value
        LoopsLow=(Get-PayoutPV $case $r $true $true $false $false ([decimal]14)).Value
        LoopsHigh=(Get-PayoutPV $case $r $true $true $false $false ([decimal]100)).Value
    }
    $summary.Add($stats)
    $totals[0] += $weights[$id]*$raw.Value
    $totals[1] += $weights[$id]*$stubFixed.Value
    $totals[2] += $weights[$id]*$terminalFixed.Value
    $totals[3] += $weights[$id]*$preferred.Value
    "DIAGNOSTICS $id"
    $preferred | Select-Object -Property * -ExcludeProperty Years | Format-List | Out-String
    [pscustomobject]@{
        Period1Revenue=$preferred.Years[0].Revenue; Period1Margin=$preferred.Years[0].Margin
        Period10Margin=$preferred.Years[9].Margin
        MinimumOwnerCash=($preferred.Years.OwnerCF | Measure-Object -Minimum).Minimum
        IncrementalEBIT1to5=($preferred.Years[4].EBIT-$preferred.Years[0].EBIT)/
            ($preferred.Years[4].Revenue-$preferred.Years[0].Revenue)
        IncrementalEBIT8to10=($preferred.Years[9].EBIT-$preferred.Years[7].EBIT)/
            ($preferred.Years[9].Revenue-$preferred.Years[7].Revenue)
    } | Format-List | Out-String
    $columns = @('Year','Revenue','EBIT','Margin','NI','DA','Capex','dWC','OtherInvestment','NetInvestment','NetBorrowing','OwnerCF','IC','Debt','Equity')
    $columns -join '|'
    foreach ($row in $preferred.Years) {
        ($columns | ForEach-Object { ([decimal]$row.$_).ToString('0.000',[CultureInfo]::InvariantCulture) }) -join '|'
    }
}
$distressedEV = [decimal]4200*5
$distressedEq = $distressedEV+$excessCash+[decimal]0.40*$july.Strategic-$opening.Debt-2500
$dRaw = $distressedEq*(Get-Factor $r 4)/$shares
$dFloor = [math]::Max([decimal]0,$dRaw)
Assert-Near $dFloor $reportedModel.D 0 'Distress floor'
"D original raw: $dRaw. D revised raw: $(($distressedEq-$loopsNetCash)*(Get-Factor $r 4)/$shares). D floor: $dFloor."
$summary.Add([pscustomobject]@{ID='D';Original=$dFloor;Timing=$dFloor;Terminal=$dFloor;Revised=$dFloor;RawFade=0;Minus=0;Plus=0;NoBorrow=0;Hold=0;LoopsLow=0;LoopsHigh=0})
$comparison = @('ID','Original','Timing','Terminal','Revised','RawFade','Minus','Plus','NoBorrow','Hold','LoopsLow','LoopsHigh')
$comparison -join '|'
foreach ($row in $summary) {
    ($comparison | ForEach-Object {
        if ($_ -eq 'ID') { $row.ID }
        else { ([decimal]$row.$_).ToString('0.0000',[CultureInfo]::InvariantCulture) }
    }) -join '|'
}
[pscustomobject]@{
    Original=$totals[0]; Timing=$totals[1]; Terminal=$totals[2]; Revised=$totals[3]
    EffectTiming=$totals[1]-$totals[0]; EffectTerminal=$totals[2]-$totals[1]
    EffectLoops=$totals[3]-$totals[2]; ExcessAfterLoops=$excess-$loopsNetCash
    WithLowLoopsCost=$weights.A*$summary[0].LoopsLow+$weights.B*$summary[1].LoopsLow+$weights.C*$summary[2].LoopsLow
    WithHighLoopsCost=$weights.A*$summary[0].LoopsHigh+$weights.B*$summary[1].LoopsHigh+$weights.C*$summary[2].LoopsHigh
} | Format-List | Out-String

