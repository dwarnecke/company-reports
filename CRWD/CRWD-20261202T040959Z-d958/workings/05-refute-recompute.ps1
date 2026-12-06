param([switch]$Schedules)

$ErrorActionPreference = 'Stop'

# Primitive inputs only. Load the forecast assumptions once. The rebuild below
# does not run either prior DCF, use their calculation functions, or read their output.
function Get-InputText([string]$file, [string[]]$names) {
    $statements = [System.Management.Automation.Language.Parser]::ParseFile(
        (Join-Path $PSScriptRoot $file), [ref]$null, [ref]$null).EndBlock.Statements
    foreach ($statement in $statements) {
        if ($statement -is [System.Management.Automation.Language.AssignmentStatementAst] -and
            $statement.Left.VariablePath.UserPath -in $names) {
            $statement.Extent.Text
        }
    }
}

. ([scriptblock]::Create(((Get-InputText '03-model-owner-cash-flow.ps1' @(
    'cases','distress','first','blendedTax','taxFloor','usFederalTax','usTaxableShare',
    'nolLimit','creditUseLimit','openingNol','openingCredits','fiddlerCash','stockDealOwnership',
    'equityCostFractions','stressedCoverageMinimum','stressedGrossLeverageMaximum',
    'zsRefinanceFractionP2','crwdRefinanceFractionP3','fy28NineMonthRevenue',
    'fy28NovemberRevenue','q4ServiceRevenue','fy28TenMonthServices','postValuationQ4Share'
)) -join "`n")))
. ([scriptblock]::Create(((Get-InputText '04-reinforce-sensitivity.ps1' @(
    'costRamp','sbcRevisions','rdRevisions'
)) -join "`n")))

# USD billions. Independently transcribed from CrowdStrike FY26 Item 8 and the
# October 2026 10-Q comparative income/cash-flow tables. FY26 / 9M27 / 9M26.
$crwdSource = [ordered]@{
    Sales = @(4.812005d,4.439945d,3.506630d)
    Subscriptions = @(4.564683d,4.224070d,3.322418d)
    Services = @(0.247322d,0.215875d,0.184212d)
    SubCost = @(1.015915d,0.913081d,0.750806d)
    ServicesCost = @(0.203014d,0.184463d,0.152210d)
    Ebit = @(-0.293292d,-0.064588d,-0.286392d)
    CommonIncome = @(-0.162502d,0.057936d,-0.201193d)
    Depreciation = @(0.250218d,0.240097d,0.180883d)
    Amortization = @(0.031233d,0.045533d,0.023061d)
    FixedCapex = @(0.302108d,0.384793d,0.199643d)
    SoftwareCash = @(0.068751d,0.075024d,0.051496d)
    SbcExpense = @(1.097668d,1.024712d,0.803032d)
    SbcCfo = @(1.096679d,1.024712d,0.802042d)
    SbcCapitalized = @(0.056956d,0.056859d,0.042493d)
    OperatingCash = @(1.612349d,1.786381d,1.114480d)
    ReceivableCash = @(-0.232528d,0.298686d,0.116196d)
    CommissionCash = @(-0.703707d,-0.525462d,-0.431660d)
    CommissionAmort = @(0.449413d,0.320308d,0.325434d)
    PrepayCash = @(-0.206157d,-0.102344d,-0.079440d)
    PayableCash = @(-0.011267d,-0.049718d,-0.009627d)
    OtherLiabCash = @(0.022587d,0.051943d,0.019853d)
    PayrollCash = @(0.061610d,0.105754d,0.032607d)
    LeaseCash = @(-0.013692d,-0.012376d,-0.008979d)
    DeferredCash = @(1.023863d,0.340943d,0.333675d)
    AcquisitionCash = @(0.382268d,0.881376d,0.380914d)
    TechnologyCash = @(0d,0.125927d,0d)
    DeferredCompNetCash = @(0.005802d,0.006283d,0.004084d)
    IncomeTaxCash = @(0.051464d,0.049583d,0.041505d)
    Incident = @(0.117730d,0.014872d,0.101556d)
    Restructuring = @(0.044777d,0d,0.045471d)
}
# Zscaler FY26 Form 10-K / October 2026 earnings exhibit / October 2025 comparison.
$zsSource = [ordered]@{
    Sales = @(3.352523d,0.949326d,0.788112d)
    Ebit = @(-0.133267d,-0.033242d,-0.036362d)
    CommonIncome = @(-0.063179d,-0.027435d,-0.011615d)
    DA = @(0.192012d,0.050900d,0.041284d)
    CashCapex = @(0.350511d,0.124559d,0.034984d)
    SbcCfo = @(0.821923d,0.233086d,0.188593d)
    OperatingCash = @(1.129654d,0.541043d,0.448280d)
}
$zsCapitalizedSbcFY26 = 0.039851d

$baseRate = 0.0506d + 0.0462d
$growthForever = 0.035d
$valuationDate = [datetime]'2026-12-01'
$targetMaturity = [datetime]'2028-07-15'
$parentMaturity = [datetime]'2029-02-15'
$parentLastPeriodStart = $valuationDate.AddYears(2)
$parentLegacyDays360 = ($parentMaturity.Year - $parentLastPeriodStart.Year) * 360 +
    ($parentMaturity.Month - $parentLastPeriodStart.Month) * 30 + $parentMaturity.Day - $parentLastPeriodStart.Day
$dilutedShares = 1.030596521d + 1.052189d - 1.025830d
$fy27Q4Range = @(1.6381d,1.6441d)
$lastQuarter = 1.583419d
$cr = @{
    Cash=5.366651d; OperatingCash=0.550d; Investments=0.068423d; FundMinority=0.040878d
    AcquiredCashOutlay=0.074600d; AR=1.064101d; Commissions=1.308377d
    OtherAssets=1.018682d; OtherLiabs=1.321297d; Deferred=5.099822d
    Fixed=1.243559d; Intangibles=0.818744d; Goodwill=2.232186d
    Face=0.750d; Carry=0.746588d; Coupon=0.03d; ReportedEquity=5.953016d
}
$target = @{
    Cash=1.195326d+2.695915d; OperatingCash=0.300d; AR=0.624987d; Commissions=0.618554d
    OtherAssets=0.397348d; OtherLiabs=0.635549d; Deferred=2.682160d
    Fixed=0.856108d; Intangibles=0.201751d; Goodwill=1.217831d
    Face=1.725d; Carry=1.696705d; ReportedEquity=2.793406d
}
$testedRevenue = @{ A=@(21d,36d); B=@(17d,25d); C=@(12d,19d); D=@(11.5d,13d) }
$publishedValues = @{ A=45.533522116619203141649489138d; B=25.078326779689974364064939243d
    C=26.361132829588724500072661336d; D=6.1083910368826412401551151672d; E=0d }
$tolerance = 0.000000001d

# Refute adjustments in order. The zero-step run rebuilds Reinforce.
$steps = @('AsModeled','R1','R2','R3','R4','R5')
$supportedIntegratedReturn = 0.15d

function Assert-Equal([decimal]$actual, [decimal]$expected, [string]$label) {
    if ([Math]::Abs($actual - $expected) -gt $tolerance) {
        throw "$label failed, actual $actual versus expected $expected."
    }
}

function Convert-Trailing($filings) {
    $table = @{}
    foreach ($line in $filings.Keys) {
        $numbers = $filings[$line]
        $table[$line] = $numbers[0] - $numbers[2] + $numbers[1]
    }
    $table
}

function Measure-NetWorkingCapital($book) {
    $book.OperatingCash + $book.AR + $book.Commissions + $book.OtherAssets - $book.OtherLiabs - $book.Deferred
}

Assert-Equal (121d / (1.1d * 1.1d)) 100d 'Known discount'
$crTtm = Convert-Trailing $crwdSource
$zsTtm = Convert-Trailing $zsSource
$parentNwc = Measure-NetWorkingCapital $cr
$targetNwc = Measure-NetWorkingCapital $target
$parentBaseCapital = $parentNwc + $cr.Fixed + $cr.Intangibles + $cr.Goodwill
$targetBaseCapital = $targetNwc + $target.Fixed + $target.Intangibles + $target.Goodwill
$parentExcess = $cr.Cash + $cr.Investments - $cr.OperatingCash - $cr.FundMinority - $cr.AcquiredCashOutlay
$targetExcess = $target.Cash - $target.OperatingCash
$leverageShare = $cr.Carry / $parentBaseCapital
Assert-Equal $parentBaseCapital ($cr.ReportedEquity + $cr.Carry - ($cr.Cash + $cr.Investments - $cr.OperatingCash)) 'CRWD October operating capital'
Assert-Equal $targetBaseCapital ($target.ReportedEquity + $target.Carry - $targetExcess) 'ZS October operating capital'
Assert-Equal $baseRate 0.0968d 'Rate addition'
$q4Mean = ($fy27Q4Range[0] + $fy27Q4Range[1]) / 2d
$firstSales = $fy28NineMonthRevenue + $fy28NovemberRevenue + $q4Mean * $postValuationQ4Share
$firstConsulting = $fy28TenMonthServices + $q4ServiceRevenue * $postValuationQ4Share
$crCapitalizedShare = $crTtm.SbcCapitalized / $crTtm.SbcExpense
$zsCapitalizedShare = $zsCapitalizedSbcFY26 / $zsSource.SbcCfo[0]

function Get-RefinanceShare([int]$p, [datetime]$maturity) {
    $end = $valuationDate.AddYears($p)
    $start = $valuationDate.AddYears($p-1)
    [decimal]($end - $maturity).Days / [decimal]($end - $start).Days
}

function Measure-Tax([decimal]$pretax, [decimal]$sales, $attributes) {
    $cashMinimum = $taxFloor * $sales
    $grossTax = [Math]::Max($cashMinimum, $blendedTax * $pretax)
    $federalBase = [Math]::Max(0d, $pretax * $usTaxableShare)
    $lossUse = [Math]::Min($attributes.Loss, [Math]::Min($nolLimit * $federalBase, ($grossTax - $cashMinimum) / $usFederalTax))
    $netAfterLoss = $grossTax - $lossUse * $usFederalTax
    $creditUse = [Math]::Min($attributes.Credit, [Math]::Min($netAfterLoss - $cashMinimum,
        ($federalBase - $lossUse) * $usFederalTax * $creditUseLimit))
    $attributes.Loss -= $lossUse
    $attributes.Credit -= $creditUse
    $netAfterLoss - $creditUse
}

# Compute year-end debt via investment cash needs and verify the balance sheet
# with a separate cumulative reconstruction of owner contributions/distributions.
function Measure-Outcome([string]$id, [decimal]$discount, [int]$stage, [string]$mode) {
    $assumptions = $cases[$id]
    $rOnNewCapital = if ($id -eq 'D') { $discount } elseif ($id -eq 'A' -and $stage -ge 5) {
        $supportedIntegratedReturn
    } else { $assumptions.Return }
    $rUsedForP10Capex = if ($id -eq 'D') { $baseRate } else { $rOnNewCapital }
    $retain = if ($assumptions.Close) { $stockDealOwnership } else { 1d }
    $face = $cr.Face
    $assetBook = $cr.Fixed + $cr.Intangibles + $cr.AcquiredCashOutlay / 2d
    $goodwillBook = $cr.Goodwill + $cr.AcquiredCashOutlay / 2d
    $nwc = $parentNwc
    $openingEquity = $assetBook + $goodwillBook + $nwc - $face
    $retainedCashEquity = 0d
    $mergerOpEquity = 0d
    $attributeBook = @{ Loss=$openingNol; Credit=$openingCredits }
    $discountFactor = 1d
    $pvExplicit = 0d
    $pvTarget = 0d
    $rows = for ($p = 1; $p -le 10; $p++) {
        $idx = $p - 2
        $ratioIndex = if ($mode -eq 'Freeze' -and $p -gt 5) { 3 } else { $idx }
        if ($p -eq 1) {
            $consulting = $firstConsulting
            $falcon = $firstSales - $consulting
            $network = 0d
            $fGross = $first.SubGross
            $nGross = 0d
            $marketing = $first.Sales
            $engineering = $first.Research
            $overhead = $first.Admin
            $employeeEquity = $first.Sbc
            $eventCost = $first.Charges
            $cashRatio = $first.Cash
            $arRatio = $first.Receivables
            $commissionRatio = $first.Contracts
            $netOtherRatio = $first.OtherNet
            $deferredRatio = $first.Deferred
            $depreciationRatio = $first.Da
            $equipmentRatio = $first.Capex
            $purchaseRatio = $first.BoltOn
        } else {
            $falcon += $falcon * ($assumptions.FalconVolume[$idx] + $assumptions.FalconPrice[$idx] +
                $assumptions.FalconVolume[$idx] * $assumptions.FalconPrice[$idx])
            $consulting += $consulting * $assumptions.Services[$idx]
            if ($p -eq 2) { $network = $assumptions.ZsStart } else {
                $network += $network * ($assumptions.ZsVolume[$idx] + $assumptions.ZsPrice[$idx] +
                    $assumptions.ZsVolume[$idx] * $assumptions.ZsPrice[$idx])
            }
            $fGross = $assumptions.SubGross[$ratioIndex]
            $nGross = $assumptions.ZsGross[$ratioIndex]
            $extraSbc = $sbcRevisions[$id] * $costRamp[$ratioIndex]
            $marketing = $assumptions.Sales[$ratioIndex] + $equityCostFractions.Sales * $extraSbc
            $engineering = $assumptions.Research[$ratioIndex] + $rdRevisions[$id] * $costRamp[$ratioIndex] +
                $equityCostFractions.Research * $extraSbc
            $overhead = $assumptions.Admin[$ratioIndex] + $equityCostFractions.Admin * $extraSbc
            $employeeEquity = $assumptions.Sbc[$ratioIndex] + $extraSbc
            $eventCost = $assumptions.Charges[$idx]
            $cashRatio = $assumptions.Cash[$ratioIndex]
            $arRatio = $assumptions.Receivables[$ratioIndex]
            $commissionRatio = $assumptions.Contracts[$ratioIndex]
            $netOtherRatio = $assumptions.OtherNet[$ratioIndex]
            $deferredRatio = $assumptions.Deferred[$ratioIndex]
            $depreciationRatio = $assumptions.Da[$ratioIndex]
            $equipmentRatio = if ($p -lt 10 -or $mode -eq 'Freeze') { $assumptions.Capex[$ratioIndex] } else { 0d }
            $purchaseRatio = $assumptions.BoltOn[$idx]
        }
        $sales = $falcon + $consulting + $network
        $convertedSbc = if ($stage -ge 1) {
            $employeeEquity * (($falcon + $consulting) * $crCapitalizedShare + $network * $zsCapitalizedShare)
        } else { 0d }
        $gross = $falcon * $fGross + $network * $nGross + $consulting * $first.ServiceGross
        if ($p -gt 1) { $gross -= $equityCostFractions.Gross * $extraSbc * $sales }
        $salesCost = $marketing * $sales
        $researchCost = $engineering * $sales + $convertedSbc
        $adminCost = $overhead * $sales
        $operating = $gross - ($salesCost + $researchCost + $adminCost + $eventCost)
        if ($p -eq 5) { $freezeMargin = ($operating + $eventCost) / $sales }
        if ($mode -eq 'Freeze' -and $p -gt 5) { $operating = $freezeMargin * $sales - $eventCost }
        $workingRatio = $cashRatio + $arRatio + $commissionRatio + $netOtherRatio - $deferredRatio
        $standaloneNwc = $cashRatio * $sales + $arRatio * $sales + $commissionRatio * $sales +
            $netOtherRatio * $sales - $deferredRatio * $sales
        $incrementalWC = $standaloneNwc - $nwc
        $depreciation = $depreciationRatio * $sales
        $boltOns = $purchaseRatio * $sales
        # The signed base consideration spans cash and stock. Carry its full
        # owner cost here as the predecessor did, under the fixed share count.
        if ($p -eq 1) { $boltOns += $fiddlerCash }
        if ($p -eq 10 -and $mode -ne 'Freeze') {
            $steadyNet = $growthForever / $rUsedForP10Capex * $operating * (1d - $blendedTax)
            $equipmentRatio = ($steadyNet + $depreciation - $boltOns) / $sales -
                $workingRatio * $growthForever / (1d + $growthForever)
        }
        $equipment = $equipmentRatio * $sales
        $invest = $equipment + $boltOns + $incrementalWC - $depreciation
        $finance = [Math]::Max(-$face,$invest * $leverageShare)
        if ($mode -eq 'NoNewDebt') { $finance = [Math]::Min(0d,$finance) }
        $parentOldFace = if ($p -le 3) { [Math]::Min($face,$cr.Face) } else { 0d }
        $targetOldFace = if ($p -eq 2 -and $assumptions.Close) { $target.Face } else { 0d }
        $refiParentFraction = if ($stage -ge 4) { Get-RefinanceShare 3 $parentMaturity } else { $crwdRefinanceFractionP3 }
        $refiTargetFraction = if ($stage -ge 4) { Get-RefinanceShare 2 $targetMaturity } else { $zsRefinanceFractionP2 }
        $newParentFraction = if ($p -eq 3) { $refiParentFraction } else { 0d }
        $oldParentFraction = if ($stage -ge 4 -and $p -eq 3) {
            [decimal]$parentLegacyDays360 / 360d
        } else { 1d - $newParentFraction }
        $interest = $assumptions.Coupon * ($face - $parentOldFace - $targetOldFace) +
            $parentOldFace * ($cr.Coupon * $oldParentFraction + $assumptions.Coupon * $newParentFraction) +
            $targetOldFace * $assumptions.Coupon * $refiTargetFraction
        if ($id -eq 'D' -and $p -gt 1 -and $finance -gt 0d) {
            $ebitda = $operating + $depreciation
            $underLeverage = $stressedGrossLeverageMaximum * $ebitda - $face
            $underCoverage = ($ebitda / $stressedCoverageMinimum - $interest) / $assumptions.Coupon
            $finance = [Math]::Max(0d,[Math]::Min($finance,[Math]::Min($underLeverage,$underCoverage)))
        }
        $tax = Measure-Tax ($operating - $interest) $sales $attributeBook
        $earnings = $operating - $interest - $tax
        $owner = $earnings + $depreciation - $equipment - $incrementalWC - $boltOns + $finance
        $discountFactor /= 1d + $discount
        $discountedFlow = $owner * $discountFactor
        if ($p -gt 1) { $discountedFlow *= $retain }
        $pvExplicit += $discountedFlow
        $nwc = $standaloneNwc
        $assetBook += $equipment - $depreciation + $boltOns / 2d
        $goodwillBook += $boltOns / 2d
        $face += $finance
        $retainedCashEquity += $earnings - $owner
        if ($p -eq 1 -and $assumptions.Close) {
            $nwc += $targetNwc
            $assetBook += $target.Fixed + $target.Intangibles
            $goodwillBook += $target.Goodwill
            $face += $target.Face
            $mergerOpEquity = $targetBaseCapital - $target.Face
            $pvTarget = $discountFactor * $targetExcess * $retain
        }
        $balanceCapital = $nwc + $assetBook + $goodwillBook
        $balanceEquity = $openingEquity + $retainedCashEquity + $mergerOpEquity
        Assert-Equal $balanceCapital ($face + $balanceEquity) "$id $stage $mode P$p balance"
        Assert-Equal ($nwc - $(if ($p -eq 1 -and $assumptions.Close) { $targetNwc } else { 0d })) ($workingRatio * $sales) "$id P$p working capital"
        $priorGrowth = if ($p -gt 1) { $sales / $priorRevenue - 1d } else { 0d }
        $priorRevenue = $sales
        [pscustomobject][ordered]@{
            ID=$id; P=$p; Sales=$sales; Growth=$priorGrowth; Falcon=$falcon; Services=$consulting; Zscaler=$network
            GP=$gross; Selling=$salesCost; RD=$researchCost; GA=$adminCost; Event=$eventCost
            Sbc=$sales*$employeeEquity+$convertedSbc; CapitalizedSbcExpense=$convertedSbc
            EBIT=$operating; Margin=$operating/$sales; Interest=$interest; Tax=$tax; NI=$earnings
            DA=$depreciation; Capex=$equipment; WC=$incrementalWC; Other=$boltOns; NetInvest=$invest; Draw=$finance
            FCFE=$owner; PV=$discountedFlow; NWC=$nwc; Fixed=$assetBook; Goodwill=$goodwillBook
            Capital=$balanceCapital; Debt=$face; Equity=$balanceEquity; NOL=$attributeBook.Loss; Credits=$attributeBook.Credit
        }
    }

    $scale = 1d + $growthForever
    $sales11 = $sales * $scale
    $ebit11 = $operating * $scale
    $nopat11 = $ebit11 * (1d - $blendedTax)
    $investment11 = $nopat11 / $rOnNewCapital * $growthForever
    $debt11 = if ($mode -eq 'NoNewDebt') { 0d } else { $investment11 * $leverageShare }
    $capex11 = $equipment * $scale
    $da11 = $depreciation * $scale
    $wc11 = $nwc * $growthForever
    $other11 = $investment11 - $capex11 + $da11 - $wc11
    Assert-Equal $investment11 ($capex11 - $da11 + $wc11 + $other11) "$id terminal investment bridge"
    if ($mode -ne 'Freeze' -and $discount -eq $baseRate) {
        Assert-Equal $other11 ($boltOns * $scale) "$id steady-state ratios"
    }
    $coupon = $assumptions.Coupon
    $interest11 = $face * $coupon
    $tax11 = [Math]::Max($sales11 * $taxFloor,($ebit11 - $interest11) * $blendedTax)
    $netIncome11 = $ebit11 - $interest11 - $tax11
    $fcfe11 = $netIncome11 + $debt11 - $investment11
    $capital11 = $nwc * $scale + $assetBook + $capex11 - $da11 + $other11 + $goodwillBook
    Assert-Equal $capital11 ($face + $debt11 + $balanceEquity + $netIncome11 - $fcfe11) "$id $mode P11 balance"
    $originalGordon = $fcfe11 / ($discount - $growthForever)
    $debtTransition = 0d
    $lossShieldValue = 0d
    $stableFace = $debt11 / $growthForever

    # Under the fixed borrowing rule, opening debt = stable debt grown at g plus
    # the fixed-dollar difference between P10 debt and steady-state opening debt.
    # Costs that scale at g use Gordon. The fixed-dollar carry uses a level perpetuity.
    if ($stage -ge 2) {
        $taxesAtStartUseRate = ($ebit11 - $interest11) * $blendedTax -ge $sales11 * $taxFloor
        $taxesAtInfinityUseRate = ($ebit11 - $coupon * $stableFace) * $blendedTax -ge $sales11 * $taxFloor
        if ($taxesAtStartUseRate -ne $taxesAtInfinityUseRate) {
            throw "Mixed terminal tax regimes in $id $mode require a crossing bridge."
        }
        $afterTax = if ($taxesAtStartUseRate) { 1d - $blendedTax } else { 1d }
        $debtTransition = ($face - $stableFace) * $coupon * $afterTax *
            (1d / ($discount - $growthForever) - 1d / $discount)

        if ($debt11 -ge 0d -and $mode -eq 'Base') {
            $trialDebt = $face
            $trialDraw = $debt11
            $trialDiscount = 1d
            $trialInterestPv = 0d
            for ($terminalYear = 1; $terminalYear -le 600; $terminalYear++) {
                $trialDiscount /= 1d + $discount
                $trialInterestPv += $trialDebt * $coupon * $afterTax * $trialDiscount
                $trialDebt += $trialDraw
                $trialDraw *= $scale
            }
            Assert-Equal $trialInterestPv ($interest11 * $afterTax / ($discount - $growthForever) - $debtTransition) "$id $stage debt PV"
        } elseif ($debt11 -lt 0d) {
            # The pre-fade D counterfactual has negative NOPAT. Pay only
            # remaining principal when its formula draw becomes a repayment.
            $remaining = $face
            $repaymentPV = 0d
            $financingScale = 1d
            $repaymentFactor = 1d
            while ($remaining -gt 0d) {
                $repayment = [Math]::Min($remaining,-$debt11 * $financingScale)
                $repaymentFactor /= 1d + $discount
                $repaymentPV += ($repayment + $remaining * $coupon * $afterTax) * $repaymentFactor
                $remaining -= $repayment
                $financingScale *= $scale
            }
            $debtTransition = ($interest11 * $afterTax - $debt11) / ($discount - $growthForever) - $repaymentPV
        }
    }
    if ($stage -ge 3 -and $attributeBook.Loss -gt 0d -and
        $ebit11 * $blendedTax -gt $sales11 * $taxFloor) {
        # Only indefinite federal losses. Public sources do not date credit tranches.
        $tailAttributes = @{ Loss=$attributeBook.Loss; Credit=0d }
        $tailDebt = $face
        $tailWeight = 1d
        $tailScale = 1d
        for ($step = 1; $tailAttributes.Loss -gt 0d -and $step -le 80; $step++) {
            $tailWeight /= 1d + $discount
            $pretax = $ebit11 * $tailScale - $coupon * $tailDebt
            $tailSales = $sales11 * $tailScale
            $withoutShield = [Math]::Max($tailSales * $taxFloor,$pretax * $blendedTax)
            $withShield = Measure-Tax $pretax $tailSales $tailAttributes
            $lossShieldValue += ($withoutShield - $withShield) * $tailWeight
            $tailDebt += $debt11 * $tailScale
            $tailScale *= $scale
        }
    }
    $terminal = $originalGordon + $debtTransition + $lossShieldValue
    $pvTerminal = $terminal * $retain * $discountFactor
    $raw = ($pvExplicit + $pvTerminal + $parentExcess + $pvTarget) / $dilutedShares
    [pscustomobject][ordered]@{
        ID=$id; Mode=$mode; Step=$steps[$stage]; Prob=$assumptions.Probability; Rows=$rows
        Revenue5=$rows[4].Sales; Gap5=$rows[4].Sales/$testedRevenue[$id][0]-1d
        Revenue10=$sales; Gap10=$sales/$testedRevenue[$id][1]-1d
        Growth10=$rows[9].Growth; Margin10=$operating/$sales; Return=$rOnNewCapital
        Sales11=$sales11; EBIT11=$ebit11; NOPAT11=$nopat11; Interest11=$interest11; Tax11=$tax11
        DA11=$da11; Capex11=$capex11; WC11=$wc11; Other11=$other11; Invest11=$investment11; Draw11=$debt11
        FCFE11=$fcfe11; Face10=$face; StableFace=$stableFace; Gordon=$originalGordon
        DebtBridge=$debtTransition; FiniteNOL=$lossShieldValue; Terminal=$terminal
        PVExplicit=$pvExplicit; PVTerminal=$pvTerminal; PVTarget=$pvTarget
        Unfloored=$raw; Value=[Math]::Max(0d,$raw)
    }
}

function Get-DistressValue([decimal]$discount) {
    $recovery = $distress.Cash + $distress.Receivables + $distress.Equipment + $distress.Investments + $distress.Platform
    $senior = $distress.FaceDebt + $distress.Leases + $distress.VendorPayroll + $distress.CustomerCures +
        $distress.UninsuredLiability + $distress.Administration
    $presentFraction = 1d
    for ($year = 1; $year -le $distress.Year; $year++) { $presentFraction /= 1d + $discount }
    ($recovery - $senior) * $presentFraction / $dilutedShares
}

$wcCash = -($crTtm.ReceivableCash + $crTtm.CommissionCash + $crTtm.PrepayCash + $crTtm.PayableCash +
    $crTtm.OtherLiabCash + $crTtm.PayrollCash + $crTtm.LeaseCash + $crTtm.DeferredCash)
$cfoAfterReinvestment = $crTtm.OperatingCash - $crTtm.FixedCapex - $crTtm.SoftwareCash - $crTtm.DeferredCompNetCash -
    $crTtm.SbcCfo - $crTtm.SbcCapitalized - $crTtm.AcquisitionCash - $crTtm.TechnologyCash
'BASELINE'
[pscustomobject][ordered]@{
    Rate=$baseRate; Shares=$dilutedShares; L=$leverageShare; Excess=$parentExcess; TargetExcess=$targetExcess
    CRWDRevenue=$crTtm.Sales; CRWDEbit=$crTtm.Ebit; CRWDNormalizedEbit=$crTtm.Ebit+$crTtm.Incident+$crTtm.Restructuring
    CRWDCommon=$crTtm.CommonIncome; CRWDDA=$crTtm.Depreciation+$crTtm.Amortization
    CRWDCapex=$crTtm.FixedCapex+$crTtm.SoftwareCash; CRWDReportedWCInvestment=$wcCash
    CRWDNetWCForIncomeBridge=$wcCash-$crTtm.CommissionAmort
    CRWDSBC=$crTtm.SbcExpense; CRWDCapitalizedSBC=$crTtm.SbcCapitalized; CRWDCapitalizedShare=$crCapitalizedShare
    CRWDTechnologyAndAcquisitions=$crTtm.AcquisitionCash+$crTtm.TechnologyCash
    CRWDCashDiagnostic=$cfoAfterReinvestment; CRWDTaxes=$crTtm.IncomeTaxCash
    ZSRevenue=$zsTtm.Sales; ZSEbit=$zsTtm.Ebit; ZSCommon=$zsTtm.CommonIncome; ZSDA=$zsTtm.DA; ZSCapex=$zsTtm.CashCapex
    ZSSBC=$zsTtm.SbcCfo; ZSCapitalizedShare=$zsCapitalizedShare
    P1=$firstSales; LastQuarterRunRate=$lastQuarter*4d; P1NineMonthGrowth=$fy28NineMonthRevenue/$crwdSource.Sales[1]-1d
    ParentRefiShare=(Get-RefinanceShare 3 $parentMaturity); TargetRefiShare=(Get-RefinanceShare 2 $targetMaturity)
    EUnfloored=(Get-DistressValue $baseRate)
} | ConvertTo-Csv -NoTypeInformation

$distressRaw = Get-DistressValue $baseRate
$probabilityMass = $distress.Probability
foreach ($id in $cases.Keys) { $probabilityMass += $cases[$id].Probability }
Assert-Equal $probabilityMass 1d 'Probability'
Assert-Equal ([Math]::Max(0d,$distressRaw)) $publishedValues.E 'E recovery'

$results = @()
$bridges = for ($stage = 0; $stage -lt $steps.Count; $stage++) {
    $weighted = [Math]::Max(0d,$distressRaw) * $distress.Probability
    $computed = [ordered]@{ Step=$steps[$stage] }
    foreach ($id in $cases.Keys) {
        $result = Measure-Outcome $id $baseRate $stage 'Base'
        if ($stage -eq 0) { Assert-Equal $result.Value $publishedValues[$id] "$id unadjusted value" }
        $computed[$id] = $result.Value
        $weighted += $result.Prob * $result.Value
        if ($stage -eq ($steps.Count - 1)) { $results += $result }
    }
    $computed.Weighted = $weighted
    [pscustomobject]$computed
}
'BRIDGE'
$bridges | ConvertTo-Csv -NoTypeInformation
'OUTCOMES'
$results | Select-Object -Property * -ExcludeProperty Rows | ConvertTo-Csv -NoTypeInformation
'ECONOMICS CHECKS'
$checks = foreach ($outcome in $results) {
    $fifth = $outcome.Rows[4]
    $tenth = $outcome.Rows[9]
    $cashRequired = 0d
    $capexThroughFive = 0d
    foreach ($line in $outcome.Rows) {
        $cashRequired += [Math]::Max(0d,-$line.FCFE)
        if ($line.P -le 5) { $capexThroughFive += $line.Capex }
    }
    [pscustomobject][ordered]@{
        ID=$outcome.ID; P5EBIT=$fifth.EBIT; P10EBIT=$tenth.EBIT; P5Margin=$fifth.Margin
        AddedRevenue=$tenth.Sales-$fifth.Sales
        AddedEbitPerDollar=($tenth.EBIT-$fifth.EBIT)/($tenth.Sales-$fifth.Sales)
        P1to5Capex=$capexThroughFive; P10Capex=$tenth.Capex; P10CapexRatio=$tenth.Capex/$tenth.Sales
        P10DeferredRatio=$cases[$outcome.ID].Deferred[8]; P10Nwc=$tenth.NWC
        P10Capital=$tenth.Capital; P10Equity=$tenth.Equity; P10Sbc=$tenth.Sbc
        P10CapitalizedSbc=$tenth.CapitalizedSbcExpense
        P10NOL=$tenth.NOL; P10Credits=$tenth.Credits
        GrossFundingNeeds=$cashRequired
    }
}
$checks | ConvertTo-Csv -NoTypeInformation
'SENSITIVITIES'
$checkedSensitivities = foreach ($id in $cases.Keys) {
    $last = $steps.Count-1
    $preFadeRun = Measure-Outcome $id $baseRate $last 'Freeze'
    [pscustomobject][ordered]@{
        ID=$id
        RateDown=(Measure-Outcome $id ($baseRate-0.01d) $last 'Rate').Value
        RateUp=(Measure-Outcome $id ($baseRate+0.01d) $last 'Rate').Value
        NoDraw=(Measure-Outcome $id $baseRate $last 'NoNewDebt').Value
        PreFade=$preFadeRun.Value; PreFadeRaw=$preFadeRun.Unfloored; PreFadeMargin=$preFadeRun.Margin10
    }
}
$checkedSensitivities | ConvertTo-Csv -NoTypeInformation

if ($Schedules) {
    'SCHEDULES'
    $results | ForEach-Object Rows | ConvertTo-Csv -NoTypeInformation
}
