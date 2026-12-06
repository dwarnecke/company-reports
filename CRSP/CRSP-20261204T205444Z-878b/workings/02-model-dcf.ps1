[CmdletBinding()]
param(
    [string]$Case = 'All',
    [string]$Assumption = '',
    [decimal]$InputValue = 0,
    [decimal]$RateShift = 0,
    [switch]$NoNewBorrowing,
    [switch]$HoldPreFade,
    [switch]$Screen,
    [switch]$Export
)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

function Get-PresentFactor([decimal]$Rate, [int]$Period) {
    $factor = [decimal]1
    for ($j=1; $j -le $Period; $j++) { $factor /= (1 + $Rate) }
    return $factor
}
if ([math]::Abs((Get-PresentFactor 0.10d 2) * 121d - 100d) -gt 0.00000001d) {
    throw 'Known-value check failed: 121 discounted two years at 10 percent equals 100.'
}
$Rate = $Treasury + $ERP
$probability = 0d
foreach ($profile in $Profiles.Values) { $probability += $profile.P }
if ($probability -ne 1d) { throw 'Outcome weights must sum to one.' }

# Both first forecast and stale-balance-sheet adjustment use the same fiscal forecast.
$q4 = @{}
$q4.BloodSales = $Stub.Q4Courses * $Stub.Q4Price * .40d
$q4.HemeCost = $Stub.Q4Courses * $Stub.Q4SharedVariable + $Stub.Q4SharedFixed + $Stub.Q4SharedResearch
$q4.Operating = $q4.BloodSales - $q4.HemeCost - $Stub.Q4CoreResearch - $Stub.Q4Admin - $Stub.Q4Sbc - $Stub.Q4Da
$q4.Coupon = $Opening.DebtFace * $Opening.Coupon * 92d / 365d
$q4.LiquidityFlow = $q4.Operating + $Stub.Q4Sbc + $Stub.Q4Da - $Stub.Q4Capex - $Stub.Q4TradeInvestment - $Stub.Q4LeaseInvestment - $Stub.Q4Tax - $q4.Coupon + $Stub.Q4TreasuryIncome
$preDays = ($StartDate - [datetime]'2026-09-30').Days
$nextStart = [datetime]'2026-12-31'
$afterDays = ($nextStart - $StartDate).Days
$q4Before = [decimal]$preDays / ($preDays + $afterDays)
$q4After = [decimal]$afterDays / ($preDays + $afterDays)
$fy27Part = [decimal](($StartDate.AddYears(1) - $nextStart).Days) / 365d
$initialLeaseNet = $Opening.LeaseAsset - $Opening.LeaseLiab + $Stub.Q4LeaseInvestment * $q4Before

function Get-Opening([hashtable]$Answers) {
    $knownLiabilities = $Opening.SiriusAccrued + $Opening.IPAccrued
    $tradeLiabs = $Opening.AP + $Opening.Accruals + $Opening.DeferredRevenue + $Opening.TaxPayable + $Opening.OtherCurrentLiabs + $Opening.OtherNoncurrentLiabs - $Opening.AccruedNoteInterest - $knownLiabilities
    $tradeAssets = $Opening.CurrentPrepaids + $Opening.OtherOperatingAssets + $Stub.Q4TradeInvestment * $q4Before
    $ppe = $Opening.PPandE + ($Stub.Q4Capex - $Stub.Q4Da) * $q4Before
    $currentLiquidity = $Opening.Liquidity + $q4.LiquidityFlow * $q4Before - $Opening.AccruedNoteInterest
    $excess = $currentLiquidity - $Answers.MinimumCash + $Opening.Strategic * $Answers.StrategicRealization
    $invested = $Opening.EquityBook + $Opening.DebtBook - ($Opening.Liquidity - $Answers.MinimumCash) - $Opening.Strategic
    $opAssets = $Answers.MinimumCash + $Opening.Restricted + $tradeAssets + $ppe + ($Opening.LeaseAsset + $Stub.Q4LeaseInvestment * $q4Before)
    $opLiabs = $tradeLiabs + $Opening.LeaseLiab + $knownLiabilities
    return @{
        TradeAssets=$tradeAssets; TradeLiabs=$tradeLiabs; KnownLiabs=$knownLiabilities
        PPandE=$ppe; Equity=$opAssets-$opLiabs-$Opening.DebtFace
        Debt=$Opening.DebtFace; Excess=$excess; Cash=$currentLiquidity
        LatestIC=$invested; BookL=$Opening.DebtBook/$invested
    }
}

function Get-OperatingPeriod([string]$Id, [int]$i, [hashtable]$Answers) {
    $profile = $Profiles[$Id]
    $b = $Blood[$profile.Blood]
    $launch = $Launches[$profile.Launch]
    if ($i -eq 0) {
        $courses = $Stub.Q4Courses * $q4After + $Stub.NextFYCourses * $fy27Part
        $bloodSales = $q4.BloodSales * $q4After + $Stub.NextFYCourses * $Stub.NextFYPrice * .40d * $fy27Part
        $price = $bloodSales / $courses / .40d
        $bloodVariable = $Stub.Q4Courses * $Stub.Q4SharedVariable * $q4After + $Stub.NextFYCourses * $Stub.NextFYSharedVariable * $fy27Part
        $bloodFixed = $Stub.Q4SharedFixed * $q4After + $Stub.NextFYSharedFixed * $fy27Part
        $bloodResearch = $Stub.Q4SharedResearch * $q4After + $Stub.NextFYSharedResearch * $fy27Part
        $core = $Stub.Q4CoreResearch * $q4After + $Stub.NextFYCoreResearch * $fy27Part
        $admin = $Stub.Q4Admin * $q4After + $Stub.NextFYAdmin * $fy27Part
        $sbc = $Stub.Q4Sbc * $q4After + $Stub.NextFYSbc * $fy27Part
        $da = $Stub.Q4Da * $q4After + $Stub.NextFYDa * $fy27Part
        $capex = $Stub.Q4Capex * $q4After + $Stub.NextFYCapex * $fy27Part
    } else {
        $blend = [math]::Min(1d, [decimal]$i / 4d)
        $courses = [decimal]$b.Courses[$i] * (1d + ($Answers.BloodVolume - 1d) * $blend)
        $price = [decimal]$b.Price[$i] * (1d + ($Answers.BloodPrice - 1d) * $blend)
        $bloodSales = $courses * $price * .40d
        $bloodVariable = $courses * [decimal]$b.Unit[$i] * (1d + ($Answers.BloodVariable - 1d) * $blend)
        $bloodFixed = [decimal]$b.Fixed[$i] * (1d + ($Answers.BloodFixed - 1d) * $blend)
        $bloodResearch = [decimal]$b.Research[$i]
        $core = [decimal]$profile.Core[$i] * (1d + ($Answers.CoreResearch - 1d) * $blend)
        $admin = [decimal]$profile.Admin[$i]
        $sbc = [decimal]$profile.SBC[$i]
        $da = [decimal]$profile.DA[$i]
        $capex = [decimal]$profile.Capex[$i] * $Answers.Capex
    }
    $s = [math]::Max(0, $i - [int]$Answers.StartDelay)
    $newUnits = [decimal]$launch.Courses[$s]
    $newPrice = [decimal]$launch.Price[$s]
    $newUnitCost = [decimal]$launch.Unit[$s]
    if ($launch.VolumeKey) { $newUnits *= $Answers[$launch.VolumeKey] }
    if ($launch.PriceKey) { $newPrice *= $Answers[$launch.PriceKey] }
    if ($launch.CostKey) { $newUnitCost *= $Answers[$launch.CostKey] }
    $share = $launch.Share
    if ($profile.Launch -eq 'Successor') { $share = $Answers.SuccessorShare }
    $newSales = $newUnits * $newPrice * $share
    $newVariable = $newUnits * $newUnitCost * $share
    $newFixed = [decimal]$launch.Fixed[$s] * $share
    $newTrial = [decimal]$launch.Trial[$i] * $share
    $revenue = $bloodSales + $newSales
    $hemeContribution = $bloodSales - $bloodVariable - $bloodFixed - $bloodResearch
    $ebit = $hemeContribution + $newSales - $newVariable - $newFixed - $newTrial - $core - $admin - $sbc - $da
    $newWorkingAssetRate = $Answers.OwnNetWorking + .03d
    if ($share -lt 1d) { $newWorkingAssetRate = .055d }
    $tradeAssets = 8d + .035d * $bloodSales + $newWorkingAssetRate * $newSales
    $tradeLiabs = 10d + .145d * ($core + $admin + $bloodResearch + $newTrial) + .03d * $newSales
    return @{
        BloodCourses=$courses; BloodPrice=$price; BloodSales=$bloodSales; BloodVar=$bloodVariable
        BloodFixed=$bloodFixed; BloodRD=$bloodResearch; HemeContribution=$hemeContribution
        NewUnits=$newUnits; NewPrice=$newPrice; NewSales=$newSales; NewVar=$newVariable
        NewFixed=$newFixed; NewTrial=$newTrial; Revenue=$revenue; Ebit=$ebit
        Core=$core; Admin=$admin; Sbc=$sbc; Da=$da; Capex=$capex
        TradeAssets=$tradeAssets; TradeLiabs=$tradeLiabs
    }
}

function Get-Outcome([string]$Id, [hashtable]$Answers, [decimal]$Discount, [bool]$NoNew, [bool]$Held) {
    $profile = $Profiles[$Id]
    $op = Get-Opening $Answers
    if ($Id -eq 'F') {
        $recoveryYear = 5
        $burnToFailure = 1875d
        $recoverableEquipment = 34d
        $licenseRecoveries = 65d
        $closure = 57d
        $leaseExit = 92d
        $tradeAndPriority = 73d
        $residual = $op.Cash - $burnToFailure + $recoverableEquipment + $licenseRecoveries + $Opening.Strategic*$Answers.StrategicRealization - $closure - $leaseExit - $tradeAndPriority - $Opening.DebtFace
        $unfloored = $residual * (Get-PresentFactor $Discount $recoveryYear)
        return [pscustomobject]@{Id=$Id; Name=$profile.Name; P=$profile.P; Value=[math]::Max(0d,$unfloored/$Shares); Raw=$unfloored/$Shares; Explicit=0d; TerminalPV=0d; DeferredTailPV=0d; Excess=0d; Recovery=$residual; TerminalNOPAT=0d; TerminalInvestment=0d; TerminalCash=0d; R=$Discount; Rows=@()}
    }

    # L on the compact tangible operating balance sheet is unusable as a lending
    # share. These paths refinance the bullet but assume no incremental advances.
    $effectiveL = if ($NoNew) { 0d } else { [decimal]$profile.FundingShare }
    $rows = [Collections.Generic.List[object]]::new()
    $leaseLiabFactors = [decimal[]](.93,.85,.77,.70,.64,.58,.52,.48,.47,.47)
    $leaseNetFactors = [decimal[]](.93,.86,.78,.71,.64,.57,.51,.45,.41,.38)
    $leaseNet = $initialLeaseNet
    $deferredVertex = $Opening.VertexDeferred
    $taxFloor = 2.5d
    $swissVintage = [Collections.Generic.List[object]]::new()
    for ($expiry=2027; $expiry -le 2033; $expiry++) {
        $swissVintage.Add(@{Expiry=$expiry; Pool=2017.4d/7d})
    }
    $usCredits = 58.1d
    $creditFraction = .25d
    $domesticShare = .65d
    $discountFactor = 1d
    $pv = 0d
    $refi = $profile.Refi + $Answers.RefiShift
    for ($i=0; $i -lt 10; $i++) {
        $p = $i + 1
        $end = $StartDate.AddYears($p)
        $opStart = $end.AddYears(-1)
        $x = Get-OperatingPeriod $Id $i $Answers
        $cashFloor = $taxFloor
        if ($Id -eq 'E' -and $i -ge 6) { $cashFloor = 0.35d }
        if ($Id -eq 'H' -and $i -ge 3) { $cashFloor = 1.25d }
        $leaseLiab = $Opening.LeaseLiab * $leaseLiabFactors[$i]
        $closingLeaseNet = $initialLeaseNet * $leaseNetFactors[$i]
        $leaseAsset = $leaseLiab + $closingLeaseNet
        if ($Held -and $p -gt 8) {
            $anchor = $rows[7]
            $x.Ebit = $anchor.Margin * $x.Revenue
            $x.Da = $anchor.DA / $anchor.Rev * $x.Revenue
            $x.Capex = $anchor.Capex / $anchor.Rev * $x.Revenue
            $x.TradeLiabs = $x.TradeAssets - $anchor.TradeWC / $anchor.Rev * $x.Revenue
        }
        $working = ($x.TradeAssets - $x.TradeLiabs) - ($op.TradeAssets - $op.TradeLiabs) + ($closingLeaseNet - $leaseNet)
        $recordedPayments = 0d
        if ($p -eq 1) { $recordedPayments = $Opening.SiriusAccrued }
        if ($p -eq 2) { $recordedPayments = $Opening.IPAccrued }
        $deferredPayment = [math]::Min($deferredVertex, [math]::Min($Answers.VertexCap, [math]::Max(0d,$x.HemeContribution * .50d)))
        $deferredVertex -= $deferredPayment
        $extraCash = 0d
        if ($Id -eq 'G') {
            $milestones = [decimal[]](0,0,25,0,35,15,0,0,0,0)
            $extraCash = $milestones[$i]
        }
        if ($Id -eq 'H') {
            $legal = [decimal[]](0,0,75,35,0,0,0,0,0,0)
            $extraCash = $legal[$i]
        }
        $extraExpense = $deferredPayment + $extraCash
        $other = $recordedPayments + $extraExpense
        $netInvestment = $x.Capex - $x.Da + $working + $other
        $netDebt = $effectiveL * $netInvestment - [decimal]$profile.Paydown[$i]
        $interestRate = $Opening.Coupon
        if ($p -eq 5) {
            $maturityDays = ([datetime]'2031-03-01' - $opStart).Days
            $preFraction = [decimal]$maturityDays / ($end - $opStart).Days
            $interestRate = $Opening.Coupon * $preFraction + $refi * (1d - $preFraction)
        }
        if ($p -gt 5) { $interestRate = $refi }
        $interest = $op.Debt * $interestRate
        $pretax = $x.Ebit - $interest
        $usTaxBase = [math]::Max(0d,$pretax * $domesticShare)
        $usBeforeCredits = $usTaxBase * $Answers.TaxUS
        $credit = 0d
        if ($end.Year -lt 2040) {
            $credit = [math]::Min($usCredits, $usBeforeCredits * $creditFraction)
            $usCredits -= $credit
        }
        $swissIncome = $pretax * (1d-$domesticShare)
        if ($swissIncome -lt 0d) {
            $swissVintage.Add(@{Expiry=$end.Year+7; Pool=-$swissIncome})
        }
        $swissRemainingIncome = [math]::Max(0d,$swissIncome)
        foreach ($vintage in $swissVintage) {
            if ($vintage.Expiry -lt $end.Year -or $vintage.Pool -le 0d) { continue }
            $used = [math]::Min($swissRemainingIncome, $vintage.Pool)
            $vintage.Pool -= $used
            $swissRemainingIncome -= $used
        }
        $cashTax = [math]::Max($cashFloor, $usBeforeCredits - $credit + $swissRemainingIncome * $Answers.TaxSwiss)
        $netIncome = $pretax - $cashTax
        $netIncomeAfterEvents = $netIncome - $extraExpense
        $ownerCash = $netIncome - $netInvestment + $netDebt
        $closingPpe = $op.PPandE + $x.Capex - $x.Da
        $knownLiabs = $op.KnownLiabs - $recordedPayments
        $assets = $Answers.MinimumCash + $Opening.Restricted + $x.TradeAssets + $leaseAsset + $closingPpe
        $operatingLiabs = $x.TradeLiabs + $leaseLiab + $knownLiabs
        $closingDebt = $op.Debt + $netDebt
        $closingEquity = $op.Equity + $netIncomeAfterEvents - $ownerCash
        $check = $assets - $operatingLiabs - $closingDebt - $closingEquity
        if ([math]::Abs($check) -gt 0.000001d) { throw "Operating balance fails for $Id period $p by $check." }
        $discountFactor /= (1d + $Discount)
        $pv += $ownerCash*$discountFactor
        $rows.Add([pscustomobject][ordered]@{
            ID=$Id; Period=$p; End=$end.ToString('yyyy-MM-dd')
            BloodCourses=$x.BloodCourses; BloodPrice=$x.BloodPrice; BloodSales=$x.BloodSales
            NewUnits=$x.NewUnits; NewPrice=$x.NewPrice; NewSales=$x.NewSales; Rev=$x.Revenue
            BloodVariable=$x.BloodVar; BloodFixed=$x.BloodFixed; BloodRD=$x.BloodRD
            NewVariable=$x.NewVar; NewFixed=$x.NewFixed; NewTrial=$x.NewTrial
            CoreRD=$x.Core; CashGandA=$x.Admin; SBC=$x.Sbc; DA=$x.Da; EBIT=$x.Ebit; Margin=$x.Ebit/$x.Revenue
            Interest=$interest; Tax=$cashTax; NormalNI=$netIncome; NI=$netIncomeAfterEvents
            Capex=$x.Capex; DWC=$working; Other=$other; NetInvestment=$netInvestment
            NetBorrow=$netDebt; OwnerCash=$ownerCash; PV=$ownerCash*$discountFactor
            Cash=$Answers.MinimumCash; Collateral=$Opening.Restricted; TradeAssets=$x.TradeAssets
            PPandE=$closingPpe; LeaseAsset=$leaseAsset; OpAssets=$assets
            TradeLiab=$x.TradeLiabs; LeaseLiab=$leaseLiab; KnownLiab=$knownLiabs; OpLiabs=$operatingLiabs
            TradeWC=$x.TradeAssets-$x.TradeLiabs; Debt=$closingDebt; OpEquity=$closingEquity; Check=$check
            VertexRecovery=$deferredPayment; VertexStillDeferred=$deferredVertex; HemeContribution=$x.HemeContribution
        })
        $op.TradeAssets = $x.TradeAssets
        $op.TradeLiabs = $x.TradeLiabs
        $op.PPandE = $closingPpe
        $op.Debt = $closingDebt
        $op.Equity = $closingEquity
        $op.KnownLiabs = $knownLiabs
        $leaseNet = $closingLeaseNet
    }

    $last = $rows[$rows.Count-1]
    $rNew = $Discount
    $g = $Answers.Growth
    if ($g -ge $Discount) { throw 'Terminal growth must be below the discount rate.' }
    $terminalTaxRate = $domesticShare*$Answers.TaxUS + (1d-$domesticShare)*$Answers.TaxSwiss
    $terminalRevenue = $last.Rev*(1d+$g)
    $terminalEbit = $terminalRevenue*$last.Margin
    $terminalInterest = $last.Debt*$refi
    $terminalNopat = $terminalEbit - [math]::Max(0d,$terminalEbit*$terminalTaxRate)
    $terminalPretax = $terminalEbit-$terminalInterest
    $terminalNet = $terminalPretax-[math]::Max(0d,$terminalPretax*$terminalTaxRate)
    $terminalInvestment = $g/$rNew * $terminalNopat
    $terminalOwner = $terminalNet - $terminalInvestment + $effectiveL*$terminalInvestment
    $terminalPV = $terminalOwner/($Discount-$g)*$discountFactor
    # Finite pre-existing Vertex recoupment is separate from the recurring terminal
    # contribution. Estimate dates by carrying forward the last heme contribution.
    $deferredTailPV = 0d
    $nextContribution = [math]::Max(0d,$last.HemeContribution)
    $tailFactor = $discountFactor
    for ($tailYear=1; $tailYear -le 60 -and $deferredVertex -gt 0d -and $nextContribution -gt 0d -and $Answers.VertexCap -gt 0d; $tailYear++) {
        $nextContribution *= (1d+$g)
        $tailFactor /= (1d+$Discount)
        $payment = [math]::Min($deferredVertex,[math]::Min($Answers.VertexCap,$nextContribution*.50d))
        $deferredVertex -= $payment
        $deferredTailPV += $payment*$tailFactor
    }
    $raw = ($pv+$terminalPV-$deferredTailPV+$op.Excess)/$Shares
    return [pscustomobject][ordered]@{
        Id=$Id; Name=$profile.Name; P=$profile.P; Value=[math]::Max(0d,$raw); Raw=$raw
        Explicit=$pv; TerminalPV=$terminalPV; DeferredTailPV=$deferredTailPV; Excess=$op.Excess; Recovery=0d
        R=$rNew; ReinvestRate=$g/$rNew; TerminalRevenue=$terminalRevenue; TerminalNopat=$terminalNopat
        TerminalInvestment=$terminalInvestment; TerminalNI=$terminalNet; TerminalCash=$terminalOwner
        LastMargin=$last.Margin; FinalGrowth=$last.Rev/$rows[$rows.Count-2].Rev-1d; Rows=$rows.ToArray()
    }
}

function Get-Weight([hashtable]$Answers, [decimal]$Discount) {
    $value = 0d
    foreach ($id in $Profiles.Keys) {
        $result = Get-Outcome $id $Answers $Discount $false $false
        $value += $result.P*$result.Value
    }
    return $value
}

if ($Assumption) {
    if (-not $Base.ContainsKey($Assumption)) { throw "Unknown assumption $Assumption." }
    $Base[$Assumption] = $InputValue
}
$op = Get-Opening $Base
'Discount={0:P4}; Shares={1:F6}; Liquidity at valuation={2:F3}; Excess assets={3:F3}; Latest operating invested capital={4:F3}; Book L={5:P2}; Effective marginal L=0%' -f ($Rate+$RateShift),$Shares,$op.Cash,$op.Excess,$op.LatestIC,$op.BookL
'Q4 operating-income estimate={0:F3}; Q4 cash flow incl. treasury income before Sirius={1:F3}; prior days={2}; remaining Q4 days={3}; FY27 days in P1={4}' -f $q4.Operating,$q4.LiquidityFlow,$preDays,$afterDays,($StartDate.AddYears(1)-$nextStart).Days
$prevIC = $Opening.Fiscal24Equity - ($Opening.Fiscal24Liquidity-$Base.MinimumCash) - $Opening.Fiscal24Strategic
$fy25IC = $Opening.Fiscal25Equity - ($Opening.Fiscal25Liquidity-$Base.MinimumCash) - $Opening.Fiscal25Strategic
$fy25NOPAT = -664.571d + 96.253d + 13d - 3.634d
'FY24 IC={0:F3}; FY25 IC={1:F3}; FY25 normalized NOPAT={2:F3}; FY25 approximate ROIC={3:P1}' -f $prevIC,$fy25IC,$fy25NOPAT,($fy25NOPAT/(($prevIC+$fy25IC)/2d))

$results = @(foreach ($id in $Profiles.Keys) {
    if ($Case -eq 'All' -or $Case -eq $id) {
        Get-Outcome $id $Base ($Rate+$RateShift) $NoNewBorrowing.IsPresent $HoldPreFade.IsPresent
    }
})
$results | Select-Object Id,Name,P,Value,Raw,Explicit,TerminalPV,DeferredTailPV,Excess,TerminalNopat,TerminalInvestment,TerminalNI,TerminalCash,FinalGrowth,LastMargin,Recovery | Format-Table | Out-String -Width 300
$weighted = 0d
foreach ($result in $results) { $weighted += $result.Value*$result.P }
'Weighted equity per share (selected outcomes): {0:F6}' -f $weighted

if ($Export) {
    $sensitivity = foreach ($result in $results) {
        $id = $result.Id
        [pscustomobject]@{
            ID=$id
            RateMinus=(Get-Outcome $id $Base ($Rate-.01d) $false $false).Value
            RatePlus=(Get-Outcome $id $Base ($Rate+.01d) $false $false).Value
            NoNew=(Get-Outcome $id $Base $Rate $true $false).Value
            Held=(Get-Outcome $id $Base $Rate $false $true).Value
        }
    }
    $results | Select-Object * -ExcludeProperty Rows | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '02-model-values.csv')
    $results | ForEach-Object { $_.Rows } | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '02-model-schedules.csv')
    $sensitivity | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '02-model-sensitivities.csv')
    $sensitivity | Format-Table | Out-String -Width 160
}
if ($Screen) {
    $screened = foreach ($range in $Ranges) {
        $lo = $Base.Clone()
        $hi = $Base.Clone()
        $lo[$range.Key] = $range.Low
        $hi[$range.Key] = $range.High
        $lowVal = Get-Weight $lo $Rate
        $highVal = Get-Weight $hi $Rate
        [pscustomobject]@{
            Key=$range.Key; Low=$range.Low; High=$range.High
            LowValue=$lowVal; HighValue=$highVal; Span=[math]::Abs($highVal-$lowVal)
            Raise=$range.Raise; Lower=$range.Lower
        }
    }
    $screened = $screened | Sort-Object Span -Descending
    if ($Export) { $screened | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '02-model-drivers.csv') }
    $screened | Format-Table Key,Low,High,LowValue,HighValue,Span | Out-String -Width 150
}

