param([switch]$WriteTables)

$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
$r = [double]($c.RiskFree + $c.ERP)
$legacyOwnership = $c.Shares / $c.CombinedShares
$stage = @(1,5,10,15,20)

function Get-Curve($values, [int]$period) {
    for ($i=1; $i -lt $stage.Count; $i++) {
        if ($period -le $stage[$i]) {
            $fraction = ($period - $stage[$i-1]) / ($stage[$i] - $stage[$i-1])
            return $values[$i-1] + $fraction * ($values[$i] - $values[$i-1])
        }
    }
    return $values[-1]
}

function Get-OperatingBalance($account) {
    $assets = $account.Cash + $account.AR + $account.OtherAssets + $account.Commissions +
        $account.PPE + $account.Rights + $account.Goodwill + $account.ROU
    $liabilities = $account.DefRev + $account.OtherLiab + $account.Lease
    $working = $assets - $liabilities - $account.PPE - $account.Rights - $account.Goodwill - $account.Commissions
    [pscustomobject]@{ Assets=$assets; Liabilities=$liabilities; NOA=$assets-$liabilities; Working=$working }
}

$filedOperating = Get-OperatingBalance $crFiled
$leverage = $c.CRFace / $filedOperating.NOA
$priorCashAddition = $c.PriorQuarterCashAfterCapex * $c.PreDateQuarterDays / $c.QuarterDays * $c.Q4CashTimingFactor
$excess = $c.Cash - $c.MinCash - $c.ForeignReserve - $c.DreadCash + $priorCashAddition +
    $c.StrategyInvestments - $c.NCI + $c.OptionProceeds
$zsExcess = $c.ZSCash - $c.ZSOperatingCash - $c.ZSReserve
$equityCRAtOctober = 13.120723 - 7.167707
$netAssetControl = $equityCRAtOctober + 0.746588 - ($c.Cash - $c.MinCash) - $c.Restricted - $c.StrategyInvestments
if ([math]::Abs($netAssetControl - $filedOperating.NOA) -gt .000001) { throw 'CrowdStrike reported balance does not reconcile.' }
$startCR = $crFiled.Clone()
foreach ($line in $preDateOperatingMoves.Keys) { $startCR[$line] += $preDateOperatingMoves[$line] }
$startZS = $zsFiled.Clone()
foreach ($line in @('AR','OtherAssets','Commissions','PPE','ROU','DefRev','OtherLiab','Lease')) {
    $startZS[$line] *= $c.ZSClosingARR / $c.ZSARRLatest
}
$startZSBal = Get-OperatingBalance $startZS

function Get-RevenuePath($case) {
    $remaining = ($c.QuarterDays - $c.PreDateQuarterDays) / $c.QuarterDays
    $fyFraction = $c.FY28FirstDays / $c.FY28Days
    $crExit = $c.Fiscal27EndARR * (1 + $c.Fiscal28ARRGrowth * $fyFraction)
    $stubSub = ($c.Q4Revenue - $c.Q4Services) * $remaining
    $nextSub = ($c.Fiscal27EndARR + $crExit) / 2 * $fyFraction * $c.ARRConversionCR
    $services = $c.Q4Services * $remaining + $c.Fiscal28Services * $fyFraction
    $zsExit = $c.ZSClosingARR
    $cross = 0.0
    $aiUnits = 0.0
    [pscustomobject]@{
        Year=1; CRARR=$crExit; ZSARR=0; CRRetainedARR=0; CRNewARR=0; ZSNewARR=0
        Sub=$stubSub+$nextSub; Services=$services; ZS=0; Cross=0; AI=0; Revenue=$stubSub+$nextSub+$services
        Stub=$remaining*$c.Q4Revenue; FY28Slice=$nextSub + $c.Fiscal28Services*$fyFraction
    }
    for ($y=2; $y -le $case.Years; $y++) {
        $ix = $y - 2
        if ($y -le 10) {
            $retain = $case.Gross[$ix] + $case.Attach[$ix] + $case.Price[$ix]
            $newRate = $case.New[$ix]
            $zsRetain = $case.ZSNet[$ix]
            $zsNewRate = $case.ZSNew[$ix]
            $cross = $case.Cross[$ix]
            $aiUnits = $case.AI[$ix]
        } else {
            $fade = ($y - 10) / 10.0
            $retain10 = $case.Gross[-1] + $case.Attach[-1] + $case.Price[-1]
            $retain = $retain10 + $fade * (1.015-$retain10)
            $newRate = $case.New[-1] + $fade * (.026-$case.New[-1])
            $zsRetain = $case.ZSNet[-1] + $fade * (1.015-$case.ZSNet[-1])
            $zsNewRate = $case.ZSNew[-1] + $fade * (.026-$case.ZSNew[-1])
            $cross *= (1 + .071 - .034*$fade)
            $aiUnits *= (1 + .107 - .064*$fade)
        }
        $crOpen = $crExit
        $retainedARR = $crOpen * $retain
        $newARR = $crOpen * $newRate
        $crExit = $retainedARR + $newARR
        $sub = ($crOpen + $crExit) / 2 * $c.ARRConversionCR
        $serviceGrowth = [math]::Max(-.10, [math]::Min(.13, .70*($retain+$newRate-1)+.006))
        if ($case.Id -eq 'E' -and $y -eq 2) { $serviceGrowth = .10 }
        $services *= 1 + $serviceGrowth
        $zsRevenue = 0.0
        $zsNewARR = 0.0
        if ($case.Close) {
            $zsOpen = $zsExit
            $zsNewARR = $zsOpen * $zsNewRate
            $zsExit = $zsOpen*$zsRetain + $zsNewARR
            $zsRevenue = ($zsOpen + $zsExit) / 2 * $c.ARRConversionZS
        }
        $aiRevenue = $aiUnits * $c.AISpendPerUnit / 1000
        [pscustomobject]@{
            Year=$y; CRARR=$crExit; ZSARR=($zsExit*[int]$case.Close); CRRetainedARR=$retainedARR
            CRNewARR=$newARR; ZSNewARR=$zsNewARR; Sub=$sub; Services=$services; ZS=$zsRevenue
            Cross=$cross; AI=$aiRevenue; Revenue=$sub+$services+$zsRevenue+$cross+$aiRevenue
            Stub=0; FY28Slice=0
        }
    }
}

function Get-Stream($before, $curve, $case, $row, [bool]$target) {
    $y = $row.Year
    $rate = @{}
    foreach ($key in $curve.Keys) { $rate[$key] = Get-Curve $curve[$key] $y }
    $scale = [math]::Min(1.0, ($y-1)/4.0)
    $ai = $row.AI*[int](-not $target)
    $revenue = $row.Sub + $row.Services + .60*$row.Cross + $row.AI
    if ($target) { $revenue = $row.ZS + .40*$row.Cross }
    $after = $before.Clone()
    $after.Cash = $revenue*$rate.MinCash
    $after.AR = $revenue*$rate.AR
    $after.OtherAssets = $revenue*$rate.OtherAssets
    $after.DefRev = ($revenue-$ai)*($rate.Deferred - $case.BillDrag*$scale) + .52*$ai
    $after.OtherLiab = $revenue*$rate.OtherLiab
    $after.Lease = $revenue*$rate.Lease
    $after.ROU = $after.Lease*.90
    $capex = $revenue*($rate.Capex + $case.CapDrag*$scale)
    $capex += .032*$ai
    $technology = $revenue*$rate.Technology
    if ($case.Id -in @('D','E')) { $technology *= (1 - .24*$scale) }
    if ($y -eq 1) { $technology += $c.Fiddler }
    $depreciation = ($before.PPE + .50*$capex)*$rate.Dep
    $amort = ($before.Rights + .25*$technology)*$rate.Amort
    $feeCash = ($revenue-$ai)*$rate.Fee + .055*$ai
    $feeAmort = ($before.Commissions + .50*$feeCash)*$rate.FeeDecay
    $after.PPE += $capex - $depreciation
    $after.Rights += $technology - $amort
    $after.Commissions += $feeCash - $feeAmort
    if ($target) {
        $serviceCost = 0
        $hosting = $revenue*($rate.Hosting + $case.CostDrag*$scale)
        $sbcRatio = Get-Curve @(.240,.156,($case.SBCTerm+.020),($case.SBCTerm+.003),($case.SBCTerm+.003)) $y
        if ($case.Years -eq 10) { $sbcRatio = Get-Curve @(.240,.170,($case.SBCTerm+.009),($case.SBCTerm+.009),($case.SBCTerm+.009)) $y }
    } else {
        $serviceCost = $row.Services*$rate.Service
        $hosting = ($row.Sub+.60*$row.Cross)*($rate.Hosting+$case.CostDrag*$scale) + .34*$row.AI
        $sbcRatio = Get-Curve @(.222,.157,($case.SBCTerm+.016),$case.SBCTerm,$case.SBCTerm) $y
        if ($case.Years -eq 10) { $sbcRatio = Get-Curve @(.222,.161,$case.SBCTerm,$case.SBCTerm,$case.SBCTerm) $y }
    }
    $sales = ($revenue-$ai)*($rate.Sales + $case.SalesDrag*$scale) + .080*$ai
    $research = ($revenue-$ai)*$rate.Research + .110*$ai
    $admin = ($revenue-$ai)*$rate.Admin + .027*$ai
    [pscustomobject]@{
        Account=$after; Hosting=$hosting; Services=$serviceCost; Sales=$sales; Research=$research; Admin=$admin
        Capex=$capex; Technology=$technology; DA=$depreciation+$amort; SBC=$revenue*$sbcRatio
        FeeCash=$feeCash; FeeAmort=$feeAmort
    }
}

function Get-Tax($pretax, $revenue, $zsRevenue, $attributes) {
    $positive = [math]::Max(0.0,$pretax)
    $domestic = $positive*$c.DomesticProfitShare
    $nols = [math]::Min($attributes.Federal,$domestic*$c.FederalNOLCap)
    $attributes.Federal -= $nols
    $federal = ($domestic-$nols)*$c.TaxUS
    $credits = [math]::Min($attributes.Credit,$federal)
    $attributes.Credit -= $credits
    $stateNols = [math]::Min($attributes.State,$domestic*$c.StateNOLCap)
    $attributes.State -= $stateNols
    $unshielded = $federal - $credits + ($positive-$domestic)*$c.TaxUS + ($positive-$stateNols)*$c.TaxOther
    return [math]::Max($unshielded, ($revenue-$zsRevenue)*$c.TaxFloorCR + $zsRevenue*$c.TaxFloorZS)
}

function Get-Interest($debt,$case,$period) {
    $core = [math]::Min($debt,$c.CRFace)
    $target = 0.0
    $targetRate = $c.Refi
    if ($case.Close -and $period -ge 2) { $target = [math]::Min($debt-$core,$c.ZSFace) }
    if ($period -eq 2) { $targetRate *= $c.ZSRefiFractionP2 }
    $coreRate = $c.Refi
    if ($period -le 2) { $coreRate = $c.CRCoupon }
    if ($period -eq 3) { $coreRate = $c.CRCoupon*(1-$c.CRRefiFractionP3) + $c.Refi*$c.CRRefiFractionP3 }
    return $core*$coreRate + $target*$targetRate + ($debt-$core-$target)*$c.Refi
}

function Invoke-Case($case,[double]$discount,[double]$borrowRatio,$held) {
    $cr = $startCR.Clone()
    $zs = $startZS.Clone()
    $prev = Get-OperatingBalance $cr
    $debt = $c.CRFace
    $equity = $prev.NOA-$debt
    $attributes = @{ Federal=$c.CRNOL; State=$c.CRStateNOL; Credit=$c.CRCredits }
    $pvFlows = 0.0
    $schedule = @(
        foreach ($row in (Get-RevenuePath $case)) {
            $y = $row.Year
            $crPart = Get-Stream $cr $crCost $case $row $false
            $parts = @($crPart)
            $cr = $crPart.Account
            if ($case.Close -and $y -gt 1) {
                $zsPart = Get-Stream $zs $zsCost $case $row $true
                $zs = $zsPart.Account
                $parts += $zsPart
            }
            $work = @{}
            $items = @{}
            foreach ($key in $cr.Keys) {
                $work[$key] = ($parts | ForEach-Object { $_.Account[$key] } | Measure-Object -Sum).Sum
            }
            foreach ($key in @('Hosting','Services','Sales','Research','Admin','Capex','Technology','DA','SBC','FeeCash','FeeAmort')) {
                $items[$key] = ($parts | ForEach-Object { $_.$key } | Measure-Object -Sum).Sum
            }
            $discrete = 0.0
            if ($y -eq $c.ClaimPeriod) { $discrete += $c.StandardClaim }
            if ($case.Id -eq 'C' -and $y -eq 1) { $discrete += $c.FailedDealCost }
            if ($case.Id -eq 'E') {
                if ($y -eq 2) { $discrete += .36 }
                if ($y -eq 3) { $discrete += .32 }
                if ($y -eq 4) { $discrete += .13 }
            }
            $saving = 0.0
            if ($y -ge 2 -and $y -le 10) {
                $discrete += $case.FixedIntegration[$y-2]
                $saving = $case.Saving[$y-2]
            } elseif ($y -gt 10 -and $case.Close) {
                $saving = $case.Saving[-1]*[math]::Pow(1.035,$y-10)
            }
            $revenue = $row.Revenue
            $ebit = $revenue - $items.Hosting - $items.Services - $items.Sales - $items.Research -
                $items.Admin - $items.SBC - $items.DA - $items.FeeAmort - $discrete + $saving
            $newBalance = Get-OperatingBalance $work
            $dWorking = $newBalance.Working-$prev.Working
            $other = $items.Technology + $items.FeeCash - $items.FeeAmort
            if ($y -gt $case.Years-4) {
                $transition = ($y-($case.Years-4))/4.0
                $steadyR = $r
                if ($case.R -gt 0) { $steadyR = $case.R }
                $steadySpend = $c.G/$steadyR*[math]::Max(0.0,$ebit)*(1-$c.TaxUS-$c.TaxOther)
                $naturalSpend = $items.Capex-$items.DA+$dWorking+$other
                $growthSpend = $transition*[math]::Max(0.0,$steadySpend-$naturalSpend)
                $items.Technology += $growthSpend
                $other += $growthSpend
                $cr.Rights += $growthSpend
                $work.Rights += $growthSpend
                $newBalance = Get-OperatingBalance $work
            }
            if ($null -ne $held -and $y -gt $held.Year) {
                $ebit = $held.Margin*$revenue
                $items.Capex = $held.Capex/$held.Revenue*$revenue
                $items.DA = $held.DA/$held.Revenue*$revenue
                $workingTarget = $held.Working/$held.Revenue*$revenue
                $dWorking = $workingTarget-$prev.Working
                # Keep technology and commission policies from the base schedule.
                $newBalance = [pscustomobject]@{
                    NOA=$prev.NOA+$items.Capex-$items.DA+$dWorking+$other; Working=$workingTarget
                    Assets=0; Liabilities=0
                }
            }
            $investment = $items.Capex-$items.DA+$dWorking+$other
            if ([math]::Abs($investment - ($newBalance.NOA-$prev.NOA)) -gt .000001) { throw "Operating roll error $($case.Id) year $y" }
            $openingDebt = $debt
            $interest = Get-Interest $openingDebt $case $y
            $pretax = $ebit-$interest
            $tax = Get-Tax $pretax $revenue $row.ZS $attributes
            $income = $pretax-$tax
            $netBorrow = [math]::Max(-$debt,$borrowRatio*$investment)
            $owner = $income-$investment+$netBorrow
            $factor = 1.0
            if ($case.Close -and $y -gt 1) { $factor = $legacyOwnership }
            $closeAssetsToLegacy = 0.0
            $equity += $income-$owner
            $debt += $netBorrow
            $closeNOA = 0.0
            if ($case.Close -and $y -eq 1) {
                $closeAssetsToLegacy = $zsExcess*$legacyOwnership - $excess*(1-$legacyOwnership)
                $closeNOA = $startZSBal.NOA
                $debt += $c.ZSFace
                $equity += $closeNOA-$c.ZSFace
                $newBalance = [pscustomobject]@{
                    NOA=$newBalance.NOA+$closeNOA; Working=$newBalance.Working+$startZSBal.Working
                    Assets=$newBalance.Assets+$startZSBal.Assets; Liabilities=$newBalance.Liabilities+$startZSBal.Liabilities
                }
                $attributes.Federal += $c.ZSNOL
                $attributes.State += $c.ZSStateNOL
            }
            $marginWorking = $newBalance.Working
            if ($closeNOA -ne 0) { $marginWorking -= $startZSBal.Working }
            $balanceError = $newBalance.NOA-$debt-$equity
            if ([math]::Abs($balanceError) -gt .000001) { throw "Balance sheet error $($case.Id) year $y" }
            $pvFlows += ($owner*$factor+$closeAssetsToLegacy)/[math]::Pow(1+$discount,$y)
            $operatingWorking = $newBalance.Working
            $prev = $newBalance
            [pscustomobject][ordered]@{
                Year=$y; Date=$c.Date.AddYears($y).ToString('yyyy-MM-dd'); Revenue=$revenue; Sub=$row.Sub; ServicesRevenue=$row.Services
                ZSRevenue=$row.ZS; CrossRevenue=$row.Cross; AIRevenue=$row.AI
                CRARR=$row.CRARR; ZSARR=$row.ZSARR; CRRetainedARR=$row.CRRetainedARR; CRNewARR=$row.CRNewARR
                ZSNewARR=$row.ZSNewARR; Stub=$row.Stub; FY28Slice=$row.FY28Slice
                CashCOGS=$items.Hosting+$items.Services; CashSales=$items.Sales; CashResearch=$items.Research; CashAdmin=$items.Admin
                Discrete=$discrete; Savings=$saving; FeeAmort=$items.FeeAmort; FeeCash=$items.FeeCash; SBC=$items.SBC
                EBIT=$ebit; Margin=$ebit/$revenue; Interest=$interest; PreTax=$pretax; Tax=$tax; Income=$income
                Capex=$items.Capex; DA=$items.DA; DWC=$dWorking; Tech=$items.Technology; Other=$other
                Investment=$investment; NetBorrow=$netBorrow; Owner=$owner; OwnerLegacy=$owner*$factor
                CloseCash=$closeAssetsToLegacy; Assets=$newBalance.Assets; Liabilities=$newBalance.Liabilities
                NOA=$newBalance.NOA; Working=$marginWorking; ClosingWorking=$operatingWorking; Debt=$debt
                Equity=$equity; OpeningDebt=$openingDebt; BalanceError=$balanceError
                MinCash=$work.Cash+$startZS.Cash*[int]($closeNOA -ne 0)
                AR=$work.AR+$startZS.AR*[int]($closeNOA -ne 0)
                OtherAssets=$work.OtherAssets+$startZS.OtherAssets*[int]($closeNOA -ne 0)
                Commissions=$work.Commissions+$startZS.Commissions*[int]($closeNOA -ne 0)
                PPE=$work.PPE+$startZS.PPE*[int]($closeNOA -ne 0)
                Intangibles=$work.Rights+$startZS.Rights*[int]($closeNOA -ne 0)
                Goodwill=$work.Goodwill+$startZS.Goodwill*[int]($closeNOA -ne 0)
                ROU=$work.ROU+$startZS.ROU*[int]($closeNOA -ne 0)
                DeferredRevenue=$work.DefRev+$startZS.DefRev*[int]($closeNOA -ne 0)
                OtherLiabilities=$work.OtherLiab+$startZS.OtherLiab*[int]($closeNOA -ne 0)
                OperatingLeases=$work.Lease+$startZS.Lease*[int]($closeNOA -ne 0)
                FederalNOL=$attributes.Federal; StateNOL=$attributes.State; Credit=$attributes.Credit
            }
        }
    )
    $last = $schedule[-1]
    $terminalR = $discount
    if ($case.R -gt 0) { $terminalR = $case.R }
    $terminalEBIT = $last.EBIT*(1+$c.G)
    $terminalTaxRate = $c.TaxUS+$c.TaxOther
    $terminalNOPAT = $terminalEBIT*(1-$terminalTaxRate)
    $terminalInterest = Get-Interest $debt $case ($case.Years+1)
    $terminalNI = ($terminalEBIT-$terminalInterest)*(1-$terminalTaxRate)
    $terminalInv = $c.G/$terminalR*$terminalNOPAT
    $terminalBorrow = $borrowRatio*$terminalInv
    $terminalOwner = $terminalNI-$terminalInv+$terminalBorrow
    $terminalShare = 1.0
    if ($case.Close) { $terminalShare = $legacyOwnership }
    $terminalValue = $terminalOwner/($discount-$c.G)
    $terminalPV = $terminalShare*$terminalValue/[math]::Pow(1+$discount,$case.Years)
    # Implied net investment at scaled final cost / capital ratios under growth g, before terminal normalization.
    $naturalInvestment = ($last.Capex-$last.DA+$last.Other)*(1+$c.G) + $last.Working*$c.G
    $terminalOther = $terminalInv - ($last.Capex-$last.DA)*(1+$c.G) - $last.Working*$c.G
    [pscustomobject]@{
        Schedule=$schedule; PVFlows=$pvFlows; PVTerminal=$terminalPV; Value=1000*($pvFlows+$terminalPV+$excess)/$c.Shares
        LastGrowth=$last.Revenue/$schedule[-2].Revenue-1; TerminalRevenue=$last.Revenue*(1+$c.G)
        TerminalEBIT=$terminalEBIT; TerminalInterest=$terminalInterest; TerminalNI=$terminalNI; TerminalNOPAT=$terminalNOPAT
        TerminalInv=$terminalInv; TerminalBorrow=$terminalBorrow; TerminalOwner=$terminalOwner; TerminalValue=$terminalValue
        NaturalInvestment=$naturalInvestment; TerminalOther=$terminalOther; R=$terminalR; ReinvestmentShare=$c.G/$terminalR
    }
}

function Get-Recovery([double]$discount) {
    $assets = $cashStress.LiquidCash + $crFiled.AR*$cashStress.ARRecovery + $crFiled.PPE*$cashStress.PPERecovery +
        ($crFiled.Rights+$crFiled.Goodwill)*$cashStress.ProductIPGoodwillRecovery + $crFiled.OtherAssets*$cashStress.OtherRecovery
    $claims = $c.CRFace + $crFiled.DefRev*$cashStress.CustomerRefundShare + $crFiled.OtherLiab*$cashStress.OtherLiabilityRecovery +
        $crFiled.Lease+$cashStress.LargeClaims+$cashStress.UndeliveredContractClaims+$cashStress.EstateCost
    $unfloored = 1000*($assets-$claims)/[math]::Pow(1+$discount,$cashStress.Year)/$c.Shares
    [pscustomobject]@{ Assets=$assets; Claims=$claims; Surplus=$assets-$claims; Unfloored=$unfloored; Value=[math]::Max(0,$unfloored) }
}

$results = @()
$output = [System.Collections.Generic.List[string]]::new()
$probability = ($cases.Probability | Measure-Object -Sum).Sum + $cashStress.Probability
if ([math]::Abs($probability-1) -gt .000001) { throw 'Probability sum is not one.' }
$output.Add(('| Opening | NOA {0:F6} | L {1:P6} | Excess {2:F6} | CR capital at date {3:F6} | ZS close capital {4:F6} | ZS close surplus {5:F6} |' -f
    $filedOperating.NOA,$leverage,$excess,(Get-OperatingBalance $startCR).NOA,$startZSBal.NOA,$zsExcess))
foreach ($case in $cases) {
    $base = Invoke-Case $case $r $leverage $null
    $peak = $base.Schedule | Sort-Object -Property @{Expression='Margin';Descending=$true},Year | Select-Object -First 1
    $down = Invoke-Case $case ($r-.01) $leverage $null
    $up = Invoke-Case $case ($r+.01) $leverage $null
    $noDebt = Invoke-Case $case $r 0 $null
    $atPeak = Invoke-Case $case $r $leverage $peak
    $results += [pscustomobject]@{
        Id=$case.Id; Name=$case.Name; Probability=$case.Probability; Base=$base.Value; Down=$down.Value; Up=$up.Value
        NoDebt=$noDebt.Value; Peak=$atPeak.Value; PeakYear=$peak.Year; Years=$case.Years
        Five=$base.Schedule[4].Revenue; Ten=$base.Schedule[9].Revenue; Last=$base.Schedule[-1].Revenue
        FiveGap=$base.Schedule[4].Revenue/$case.Goal5-1; TenGap=$base.Schedule[9].Revenue/$case.Goal10-1
        LastGrowth=$base.LastGrowth; LastMargin=$base.Schedule[-1].Margin; R=$base.R; Reinvest=$base.ReinvestmentShare
        PVFlows=$base.PVFlows; PVTerminal=$base.PVTerminal
        TVRevenue=$base.TerminalRevenue; TVOperating=$base.TerminalEBIT; TVInterest=$base.TerminalInterest
        TVNI=$base.TerminalNI; TVNOPAT=$base.TerminalNOPAT; TVInvestment=$base.TerminalInv
        TVBorrow=$base.TerminalBorrow; TVOwner=$base.TerminalOwner; TV=$base.TerminalValue; NaturalInvestment=$base.NaturalInvestment; TVOther=$base.TerminalOther
    }
    $output.Add('')
    $output.Add(('### {0} {1}' -f $case.Id,$case.Name))
    $output.Add('| P | Sub / services / ZS / cross-sell / AI | Revenue | EBIT / margin | Interest / tax / NI | SBC | Capex / D&A | dWC / other | Net inv. / borrow | OCF | Op assets / op liabilities | Debt / equity |')
    $output.Add('|---:|---|---:|---|---|---:|---|---|---|---:|---|---|')
    foreach ($line in $base.Schedule) {
        $output.Add(('| {0} | {1:F2}/{2:F2}/{3:F2}/{4:F2}/{5:F2} | {6:F2} | {7:F2}/{8:P1} | {9:F2}/{10:F2}/{11:F2} | {12:F2} | {13:F2}/{14:F2} | {15:F2}/{16:F2} | {17:F2}/{18:F2} | {19:F2} | {20:F2}/{21:F2} | {22:F2}/{23:F2} |' -f
            $line.Year,$line.Sub,$line.ServicesRevenue,$line.ZSRevenue,$line.CrossRevenue,$line.AIRevenue,
            $line.Revenue,$line.EBIT,$line.Margin,$line.Interest,$line.Tax,$line.Income,$line.SBC,
            $line.Capex,$line.DA,$line.DWC,$line.Other,$line.Investment,$line.NetBorrow,$line.Owner,
            $line.Assets,$line.Liabilities,$line.Debt,$line.Equity))
    }
    if ($WriteTables) {
        $base.Schedule | Export-Csv -LiteralPath (Join-Path $PSScriptRoot ('02-model-schedule-{0}.csv' -f $case.Id)) -NoTypeInformation
    }
}
$recovery = Get-Recovery $r
$results += [pscustomobject]@{
    Id='F'; Name='Creditor Restructuring'; Probability=$cashStress.Probability; Base=$recovery.Value
    Down=(Get-Recovery ($r-.01)).Value; Up=(Get-Recovery ($r+.01)).Value; NoDebt=$recovery.Value; Peak=$recovery.Value
    EstateAssets=$recovery.Assets; CreditorClaims=$recovery.Claims; Surplus=$recovery.Surplus; Unfloored=$recovery.Unfloored
}
$weighted = ($results | ForEach-Object { $_.Probability*$_.Base } | Measure-Object -Sum).Sum
if ($WriteTables) {
    $output | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md') -Encoding UTF8
    $results | Select-Object Id,Name,Probability,Base,Down,Up,NoDebt,Peak,PeakYear,Years,Five,Ten,Last,FiveGap,TenGap,LastGrowth,LastMargin,R,Reinvest,PVFlows,PVTerminal,TVRevenue,TVOperating,TVInterest,TVNI,TVNOPAT,TVInvestment,TVBorrow,TVOwner,TV,NaturalInvestment,TVOther,EstateAssets,CreditorClaims,Surplus,Unfloored | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv') -NoTypeInformation
}
$output
$results | Format-List
'Probability-weighted value per share = {0:F4}' -f $weighted
