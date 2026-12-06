param(
    [switch]$Export,
    [switch]$RangesOnly,
    [hashtable]$Overrides = @{}
)

$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
$BaseRate = $Treasury + $EquityPremium

function Get-Minimum([decimal]$First, [decimal]$Second) {
    [math]::Min($First, $Second)
}

function Get-Maximum([decimal]$First, [decimal]$Second) {
    [math]::Max($First, $Second)
}

function Get-Inputs([hashtable]$Changes) {
    $configured = $Inputs.Clone()
    foreach ($key in $Changes.Keys) {
        if (-not $configured.ContainsKey($key)) { throw "Unknown input: $key" }
        $configured[$key] = [decimal]$Changes[$key]
    }
    $configured
}

function Get-OpeningBalance([hashtable]$Assumptions) {
    $prepaid = $Hist.Prepaid - $Hist.InvestmentReceivable
    $otherCurrent = $Hist.OtherAccrued - $Hist.AccruedInterest - $Hist.Settlement - $Hist.Separation - $Hist.BuybackPayable - [decimal]2.485 - $Hist.ShortOperatingLease
    $otherAssets = $Hist.OtherAssets - $Hist.LongAr - $Hist.CommissionAsset
    $otherLiabilities = $Hist.OtherLiabilities - $Hist.Marketable - [decimal]0.492 - ($Hist.DeferredRevenue - [decimal]222.074) - $Hist.UncertainTax
    $deferredTaxes = $Hist.DeferredTaxAsset - $Hist.SettlementTaxAsset - $Hist.TaxCarryDta
    $receivables = $Hist.Billed + $Hist.Unbilled - $Hist.Allowance
    $leaseNet = $Hist.OperatingLeaseAsset - $Hist.LongOperatingLease - $Hist.ShortOperatingLease
    $workingCapital = $Assumptions.MinCash + $receivables + $prepaid - $Hist.Payables - $Hist.Compensation - $otherCurrent - $Hist.DeferredRevenue
    $fixedOther = $Hist.Goodwill + $otherAssets + $deferredTaxes - $otherLiabilities
    $investedCapital = $workingCapital + $Hist.NetPpe + $Hist.CommissionAsset + $leaseNet + $fixedOther
    $financialClaims = $Hist.Settlement - $Hist.SettlementTaxAsset + $Hist.Separation * (1 - $Assumptions.Tax) + $Hist.BuybackPayable + $Hist.AccruedInterest + $Hist.UncertainTax
    $excess = $Hist.Cash - $Assumptions.MinCash + $Assumptions.StubCash + $Hist.InvestmentReceivable - $financialClaims

    [pscustomobject]@{
        InvestedCapital=$investedCapital; BookL=($Hist.BookDebt + $Hist.FinanceLease) / $investedCapital
        WorkingCapital=$workingCapital; FixedOther=$fixedOther; LeaseNet=$leaseNet; Excess=$excess; Claims=$financialClaims
        OtherAssets=$otherAssets; OtherLiabilities=$otherLiabilities; DeferredTaxes=$deferredTaxes
    }
}

function Get-DistressValue([decimal]$Rate, [decimal]$Excess) {
    $enterpriseRecovery = $Distress.AnnualUnleveredCash / ($Rate - $Distress.LongGrowth)
    $unfloored = ($enterpriseRecovery + $Distress.RecoverableExtra + $Excess - $Distress.WindDown - $Hist.FaceDebt - $Hist.FinanceLease) / ((1 + $Rate) * (1 + $Rate)) / $Shares
    [pscustomobject]@{ Id='E'; Value=(Get-Maximum 0 $unfloored); Unfloored=$unfloored; EnterpriseRecovery=$enterpriseRecovery; Rows=@() }
}

function Invoke-Scenario([string]$Id, [hashtable]$Assumptions, [decimal]$Rate, [string]$Mode) {
    $opening = Get-OpeningBalance $Assumptions
    if ($Id -eq 'E') { return Get-DistressValue $Rate $opening.Excess }

    $case = $Cases[$Id]
    $horizon = $case.Years
    $debt = $Hist.FaceDebt + $Hist.FinanceLease
    $leaseDebt = $Hist.FinanceLease
    $equity = $opening.InvestedCapital - $debt
    $workingCapital = $opening.WorkingCapital
    $property = $Hist.NetPpe
    $commissions = $Hist.CommissionAsset
    $openingCommissionBalance = $commissions
    $commissionVintages = [System.Collections.Generic.List[decimal]]::new()
    $leaseNet = $opening.LeaseNet
    $platform = $Hist.PlatformArr
    $legacy = $Hist.LegacyArr
    $otherOrig = [decimal]330
    $account = $Hist.Scores - $Hist.Mortgage - $Hist.Consumer - $otherOrig
    $consumer = $Hist.Consumer
    $newOriginations = [decimal]1
    $oldAccountVolume = [decimal]1
    $lastRevenue = $Hist.Revenue
    $inflation = [decimal]1
    $creditRemaining = [decimal]2
    $annualDiscountFactor = [decimal]1 / (1 + $Rate)
    $factor = [decimal]1
    $pv = [decimal]0
    $rows = [System.Collections.Generic.List[object]]::new()

    for ($period = 1; $period -le $horizon; $period++) {
        $index = $period - 1
        $fadeDelta = Get-Minimum 1 ([decimal]$period / 5)
        $creditShock = [decimal]1
        if ($period -eq 7 -or $period -eq 8 -or $period -eq 15 -or $period -eq 16) { $creditShock = [decimal]0.94 }
        $opportunities = $Market[$index]
        if ($period -ge 4) { $opportunities *= $Assumptions.MortgageRecovery }
        $paidShare = Get-Maximum 0.05 (Get-Minimum 0.98 ($case.MortgageShare[$index] + $Assumptions.MortgageAttach * $fadeDelta))
        $yield = $case.Price[$index] * (1 + ($Assumptions.MortgagePrice - 1) * $fadeDelta)
        $helocOpportunities = $opportunities * $HelocOpportunityWeight
        $firstOpportunities = $opportunities - $helocOpportunities
        $helocPaid = $helocOpportunities * $paidShare * $HelocAttachRelative
        $firstPaid = $opportunities * $paidShare - $helocPaid
        $paidPulls = $firstPaid + $helocPaid
        $heloc = $helocPaid * $yield * $HelocPriceRelative
        $firstYield = ($paidPulls * $yield - $heloc) / $firstPaid
        $firstLien = $firstPaid * $firstYield
        $mortgage = $firstLien + $heloc
        $fundedFirstLien = $firstOpportunities * $FirstLienFundedRate / $SlotsPerApplication
        $newOriginations *= $OrigVolume[$index]
        $oldAccountVolume *= $AccountVolume[$index]
        $lateYield = 1 - [decimal]0.012 * (Get-Maximum 0 ($period - 9))
        $otherOrig *= $OrigVolume[$index] * (1 + $case.OrigYield * $lateYield + $Assumptions.OtherYield)
        $account *= $AccountVolume[$index] * (1 + $case.AcctYield * $lateYield + $Assumptions.OtherYield)
        $consumer *= 1 + $case.ConsumerGrowth - [decimal]0.0011 * (Get-Maximum 0 ($period - 8))
        $otherB2B = ($otherOrig + $account) * $creditShock

        $openingPlatform = $platform
        $openingLegacy = $legacy
        $migration = $openingLegacy * $LegacyMigration[$index]
        $expansion = $BaseExpansion[$index]
        $newArr = $BaseNewArr[$index]
        if ($case.SwBreakout) {
            $expansion = $BreakoutExpansion[$index]
            $newArr = $BreakoutNewArr[$index]
        }
        $newArr *= $Assumptions.SoftwareWins * $case.SoftwareScale
        $platformExpansion = $openingPlatform * $expansion * $case.SoftwareScale * $creditShock
        $platformChurnCash = $openingPlatform * $PlatformChurn
        $legacyChurnCash = $openingLegacy * $LegacyChurn[$index]
        $platform = $openingPlatform + $migration + $platformExpansion - $platformChurnCash + $newArr
        $legacy = $openingLegacy - $migration - $legacyChurnCash + $openingLegacy * [decimal]0.027
        $avgPlatform = ($openingPlatform + $platform) / 2
        $avgLegacy = ($openingLegacy + $legacy) / 2
        $saas = ($avgPlatform * [decimal]0.89 + $avgLegacy * [decimal]0.24) * [decimal]0.933
        $maintenance = ($avgPlatform * [decimal]0.11 + $avgLegacy * [decimal]0.76) * [decimal]0.933
        $license = $openingLegacy * [decimal]0.16 + $newArr * [decimal]0.08
        $services = [decimal]55 - [decimal]2.2 * (Get-Minimum 9 ($period - 1)) + [decimal]0.14 * $newArr
        $software = $saas + $maintenance + $license + $services

        $fy27Mortgage = $mortgage
        $fy27Other = $otherB2B
        $fy27Consumer = $consumer
        $fy27Software = $software
        $recognizedConsumer = $consumer
        $recognizedOrig = $otherOrig * $creditShock
        $recognizedAccounts = $account * $creditShock
        if ($period -eq 1) {
            $mortgage += $StubFraction * ([decimal]$case.Fy28Q1[0] * (1 + ([decimal]0.4 * ($Assumptions.MortgagePrice - 1))) - $Fy27Q1[0])
            $heloc *= $mortgage / ($firstLien + $heloc)
            $firstLien = $mortgage - $heloc
            $stubOther = $StubFraction * ([decimal]$case.Fy28Q1[1] - $Fy27Q1[1])
            $otherB2B += $stubOther
            $recognizedOrig += $stubOther * [decimal]0.7
            $recognizedAccounts += $stubOther * [decimal]0.3
            $recognizedConsumer += $StubFraction * ([decimal]$case.Fy28Q1[2] - $Fy27Q1[2])
            $stubSoftware = $StubFraction * ([decimal]$case.Fy28Q1[3] - $Fy27Q1[3]) * $Assumptions.SoftwareWins
            $saas += $stubSoftware * [decimal]0.70
            $maintenance += $stubSoftware * [decimal]0.20
            $license += $stubSoftware * [decimal]0.07
            $services += $stubSoftware * [decimal]0.03
            $software += $stubSoftware
        }
        $scores = $mortgage + $otherB2B + $recognizedConsumer
        $revenue = $scores + $software
        $inflation *= [decimal]1.025

        $mortgageCost = [decimal]24 * $paidPulls / [decimal]111 * $inflation + [decimal]0.013 * $mortgage
        $otherScoresCost = [decimal]34 * ([decimal]0.65 * $newOriginations + [decimal]0.35 * $oldAccountVolume) * $inflation
        $scoresFixed = [decimal]94 * $inflation + [decimal]0.014 * ($scores - $Hist.Scores)
        if ($Id -eq 'C') { $scoresFixed -= (Get-Minimum 19 ([decimal]3.2 * ($period - 1))) }
        $scoresCost = $mortgageCost + $otherScoresCost + $scoresFixed

        $hostingCoefficient = [decimal]0.198 * (Get-Maximum 0.81 (1 - [decimal]0.012 * ($period - 1)))
        $hosting = $saas * $hostingCoefficient * $Assumptions.SoftwareHosting
        $servicesCost = $services * [decimal]1.073
        $support = [decimal]68 * ([decimal]0.52 * $inflation + [decimal]0.48 * ($maintenance + $license) / [decimal]302.429)
        $engineering = [decimal]178 * ([decimal]0.32 * $inflation + [decimal]0.68 * $software / $Hist.Software)
        $capexRate = [decimal]0.0385
        if ($case.SwBreakout) { $capexRate += [decimal]0.0060 }
        $capex = ([decimal]3 * $inflation + $software * $capexRate) * $Assumptions.CapexIntensity
        $da = [decimal]0.18 * $property + [decimal]0.12 * $capex
        $commissionAdds = ([decimal]0.15 * $newArr + [decimal]2.5 * $inflation)
        $openingCommissionAmort = Get-Minimum $openingCommissionBalance ([decimal]10.8)
        $openingCommissionBalance -= $openingCommissionAmort
        $commissionAmort = $openingCommissionAmort
        for ($vintage = [math]::Max(0, $index - 10); $vintage -lt $index; $vintage++) {
            $commissionAmort += $commissionVintages[$vintage] / 10
        }
        $commissionVintages.Add($commissionAdds)
        $newCommissions = $commissions + $commissionAdds - $commissionAmort
        $newLeaseNet = $opening.LeaseNet * $software / $Hist.Software
        $otherReinvest = $newCommissions - $commissions + $newLeaseNet - $leaseNet

        $selling = [decimal]196.23 * ([decimal]0.21 * $inflation + [decimal]0.79 * $software / $Hist.Software) + $commissionAmort
        $softwareCost = $hosting + $servicesCost + $support + $engineering + $selling
        $corporate = ([decimal]181 * $inflation + [decimal]0.042 * ($revenue - $Hist.Revenue)) * $Assumptions.CorporateIntensity
        $sbc = $Hist.Sbc * ([decimal]0.28 * $inflation + [decimal]0.44 * $software / $Hist.Software + [decimal]0.28 * $scores / $Hist.Scores) * $Assumptions.SbcIntensity
        $ebit = $revenue - $scoresCost - $softwareCost - $corporate - $sbc

        $minCash = $Assumptions.MinCash * ([decimal]0.5 * $inflation + [decimal]0.5 * $revenue / $Hist.Revenue)
        $billed = $scores * ([decimal]0.18 + $Assumptions.BilledDays / 365) + $software * [decimal]0.112
        $unbilled = $legacy * [decimal]0.45 + $software * [decimal]0.07
        $netAr = ($billed + $unbilled) * [decimal]0.98857
        $prepaid = $revenue * [decimal]0.01705
        $payables = $revenue * [decimal]0.01368
        $accruedPay = ($scoresCost + $softwareCost + $corporate + $sbc) * [decimal]0.104
        $otherAccrued = $revenue * [decimal]0.00922
        $deferred = ($saas + $maintenance) * [decimal]0.24 + $scores * [decimal]0.03
        $newWc = $minCash + $netAr + $prepaid - $payables - $accruedPay - $otherAccrued - $deferred
        if ($Mode -eq 'Freeze' -and $period -gt $case.Freeze) {
            $frozen = $rows[$case.Freeze - 1]
            $ebit = $revenue * $frozen.Ebit / $frozen.Revenue
            $capex = $revenue * $frozen.Capex / $frozen.Revenue
            $da = $revenue * $frozen.Da / $frozen.Revenue
            $newWc = $revenue * $frozen.Wc / $frozen.Revenue
        }

        $cashTaxBenefit = Get-Minimum $creditRemaining ([decimal]0.5)
        $creditRemaining -= $cashTaxBenefit
        $fixedDebt = [decimal]0
        $fixedInterest = [decimal]0
        if ($period -le 2) { $fixedDebt += 900; $fixedInterest += 36 }
        if ($period -le 7) { $fixedDebt += 1500; $fixedInterest += 90 }
        if ($period -le 8) { $fixedDebt += 1000; $fixedInterest += [decimal]62.5 }
        $refinancingRate = $NormalDebtRate[$index] + $Assumptions.RefiSpread
        if ($period -gt 1) { $refinancingRate += $case.RiskSpread }
        $variableDebt = Get-Maximum 0 ($debt - $fixedDebt - $leaseDebt)
        $interest = $fixedInterest + $variableDebt * $refinancingRate + $leaseDebt * [decimal]0.0525
        $pretax = $ebit - $interest
        $tax = (Get-Maximum 0 ($pretax * $Assumptions.Tax)) - $cashTaxBenefit
        $netIncome = $pretax - $tax
        $nopat = $ebit * (1 - $Assumptions.Tax)
        $wcInvestment = $newWc - $workingCapital
        $netInvestment = $capex - $da + $wcInvestment + $otherReinvest
        $preBorrow = $netIncome - $netInvestment
        $adjustedEbitda = $ebit + $da + $sbc

        $netBorrow = [decimal]0
        if ($period -le 2) {
            $netBorrow = -$case.PayDown[$index]
        } else {
            $normalEbitda = ($adjustedEbitda + $rows[$index - 1].Ebitda + $rows[$index - 2].Ebitda) / 3
            $target = $case.DebtTarget * $normalEbitda + $minCash
            $covenantCap = [decimal]3.15 * $adjustedEbitda + $minCash
            $headroom = Get-Minimum ($target - $debt) ($covenantCap - $debt)
            if ($headroom -lt 0) {
                $netBorrow = -(Get-Minimum (-$headroom) (Get-Maximum 0 ([decimal]0.45 * $preBorrow)))
                # Unmatured fixed-rate notes stay outstanding until scheduled refinancing.
                $remainingFixed = [decimal]0
                if ($period -lt 7) { $remainingFixed += 1500 }
                if ($period -lt 8) { $remainingFixed += 1000 }
                $netBorrow = Get-Maximum $netBorrow ($remainingFixed - $debt)
            } elseif ($Mode -ne 'NoBorrow') {
                $netBorrow = Get-Minimum $headroom (Get-Minimum ($debt * [decimal]0.07) (Get-Maximum 0 ($opening.BookL * $netInvestment)))
            }
        }
        if ($period -eq 1) { $leaseDebt -= [decimal]2.485 }
        if ($period -eq 2) { $leaseDebt = [decimal]0 }
        $owner = $preBorrow + $netBorrow
        $debtClose = $debt + $netBorrow
        $property += $capex - $da
        $equity += $netIncome - $owner
        $investedCapital = $newWc + $property + $newCommissions + $opening.FixedOther + $newLeaseNet
        $balanceResidual = $investedCapital - $debtClose - $equity
        if ([math]::Abs([decimal]$balanceResidual) -gt [decimal]0.00000001) { throw "Balance sheet does not balance in $Id period $period" }
        $factor *= $annualDiscountFactor
        $present = $factor * $owner
        $pv += $present

        $rows.Add([pscustomobject]@{
            Id=$Id; P=$period; End=$ValuationDate.AddYears($period).ToString('yyyy-MM-dd')
            Slots=$opportunities; Share=$paidShare; Yield=$yield; Mortgage=$mortgage; Origination=$recognizedOrig; Accounts=$recognizedAccounts; B2B=$otherB2B; B2C=$recognizedConsumer
            FirstLien=$firstLien; Heloc=$heloc; FirstPaid=$firstPaid; HelocPaid=$helocPaid; FirstYield=$firstYield; FundedFirstLien=$fundedFirstLien
            MortgageRevenuePerFundedLoan=$firstLien/$fundedFirstLien
            ConsumerDirect=$recognizedConsumer*$ConsumerDirectPortion; ConsumerRoyalties=$recognizedConsumer*(1-$ConsumerDirectPortion)
            Saas=$saas; Maintenance=$maintenance; License=$license; Services=$services; Software=$software; Scores=$scores; Revenue=$revenue; Growth=$revenue/$lastRevenue-1
            Platform=$platform; Legacy=$legacy; Migration=$migration; Expansion=$platformExpansion; PlatformChurn=$platformChurnCash; LegacyChurn=$legacyChurnCash; NewArr=$newArr
            MortgageCost=$mortgageCost; OtherScoresCost=$otherScoresCost; ScoresFixed=$scoresFixed; ScoresCost=$scoresCost
            Hosting=$hosting; ServicesCost=$servicesCost; Support=$support; Engineering=$engineering; Sales=$selling; SoftwareCost=$softwareCost
            Corporate=$corporate; SBC=$sbc; EBIT=$ebit; Margin=$ebit/$revenue; Interest=$interest; Tax=$tax; NetIncome=$netIncome; NOPAT=$nopat; Ebitda=$adjustedEbitda
            Da=$da; Capex=$capex; DeltaWC=$wcInvestment; OtherReinvest=$otherReinvest; NetInvestment=$netInvestment; NetBorrow=$netBorrow; Owner=$owner; PV=$present
            MinCash=$minCash; Billed=$billed; Unbilled=$unbilled; NetAr=$netAr; Prepaid=$prepaid; Payables=$payables; AccruedPay=$accruedPay; OtherAccrued=$otherAccrued; Deferred=$deferred
            WC=$newWc; PPE=$property; Commissions=$newCommissions; CommissionAdds=$commissionAdds; CommissionAmort=$commissionAmort; LeaseNet=$newLeaseNet
            FixedOther=$opening.FixedOther; InvestedCapital=$investedCapital; DebtOpen=$debt; Debt=$debtClose; Equity=$equity; Residual=$balanceResidual; Leverage=($debtClose-$minCash)/$adjustedEbitda
            FY27Mortgage=$fy27Mortgage; FY27Other=$fy27Other; FY27Consumer=$fy27Consumer; FY27Software=$fy27Software
        })
        $debt = $debtClose
        $lastRevenue = $revenue
        $workingCapital = $newWc
        $commissions = $newCommissions
        $leaseNet = $newLeaseNet
    }

    $growth = $Assumptions.Growth
    $last = $rows[$horizon - 1]
    $return = $Rate
    if ($case.Return -gt 0) { $return = Get-Maximum $Rate ($case.Return + $Assumptions.ReturnPremium) }
    $nextRevenue = $last.Revenue * (1 + $growth)
    $nextEbit = $last.Ebit * (1 + $growth)
    $nextInterest = $debt * ($NormalDebtRate[$horizon - 1] + $case.RiskSpread + $Assumptions.RefiSpread)
    $terminalNopat = $nextEbit * (1 - $Assumptions.Tax)
    $terminalNi = ($nextEbit - $nextInterest) * (1 - $Assumptions.Tax)
    $terminalReinvest = $terminalNopat * ($growth / $return)
    $terminalDa = $last.Da * (1 + $growth)
    $terminalCapex = $last.Capex * (1 + $growth)
    $terminalWcInvestment = $last.Wc * $growth
    $terminalOtherInvestment = $terminalReinvest - ($terminalCapex - $terminalDa + $terminalWcInvestment)
    $terminalBorrow = [decimal]0
    if ($Mode -ne 'NoBorrow') {
        # Stable leverage permits debt to grow with earnings, capped by the instructed book financing formula.
        $terminalBorrow = Get-Minimum ($opening.BookL * $terminalReinvest) ($debt * $growth)
    }
    $terminalCash = $terminalNi - $terminalReinvest + $terminalBorrow
    $terminalPv = $terminalCash / ($Rate - $growth) * $factor
    $unfloored = ($pv + $terminalPv + $opening.Excess) / $Shares
    [pscustomobject]@{
        Id=$Id; Value=(Get-Maximum 0 $unfloored); Unfloored=$unfloored; P=$case.P; Rows=$rows; N=$horizon
        ExplicitPV=$pv; TerminalPV=$terminalPv; Excess=$opening.Excess; RevenueNext=$nextRevenue; EbitNext=$nextEbit; NOPATNext=$terminalNopat
        InterestNext=$nextInterest; NetIncomeNext=$terminalNi; Return=$return; ReinvestRate=$growth/$return; TerminalReinvestment=$terminalReinvest
        TerminalBorrow=$terminalBorrow; OwnerNext=$terminalCash; TerminalDebtShare=$terminalBorrow/$terminalReinvest
        TerminalDa=$terminalDa; TerminalCapex=$terminalCapex; TerminalWcInvestment=$terminalWcInvestment; TerminalOtherInvestment=$terminalOtherInvestment
    }
}

function Get-WeightedValue([hashtable]$Assumptions, [decimal]$Rate, [string]$Mode) {
    $weighted = [decimal]0
    foreach ($key in $Cases.Keys) {
        $value = Invoke-Scenario $key $Assumptions $Rate $Mode
        $weighted += $value.Value * $Cases[$key].P
    }
    $weighted
}

$checkDiscount = [decimal]100 / ([decimal]1.1 * [decimal]1.1)
if (([decimal]0.1 + [decimal]0.2) -ne [decimal]0.3 -or [decimal]::Round($checkDiscount, 6) -ne [decimal]82.644628) { throw 'Decimal and discount-factor check failed.' }
$sum = [decimal]0
foreach ($key in $Cases.Keys) { $sum += $Cases[$key].P }
if ($sum -ne 1) { throw 'Probabilities do not sum to one.' }
Write-Host ('Decimal checks: 0.1+0.2=0.3; PV of 100 in year 2 at 10% = {0:N6}.' -f $checkDiscount)
$configured = Get-Inputs $Overrides
if ($configured.Growth -ge $BaseRate - [decimal]0.01) { throw 'Terminal growth must be below the lowest discount rate.' }
$opening = Get-OpeningBalance $configured
Write-Host ('r={0:P4}; g={1:P4}; excess={2:N3}; L={3:P4}; invested capital={4:N3}; book debt+finance lease={5:N3}.' -f $BaseRate,$configured.Growth,$opening.Excess,$opening.BookL,$opening.InvestedCapital,($Hist.BookDebt+$Hist.FinanceLease))

$ranked = foreach ($entry in $Ranges.GetEnumerator()) {
    $lower = $configured.Clone(); $lower[$entry.Key] = $entry.Value[0]
    $higher = $configured.Clone(); $higher[$entry.Key] = $entry.Value[1]
    $lowValue = Get-WeightedValue $lower $BaseRate 'Base'
    $highValue = Get-WeightedValue $higher $BaseRate 'Base'
    [pscustomobject]@{ Assumption=$entry.Key; Low=$entry.Value[0]; High=$entry.Value[1]; AtLow=$lowValue; AtHigh=$highValue; Move=[math]::Abs([decimal]($highValue-$lowValue)) }
}
$ranked = $ranked | Sort-Object Move -Descending
$ranked | Format-Table -AutoSize
if ($Export) { $ranked | Export-Csv (Join-Path $PSScriptRoot '02-model-evidence-ranges.csv') -NoTypeInformation }
if ($RangesOnly) { return }

$values = foreach ($key in $Cases.Keys) {
    $base = Invoke-Scenario $key $configured $BaseRate 'Base'
    $minus = Invoke-Scenario $key $configured ($BaseRate - [decimal]0.01) 'Base'
    $plus = Invoke-Scenario $key $configured ($BaseRate + [decimal]0.01) 'Base'
    $noBorrow = Invoke-Scenario $key $configured $BaseRate 'NoBorrow'
    $freeze = Invoke-Scenario $key $configured $BaseRate 'Freeze'
    if ($Export -and $base.Rows.Count -gt 0) { $base.Rows | Export-Csv (Join-Path $PSScriptRoot "02-model-schedule-$key.csv") -NoTypeInformation }
    [pscustomobject]@{
        Id=$key; Name=$Cases[$key].Name; Probability=$Cases[$key].P; Value=$base.Value; Unfloored=$base.Unfloored
        Minus100=$minus.Value; Plus100=$plus.Value; NoBorrow=$noBorrow.Value; Freeze=$freeze.Value
        ExplicitPV=$base.ExplicitPV; TerminalPV=$base.TerminalPV; N=$base.N; Return=$base.Return; ReinvestRate=$base.ReinvestRate
        RevenueNext=$base.RevenueNext; EbitNext=$base.EbitNext; NOPATNext=$base.NOPATNext; InterestNext=$base.InterestNext; NetIncomeNext=$base.NetIncomeNext
        TerminalInvestment=$base.TerminalReinvestment; TerminalBorrow=$base.TerminalBorrow; OwnerNext=$base.OwnerNext; TerminalDebtShare=$base.TerminalDebtShare
        TerminalDa=$base.TerminalDa; TerminalCapex=$base.TerminalCapex; TerminalWcInvestment=$base.TerminalWcInvestment; TerminalOtherInvestment=$base.TerminalOtherInvestment
        EnterpriseRecovery=$base.EnterpriseRecovery
    }
}
$values | Select-Object Id,Probability,Value,Unfloored,Minus100,Plus100,NoBorrow,Freeze,ExplicitPV,TerminalPV | Format-Table -AutoSize
if ($Export) { $values | Export-Csv (Join-Path $PSScriptRoot '02-model-values.csv') -NoTypeInformation }
$weight = [decimal]0
foreach ($value in $values) { $weight += $value.Probability * $value.Value }
Write-Host ('Weighted value per share: ${0:N2}' -f $weight)
