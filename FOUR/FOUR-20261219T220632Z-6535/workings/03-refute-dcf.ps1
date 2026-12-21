param([switch]$Schedules)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

if ([decimal]121 / ([decimal]1.1 * [decimal]1.1) -ne 100) { throw 'Decimal check failed.' }
[decimal]$baseRate = $Treasury + $ERP
[decimal]$stub = [decimal]12 / 92
[decimal]$elapsed = 1 - $stub
[decimal]$dividend = $PreferredShares * [decimal]1.50
[decimal]$shares = $BasicShares + $OutstandingAwards + $PreferredShares * $PreferredConversion
[decimal]$cash = $SeptemberCash + ($Q4AdjustedFreeCashFlow - $Q4CashAdjustments - $Q4Residuals) * $elapsed - $ParamountUpfront - $dividend - $StubTRA
[decimal]$excess = $cash - $RestrictedCommitment - $MinimumCash
[decimal]$openingDebt = $SeptemberPrincipal - $SeptemberEuroUsd + $EuroFace * $UsdPerEur - $RestrictedCommitment
[decimal]$originalCapital = $SeptemberCarryingDebt + $SeptemberEquityIncludingMinorities + $InitialTRA - $SeptemberCash + $MinimumCash
[decimal]$oldWorking = 740 + 127 - 648 - 270 + 720 - 710
[decimal]$legacyEarnoutCurrent = 6
[decimal]$legacyEarnoutNoncurrent = 9
[decimal]$netBase = 1821 + $Q4NetRevenue
[decimal]$refundBase = 358 + $Q4Tfs
$purchasedDa = [decimal[]]@(242,225,206,190,180,172,158,148,140,132)

function Lower([decimal]$first, [decimal]$second) { if ($first -le $second) { return $first }; return $second }
function Upper([decimal]$first, [decimal]$second) { if ($first -ge $second) { return $first }; return $second }

function Measure-Path([string]$id, [int]$stage, [decimal]$discount, [string]$mode = 'Normal') {
    if ($id -eq 'E') {
        [decimal]$estate = $LossCaseEbitda * $LossSaleMultiple + $LossCaseCash - $LossCaseDebt - $LossCosts - $LossOtherClaims
        [decimal]$discountPower = 1
        for ($n=0; $n -lt $LossYear; $n++) { $discountPower *= 1 + $discount }
        return [pscustomobject]@{ Id=$id; Probability=[decimal]0.05; Value=(Upper 0 ($estate / $discountPower / $shares)); Raw=$estate / $discountPower / $shares }
    }

    $driver = $Paths[$id]
    [decimal]$accruedDividend = 0
    if ($stage -ge 1) { $accruedDividend = 10 }
    [decimal]$earnoutCurrent = 0
    [decimal]$earnoutNoncurrent = 0
    if ($stage -ge 4) {
        $earnoutCurrent = $legacyEarnoutCurrent
        $earnoutNoncurrent = $legacyEarnoutNoncurrent
    }
    [decimal]$L = $SeptemberCarryingDebt / ($originalCapital + $accruedDividend + $earnoutCurrent + $earnoutNoncurrent)
    [decimal]$baseWorking = $oldWorking + $accruedDividend + $earnoutCurrent
    [decimal]$terminalR = $discount
    if ($stage -lt 3 -and $driver.Premium -gt 0) { $terminalR = $baseRate + [decimal]$driver.Premium + $ReturnShift }
    [decimal]$planR = $terminalR
    if ($stage -ge 2) { $planR = $baseRate + [decimal]$driver.Premium + $ReturnShift }
    [decimal[]]$assets = @((265+7*$elapsed),(42+2*$elapsed),(178+9*$elapsed),(109+10*$elapsed),(39-7*$elapsed),(2547-65*$elapsed))
    [decimal]$remainingOperating = 589 - 458 + 78 - 37 + 55 - 57 + $earnoutNoncurrent
    [decimal]$goodwill = 2739 + $ParamountUpfront
    [decimal]$working = $MinimumCash + $baseWorking
    [decimal]$debt = $openingDebt
    [decimal]$capital = $goodwill + $working + $remainingOperating
    foreach ($asset in $assets) { $capital += $asset }
    [decimal]$equity = $capital - $debt
    [decimal]$openingCapital = $capital
    [decimal]$losses = $TaxLossPool
    [decimal]$taxAgreement = $InitialTRA - $StubTRA
    [decimal]$lastNet = $netBase
    [decimal]$discountPower = 1
    [decimal]$priorFlows = 0
    $years = [System.Collections.Generic.List[object]]::new()

    for ($i = 0; $i -lt 10; $i++) {
        $year = $i + 1
        [decimal]$age = $i / [decimal]9
        [decimal]$volume = [decimal]$driver.Volume[$i] * (1 + $age * ($LateVolumeScale - 1))
        [decimal]$refundSpend = [decimal]$driver.RefundSpend[$i] * (1 + ($TfsScale - 1) * ([decimal]0.25 + [decimal]0.75 * $age))
        if ($year -eq 6) {
            $volume *= $CyclePaymentTrough / [decimal]0.91
            $refundSpend *= $CycleTfsTrough / [decimal]0.086
        }
        [decimal]$grossPay = $volume * [decimal]$driver.GrossYield[$i] / 10
        [decimal]$netPay = $volume * ([decimal]$driver.NetYield[$i] + $NetYieldBpsShift * ([decimal]0.2 + [decimal]0.8 * $age)) / 10
        [decimal]$refund = $refundSpend * [decimal]$driver.RefundYield[$i] / 10
        [decimal]$sub = [decimal]$driver.Sites[$i] * [decimal]$driver.SiteFee[$i] / 1000
        if ($year -eq 1) {
            $grossPay = $grossPay * (1 - $stub * [decimal]0.273) + $stub * $Q4Volume * $Q4GrossYield / 10
            $netPay = $netPay * (1 - $stub * [decimal]0.263) + $stub * ($Q4NetRevenue - $Q4Tfs - $Q4Subscriptions)
            $refund = $refund * (1 - $stub * [decimal]0.258) + $stub * $Q4Tfs
            $sub = $sub * (1 - $stub * [decimal]0.258) + $stub * $Q4Subscriptions
            $volume = $volume * (1 - $stub * [decimal]0.273) + $stub * $Q4Volume
        }
        [decimal]$gross = $grossPay + $refund + $sub
        [decimal]$net = $netPay + $refund + $sub
        [decimal]$direct = $netPay * [decimal]$driver.PaymentCost[$i] + $refund * [decimal]$driver.TfsCost[$i] + $sub * [decimal]0.23
        [decimal]$sbc = $net * ([decimal]0.037 - [decimal]0.004 * $age)
        [decimal]$ebitda = $net - $direct - [decimal]$driver.Fixed[$i] * $FixedCostScale - $net * [decimal]$driver.Variable[$i] - [decimal]$driver.Integration[$i] - $sbc

        [decimal[]]$additions = @(
            ($volume * [decimal]$driver.EquipPerBillion * $CapexScale), ($net * [decimal]0.008 * $CapexScale),
            ($net * [decimal]$driver.SoftwareRate * $CapexScale), ($net * [decimal]$driver.CacRate), ($net * [decimal]0.005), 0)
        [decimal[]]$amort = @(
            ($assets[0]*[decimal]0.36), ($assets[1]*[decimal]0.25), ($assets[2]*[decimal]0.43),
            ($assets[3]*[decimal]0.35), ($assets[4]*[decimal]0.28), (Lower $assets[5] ($purchasedDa[$i]*$LegacyAmortScale)))
        [decimal]$da = 0
        foreach ($charge in $amort) { $da += $charge }
        [decimal]$ebit = $ebitda - $da
        [decimal]$capex = $additions[0] + $additions[1] + $additions[2]
        [decimal]$purchase = 0
        if ($year -eq 2) { $purchase = $ParamountEarnout }
        [decimal]$other = $additions[3] + $additions[4] + $purchase
        [decimal]$operatingCash = Upper ($MinimumCash * [decimal]0.85) ($MinimumCash + [decimal]0.04 * ($net - $netBase))
        [decimal]$endingWorking = $operatingCash + $baseWorking + $WorkingCapitalRate * ($net - $netBase) + [decimal]0.12 * ($refund - $refundBase)
        [decimal]$fadeSpend = 0
        if ($mode -eq 'Hold' -and $year -ge 7) {
            $anchor = $years[4]
            [decimal]$holdCapex = $net * $anchor.Capex / $anchor.Net
            [decimal]$holdDa = $net * $anchor.Da / $anchor.Net
            [decimal]$spill = 0
            for ($assetIndex=0; $assetIndex -lt 6; $assetIndex++) {
                if ($assetIndex -lt 3) { $additions[$assetIndex] *= $holdCapex / $capex }
                $amort[$assetIndex] *= $holdDa / $da
                if ($assetIndex -lt 5) {
                    [decimal]$capacity = $assets[$assetIndex] + $additions[$assetIndex]
                    $spill += Upper 0 ($amort[$assetIndex] - $capacity)
                    $amort[$assetIndex] = Lower $amort[$assetIndex] $capacity
                }
            }
            $amort[5] += $spill
            if ($amort[5] -gt $assets[5]) {
                $amort[5] = $assets[5]
                $amort[2] = $holdDa - $amort[0] - $amort[1] - $amort[3] - $amort[4] - $amort[5]
            }
            $capex = $holdCapex
            $da = $holdDa
            $ebit = $gross * $anchor.Ebit / $anchor.Gross
            $endingWorking = $net * $anchor.Working / $anchor.Net
        } elseif ($year -ge 8) {
            [decimal]$fadeGrowth = Upper $Growth ($net / $lastNet - 1)
            if ($year -eq 8) { $fadeGrowth = Lower $fadeGrowth ([decimal]0.055) }
            if ($year -eq 9) { $fadeGrowth = Lower $fadeGrowth ([decimal]0.0475) }
            if ($year -eq 10) { $fadeGrowth = $Growth }
            [decimal]$requiredCapital = (Upper 0 $ebit) * (1 - $Tax) * $fadeGrowth / $planR
            $fadeSpend = (($year - 7) / [decimal]3) * (Upper 0 ($requiredCapital - ($capex - $da + $endingWorking - $working + $other)))
            $additions[2] += $fadeSpend
            $capex += $fadeSpend
        }

        [decimal]$wcUse = $endingWorking - $working
        [decimal]$investment = $capex + $other + $wcUse - $da
        [decimal]$borrowing = $L * $investment
        if ($mode -eq 'NoBorrow') { $borrowing = Lower 0 $borrowing }
        [decimal]$roll = Lower 1 (Upper 0 (($year - 5) / [decimal]2))
        [decimal]$coupon = [decimal]0.0631 + $CostOfDebtShift / 2 + $roll * ([decimal]$driver.Refi - [decimal]0.0631 + $CostOfDebtShift / 2)
        [decimal]$interest = $debt * $coupon
        if ($year -eq 1) { $interest += $RestrictedCommitment * [decimal]0.005 * 225 / 365 }
        [decimal]$pretax = $ebit - $interest
        [decimal]$taxable = Upper 0 $pretax
        [decimal]$taxExpense = $taxable * $Tax
        [decimal]$lossUsed = Lower $losses (Lower $AnnualNolLimit ($taxable * $UsTaxableShare * [decimal]0.8))
        $losses -= $lossUsed
        [decimal]$taxRelief = $lossUsed * [decimal]0.21
        if ($year -le 6) { $taxRelief += Lower $RetainedFounderShield ($taxable * [decimal]0.10) }
        [decimal]$traLimit = ($InitialTRA - $StubTRA - $AnnualTRAFirst) / 11
        if ($year -eq 1) { $traLimit = $AnnualTRAFirst }
        [decimal]$traPaid = Lower $taxAgreement (Lower $traLimit ((Upper 0 ($taxExpense - $taxRelief)) * [decimal]0.85))
        $taxAgreement -= $traPaid
        [decimal]$cashTax = Upper 0 ($taxExpense - $taxRelief - $traPaid / [decimal]0.85)
        [decimal]$minority = $refund * [decimal]0.018
        [decimal]$preferred = 0
        if ($year -le 2) { $preferred = $dividend * (6 - 2 * $year) }
        [decimal]$netIncome = $pretax - $taxExpense - $minority - $preferred
        [decimal]$cashEarnings = $pretax - $cashTax - $minority - $preferred - $traPaid
        [decimal]$owner = $cashEarnings - $investment + $borrowing

        for ($j=0; $j -lt $assets.Count; $j++) { $assets[$j] += $additions[$j] - $amort[$j] }
        $goodwill += $purchase
        $working = $endingWorking
        $debt += $borrowing
        $equity += $cashEarnings - $owner
        $capital = $goodwill + $working + $remainingOperating
        foreach ($asset in $assets) { $capital += $asset }
        if ([math]::Abs([decimal]($capital - $debt - $equity)) -gt [decimal]0.000000001) { throw "Balance fails $id P$year stage $stage $mode" }
        $discountPower *= 1 + $discount
        $priorFlows += $owner / $discountPower
        $years.Add([pscustomobject]@{
            P=$year; Gross=$gross; Net=$net; Ebit=$ebit; Da=$da; Capex=$capex; Fade=$fadeSpend; NetIncome=$netIncome
            Working=$working; OtherWC=$working-$operatingCash; WCUse=$wcUse; Capital=$capital; Debt=$debt; Equity=$equity
            Minority=$minority; Interest=$interest; Borrow=$borrowing; Owner=$owner; Invest=$investment
        })
        $lastNet = $net
    }

    $last = $years[9]
    [decimal]$terminalEbit = $last.Ebit * (1 + $Growth)
    [decimal]$terminalNopat = $terminalEbit * (1 - $Tax)
    [decimal]$terminalInterest = $debt * ([decimal]$driver.Refi + $CostOfDebtShift)
    [decimal]$terminalPretax = $terminalEbit - $terminalInterest
    [decimal]$terminalTax = (Upper 0 $terminalPretax) * $Tax
    [decimal]$terminalNetIncome = $terminalPretax - $terminalTax - $last.Minority * (1 + $Growth)
    [decimal]$terminalInvestment = $terminalNopat * $Growth / $terminalR
    [decimal]$terminalBorrow = $L * $terminalInvestment
    if ($mode -eq 'NoBorrow') { $terminalBorrow = 0 }
    [decimal]$terminalOwner = $terminalNetIncome - $terminalInvestment + $terminalBorrow
    [decimal]$terminalValue = $terminalOwner / ($discount - $Growth)
    [decimal]$terminalPv = $terminalValue / $discountPower
    [decimal]$tailAnnual = (Lower ($taxAgreement / 2) ($terminalTax * [decimal]0.85)) * ([decimal]1 / [decimal]0.85 - 1)
    [decimal]$nextFactor = $discountPower * (1 + $discount)
    [decimal]$tailPv = $tailAnnual / $nextFactor + $tailAnnual / ($nextFactor * (1 + $discount))
    [decimal]$raw = ($excess - $earnoutCurrent - $earnoutNoncurrent + $priorFlows + $terminalPv + $tailPv) / $shares
    return [pscustomobject]@{
        Id=$id; Probability=[decimal]$driver.Probability; Value=(Upper 0 $raw); Raw=$raw; Years=$years
        R=$terminalR; TerminalGross=$last.Gross*(1+$Growth); TerminalNet=$last.Net*(1+$Growth)
        TerminalEbit=$terminalEbit; TerminalNopat=$terminalNopat; TerminalNI=$terminalNetIncome; TerminalInterest=$terminalInterest
        TerminalInv=$terminalInvestment; TerminalBorrow=$terminalBorrow; TerminalOwner=$terminalOwner
        TerminalValue=$terminalValue; TermPv=$terminalPv; FlowsPv=$priorFlows; TraPv=$tailPv; OpeningCapital=$openingCapital
    }
}

'r={0:F6} g={1:F6} shares={2:F6} cash={3:F6} excess={4:F6} opening debt={5:F6} old L={6:F9} new L={7:F9}' -f $baseRate,$Growth,$shares,$cash,$excess,$openingDebt,($SeptemberCarryingDebt/$originalCapital),($SeptemberCarryingDebt/($originalCapital+10+$legacyEarnoutCurrent+$legacyEarnoutNoncurrent))
foreach ($stage in 0..4) {
    [decimal]$weighted = 0
    [decimal]$printed = 0
    [decimal]$probability = 0
    foreach ($key in @('A','B','C','D','E')) {
        $run = Measure-Path $key $stage $baseRate
        $weighted += $run.Value * $run.Probability
        $printed += [decimal]::Round($run.Value, 2) * $run.Probability
        $probability += $run.Probability
        'Stage {0} {1} | raw {2:F8} | floor {3:F8}' -f $stage,$key,$run.Raw,$run.Value
        if ($key -ne 'E' -and ($stage -in 0,4)) {
            'Terminal {0} | R {1:F6} | Gross/Net {2:F3}/{3:F3} | EBIT/NOPAT {4:F3}/{5:F3} | Int/NI {6:F3}/{7:F3} | Investment/Debt {8:F3}/{9:F3} | Owner {10:F3} | TV {11:F3} | PV TV {12:F3} | PV flows {13:F3} | tail {14:F3} | opening capital {15:F3}' -f $key,$run.R,$run.TerminalGross,$run.TerminalNet,$run.TerminalEbit,$run.TerminalNopat,$run.TerminalInterest,$run.TerminalNI,$run.TerminalInv,$run.TerminalBorrow,$run.TerminalOwner,$run.TerminalValue,$run.TermPv,$run.FlowsPv,$run.TraPv,$run.OpeningCapital
            if ($Schedules) {
                foreach ($entry in $run.Years) {
                    '{0},{1},{2:F3},{3:F3},{4:F3},{5:F3},{6:F3},{7:F3},{8:F3},{9:F3},{10:F3},{11:F3},{12:F3},{13:F3},{14:F3},{15:F3},{16:F3}' -f $key,$entry.P,$entry.Gross,$entry.Net,$entry.Ebit,$entry.Da,$entry.Capex,$entry.Fade,$entry.NetIncome,$entry.OtherWC,$entry.Capital,$entry.Debt,$entry.Equity,$entry.Borrow,$entry.Owner,$entry.Invest,$entry.Interest
                }
            }
        }
    }
    if ($probability -ne 1) { throw 'Probabilities do not sum to one.' }
    'Stage {0} weighted {1:F9} from cents {2:F4}' -f $stage,$weighted,$printed
}
foreach ($key in @('A','B','C','D','E')) {
    foreach ($stage in @(0,2,4)) {
        'Sensitivity {0} {1} | {2:F6} | {3:F6} | {4:F6} | {5:F6}' -f $stage,$key,
            (Measure-Path $key $stage ($baseRate - [decimal]0.01)).Value,
            (Measure-Path $key $stage ($baseRate + [decimal]0.01)).Value,
            (Measure-Path $key $stage $baseRate 'NoBorrow').Value,
            (Measure-Path $key $stage $baseRate 'Hold').Value
    }
}
