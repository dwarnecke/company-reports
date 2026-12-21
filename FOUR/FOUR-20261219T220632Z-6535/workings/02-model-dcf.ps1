param(
    [string]$InputKey = '',
    [decimal]$InputValue = 0,
    [switch]$Rank,
    [switch]$Schedules,
    [switch]$Tables,
    [switch]$Initial
)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
if ($Initial) {
    $FixedCostScale = [decimal]1
    $NetYieldBpsShift = [decimal]0
}
if ($InputKey) {
    if ($InputKey -notin $Ranges.Name) { throw "Unknown input range: $InputKey" }
    Set-Variable -Name $InputKey -Value $InputValue
}
[decimal]$Rate = $Treasury + $ERP
if (([decimal]121 / ([decimal]1.10 * [decimal]1.10)) -ne 100) { throw 'Decimal discount check failed.' }
if ($Rate -le $Growth) { throw 'Terminal growth greater than or equal to the discount rate.' }

function Low([decimal]$Left, [decimal]$Right) {
    if ($Left -lt $Right) { return $Left }
    return $Right
}
function High([decimal]$Left, [decimal]$Right) {
    if ($Left -gt $Right) { return $Left }
    return $Right
}

[decimal]$StubShare = [decimal]12 / 92
[decimal]$PreValuationShare = [decimal]80 / 92
[decimal]$Q4NetPayment = $Q4NetRevenue - $Q4Tfs - $Q4Subscriptions
[decimal]$Q4GrossPayment = $Q4Volume * $Q4GrossYield / 10
[decimal]$PrefQuarters = $PreferredShares * 100 * [decimal]0.06 / 4
[decimal]$StubFreeCash = ($Q4AdjustedFreeCashFlow - $Q4CashAdjustments - $Q4Residuals) * $PreValuationShare
[decimal]$EstimatedCash = $SeptemberCash + $StubFreeCash - $ParamountUpfront - $PrefQuarters - $StubTRA
[decimal]$Excess = $EstimatedCash - $RestrictedCommitment - $MinimumCash
[decimal]$OpeningDebt = $SeptemberPrincipal - $SeptemberEuroUsd + $EuroFace * $UsdPerEur - $RestrictedCommitment
[decimal]$SeptemberInvested = $SeptemberCarryingDebt + $SeptemberEquityIncludingMinorities + $InitialTRA - ($SeptemberCash - $MinimumCash)
[decimal]$Leverage = $SeptemberCarryingDebt / $SeptemberInvested
[decimal]$Shares = $BasicShares + $OutstandingAwards + $PreferredShares * $PreferredConversion

# September 2026 Note 8/9 and balance sheet. Stub additions and depreciation
# calibrate the balance to estimated valuation-date levels. Paramount PPA is provisional.
[decimal]$OpeningEquipment = 265 + (32 - 25) * $PreValuationShare
[decimal]$OpeningPpe = 42 + (6 - 4) * $PreValuationShare
[decimal]$OpeningSoftware = 178 + (34 - 25) * $PreValuationShare
[decimal]$OpeningCac = 109 + (21 - 11) * $PreValuationShare
[decimal]$OpeningResiduals = 39 + (3 - 10) * $PreValuationShare
[decimal]$OpeningDealIntangibles = 2547 - 65 * $PreValuationShare
[decimal]$OpeningGoodwill = 2739 + $ParamountUpfront
[decimal]$NetOtherOperating = 589 - 458 + 78 - 37 + 55 - 57
[decimal]$OpeningOtherWC = 740 + 127 - 648 - 270 + 720 - 710
[decimal]$OpeningCash = $MinimumCash
[decimal]$OtherWCBaseRevenue = $Q4NetRevenue + 1821
[decimal]$OtherWCBaseRefunds = $Q4Tfs + 358
$PurchasedAmortization = [decimal[]]@(242,225,206,190,180,172,158,148,140,132)

function Invoke-Scenario($Id, [decimal]$Discount, [switch]$NoBorrow, [switch]$Hold) {
    if ($Id -eq 'E') {
        [decimal]$recoverable = $LossCaseEbitda * $LossSaleMultiple + $LossCaseCash -
            $LossCaseDebt - $LossCosts - $LossOtherClaims
        [decimal]$factor = 1
        foreach ($i in 1..$LossYear) { $factor *= 1 + $Discount }
        [decimal]$raw = $recoverable / $factor / $Shares
        return [pscustomobject]@{
            Id=$Id; Name='Creditor Restructuring'; Probability=[decimal]0.05
            Raw=$raw; Value=(High 0 $raw); Estate=$recoverable
        }
    }
    $p = $Paths[$Id]
    [decimal]$return = $Discount
    if ($p.Premium -gt 0) { $return = $Rate + [decimal]$p.Premium + $ReturnShift }
    [decimal]$fundingShare = $Leverage
    if ($NoBorrow) { $fundingShare = 0 }

    $balances = [ordered]@{
        Equipment=$OpeningEquipment; Ppe=$OpeningPpe; Software=$OpeningSoftware
        Cac=$OpeningCac; Residual=$OpeningResiduals; Purchased=$OpeningDealIntangibles
        Goodwill=$OpeningGoodwill; Cash=$OpeningCash; OtherWC=$OpeningOtherWC
    }
    [decimal]$operating = $NetOtherOperating
    foreach ($amount in $balances.Values) { $operating += $amount }
    [decimal]$debt = $OpeningDebt
    [decimal]$book = $operating - $debt
    [decimal]$openingOperating = $operating
    [decimal]$remainingNol = $TaxLossPool
    [decimal]$remainingTra = $InitialTRA - $StubTRA
    [decimal]$previousNet = $OtherWCBaseRevenue
    [decimal]$factor = 1
    [decimal]$pv = 0
    $records = [System.Collections.Generic.List[object]]::new()

    foreach ($y in 1..10) {
        $i = $y - 1
        [decimal]$weight = ($y - 1) / [decimal]9
        [decimal]$volume = [decimal]$p.Volume[$i] * (1 + ($LateVolumeScale - 1) * $weight)
        [decimal]$grossYield = $p.GrossYield[$i]
        [decimal]$netYield = [decimal]$p.NetYield[$i] + $NetYieldBpsShift * ([decimal]0.20 + [decimal]0.80 * $weight)
        [decimal]$refundSpend = [decimal]$p.RefundSpend[$i] * (1 + ($TfsScale - 1) * ([decimal]0.25 + [decimal]0.75 * $weight))
        if ($y -eq 6) {
            $volume *= $CyclePaymentTrough / [decimal]0.91
            $refundSpend *= $CycleTfsTrough / [decimal]0.086
        }
        [decimal]$refundYield = $p.RefundYield[$i]
        [decimal]$tfs = $refundSpend * $refundYield / 10
        [decimal]$sites = $p.Sites[$i]
        [decimal]$fee = $p.SiteFee[$i]
        [decimal]$subscription = $sites * $fee / 1000
        [decimal]$grossPayment = $volume * $grossYield / 10
        [decimal]$netPayment = $volume * $netYield / 10
        if ($y -eq 1) {
            # Q4 weights reflect recent seasonality. Add Dec 20-31 2026, remove
            # Dec 20-31 2027 from the independently built FY2027 lines.
            $volume += $StubShare * ($Q4Volume - $volume * [decimal]0.273)
            $grossPayment += $StubShare * ($Q4GrossPayment - $grossPayment * [decimal]0.273)
            $netPayment += $StubShare * ($Q4NetPayment - $netPayment * [decimal]0.263)
            $tfs += $StubShare * ($Q4Tfs - $tfs * [decimal]0.258)
            $subscription += $StubShare * ($Q4Subscriptions - $subscription * [decimal]0.258)
        }
        [decimal]$gross = $grossPayment + $tfs + $subscription
        [decimal]$net = $netPayment + $tfs + $subscription
        [decimal]$network = $grossPayment - $netPayment

        # Payment direct costs allocate the aggregate assumption by type.
        [decimal]$paymentDirect = $netPayment * [decimal]$p.PaymentCost[$i]
        [decimal]$resellers = $paymentDirect * [decimal]0.52
        [decimal]$processing = $paymentDirect * [decimal]0.31
        [decimal]$disputes = $paymentDirect * [decimal]0.05
        [decimal]$paymentSupport = $paymentDirect - $resellers - $processing - $disputes
        [decimal]$refundDirect = $tfs * [decimal]$p.TfsCost[$i]
        [decimal]$subscriptionDirect = $subscription * [decimal]0.23
        [decimal]$fixed = [decimal]$p.Fixed[$i] * $FixedCostScale
        [decimal]$variable = $net * [decimal]$p.Variable[$i]
        [decimal]$integration = $p.Integration[$i]
        [decimal]$sbc = $net * ([decimal]0.037 - [decimal]0.004 * $weight)
        [decimal]$ebitda = $net - $paymentDirect - $refundDirect - $subscriptionDirect -
            $fixed - $variable - $integration - $sbc

        [decimal]$equipAdd = $volume * [decimal]$p.EquipPerBillion * $CapexScale
        [decimal]$ppeAdd = $net * [decimal]0.008 * $CapexScale
        [decimal]$softwareAdd = $net * [decimal]$p.SoftwareRate * $CapexScale
        [decimal]$cacAdd = $net * [decimal]$p.CacRate
        [decimal]$residualAdd = $net * [decimal]0.005
        [decimal]$deal = 0
        if ($y -eq 2) { $deal = $ParamountEarnout }
        [decimal]$equipDa = Low $balances.Equipment ($balances.Equipment * [decimal]0.36)
        [decimal]$ppeDa = Low $balances.Ppe ($balances.Ppe * [decimal]0.25)
        [decimal]$softDa = Low $balances.Software ($balances.Software * [decimal]0.43)
        [decimal]$cacDa = Low $balances.Cac ($balances.Cac * [decimal]0.35)
        [decimal]$residualDa = Low $balances.Residual ($balances.Residual * [decimal]0.28)
        [decimal]$purchaseDa = Low $balances.Purchased ($PurchasedAmortization[$i] * $LegacyAmortScale)
        [decimal]$da = $equipDa + $ppeDa + $softDa + $cacDa + $residualDa + $purchaseDa
        [decimal]$ebit = $ebitda - $da
        [decimal]$opCash = High ($MinimumCash * [decimal]0.85) ($MinimumCash + [decimal]0.04 * ($net - $OtherWCBaseRevenue))
        [decimal]$otherWC = $OpeningOtherWC + $WorkingCapitalRate * ($net - $OtherWCBaseRevenue) +
            [decimal]0.12 * ($tfs - $OtherWCBaseRefunds)
        [decimal]$wcChange = $opCash + $otherWC - $balances.Cash - $balances.OtherWC
        [decimal]$capex = $equipAdd + $ppeAdd + $softwareAdd
        [decimal]$other = $cacAdd + $residualAdd + $deal
        [decimal]$gatewayTransactions = 1800 * (1 - [decimal]0.025 * ($y - 1))
        [decimal]$gateway = $gatewayTransactions * [decimal]0.055
        [decimal]$dccOptIn = [decimal]0.15
        if ($Id -eq 'D') { $dccOptIn *= 1 - [decimal]0.55 * $weight }
        [decimal]$dcc = $refundSpend * 1000 * $dccOptIn * [decimal]0.014
        [decimal]$coreAcquiring = $netPayment - $gateway - $dcc
        [decimal]$additionalSoftware = 0
        if (!$Hold -and $y -ge 8) {
            # Move toward the observed-growth replacement and process-extension budget
            # implied by terminal reinvestment productivity. New development is in
            # service at period end. Keep the organic driver budget as the minimum.
            [decimal]$growthPeriod = High $Growth ($net / $previousNet - 1)
            if ($y -eq 10) { $growthPeriod = $Growth }
            if ($y -eq 8) { $growthPeriod = Low $growthPeriod ([decimal]0.055) }
            if ($y -eq 9) { $growthPeriod = Low $growthPeriod ([decimal]0.0475) }
            [decimal]$required = (High 0 $ebit) * (1 - $Tax) * $growthPeriod / $return
            [decimal]$transition = ($y - 7) / [decimal]3
            $additionalSoftware = $transition * (High 0 ($required - ($capex - $da + $wcChange + $other)))
            $softwareAdd += $additionalSoftware
            $capex += $additionalSoftware
        }
        if ($Hold -and $y -ge 7) {
            $anchor = $records[4]
            [decimal]$capTarget = $net * $anchor.Capex / $anchor.Net
            [decimal]$capScale = $capTarget / $capex
            $equipAdd *= $capScale
            $ppeAdd *= $capScale
            $softwareAdd *= $capScale
            $capex = $capTarget
            [decimal]$daTarget = $net * $anchor.Da / $anchor.Net
            [decimal]$daScale = $daTarget / $da
            $equipDa *= $daScale
            $ppeDa *= $daScale
            $softDa *= $daScale
            $cacDa *= $daScale
            $residualDa *= $daScale
            $purchaseDa *= $daScale
            # Preserve aggregate D&A while reassigning exhausted pools to
            # remaining long-life intangibles in this ratio-only counterfactual.
            [decimal]$spill = 0
            $spill += High 0 ($equipDa - $balances.Equipment - $equipAdd)
            $spill += High 0 ($ppeDa - $balances.Ppe - $ppeAdd)
            $spill += High 0 ($softDa - $balances.Software - $softwareAdd)
            $spill += High 0 ($cacDa - $balances.Cac - $cacAdd)
            $spill += High 0 ($residualDa - $balances.Residual - $residualAdd)
            $equipDa = Low $equipDa ($balances.Equipment + $equipAdd)
            $ppeDa = Low $ppeDa ($balances.Ppe + $ppeAdd)
            $softDa = Low $softDa ($balances.Software + $softwareAdd)
            $cacDa = Low $cacDa ($balances.Cac + $cacAdd)
            $residualDa = Low $residualDa ($balances.Residual + $residualAdd)
            $purchaseDa += $spill
            if ($purchaseDa -gt $balances.Purchased) {
                $purchaseDa = $balances.Purchased
                $softDa = $daTarget - $purchaseDa - $equipDa - $ppeDa - $cacDa - $residualDa
            }
            $da = $daTarget
            $ebit = $gross * $anchor.Ebit / $anchor.Gross
            $ebitda = $ebit + $da
            $otherWC = $net * ($anchor.Cash + $anchor.OtherWC) / $anchor.Net - $opCash
            $wcChange = $opCash + $otherWC - $balances.Cash - $balances.OtherWC
        }

        [decimal]$netInvestment = $capex - $da + $wcChange + $other
        [decimal]$newDebt = $fundingShare * $netInvestment
        if ($NoBorrow) { $newDebt = Low 0 ($Leverage * $netInvestment) }
        [decimal]$avgRate = [decimal]0.0631 + $CostOfDebtShift * [decimal]0.50
        if ($y -ge 6) {
            [decimal]$rollFraction = Low 1 (($y - 5) / [decimal]2)
            $avgRate += ([decimal]$p.Refi - [decimal]0.0631 + $CostOfDebtShift * [decimal]0.50) * $rollFraction
        }
        [decimal]$interest = $debt * $avgRate
        if ($y -eq 1) { $interest += $RestrictedCommitment * [decimal]0.005 * 225 / 365 }
        [decimal]$pretax = $ebit - $interest
        [decimal]$positivePretax = High 0 $pretax
        [decimal]$bookTax = $Tax * $positivePretax
        [decimal]$nol = Low $remainingNol (Low $AnnualNolLimit ($positivePretax * $UsTaxableShare * [decimal]0.80))
        $remainingNol -= $nol
        [decimal]$ordinaryShield = $nol * [decimal]0.21
        if ($y -le 6) { $ordinaryShield += Low $RetainedFounderShield ($positivePretax * [decimal]0.10) }
        [decimal]$traInstallment = ($InitialTRA - $StubTRA - $AnnualTRAFirst) / 11
        if ($y -eq 1) { $traInstallment = $AnnualTRAFirst }
        [decimal]$tra = Low $remainingTra (Low $traInstallment ((High 0 ($bookTax - $ordinaryShield)) * [decimal]0.85))
        $remainingTra -= $tra
        [decimal]$cashTax = High 0 ($bookTax - $ordinaryShield - $tra / [decimal]0.85)
        [decimal]$minority = $tfs * [decimal]0.018
        [decimal]$pref = 0
        if ($y -eq 1) { $pref = 4 * $PrefQuarters }
        if ($y -eq 2) { $pref = 2 * $PrefQuarters }
        [decimal]$bookNi = $pretax - $bookTax - $minority - $pref
        [decimal]$owner = $bookNi + $da - $capex - $wcChange - $other + $newDebt +
            ($bookTax - $cashTax) - $tra

        $balances.Equipment += $equipAdd - $equipDa
        $balances.Ppe += $ppeAdd - $ppeDa
        $balances.Software += $softwareAdd - $softDa
        $balances.Cac += $cacAdd - $cacDa
        $balances.Residual += $residualAdd - $residualDa
        $balances.Purchased -= $purchaseDa
        $balances.Goodwill += $deal
        $balances.Cash = $opCash
        $balances.OtherWC = $otherWC
        $operating = $NetOtherOperating
        foreach ($amount in $balances.Values) { $operating += $amount }
        $book += $bookNi + ($bookTax - $cashTax) - $tra - $owner
        $debt += $newDebt
        [decimal]$imbalance = $operating - $book - $debt
        if ($imbalance -lt -0.0000001 -or $imbalance -gt 0.0000001) { throw "Operating balance fails for $Id P$y" }
        $factor *= 1 + $Discount
        $pv += $owner / $factor
        $records.Add([pscustomobject]@{
            P=$y; Volume=$volume; GrossPayment=$grossPayment; Network=$network; Pay=$netPayment; Tfs=$tfs
            CoreAcquiring=$coreAcquiring; Gateway=$gateway; Dcc=$dcc
            RefundSpend=$refundSpend; RefundYield=$refundYield; Sites=$sites; Fee=$fee; Sub=$subscription
            Gross=$gross; Net=$net; PayDirect=$paymentDirect; Resellers=$resellers; Processing=$processing
            Disputes=$disputes; PaySupport=$paymentSupport; RefundDirect=$refundDirect
            SubDirect=$subscriptionDirect; Fixed=$fixed; Var=$variable; Integration=$integration; Sbc=$sbc
            Ebitda=$ebitda; Da=$da; Ebit=$ebit; Margin=($ebit / $gross); Int=$interest
            BookTax=$bookTax; CashTax=$cashTax; Tra=$tra; Minority=$minority; Pref=$pref
            NI=$bookNi; Capex=$capex; EquipAdd=$equipAdd; PpeAdd=$ppeAdd; SoftAdd=$softwareAdd
            FadeCapex=$additionalSoftware; WC=$wcChange; Other=$other; Cac=$cacAdd; Residual=$residualAdd
            Deal=$deal; Invest=$netInvestment; Borrow=$newDebt; Owner=$owner; Pv=($owner / $factor)
            Cash=$balances.Cash; OtherWC=$balances.OtherWC; Equipment=$balances.Equipment; Ppe=$balances.Ppe
            Software=$balances.Software; CacBook=$balances.Cac; ResidualBook=$balances.Residual
            Purchased=$balances.Purchased; Goodwill=$balances.Goodwill; NetOther=$NetOtherOperating
            Operating=$operating; Debt=$debt; Book=$book; Check=$imbalance; NolLeft=$remainingNol; TraLeft=$remainingTra
        })
        $previousNet = $net
    }
    $last = $records[9]
    [decimal]$tebit = $last.Ebit * (1 + $Growth)
    [decimal]$tnopat = $tebit * (1 - $Tax)
    [decimal]$tint = $debt * ([decimal]$p.Refi + $CostOfDebtShift)
    [decimal]$tpretax = $tebit - $tint
    [decimal]$tni = $tpretax - (High 0 $tpretax) * $Tax - $last.Minority * (1 + $Growth)
    [decimal]$tinv = $Growth / $return * $tnopat
    [decimal]$tborrow = $fundingShare * $tinv
    [decimal]$towner = $tni - $tinv + $tborrow
    [decimal]$tv = $towner / ($Discount - $Growth)
    [decimal]$terminalPv = $tv / $factor
    # Residual expected TRA cash flows are paired with the 85%-linked statutory savings.
    # Two installments after the forecast only to the extent forecast taxable income permits.
    [decimal]$postTra = Low ($remainingTra / 2) ((High 0 $tpretax) * $Tax * [decimal]0.85)
    [decimal]$tail1 = $postTra / [decimal]0.85 - $postTra
    [decimal]$tailPv = $tail1 / ($factor * (1 + $Discount)) + $tail1 / ($factor * (1 + $Discount) * (1 + $Discount))
    [decimal]$raw = ($pv + $terminalPv + $Excess + $tailPv) / $Shares
    return [pscustomobject]@{
        Id=$Id; Name=$p.Name; Probability=[decimal]$p.Probability; Records=$records
        OpeningOperating=$openingOperating; Value=(High 0 $raw); Raw=$raw; Pv=$pv; TPv=$terminalPv
        TV=$tv; TNet=$last.Net * (1 + $Growth); TGross=$last.Gross * (1 + $Growth)
        TEbit=$tebit; TNopat=$tnopat; TInt=$tint; TNi=$tni; TInv=$tinv; TBorrow=$tborrow
        TOwner=$towner; R=$return; ReinvestRate=$Growth / $return; TailPv=$tailPv
    }
}

function Invoke-Portfolio([decimal]$Discount, [switch]$NoBorrow, [switch]$Hold) {
    $outcomes = foreach ($id in @('A','B','C','D','E')) {
        Invoke-Scenario $id $Discount -NoBorrow:$NoBorrow -Hold:$Hold
    }
    [decimal]$weight = 0
    [decimal]$value = 0
    foreach ($row in $outcomes) {
        $weight += $row.Probability
        $value += $row.Probability * $row.Value
    }
    if ($weight -ne 1) { throw 'Scenario probabilities do not sum to one.' }
    return [pscustomobject]@{ Outcomes=$outcomes; Weighted=$value }
}

$base = Invoke-Portfolio $Rate
'Constants | r {0:P4} | g {1:P4} | shares {2:N6} | L {3:P6} | excess {4:N3} | cash {5:N3} | opening debt {6:N3} | cash stub {7:N3} | invested capital {8:N3}' -f (
    $Rate, $Growth, $Shares, $Leverage, $Excess, $EstimatedCash, $OpeningDebt, $StubFreeCash, $SeptemberInvested)
'Weighted {0:N6}' -f $base.Weighted
foreach ($outcome in $base.Outcomes) {
    'Outcome {0} | Raw {1:N4} | Floor {2:N4}' -f $outcome.Id, $outcome.Raw, $outcome.Value
    if ($outcome.Id -eq 'E') {
        'Estate residual {0:N2}' -f $outcome.Estate
        continue
    }
    'Terminal {0} | R {1:P2} | reinvest {2:P2} | gross {3:N2} | net {4:N2} | EBIT {5:N2} | NOPAT {6:N2} | interest {7:N2} | NI {8:N2} | Invest {9:N2} | Borrow {10:N2} | Owner {11:N2} | TV {12:N2} | PV term {13:N2} | PV flows {14:N2} | PV tail TRA {15:N2} | opening IC {16:N2}' -f (
        $outcome.Id, $outcome.R, $outcome.ReinvestRate, $outcome.TGross, $outcome.TNet, $outcome.TEbit, $outcome.TNopat,
        $outcome.TInt, $outcome.TNi, $outcome.TInv, $outcome.TBorrow, $outcome.TOwner, $outcome.TV,
        $outcome.TPv, $outcome.Pv, $outcome.TailPv, $outcome.OpeningOperating)
    if ($Schedules) {
        $outcome.Records | ConvertTo-Csv -NoTypeInformation | ForEach-Object { $_ }
    }
    if ($Tables) {
        ''
        '| P | Volume $bn | Gross | Network fees | Net payments / TFS / sub | Cash direct costs | Fixed / variable / integration | SBC | D&A | EBIT | EBIT % | Interest | Acct tax / cash tax / TRA | Minority / pref | NI common |'
        '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($row in $outcome.Records) {
            '| {0} | {1:F1} | {2:F0} | {3:F0} | {4:F0}/{5:F0}/{6:F0} | {7:F0} | {8:F0}/{9:F0}/{10:F0} | {11:F0} | {12:F0} | {13:F0} | {14:P1} | {15:F0} | {16:F0}/{17:F0}/{18:F0} | {19:F0}/{20:F0} | {21:F0} |' -f (
                $row.P,$row.Volume,$row.Gross,$row.Network,$row.Pay,$row.Tfs,$row.Sub,
                ($row.PayDirect+$row.RefundDirect+$row.SubDirect),$row.Fixed,$row.Var,$row.Integration,$row.Sbc,
                $row.Da,$row.Ebit,$row.Margin,$row.Int,$row.BookTax,$row.CashTax,$row.Tra,$row.Minority,$row.Pref,$row.NI)
        }
        ''
        '| P | Capex | Other reinvest | WC use | Net invest | Net borrow | Owner CF | Op cash | Other WC | PP&E & generated intangibles | Acquired intangibles & goodwill | Invested capital | Debt | Book capital |'
        '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($row in $outcome.Records) {
            '| {0} | {1:F0} | {2:F0} | {3:F0} | {4:F0} | {5:F0} | {6:F0} | {7:F0} | {8:F0} | {9:F0} | {10:F0} | {11:F0} | {12:F0} | {13:F0} |' -f (
                $row.P,$row.Capex,$row.Other,$row.WC,$row.Invest,$row.Borrow,$row.Owner,$row.Cash,$row.OtherWC,
                ($row.Equipment+$row.Ppe+$row.Software+$row.CacBook+$row.ResidualBook),
                ($row.Purchased+$row.Goodwill),$row.Operating,$row.Debt,$row.Book)
        }
        ''
        'Cost and capital checks {0} | P1/P5/P10 net yield bps {1:F2}/{2:F2}/{3:F2} | P10 capex split {4:F1}/{5:F1}/{6:F1} | P10 added software budget {7:F1} | P10 gross growth {8:P2}' -f (
            $outcome.Id, (10*$outcome.Records[0].Pay/$outcome.Records[0].Volume),
            (10*$outcome.Records[4].Pay/$outcome.Records[4].Volume),
            (10*$outcome.Records[9].Pay/$outcome.Records[9].Volume),
            $outcome.Records[9].EquipAdd,$outcome.Records[9].PpeAdd,$outcome.Records[9].SoftAdd,
            $outcome.Records[9].FadeCapex,($outcome.Records[9].Gross/$outcome.Records[8].Gross-1))
    }
}

if (!$Rank -and !$InputKey) {
    $minus = Invoke-Portfolio ($Rate - [decimal]0.01)
    $plus = Invoke-Portfolio ($Rate + [decimal]0.01)
    $no = Invoke-Portfolio $Rate -NoBorrow
    $hold = Invoke-Portfolio $Rate -Hold
    for ($i = 0; $i -lt 5; $i++) {
        'Sensitivity {0} | {1:N4} | {2:N4} | {3:N4} | {4:N4}' -f $base.Outcomes[$i].Id,
            $minus.Outcomes[$i].Value, $plus.Outcomes[$i].Value, $no.Outcomes[$i].Value, $hold.Outcomes[$i].Value
    }
    'Weighted sensitivities | {0:N4} | {1:N4} | {2:N4} | {3:N4}' -f $minus.Weighted, $plus.Weighted, $no.Weighted, $hold.Weighted
}

if ($Rank) {
    $ranked = foreach ($bound in $Ranges) {
        $original = Get-Variable -Name $bound.Name -ValueOnly
        Set-Variable -Name $bound.Name -Value ([decimal]$bound.Low)
        if ($bound.Name -eq 'PreferredConversion') { $Shares = $BasicShares + $OutstandingAwards + $PreferredShares * $PreferredConversion }
        if ($bound.Name -eq 'MinimumCash') {
            $Excess = $EstimatedCash - $RestrictedCommitment - $MinimumCash
            $OpeningCash = $MinimumCash
            $Leverage = $SeptemberCarryingDebt / ($SeptemberCarryingDebt + $SeptemberEquityIncludingMinorities +
                $InitialTRA - ($SeptemberCash - $MinimumCash))
        }
        $lowResult = Invoke-Portfolio $Rate
        Set-Variable -Name $bound.Name -Value ([decimal]$bound.High)
        if ($bound.Name -eq 'PreferredConversion') { $Shares = $BasicShares + $OutstandingAwards + $PreferredShares * $PreferredConversion }
        if ($bound.Name -eq 'MinimumCash') {
            $Excess = $EstimatedCash - $RestrictedCommitment - $MinimumCash
            $OpeningCash = $MinimumCash
            $Leverage = $SeptemberCarryingDebt / ($SeptemberCarryingDebt + $SeptemberEquityIncludingMinorities +
                $InitialTRA - ($SeptemberCash - $MinimumCash))
        }
        $highResult = Invoke-Portfolio $Rate
        Set-Variable -Name $bound.Name -Value $original
        if ($bound.Name -eq 'PreferredConversion') { $Shares = $BasicShares + $OutstandingAwards + $PreferredShares * $PreferredConversion }
        if ($bound.Name -eq 'MinimumCash') {
            $Excess = $EstimatedCash - $RestrictedCommitment - $MinimumCash
            $OpeningCash = $MinimumCash
            $Leverage = $SeptemberCarryingDebt / $SeptemberInvested
        }
        [decimal]$swing = $highResult.Weighted - $lowResult.Weighted
        if ($swing -lt 0) { $swing = -$swing }
        [pscustomobject]@{ Key=$bound.Name; Low=$bound.Low; High=$bound.High; LowValue=$lowResult.Weighted; HighValue=$highResult.Weighted; Swing=$swing }
    }
    foreach ($row in ($ranked | Sort-Object Swing -Descending)) {
        '{0} | {1} to {2} | {3:N4} | {4:N4} | Swing {5:N4}' -f $row.Key, $row.Low, $row.High, $row.LowValue, $row.HighValue, $row.Swing
    }
}
