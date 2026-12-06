param([string]$Inputs = (Join-Path $PSScriptRoot '02-model-inputs.psd1'))

$ErrorActionPreference = 'Stop'
$d = Import-PowerShellDataFile -LiteralPath $Inputs
$fx = [decimal]$d.Fx
$shares = [decimal]$d.Shares
$owner = [decimal]1 - [decimal]$d.Minority
$g = [decimal]$d.G
$r = [decimal]$d.Treasury + [decimal]$d.ERP
$q3CashCapexRmb = [decimal]'65.1'
$quarterlyLeaseAdditionsProxyRmb = [decimal]'2.0'
$guidedQuarterCapex = ($q3CashCapexRmb + $quarterlyLeaseAdditionsProxyRmb) / $fx
$rmbPerHkd = [decimal]'0.85596'
# HKEX 2026120401690, pages 10-11. October trade dates only, shares and HKD paid per share.
$buybackShares = @(238000,238000,235000,238000,241000,239000,235000,237000,237000,240000)
$buybackHkdPerShare = @('421.5919','421.095','427.4367','421.5514','416.5348','420.9441','427.0465','422.8828','422.9069','418.271')
# HKEX 2026110501130 and 2026120401692, monthly funds raised from exercising options.
$optionProceedsHkd = @('12304116.13','509517756')
$ids = 'A','B','C','D','E','F'
$sizes = @{ A=@(187,257); B=@(208,330); C=@(155,178); D=@(168,228); E=@(83,107) }

function Sum-Decimal($Items) {
    $value = [decimal]0
    foreach ($item in $Items) { $value += [decimal]$item }
    $value
}

$grossRepurchaseHkd = Sum-Decimal @(for ($j=0; $j -lt $buybackShares.Count; $j++) { [decimal]$buybackShares[$j]*[decimal]$buybackHkdPerShare[$j] })
$grossOptionHkd = Sum-Decimal $optionProceedsHkd
$parentCapitalOutflow = ($grossRepurchaseHkd-$grossOptionHkd)*$rmbPerHkd/$fx/[decimal]1000000000

function Interpolate($First, $Fifth, $Last, [int]$Year) {
    if ($Year -le 5) { return ((5 - $Year) * [decimal]$First + ($Year - 1) * [decimal]$Fifth) / 4 }
    ((10 - $Year) * [decimal]$Fifth + ($Year - 5) * [decimal]$Last) / 5
}

function Get-Discounts([decimal]$Rate) {
    $pv = [decimal]1
    $pv
    for ($p = 1; $p -le 10; $p++) { $pv /= 1 + $Rate; $pv }
}

if (([decimal]121 * (Get-Discounts ([decimal]'.10'))[2]) -ne [decimal]100) { throw 'Discount check failed' }
if ((Sum-Decimal $d.Distributions.Values) -ne [decimal]1) { throw 'Probabilities must sum to one' }
foreach ($p in $d.Distributions.Values) {
    if ([decimal]$p -ge '.10' -and ([decimal]$p % [decimal]'.05') -ne 0) { throw 'Probability step failed' }
    if (([decimal]$p % [decimal]'.01') -ne 0) { throw 'Probability precision failed' }
}

$opening = $d.Opening
$debtSep = ([decimal]$opening.BankAndNotes + [decimal]$opening.FinanceLeases) / $fx
$cashSep = [decimal]$opening.CashAndTreasury / $fx
$cashMin = [decimal]$d.MinimumCash
$capitalSep = ([decimal]$opening.TotalEquity - (Sum-Decimal $opening.PortfolioBook)) / $fx + $debtSep - $cashSep + $cashMin
$L = $debtSep / $capitalSep
$ordinaryPlusPrepaidSep = ((Sum-Decimal $opening.OrdinaryOperatingAssets) - (Sum-Decimal $opening.OrdinaryOperatingLiabilities)) / $fx
$noteOctober = [decimal]$opening.OctoberNotesRMB / $fx + [decimal]$opening.OctoberNotesUSD
$actualDays = (([datetime]$d.Date) - ([datetime]'2026-09-30')).Days
$daysToYearEnd = (([datetime]'2026-12-31') - ([datetime]$d.Date)).Days
if ($actualDays -ne 65 -or $daysToYearEnd -ne 27) { throw 'Q4 calendar check failed' }
$beforeValuation = [decimal]$actualDays / ($actualDays + $daysToYearEnd)
$afterValuation = 1 - $beforeValuation
$q4 = [decimal[]]@($d.Q426 | ForEach-Object { [decimal]$_ / $fx })
$q4Sales = Sum-Decimal $q4
$q4Ebit = -(Sum-Decimal $d.Q426Overhead) * $q4Sales
for ($j=0; $j -lt 7; $j++) { $q4Ebit += $q4[$j] * [decimal]$d.Q426Gross[$j] }
$q4AssumedEbit = $q4Sales * [decimal]$d.Q426Operating.Margin
$q4StubInterest = ($debtSep * $actualDays + $noteOctober * (([datetime]$d.Date)-([datetime]'2026-10-22')).Days) * [decimal]$d.Interest / 365
$q4Pre = $d.Q426Operating
$q4NonCashBeforeCapex = [decimal]$q4Pre.DA - [decimal]$q4Pre.Other - [decimal]$q4Pre.RegularWC - [decimal]$q4Pre.PrepaidWC
$noteDebt = $debtSep + $noteOctober
$prepaidDec = [decimal]$opening.ComputePrepayments / $fx + $beforeValuation * [decimal]$q4Pre.PrepaidWC
$wcDec = $ordinaryPlusPrepaidSep + $beforeValuation * ([decimal]$q4Pre.RegularWC + [decimal]$q4Pre.PrepaidWC) + $cashMin
$fixedDec = $capitalSep - $ordinaryPlusPrepaidSep - $cashMin + $beforeValuation * ([decimal]$q4Pre.Capex + [decimal]$q4Pre.Other - [decimal]$q4Pre.DA)
$stubTurnover = $q4Sales * $afterValuation
$p1Sales = [decimal[]]@(for ($j=0; $j -lt 7; $j++) {
    $lastFiscalYearPart = [decimal]$d.FY26NineMonths[$j]/$fx + $beforeValuation*$q4[$j]
    $lastFiscalYearPart*(1+[decimal]$d.FY27Volume[$j])*(1+[decimal]$d.FY27Yield[$j]) + $q4[$j]*$afterValuation
})

function Get-Bridge([decimal]$QuarterEbit, [decimal]$QuarterCapex, [switch]$UseFiledParentCapital) {
    $stubOperatingProfitAfterTax = ($QuarterEbit*$beforeValuation - $q4StubInterest) * (1-[decimal]$d.Tax)
    $parentCapital = [decimal]$d.StubBuybacksAndDistributions
    if ($UseFiledParentCapital) { $parentCapital = $parentCapitalOutflow }
    $newTreasury = $cashSep + $noteOctober + $stubOperatingProfitAfterTax + $beforeValuation*($q4NonCashBeforeCapex-$QuarterCapex) - $parentCapital
    $accessibleCash = ($newTreasury-$cashMin-[decimal]$d.TrappedCash)*$owner
    if ($UseFiledParentCapital) { $accessibleCash -= (1-$owner)*$parentCapital }
    $netInvestments = ([decimal]$opening.ListedFairValue*[decimal]$d.ListedRecovery + [decimal]$opening.UnlistedBook*[decimal]$d.UnlistedRecovery)/$fx
    [pscustomobject]@{Treasury=$newTreasury; Excess=$accessibleCash+$netInvestments; Fixed=$fixedDec+$beforeValuation*($QuarterCapex-[decimal]$q4Pre.Capex)}
}

function Get-AuditCase([string]$ID, [decimal]$Rate, $Bridge, [string]$Test, [switch]$UseCapexGuidance) {
    $df = Get-Discounts $Rate
    if ($ID -eq 'F') {
        $f = $d.Recovery
        $residue = [decimal]$f.Cash+[decimal]$f.Portfolio+[decimal]$f.OperatingAssets-[decimal]$f.SeniorClaims-[decimal]$f.OtherClaimsAndCosts
        $rawRecovery = $residue*$df[$f.Period]/$shares
        return [pscustomobject]@{ID=$ID; Value=[math]::Max([decimal]0,$rawRecovery); Raw=$rawRecovery; Rows=@()}
    }
    $a = $d.Paths[$ID]
    $funding = $L
    if ($Test -eq 'NoBorrow') { $funding = [decimal]0 }
    $salesTrend = [decimal[]]$p1Sales.Clone()
    $lastSales = [decimal[]]$p1Sales.Clone()
    $fixed = [decimal]$Bridge.Fixed
    $AssetBridge = [decimal]$Bridge.Excess
    $netWC = $wcDec
    $debt = $noteDebt
    $equity = $fixed + $netWC - $debt
    $presentCashFlows = [decimal]0
    $p5PrepaidRatio = [decimal]0
    $p5Margin = [decimal]0
    $schedule = @(for ($p=1; $p -le 10; $p++) {
        $q = $p
        if ($Test -eq 'Freeze' -and $p -gt 5) { $q = 5 }
        if ($p -eq 2) {
            $transferWC = [decimal]$a.WorkingCapitalTransfer + [decimal]$a.PrepaidTransfer
            $fixed -= [decimal]$a.AssetWriteOff-$transferWC
            $netWC -= $transferWC
            $debt -= [decimal]$a.DebtTransferred
            $equity -= [decimal]$a.AssetWriteOff-[decimal]$a.DebtTransferred
            $AssetBridge += ([decimal]$a.Proceeds-[decimal]$a.PortfolioLoss-[decimal]$a.CashLoss)*$df[2]
        }
        $sales = [decimal[]]::new(7)
        $gross = [decimal]0
        for ($j=0; $j -lt 7; $j++) {
            if ($p -gt 1) {
                $quantity = [decimal]$a.Volume[$j]
                $price = [decimal]$a.Yield[$j]
                switch ($j) {
                    {$_ -in 0,1} { $price += [decimal]$d.FifthYearGamesYieldShift }
                    3 { $price += [decimal]$d.FifthYearAdsYieldShift }
                    5 { $price += [decimal]$d.FifthYearCloudYieldShift }
                }
                $quantity = Interpolate $quantity $quantity '.012' $p
                $price = Interpolate $price $price ([decimal]'1.04'/[decimal]'1.012'-1) $p
                $salesTrend[$j] *= (1 + $quantity)*(1 + $price)
                if ($p -eq 2) { $salesTrend[$j] *= [decimal]$a.EventMultipliers[$j] }
            }
            $sales[$j] = $salesTrend[$j]
            if ($j -in 0,3) {
                switch ($p) {
                    3 {
                        $loss = if ($j -eq 0) { $d.P3DomesticDrop } else { $d.P3MarketingDrop }
                        $sales[$j] = $lastSales[$j]*(1-[decimal]$loss)
                        $gross -= ($salesTrend[$j]-$sales[$j])*[decimal]'.12'
                    }
                    4 {
                        $loss = if ($j -eq 0) { $d.P4DomesticGap } else { $d.P4MarketingGap }
                        $sales[$j] *= 1-[decimal]$loss
                    }
                    5 {
                        $loss = if ($j -eq 0) { $d.P5DomesticGap } else { $d.P5MarketingGap }
                        $sales[$j] *= 1-[decimal]$loss
                    }
                }
            }
            $adjustment = if ($j -eq 3) { [decimal]$d.FifthYearAdMarginShift } else { [decimal]0 }
            $unitGross = Interpolate $d.Gross1[$j] ([decimal]$a.Gross5[$j]+$adjustment) ([decimal]$a.Gross10[$j]+$adjustment) $q
            $gross += $sales[$j]*$unitGross
            if ($p -eq 1) { $gross += $q4[$j]*$afterValuation*([decimal]$d.Q426Gross[$j]-$unitGross) }
        }
        $revenue = Sum-Decimal $sales
        $ebit = $gross
        for ($j=0; $j -lt 3; $j++) {
            $shared = Interpolate $d.Overhead1[$j] $a.Overhead5[$j] $a.Overhead10[$j] $q
            $ebit -= $revenue*$shared
            if ($p -eq 1) { $ebit -= $stubTurnover*([decimal]$d.Q426Overhead[$j]-$shared) }
        }
        if ($p -ge 2 -and $p -le 4) {
            if ($ID -eq 'D') { $ebit -= [decimal]'.7' }
            if ($ID -eq 'E') { $ebit -= [decimal]'1.8' }
        }
        if ($p -eq 5) { $p5Margin = $ebit/$revenue }
        if ($q -lt $p) { $ebit = $p5Margin*$revenue }
        $interestRate = [decimal]$d.Interest
        if ($p -ge 2 -and $ID -eq 'D') { $interestRate += [decimal]'.004' }
        if ($p -ge 2 -and $ID -eq 'E') { $interestRate += [decimal]'.012' }
        $interest = $debt*$interestRate
        $taxRate = Interpolate $d.Tax '.205' $d.TerminalTax $p
        $tax = [math]::Max([decimal]0,($ebit-$interest)*$taxRate)
        $net = $ebit-$interest-$tax

        $startCapex = [decimal]$d.EarlyCapexRatio+[decimal]$d.EarlyCapexShift
        $endCapex = [decimal]$a.Capex10+[decimal]$d.TerminalCapexShift
        $capex = $revenue*(Interpolate $startCapex $a.Capex5 $endCapex $q)
        $da = $revenue*(Interpolate $d.EarlyDARatio $a.DA5 $a.DA10 $q)
        $other = $revenue*(Interpolate $d.EarlyOtherRatio $a.Other5 $a.Other10 $p)
        if ($ID -eq 'B' -and $p -ge 2 -and $p -lt 5) { $capex += $revenue*[decimal]'.025' }
        if ($p -eq 1) {
            $capex += $afterValuation*[decimal]$q4Pre.Capex-$stubTurnover*$startCapex
            if ($UseCapexGuidance) {
                # Rest of Q4 2026 + FY2027 - the overlapping Q4 2027 stub.
                $capex = $afterValuation*$guidedQuarterCapex + 4*$guidedQuarterCapex - $afterValuation*$guidedQuarterCapex
            }
            $da += $afterValuation*[decimal]$q4Pre.DA-$stubTurnover*[decimal]$d.EarlyDARatio
            $other += $afterValuation*[decimal]$q4Pre.Other-$stubTurnover*[decimal]$d.EarlyOtherRatio
        }
        if ($p -le 5) {
            $prepaid = [decimal]$a.Prepaid[$p-1]
            if ($p -gt 1 -and $ID -in 'A','B') { $prepaid = [math]::Max([decimal]0,$prepaid+[decimal]$d.PrepaidPersistentShift) }
            if ($p -eq 5) { $p5PrepaidRatio = $prepaid/$revenue }
        } else { $prepaid = $p5PrepaidRatio*$revenue }
        $closeWC = $prepaid + $revenue*([decimal]$d.OperatingCashRatio+(Interpolate $d.EarlyNetWCRatio $a.Wc5 $a.Wc10 $q))
        $wcInvestment = $closeWC-$netWC
        $newOtherAndFixed = $capex+$other-$da
        $investment = $newOtherAndFixed+$wcInvestment
        $borrow = [math]::Max(-$debt,$funding*$investment)
        $fc = ($net-$investment+$borrow)*$owner
        $netWC = $closeWC
        $fixed += $newOtherAndFixed
        $debt += $borrow
        $equity += $net-$fc/$owner
        $presentCashFlows += $fc*$df[$p]
        $balanceError = $fixed+$netWC-$debt-$equity
        if ([math]::Abs($balanceError) -gt [decimal]'.00000001') { throw "Balance check failed for $ID at $p" }
        $lastSales = $sales
        [pscustomobject]@{ID=$ID; Period=$p; Revenue=$revenue; EBIT=$ebit; Margin=$ebit/$revenue; NetCommon=$net*$owner; Interest=$interest; Tax=$tax; DA=$da; Capex=$capex; WCInvestment=$wcInvestment; Other=$other; Borrow=$borrow; OwnerCash=$fc; FixedAndOther=$fixed; NetWC=$netWC; EndDebt=$debt; OpEquity=$equity; BalanceError=$balanceError; PV=$fc*$df[$p]}
    })
    $end = $schedule[9]
    $newCapitalReturn = if ($a.Moat) { [decimal]$d.MoatReturn } else { $Rate }
    $termTax = 1-[decimal]$d.TerminalTax
    $termEbit = $end.EBIT*(1+$g)
    $termNopat = $termEbit*$termTax*$owner
    $termInvestment = $termNopat*$g/$newCapitalReturn
    $termBorrow = $termInvestment*$funding
    $termNet = $termNopat-$debt*$interestRate*$termTax*$owner
    $termCash = $termNet-$termInvestment+$termBorrow
    $pvTerminal = $termCash*$df[10]/($Rate-$g)
    $raw = ($presentCashFlows+$pvTerminal+$AssetBridge)/$shares
    [pscustomobject]@{ID=$ID; Value=[math]::Max([decimal]0,$raw); Raw=$raw; PVForecast=$presentCashFlows; PVTerminal=$pvTerminal; PVBridge=$AssetBridge; Rows=$schedule; TNet=$termNet; TNopat=$termNopat; TInvestment=$termInvestment; TBorrow=$termBorrow; TCash=$termCash; R=$newCapitalReturn}
}

$reportedBridge = Get-Bridge $q4AssumedEbit $q4Pre.Capex
$formulaBridge = Get-Bridge $q4Ebit $q4Pre.Capex
$guidanceBridge = Get-Bridge $q4Ebit $guidedQuarterCapex
$correctedBridge = Get-Bridge $q4Ebit $guidedQuarterCapex -UseFiledParentCapital
$recomputed = @{}
$formulaCorrected = @{}
$guidanceCorrected = @{}
$corrected = @{}
foreach ($id in $ids) {
    $recomputed[$id] = Get-AuditCase $id $r $reportedBridge 'Base'
    $formulaCorrected[$id] = Get-AuditCase $id $r $formulaBridge 'Base'
    $guidanceCorrected[$id] = Get-AuditCase $id $r $guidanceBridge 'Base' -UseCapexGuidance
    $corrected[$id] = Get-AuditCase $id $r $correctedBridge 'Base' -UseCapexGuidance
}

$comparison = @(foreach ($id in $ids) {
    $base = $recomputed[$id]
    $fix = $corrected[$id]
    $name = if ($id -eq 'F') {'Financial restructuring'} else {$d.Paths[$id].Name}
    $p5 = $base.Rows | Where-Object Period -eq 5
    $p10 = $base.Rows | Where-Object Period -eq 10
    [pscustomobject]@{
        ID=$id; Name=$name; Probability=[decimal]$d.Distributions[$id]; Recomputed=$base.Value; AfterOpening=$formulaCorrected[$id].Value; AfterCapex=$guidanceCorrected[$id].Value; Final=$fix.Value
        Raw=$fix.Raw; PVForecast=$fix.PVForecast; PVTerminal=$fix.PVTerminal; PVBridge=$fix.PVBridge
        P5=$p5.Revenue; P10=$p10.Revenue; P10Margin=$p10.Margin
        P5Gap=$(if($p5){$p5.Revenue/$sizes[$id][0]-1}); P10Gap=$(if($p10){$p10.Revenue/$sizes[$id][1]-1})
        R=$fix.R; TCommonNI=$fix.TNet; TNOPAT=$fix.TNopat; TInvestment=$fix.TInvestment; TBorrow=$fix.TBorrow; TFCFE=$fix.TCash
        Minus100=(Get-AuditCase $id ($r-[decimal]'.01') $correctedBridge 'Base' -UseCapexGuidance).Value
        Plus100=(Get-AuditCase $id ($r+[decimal]'.01') $correctedBridge 'Base' -UseCapexGuidance).Value
        NoBorrow=(Get-AuditCase $id $r $correctedBridge 'NoBorrow' -UseCapexGuidance).Value
        Freeze=(Get-AuditCase $id $r $correctedBridge 'Freeze' -UseCapexGuidance).Value
    }
})
$schedule = @(foreach ($id in $ids) { $corrected[$id].Rows })
$comparison | Export-Csv -NoTypeInformation -Encoding utf8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv')
$schedule | Export-Csv -NoTypeInformation -Encoding utf8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-schedules.csv')
'121 discounted two years at 10%: 100. r={0}; K={1:F6}; gross debt={2:F6}; L={3:F12}; shares={4}' -f $r,$capitalSep,$debtSep,$L,$shares
'Q4 EBIT {0:F6} -> {1:F6}; Q4 margin {2:P6} -> {3:P6}; September cash {4:F6}' -f $q4AssumedEbit,$q4Ebit,([decimal]$q4Pre.Margin),($q4Ebit/$q4Sales),$cashSep
'Valuation cash {0:F6} -> {1:F6} -> {2:F6} -> {3:F6}; excess {4:F6} -> {5:F6} -> {6:F6} -> {7:F6}' -f $reportedBridge.Treasury,$formulaBridge.Treasury,$guidanceBridge.Treasury,$correctedBridge.Treasury,$reportedBridge.Excess,$formulaBridge.Excess,$guidanceBridge.Excess,$correctedBridge.Excess
'Filed shares repurchased {0}; buybacks HKD {1:F2}; proceeds HKD {2:F2}; buybacks USD bn {3:F6}; proceeds USD bn {4:F6}; parent net USD bn {5:F6}' -f (Sum-Decimal $buybackShares),$grossRepurchaseHkd,$grossOptionHkd,($grossRepurchaseHkd*$rmbPerHkd/$fx/[decimal]1000000000),($grossOptionHkd*$rmbPerHkd/$fx/[decimal]1000000000),$parentCapitalOutflow
'Opening debt {0:F6}; fixed and other {1:F6} -> {2:F6}; net WC {3:F6}; compute {4:F6}; corrected quarterly capex {5:F6}' -f $noteDebt,$fixedDec,$correctedBridge.Fixed,$wcDec,$prepaidDec,$guidedQuarterCapex
$comparison | Format-Table ID,Recomputed,Final,PVForecast,PVTerminal,PVBridge,Minus100,Plus100,NoBorrow,Freeze -AutoSize
$weightedBefore = Sum-Decimal ($comparison | ForEach-Object {$_.Probability*$_.Recomputed})
$weightedMid = Sum-Decimal ($comparison | ForEach-Object {$_.Probability*$_.AfterOpening})
$weightedAfterCapex = Sum-Decimal ($comparison | ForEach-Object {$_.Probability*$_.AfterCapex})
$weightedAfter = Sum-Decimal ($comparison | ForEach-Object {$_.Probability*$_.Final})
'Weighted exact {0:F6} -> {1:F6} -> {2:F6} -> {3:F6}; deltas {4:F6}, {5:F6}, {6:F6}' -f $weightedBefore,$weightedMid,$weightedAfterCapex,$weightedAfter,($weightedMid-$weightedBefore),($weightedAfterCapex-$weightedMid),($weightedAfter-$weightedAfterCapex)

