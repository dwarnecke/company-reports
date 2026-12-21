param([switch]$Export)
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
. (Join-Path $PSScriptRoot '03-refute-drivers.ps1')

# USD billions except per-share figures and share count in billions.
$date = [datetime]'2026-12-19'
$treasury = [decimal]0.0498
$premium = [decimal]0.0462
$g = [decimal]0.03
$moatReturn = [decimal]0.14
$probabilities = [ordered]@{ A=[decimal]0.50; B=[decimal]0.30; C=[decimal]0.15; D=[decimal]0.04; E=[decimal]0.01 }
$names = @{A='Wallet Holds';B='Checkout Commoditizes';C='Primary Wallet';D='Processor Carveout';E='Funding Failure'}
$basic = [decimal]0.830658298
$shares = $basic + [decimal]0.009
$firmDebt = [decimal]13.472 + [decimal]0.011
$balanceCash = [decimal]13.337
$customerFloat = [decimal]38.424
$customerClaims = [decimal]40.924
$financialHoldings = [decimal]1.728
$requiredCash = [decimal]7.50
$grossCredit = [decimal]3.687 + [decimal]5.618
$netCredit = $grossCredit - [decimal]2.50
$coreWc = $requiredCash + [decimal]0.716 + [decimal]1.824 - [decimal]0.152 - [decimal]4.281 + [decimal]0.140 + [decimal]0.005
$miscNet = ([decimal]3.461 - [decimal]0.579) - ([decimal]3.310 - [decimal]0.628 - [decimal]0.006)
$leaseNet = [decimal]0.579 - [decimal]0.140 - [decimal]0.628
$goodwill = [decimal]10.968
$fixed = [decimal]1.705 + [decimal]0.154
$capital = $coreWc + $netCredit + $miscNet + $leaseNet + $goodwill + $fixed + ($customerFloat - $customerClaims + [decimal]2.50)
$debtShare = $firmDebt / $capital
$surplus = $balanceCash - $requiredCash
if ($capital -ne [decimal]19.483 + $firmDebt - $surplus - $financialHoldings) { throw 'Filed balance does not reconcile' }
$stub = [decimal]12 / 92
$preClose = 1 - $stub
$q4Rev = [decimal]8.85
$annualRev = [decimal]25.619 + $q4Rev
$q4Income = ([decimal]1.57 - $firmDebt / 100) * ([decimal]1 - [decimal]0.205)
$q4Investment = [decimal]0.27 - [decimal]0.24 + [decimal]0.05 + [decimal]0.15
$excess = $surplus + $financialHoldings * [decimal]0.80 + $preClose * ($q4Income - $q4Investment) - [decimal]1.250 - [decimal]0.350 - $basic * [decimal]0.14
$openingDebt = $firmDebt - [decimal]1.250
$walletBase = [decimal]8150 * [decimal]0.53 * [decimal]0.13 * [decimal]0.955 * [decimal]0.0303
$processorBase = [decimal]943 * ([decimal]0.01325 + [decimal]0.00060)
$baseUserSpend = [decimal]0.35 * 32 * [decimal]1.125
$consumerBase = [decimal]0.228 * $baseUserSpend + $customerFloat * [decimal]0.029 + $netCredit * [decimal]0.168
$calibration = $annualRev / ($walletBase + $processorBase + $consumerBase)
$marketProjections = @(.065,.055,.050,.047,.045,.042,.040,.038,.036,.034)
$approvals = @(.955,.957,.948,.951,.958,.959,.960,.960,.960,.960)
$lossLoad = @(1,1,1.45,1.15,1,1,1,1,1,1)
$capitalFade = @(0,0,0,0,.10,.25,.45,.65,.85,1)
$debtFade = @(0,.16,.33,.48,.60,.70,.79,.84,.90,.95)
# 10-Q Note 15 and FY2025 Note 15. LTM software SBC = 134 + 90 - 101;
# LTM expensed SBC = 1,084 + 846 - 851. Economic capex adds this noncash labor.
$softwareSbcShare = [decimal](134 + 90 - 101) / (1084 + 846 - 851)

function Compound([decimal]$step, [int]$periods) {
    [decimal]$product = 1
    for ($j = 0; $j -lt $periods; $j++) { $product *= $step }
    $product
}
if ((Compound ([decimal]1.10) 2) -ne [decimal]1.21 -or ([decimal]121 / (Compound ([decimal]1.10) 2)) -ne 100) { throw 'Decimal discount check failed' }

function Recompute([string]$id, [string]$mode, [int]$stage) {
    [decimal]$r = $treasury + $premium
    if ($mode -eq 'Minus100') { $r -= [decimal]0.01 }
    if ($mode -eq 'Plus100') { $r += [decimal]0.01 }
    $loanFraction = $debtShare
    if ($mode -eq 'NoNewDebt') { $loanFraction = [decimal]0 }
    if ($id -eq 'E') {
        $assets = [decimal]9.50 + [decimal]0.85 + $grossCredit * [decimal]0.58 + [decimal]2.0
        $claims = $openingDebt + $customerClaims - $customerFloat + [decimal]7.50 + [decimal]3.50
        return [pscustomobject]@{ID=$id; Value=[decimal]0; Unfloored=($assets-$claims)/(Compound (1+$r) 2)/$shares; Rows=@()}
    }

    $driver = $caseDrivers[$id]
    [decimal]$market = 8150; [decimal]$present = .53; [decimal]$selection = .13
    [decimal]$processor = 943; [decimal]$active = .228
    $oldWc = $coreWc + [decimal]0.05 * $preClose
    $oldCredit = $netCredit + [decimal]0.15 * $preClose
    $ppe = $fixed + [decimal]0.03 * $preClose
    $oldOther = $miscNet + $leaseNet
    $gw = $goodwill
    $debt = $openingDebt
    $equity = $capital + $q4Investment * $preClose - $debt
    $oldRevenue = $annualRev
    [decimal]$pv = 0
    $rows = [collections.generic.list[object]]::new()

    for ($y=1; $y -le 10; $y++) {
        $i = $y - 1
        $x = [decimal]$i / 9
        $infl = Compound ([decimal]1.023) $y
        [decimal]$cycle = 1
        if ($y -eq 3) { $cycle = [decimal]0.90 / [decimal]1.045 }
        if ($y -eq 4) { $cycle = [decimal]0.93 }
        if ($stage -ge 1 -and $y -eq 3) { $cycle = [decimal]0.90 / (1 + [decimal]$marketProjections[2]) }
        if ($stage -ge 2 -and $y -eq 4) { $cycle = ([decimal]1162 / 1219) / ((1+[decimal]$marketProjections[2]) * (1+[decimal]$marketProjections[3])) }
        $consumerCycle = [decimal]0.55 + [decimal]0.45 * $cycle
        $market *= 1 + [decimal]$marketProjections[$i]
        $present *= 1 + [decimal]$driver.Present[$i]
        $selection *= 1 + [decimal]$driver.Selection[$i]
        $processor *= 1 + [decimal]$driver.PspGrowth[$i]
        $active *= 1 + [decimal]$driver.Active[$i]
        $walletTpv = $market * $cycle * $present * $selection * [decimal]$approvals[$i]
        $processorTpv = $processor * $cycle
        $cross = ([decimal]0.14 + $driver.CrossBorderChange * $x) * $consumerCycle
        $walletYield = [decimal]$driver.WalletPrice[$i] / 10000 + [decimal]0.30 / 80 * (1/$infl-1) + ($cross-[decimal]0.14)*[decimal]0.0075 - [decimal]0.0004*$x
        $wallet = $walletTpv * $walletYield * $calibration
        $fullProcessor = $processorTpv * ([decimal]$driver.PspPrice[$i]+[decimal]$driver.Attach[$i]) / 10000 * $calibration
        $consumerFees = $active * [decimal]$driver.Adoption[$i] * [decimal]$driver.PaidEvents[$i] * $driver.PaidPrice * $consumerCycle
        $floatRevenue = $customerFloat * ($active/[decimal]0.228) * $consumerCycle * [decimal]0.029
        if ($id -eq 'C') { $floatRevenue *= 1 + [decimal]0.33*$x }
        [decimal]$scope = 1
        [decimal]$creditIntensity = $driver.NetLoanRatio[$i]
        if ($id -eq 'D' -and $y -ge 5) { $scope = [decimal]0.10; $creditIntensity *= [decimal]1.38 }
        if ($y -eq 3) { $creditIntensity += [decimal]0.018 }
        $psp = $fullProcessor * $scope
        $consumerExCredit = ($consumerFees + $floatRevenue) * $calibration
        $yieldCredit = [decimal]0.168 * $calibration
        $consumer = ($consumerExCredit + ($wallet + $psp)*$creditIntensity*$yieldCredit) / (1-$creditIntensity*$yieldCredit)
        $credit = $creditIntensity * ($wallet + $psp + $consumer)

        if ($y -eq 1) {
            $keep = 1 - [decimal]0.26 * $stub
            $include = $q4Rev / $annualRev * $stub * $calibration
            $wallet = $wallet * $keep + $walletBase * $include
            $psp = $psp * $keep + $processorBase * $include
            $fullProcessor = $psp
            $consumer = $consumer * $keep + $consumerBase * $include
            $walletTpv = $walletTpv * $keep + 143 * $stub
            $processorTpv = $processorTpv * $keep + 246 * $stub
        }
        $rev = $wallet + $psp + $consumer
        $scale = ($rev + $fullProcessor - $psp) / $annualRev
        $walletTx = $walletTpv * ([decimal]0.0110 + ($driver.CheckoutCostEnd-[decimal]0.0110)*$x)
        $processorTx = $scope * $processorTpv * ([decimal]0.01060 + ($driver.ProcessorCostEnd-[decimal]0.01040)*$x)
        $extraFees = $consumerFees - $active * $baseUserSpend * $infl * $consumerCycle
        $consumerTx = $active * [decimal]5.40 * ([decimal]0.55*$infl+[decimal]0.45) * $consumerCycle
        if ($extraFees -gt 0) { $consumerTx += $driver.IncrementalConsumerCost * $extraFees }
        $transactions = $walletTx + $processorTx + $consumerTx
        $lossMult = [decimal]$lossLoad[$i] + [decimal]0.055*[decimal]$capitalFade[$i]
        $pspLoss = $scope * $processorTpv * [decimal]0.00044 * $lossMult
        [decimal]$creditLossRate = .064
        if ($id -eq 'C') { $creditLossRate += [decimal]0.009*$x }
        $losses = $pspLoss + ($walletTpv*[decimal]0.00095 + $credit*$creditLossRate + $active*[decimal]0.70) * $lossMult
        $support = [decimal]0.75 * ($infl+$scale)
        $marketing = [decimal]1.80 * $scale
        $technology = [decimal]2.55 * ([decimal]0.56*$infl+[decimal]0.44*$scale)
        $admin = [decimal]1.70 * ([decimal]0.73*$infl+[decimal]0.27*$scale)
        $change = [decimal]0.20 * $infl
        $saved = [decimal]0.65 * $infl
        if ($y -lt 3) { $saved *= [decimal]$y/3 }
        if ($id -eq 'B') { $marketing *= 1+[decimal]0.09*$x; $support *= 1-[decimal]0.09*$x }
        if ($id -eq 'C') { $marketing *= 1+[decimal]0.16*(1-$x); $technology *= 1+[decimal]0.08*(1-$x) }
        if ($scope -lt 1) {
            $support *= [decimal]0.68; $marketing *= [decimal]0.76; $technology *= [decimal]0.70; $admin *= [decimal]0.82
            $saved *= [decimal]0.76; $change += [decimal]0.35
            if ($y -eq 5) { $change += [decimal]0.30 }
            if ($y -eq 6) { $change += [decimal]0.12 }
        }
        $opex = $support + $marketing + $technology + $admin + $change - $saved
        $sbc = $rev * ([decimal]0.0315 - [decimal]0.0045*$x)
        $daRatio = [decimal]0.0275 + ($driver.DaMature-[decimal]0.0275)*[decimal]$capitalFade[$i]
        $capexRatio = [decimal]$driver.Capex[$i]
        $softwareSbc = [decimal]0
        if ($stage -ge 3) {
            $softwareSbc = $sbc * $softwareSbcShare
            $capexRatio += $softwareSbc / $rev
        }
        $wcRatio = (1-$x)*$coreWc/$annualRev + $x*$driver.WcMature
        $ebit = $rev - $transactions - $losses - $opex - $sbc - $rev*$daRatio
        if ($mode -eq 'PreFade' -and $y -gt 7) {
            $reference = $rows[6]
            $daRatio = $reference.DaRatio; $capexRatio = $reference.CapexRatio; $wcRatio = $reference.WcRatio
            $ebit = $rev * $reference.Margin
            $softwareSbc = $rev * $reference.SoftwareSbc / $reference.Revenue
        }
        $da = $rev * $daRatio
        $capex = $rev * $capexRatio
        $wc = $rev * $wcRatio
        if ($y -eq 3) { $wc += [decimal]0.22 }
        if ($y -eq 4) { $wc += [decimal]0.09 }
        $other = ($miscNet + $leaseNet) * $rev / $annualRev
        $working = $wc + $other - $oldWc - $oldOther
        $creditInvested = $credit - $oldCredit
        $netInvested = $capex - $da + $working + $creditInvested
        $newDebt = $loanFraction * $netInvested
        $debtRate = [decimal]0.04 + ([decimal]0.0135+$driver.DebtRisk)*[decimal]$debtFade[$i]
        $interest = $debt * $debtRate
        $cashInterest = $requiredCash * $rev / $annualRev * [decimal]0.019
        $taxRate = [decimal]0.210 + $driver.TaxDiff
        if ($y -eq 1) { $taxRate -= [decimal]0.005 }
        $incomeBeforeTax = $ebit + $cashInterest - $interest
        $tax = [decimal]0
        if ($incomeBeforeTax -gt 0) { $tax = $incomeBeforeTax*$taxRate }
        $ni = $incomeBeforeTax - $tax
        $ppe += $capex - $da
        $debt += $newDebt
        $regularCash = $ni - $netInvested + $newDebt
        $sale = [decimal]0; $repay = [decimal]0
        $equity += $ni - $regularCash
        if ($id -eq 'D' -and $y -eq 4) {
            $sale = ($psp-$processorTx-$pspLoss-($opex+$sbc)*[decimal]0.18) * [decimal]0.90 * [decimal]9.75 * [decimal]0.88
            $ppe -= [decimal]0.55; $gw -= [decimal]3.60; $wc -= [decimal]1.60
            $repay = [decimal]3.00; $debt -= $repay; $equity -= [decimal]5.75 - $repay
        }
        $ic = $wc + $other + $credit + $ppe + $gw
        $balanceError = $ic - $debt - $equity
        if ([math]::Abs($balanceError) -gt [decimal]0.00000001 -or $ppe -lt 0) { throw "$id period $y balance failed: $balanceError" }
        $cash = $regularCash + $sale - $repay
        $discount = 1 / (Compound (1+$r) $y)
        $pv += $cash * $discount
        $rows.Add([pscustomobject]@{ID=$id; Period=$y; Date=$date.AddYears($y).ToString('yyyy-MM-dd'); Revenue=$rev; Growth=$rev/$oldRevenue-1; Wallet=$wallet; PSP=$psp; Consumer=$consumer; WorkingMarket=$market*$cycle; WalletTpv=$walletTpv; PspTpv=$scope*$processorTpv; TxCosts=$transactions; Losses=$losses; Opex=$opex; SBC=$sbc; DA=$da; EBIT=$ebit; Margin=$ebit/$rev; NI=$ni; RetainedInterest=$cashInterest; Interest=$interest; Tax=$tax; Capex=$capex; SoftwareSbc=$softwareSbc; CashCapex=$capex-$softwareSbc; Working=$working; OtherInvest=$creditInvested; NetInvestment=$netInvested; NewDebt=$newDebt; Sale=$sale; Repayment=$repay; Cash=$cash; PV=$cash*$discount; DF=$discount; PPE=$ppe; Goodwill=$gw; CoreWc=$wc; OtherAndLease=$other; NetCredit=$credit; IC=$ic; Debt=$debt; Equity=$equity; BalanceError=$balanceError; CapexRatio=$capexRatio; DaRatio=$daRatio; WcRatio=$wcRatio})
        $oldWc=$wc; $oldOther=$other; $oldCredit=$credit; $oldRevenue=$rev
    }

    $last = $rows[9]
    $Rnew = $moatReturn
    if ($id -eq 'B') { $Rnew = $r }
    $terminalRevenue = $last.Revenue*(1+$g)
    $terminalEbit = $last.EBIT*(1+$g)
    $nopat = ($last.EBIT + $last.RetainedInterest) * (1+$g) * (1-$taxRate)
    $terminalNi = $nopat - $last.Debt*$debtRate*(1-$taxRate)
    $terminalInvested = $g/$Rnew*$nopat
    $terminalCash = $terminalNi - (1-$loanFraction)*$terminalInvested
    $terminalValue = $terminalCash/($r-$g)
    $terminalPV = $terminalValue/(Compound (1+$r) 10)
    $raw = ($pv + $terminalPV + $excess)/$shares
    $value = [math]::Max([decimal]0,$raw)
    [pscustomobject]@{ID=$id; Value=$value; Unfloored=$raw; Rows=$rows.ToArray(); PV=$pv; R=$Rnew; ReinvestedShare=$g/$Rnew; TerminalRevenue=$terminalRevenue; TerminalEBIT=$terminalEbit; NOPAT=$nopat; TerminalNI=$terminalNi; TerminalInvestment=$terminalInvested; TerminalCash=$terminalCash; TerminalValue=$terminalValue; TerminalPV=$terminalPV; TerminalDebtRaised=$terminalInvested*$loanFraction}
}

function Weighted($cases) {
    [decimal]$total = 0
    foreach ($case in $cases) { $total += $probabilities[$case.ID] * [decimal]::Round($case.Value,2) }
    $total
}
$start = @(foreach ($id in $probabilities.Keys) { Recompute $id Base 0 })
$shockOnly = @(foreach ($id in $probabilities.Keys) { Recompute $id Base 1 })
$cycleFixed = @(foreach ($id in $probabilities.Keys) { Recompute $id Base 2 })
$final = @(foreach ($id in $probabilities.Keys) { Recompute $id Base 3 })
[decimal]$sum = 0
foreach ($p in $probabilities.Values) {
    $sum += $p
    if ($p -ge [decimal]0.10 -and $p % [decimal]0.05 -ne 0) { throw 'Probability violates five-point step' }
    if ($p % [decimal]0.01 -ne 0) { throw 'Probability violates one-point step' }
}
if ($sum -ne 1) { throw 'Probability total failed' }

# Only after rebuilding calculate differences against the archived valuation and rows.
$archive = Get-Content -Raw (Join-Path $PSScriptRoot '02-model-results.json') | ConvertFrom-Json
for ($j=0; $j -lt $start.Count; $j++) {
    $before = $start[$j]; $old = $archive.Cases[$j]
    if ($old.Id -ne $before.ID -or [math]::Abs($before.Unfloored - [decimal]$old.Unfloored) -gt [decimal]0.00000001) { throw "Original reconstruction diverged: $($before.ID) independently $($before.Unfloored) archived $($old.Unfloored)" }
    foreach ($row in $before.Rows) {
        $saved = $old.Rows[$row.Period-1]
        $checks = @{Revenue='Revenue'; NI='NetIncome'; Cash='OwnerCF'; PV='PVCF'; Debt='Debt'; IC='InvestedCapital'; Equity='OperatingEquity'}
        foreach ($column in $checks.Keys) {
            if ([math]::Abs($row.$column - [decimal]$saved.($checks[$column])) -gt [decimal]0.00000001) { throw "Original row mismatch $($before.ID) $($row.Period) $column" }
        }
    }
}

$sensitivities = @(foreach ($case in $final) {
    $id = $case.ID
    [pscustomobject]@{ID=$id; Minus100=(Recompute $id Minus100 3).Value; Plus100=(Recompute $id Plus100 3).Value; NoNewDebt=(Recompute $id NoNewDebt 3).Value; PreFade=(Recompute $id PreFade 3).Value}
})
$comparison = @(for ($j=0; $j -lt $final.Count; $j++) {
    $id = $final[$j].ID
    [pscustomobject]@{ID=$id; Name=$names[$id]; Probability=$probabilities[$id]; Before=[decimal]::Round($start[$j].Value,2); AfterShock=[decimal]::Round($shockOnly[$j].Value,2); AfterCycle=[decimal]::Round($cycleFixed[$j].Value,2); After=[decimal]::Round($final[$j].Value,2); Unfloored=$final[$j].Unfloored}
})
$weightedBefore = Weighted $start
$weightedShock = Weighted $shockOnly
$weightedCycle = Weighted $cycleFixed
$weightedFinal = Weighted $final
$constants = [pscustomobject]@{Shares=$shares; Excess=$excess; L=$debtShare; Debt=$openingDebt; Capital=$capital+$q4Investment*$preClose; Rate=$treasury+$premium; Growth=$g; Q4NI=$q4Income; SoftwareSbcShare=$softwareSbcShare; WeightedBefore=$weightedBefore; WeightedShock=$weightedShock; WeightedCycle=$weightedCycle; WeightedFinal=$weightedFinal; ShockEffect=$weightedShock-$weightedBefore; RecoveryEffect=$weightedCycle-$weightedShock; SoftwareSbcEffect=$weightedFinal-$weightedCycle}
$constants | Format-List
$comparison | Format-Table -AutoSize
$sensitivities | Format-Table -AutoSize
if ($Export) {
    $allRows = @(foreach ($case in $final) { $case.Rows })
    $allRows | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-schedules.csv')
    [pscustomobject]@{Constants=$constants; Comparison=$comparison; Before=$start; Final=$final; Sensitivities=$sensitivities} | ConvertTo-Json -Depth 12 | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-results.json')
}
