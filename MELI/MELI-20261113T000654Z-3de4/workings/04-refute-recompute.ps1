Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Refute-stage independent recomputation of the MELI model.
# Monetary amounts are USD millions except per-share amounts. Rates are decimals.
# The prior workbook supplies the disclosed outcome-driver arrays; every schedule formula,
# bridge, balance-sheet check, discount factor and valuation is reimplemented below.

function D([object]$x) { return [decimal]$x }
function AbsD([decimal]$x) { if ($x -lt 0) { return -$x }; return $x }
function DF([decimal]$rate, [int]$period) {
    [decimal]$factor = 1
    if ($period -gt 0) { 1..$period | ForEach-Object { $factor *= (1 + $rate) } }
    return $factor
}
function P([decimal]$x) { return ('{0:N4}%' -f ($x * 100)) }

# Known-value decimal test.
[decimal]$known = (D 100) + (D 25) - (D 10)
if ($known -ne (D 115)) { throw 'Decimal arithmetic check failed.' }

# Filing inputs independently rechecked here.
$ttmInputs = [ordered]@{
    Revenue = @((D 28893),(D 29764),(D 20134))
    NetIncome = @((D 1997),(D 1331),(D 1438))
    DA = @((D 818),(D 844),(D 580))
    Capex = @((D 1327),(D 1215),(D 900))
    CoreWC = @((D 602),(D 1472),(D 550))
    LoanInvestment = @((D 6659),(D 6212),(D 4586))
    NetBorrowing = @((D 2962),(D 3860),(D 1563))
}
$ttmAudit = [ordered]@{}
foreach ($line in $ttmInputs.Keys) {
    $v = $ttmInputs[$line]
    $ttmAudit[$line] = $v[0] + $v[1] - $v[2]
}
$ttmOwnerCash = $ttmAudit.NetIncome + $ttmAudit.DA - $ttmAudit.Capex - $ttmAudit.CoreWC - $ttmAudit.LoanInvestment + $ttmAudit.NetBorrowing

# Net loan assets, rather than the cash-flow line, are the policy-consistent reinvestment
# measure because expected credit losses are already charged in net income. The TTM balance
# change is September 2026 less September 2025.
[decimal]$netLoansSep2026 = D 13040
[decimal]$netLoansSep2025 = (D 7810) + (D 382)
[decimal]$ttmNetLoanAssetInvestment = $netLoansSep2026 - $netLoansSep2025
[decimal]$loanAssetConversion = $ttmNetLoanAssetInvestment / $ttmAudit.LoanInvestment
[decimal]$correctedTtmOwnerCash = $ttmAudit.NetIncome + $ttmAudit.DA - $ttmAudit.Capex - $ttmAudit.CoreWC - $ttmNetLoanAssetInvestment + $ttmAudit.NetBorrowing

$historicalOwnerCashInputs = @(
    [pscustomobject]@{Year='2021'; NI=D 83; DA=D 204; Capex=D 630; CoreWC=D 1118; NetLoansOpen=D '401.655'; NetLoansClose=D '1260.070'; NetBorrow=D 2480},
    [pscustomobject]@{Year='2022'; NI=D 482; DA=D 403; Capex=D 455; CoreWC=D 761; NetLoansOpen=D '1260.070'; NetLoansClose=D 1736; NetBorrow=D 1084},
    [pscustomobject]@{Year='2023'; NI=D 987; DA=D 524; Capex=D 509; CoreWC=D 232; NetLoansOpen=D 1736; NetLoansClose=D 2694; NetBorrow=D 122},
    [pscustomobject]@{Year='2024'; NI=D 1911; DA=D 617; Capex=D 860; CoreWC=D 1438; NetLoansOpen=D 2694; NetLoansClose=D 4895; NetBorrow=D 2011},
    [pscustomobject]@{Year='2025'; NI=D 1997; DA=D 818; Capex=D 1327; CoreWC=D 602; NetLoansOpen=D 4895; NetLoansClose=D 9365; NetBorrow=D 2962},
    [pscustomobject]@{Year='TTM'; NI=D 1890; DA=D 1082; Capex=D 1642; CoreWC=D 1524; NetLoansOpen=D 8192; NetLoansClose=D 13040; NetBorrow=D 5259}
)
$historicalOwnerCash = @()
foreach ($h in $historicalOwnerCashInputs) {
    [decimal]$loanIncrease = $h.NetLoansClose - $h.NetLoansOpen
    [decimal]$ownerCash = $h.NI + $h.DA - $h.Capex - $h.CoreWC - $loanIncrease + $h.NetBorrow
    $historicalOwnerCash += [pscustomobject]@{Year=$h.Year; NetLoanInvestment=$loanIncrease; OwnerCash=$ownerCash}
}

# Load only the prior model's stated constants and outcome-driver arrays. Output is suppressed.
. "$PSScriptRoot\03-model-dcf.ps1" | Out-Null

# Refute correction input: operating leases are retained in L/invested capital, as the policy
# permits, but are excluded from the below-operating-income interest base. Their single lease
# cost is already in operating expenses. Finance leases remain in financial debt.
[decimal]$openingOperatingLeaseLiability = D 2964
[decimal]$openingInterestBearingCorporateDebt = $corporateDebt - $openingOperatingLeaseLiability
[decimal]$interestBearingShare = $openingInterestBearingCorporateDebt / $corporateDebt
if ($openingInterestBearingCorporateDebt -ne (D 5907)) { throw 'Interest-bearing debt check failed.' }

function Period1-Audit([System.Collections.IDictionary]$a) {
    [decimal]$q426 = $latestQuarterRevenue * (1 + $a.QuarterSequential[0])
    [decimal]$q127 = $q426 * (1 + $a.QuarterSequential[1])
    [decimal]$q227 = $q127 * (1 + $a.QuarterSequential[2])
    [decimal]$q327 = $q227 * (1 + $a.QuarterSequential[3])
    [decimal]$q427 = $q327 * (1 + $a.QuarterSequential[4])
    return ($q426 * $q4Days2026 / $q4Days) + $q127 + $q227 + $q327 + ($q427 * $q4Days2027 / $q4Days)
}

function Audit-Outcome(
    [string]$id,
    [System.Collections.IDictionary]$a,
    [decimal]$belowOperatingInterestShare,
    [decimal]$netLoanAssetShareOfCashDriver,
    [bool]$holdPreFade,
    [bool]$terminalOnlyHold
) {
    $rows = @()
    [decimal]$debtOpen = $corporateDebt
    [decimal]$icOpen = $investedCapital
    [decimal]$fixedAssets = $openingFixedAssets
    [decimal]$loanBook = $openingNetLoans
    [decimal]$operatingFunding = $assetLinkedFunding
    [decimal]$otherCapital = $openingOtherOperatingCapital
    [decimal]$priorRevenue = $ttmRevenue
    $priorSegments = [ordered]@{}
    foreach ($s in $baseSegmentRevenue.Keys) { $priorSegments[$s] = $baseSegmentRevenue[$s] }
    [decimal]$period1Revenue = Period1-Audit $a
    [decimal]$maxBalanceResidual = 0

    for ($i=0; $i -lt 10; $i++) {
        [int]$j = if ($holdPreFade -and -not $terminalOnlyHold -and $i -ge 5) { 4 } else { $i }
        $segments = [ordered]@{}
        if ($i -eq 0) {
            [decimal]$weightTotal = 0
            $weights = [ordered]@{}
            foreach ($s in $baseSegmentRevenue.Keys) {
                [decimal]$weight = $baseSegmentRevenue[$s] * (1 + $a.Volume[0] + $a.CountryDelta[$s]) * (1 + $a.Monetization[0])
                $weights[$s] = $weight
                $weightTotal += $weight
            }
            foreach ($s in $baseSegmentRevenue.Keys) { $segments[$s] = $period1Revenue * $weights[$s] / $weightTotal }
        } else {
            foreach ($s in $baseSegmentRevenue.Keys) {
                $segments[$s] = $priorSegments[$s] * (1 + $a.Volume[$j] + $a.CountryDelta[$s]) * (1 + $a.Monetization[$j])
            }
        }
        [decimal]$revenue = 0
        foreach ($s in $segments.Keys) { $revenue += $segments[$s] }
        [decimal]$opIncome = $revenue * $a.OpMargin[$j]
        [decimal]$interest = $debtOpen * $belowOperatingInterestShare * $corporateInterestRate
        [decimal]$preTax = $opIncome - $interest
        [decimal]$tax = if ($preTax -gt 0) { $preTax * $a.TaxRate[$j] } else { D 0 }
        [decimal]$netIncome = $preTax - $tax
        [decimal]$da = $revenue * $a.DARatio[$j]
        [decimal]$capex = $revenue * $a.CapexRatio[$j]
        [decimal]$wc = $revenue * $a.WCRatio[$j]
        [decimal]$grossLoanInvestment = $revenue * $a.GrossLoanInvestmentRatio[$j]
        [decimal]$netLoanAssetInvestment = $grossLoanInvestment * $netLoanAssetShareOfCashDriver
        [decimal]$loanClose = $loanBook + $netLoanAssetInvestment
        [decimal]$fundingClose = $loanClose * $a.FundingShare[$j]
        [decimal]$fundingChange = $fundingClose - $operatingFunding
        [decimal]$otherReinvestment = $netLoanAssetInvestment - $fundingChange
        [decimal]$netInvestment = $capex - $da + $wc + $otherReinvestment
        [decimal]$netBorrowing = $L * $netInvestment
        if (($debtOpen + $netBorrowing) -lt 0) { $netBorrowing = -$debtOpen }
        [decimal]$ownerCash = $netIncome + $da - $capex - $wc - $otherReinvestment + $netBorrowing
        [decimal]$ownerCashNoBorrow = $ownerCash - $netBorrowing
        [decimal]$debtClose = $debtOpen + $netBorrowing
        [decimal]$icClose = $icOpen + $netInvestment

        $fixedAssets += $capex - $da
        $loanBook = $loanClose
        $operatingFunding = $fundingClose
        $otherCapital += $wc
        [decimal]$reconciledIC = $fixedAssets + ($loanBook - $operatingFunding) + $otherCapital
        [decimal]$residual = AbsD ($reconciledIC - $icClose)
        if ($residual -gt $maxBalanceResidual) { $maxBalanceResidual = $residual }

        $rows += [pscustomobject]@{
            Period=$i+1; Revenue=$revenue; Growth=($revenue/$priorRevenue)-1
            OpIncome=$opIncome; Interest=$interest; NetIncome=$netIncome; DA=$da; Capex=$capex
            WC=$wc; GrossLoanInvestment=$grossLoanInvestment; NetLoanAssetInvestment=$netLoanAssetInvestment; FundingChange=$fundingChange
            OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing
            OwnerCash=$ownerCash; OwnerCashNoBorrow=$ownerCashNoBorrow; ICOpen=$icOpen; ICClose=$icClose
            DebtOpen=$debtOpen; DebtClose=$debtClose; LoanBook=$loanBook; OperatingFunding=$operatingFunding
        }
        $priorSegments = $segments
        $priorRevenue = $revenue
        $debtOpen = $debtClose
        $icOpen = $icClose
    }

    $last = $rows[-1]
    [int]$k = if ($holdPreFade -or $terminalOnlyHold) { 4 } else { 9 }
    [decimal]$tRevenue = $last.Revenue * (1 + $terminalGrowth)
    [decimal]$tOpIncome = $tRevenue * $a.OpMargin[$k]
    [decimal]$tInterest = $last.DebtClose * $belowOperatingInterestShare * $corporateInterestRate
    [decimal]$tPreTax = $tOpIncome - $tInterest
    [decimal]$tTax = if ($tPreTax -gt 0) { $tPreTax * $a.TaxRate[$k] } else { D 0 }
    [decimal]$tNI = $tPreTax - $tTax
    [decimal]$tDA = $tRevenue * $a.DARatio[$k]
    [decimal]$tCapex = $tRevenue * $a.CapexRatio[$k]
    [decimal]$tWC = $tRevenue * $a.WCRatio[$k]
    [decimal]$tGrossLoanInvestment = $tRevenue * $a.GrossLoanInvestmentRatio[$k]
    [decimal]$tNetLoanAssetInvestment = $tGrossLoanInvestment * $netLoanAssetShareOfCashDriver
    [decimal]$tLoanBook = $last.LoanBook + $tNetLoanAssetInvestment
    [decimal]$tFunding = $tLoanBook * $a.FundingShare[$k]
    [decimal]$tFundingChange = $tFunding - $last.OperatingFunding
    [decimal]$tOtherReinvestment = $tNetLoanAssetInvestment - $tFundingChange
    [decimal]$tNetInvestment = $tCapex - $tDA + $tWC + $tOtherReinvestment
    [decimal]$tNetBorrowing = $L * $tNetInvestment
    [decimal]$tOwnerCash = $tNI + $tDA - $tCapex - $tWC - $tOtherReinvestment + $tNetBorrowing
    [decimal]$tOwnerCashNoBorrow = $tOwnerCash - $tNetBorrowing
    [decimal]$tNOPAT = $tOpIncome * (1 - $a.TaxRate[$k])
    [decimal]$tReinvestmentRate = $tNetInvestment / $tNOPAT
    [decimal]$tCashFlowRONIC = $terminalGrowth / $tReinvestmentRate
    [decimal]$tIC = $last.ICClose + $tNetInvestment
    [decimal]$tBalanceSheetROIC = $tNOPAT / (($last.ICClose + $tIC) / 2)

    function Value-Audit([decimal]$discountRate, [bool]$noBorrow) {
        [decimal]$pvExplicit = 0
        foreach ($row in $rows) {
            [decimal]$cash = if ($noBorrow) { $row.OwnerCashNoBorrow } else { $row.OwnerCash }
            $pvExplicit += $cash / (DF $discountRate $row.Period)
        }
        [decimal]$terminalCash = if ($noBorrow) { $tOwnerCashNoBorrow } else { $tOwnerCash }
        [decimal]$terminalValue = $terminalCash / ($discountRate - $terminalGrowth)
        [decimal]$pvTerminal = $terminalValue / (DF $discountRate 10)
        [decimal]$unfloored = $pvExplicit + $pvTerminal + $excessAssets
        [decimal]$equity = if ($unfloored -lt 0) { D 0 } else { $unfloored }
        return [pscustomobject]@{PVExplicit=$pvExplicit; TerminalValue=$terminalValue; PVTerminal=$pvTerminal; Unfloored=$unfloored; Equity=$equity; PerShare=$equity/$sharesMillions; PerShareUnfloored=$unfloored/$sharesMillions}
    }

    return [pscustomobject]@{
        ID=$id; Rows=$rows; Period1Revenue=$period1Revenue; MaxBalanceResidual=$maxBalanceResidual
        Terminal=[pscustomobject]@{Revenue=$tRevenue; NetIncome=$tNI; Interest=$tInterest; NOPAT=$tNOPAT; DA=$tDA; Capex=$tCapex; WC=$tWC; GrossLoanInvestment=$tGrossLoanInvestment; NetLoanAssetInvestment=$tNetLoanAssetInvestment; OtherReinvestment=$tOtherReinvestment; NetInvestment=$tNetInvestment; NetBorrowing=$tNetBorrowing; OwnerCash=$tOwnerCash; ReinvestmentRate=$tReinvestmentRate; CashFlowRONIC=$tCashFlowRONIC; BalanceSheetROIC=$tBalanceSheetROIC; InvestedCapital=$tIC}
        Value=(Value-Audit $r $false); NoBorrow=(Value-Audit $r $true)
        LowRate=(Value-Audit ($r-(D '0.0100')) $false); HighRate=(Value-Audit ($r+(D '0.0100')) $false)
    }
}

$reproduced = [ordered]@{}
$leaseCorrected = [ordered]@{}
$corrected = [ordered]@{}
$held = [ordered]@{}
$terminalOnlyHeld = [ordered]@{}
[decimal]$weightedModeled = 0
[decimal]$weightedLeaseCorrected = 0
[decimal]$weightedCorrected = 0
[decimal]$weightedHeld = 0
[decimal]$weightedTerminalOnlyHeld = 0
[decimal]$maxScheduleDifference = 0
foreach ($id in $outcomes.Keys) {
    $reproduced[$id] = Audit-Outcome $id $outcomes[$id] (D 1) (D 1) $false $false
    $leaseCorrected[$id] = Audit-Outcome $id $outcomes[$id] $interestBearingShare (D 1) $false $false
    $corrected[$id] = Audit-Outcome $id $outcomes[$id] $interestBearingShare $loanAssetConversion $false $false
    $held[$id] = Audit-Outcome $id $outcomes[$id] $interestBearingShare $loanAssetConversion $true $false
    $terminalOnlyHeld[$id] = Audit-Outcome $id $outcomes[$id] $interestBearingShare $loanAssetConversion $false $true
    $weightedModeled += $outcomes[$id].Probability * $reproduced[$id].Value.PerShare
    $weightedLeaseCorrected += $outcomes[$id].Probability * $leaseCorrected[$id].Value.PerShare
    $weightedCorrected += $outcomes[$id].Probability * $corrected[$id].Value.PerShare
    $weightedHeld += $outcomes[$id].Probability * $held[$id].Value.PerShare
    $weightedTerminalOnlyHeld += $outcomes[$id].Probability * $terminalOnlyHeld[$id].Value.PerShare
    for ($i=0; $i -lt 10; $i++) {
        foreach ($field in @('Revenue','NetIncome','DA','Capex','WCInvestment','GrossLoanInvestment','OtherReinvestment','NetInvestment','NetBorrowing','OwnerCash','CloseIC','CloseDebt')) {
            $auditField = switch ($field) { 'WCInvestment' {'WC'} 'CloseIC' {'ICClose'} 'CloseDebt' {'DebtClose'} default {$field} }
            [decimal]$difference = AbsD ((D $models[$id].Rows[$i].$field) - (D $reproduced[$id].Rows[$i].$auditField))
            if ($difference -gt $maxScheduleDifference) { $maxScheduleDifference = $difference }
        }
    }
}
$weightedModeled += (D '0.03') * $o6PerShareFloored
$weightedLeaseCorrected += (D '0.03') * $o6PerShareFloored
$weightedCorrected += (D '0.03') * $o6PerShareFloored

# Bounds and checks used in the ledger.
[decimal]$excessAssetPerShareBound = -$excessAssets / $sharesMillions
[decimal]$weightedExcessAssetBound = (D '0.97') * $excessAssetPerShareBound
[decimal]$probAudit = (D '0.27')+(D '0.14')+(D '0.34')+(D '0.12')+(D '0.10')+(D '0.03')
[decimal]$runRateRevenue = $latestQuarterRevenue * 4

# Independently rebuild O6 rather than reusing its model result.
[decimal]$auditO6AvailableRecovery = (D 8126) * (D '0.75')
[decimal]$auditO6NetCreditRecovery = (($openingNetLoans - $assetLinkedFunding) * (D '0.40'))
[decimal]$auditO6OtherRecovery = (($openingFixedAssets + $openingOtherOperatingCapital) * (D '0.20'))
[decimal]$auditO6Residual = $auditO6AvailableRecovery + $auditO6NetCreditRecovery + $auditO6OtherRecovery - $corporateDebt - (D 1200)
[decimal]$auditO6PV = $auditO6Residual / (DF $r 2)
[decimal]$auditO6Unfloored = $auditO6PV / $sharesMillions
[decimal]$auditO6Floored = if ($auditO6Unfloored -lt 0) { D 0 } else { $auditO6Unfloored }

Write-Output "Decimal arithmetic check: $known (PASS)"
Write-Output "TTM recomputation:"
foreach ($line in $ttmAudit.Keys) { Write-Output ("  {0}={1:N0}" -f $line,$ttmAudit[$line]) }
Write-Output ("  OwnerCash={0:N0}" -f $ttmOwnerCash)
Write-Output ("Corrected TTM: net-loan asset increase={0:N0}; cash-line/net-asset conversion={1}; owner cash={2:N0}" -f $ttmNetLoanAssetInvestment,(P $loanAssetConversion),$correctedTtmOwnerCash)
Write-Output 'Historical corrected owner cash:'
foreach ($h in $historicalOwnerCash) { Write-Output ("  {0}: net-loan investment={1:N1}; owner cash={2:N1}" -f $h.Year,$h.NetLoanInvestment,$h.OwnerCash) }
Write-Output ("r={0}; probability sum={1}; maximum reproduced-schedule difference={2}" -f (P $r),$probAudit,$maxScheduleDifference)
Write-Output ("Corporate debt={0:N0}; operating leases={1:N0}; corrected below-op interest base={2:N0}; interest-bearing share={3}" -f $corporateDebt,$openingOperatingLeaseLiability,$openingInterestBearingCorporateDebt,(P $interestBearingShare))
Write-Output ''
Write-Output 'ID  P1Rev  vsRunRate  Modeled  LeaseCorrected  FinalCorrected  LeaseEffect  LoanEffect  FinalNoBorrow  HeldPreFade  r-100bp  r+100bp  MaxBSResidual'
foreach ($id in $outcomes.Keys) {
    $m=$reproduced[$id]; $lc=$leaseCorrected[$id]; $c=$corrected[$id]; $h=$held[$id]
    Write-Output ("{0} {1,8:N1} {2,10} {3,9:N2} {4,15:N2} {5,14:N2} {6,11:N2} {7,10:N2} {8,13:N2} {9,12:N2} {10,8:N2} {11,8:N2} {12,14:N8}" -f $id,$m.Period1Revenue,(P (($m.Period1Revenue/$runRateRevenue)-1)),$m.Value.PerShare,$lc.Value.PerShare,$c.Value.PerShare,($lc.Value.PerShare-$m.Value.PerShare),($c.Value.PerShare-$lc.Value.PerShare),$c.NoBorrow.PerShare,$h.Value.PerShare,$c.LowRate.PerShare,$c.HighRate.PerShare,$c.MaxBalanceResidual)
}
Write-Output ("O6 modeled/recomputed/corrected={0:N2}/{1:N2}/{1:N2}; unfloored recomputed={2:N2}" -f $o6PerShareFloored,$auditO6Floored,$auditO6Unfloored)
Write-Output ("Weighted modeled={0:N2}; lease-corrected={1:N2}; final corrected={2:N2}; lease effect={3:N2}; loan effect={4:N2}; total effect={5:N2}" -f $weightedModeled,$weightedLeaseCorrected,$weightedCorrected,($weightedLeaseCorrected-$weightedModeled),($weightedCorrected-$weightedLeaseCorrected),($weightedCorrected-$weightedModeled))
Write-Output ("Excess-asset removal bound per operating outcome={0:N2}; weighted bound={1:N2}" -f $excessAssetPerShareBound,$weightedExcessAssetBound)
Write-Output 'Pre-fade sensitivity audit (terminal-only method -> ratios held from period 6):'
foreach ($id in $outcomes.Keys) {
    Write-Output ("  {0}: {1:N2} -> {2:N2}; sensitivity correction={3:N2}" -f $id,$terminalOnlyHeld[$id].Value.PerShare,$held[$id].Value.PerShare,($held[$id].Value.PerShare-$terminalOnlyHeld[$id].Value.PerShare))
}
Write-Output ("  Weighted: {0:N2} -> {1:N2}; sensitivity correction={2:N2}" -f $weightedTerminalOnlyHeld,$weightedHeld,($weightedHeld-$weightedTerminalOnlyHeld))

Write-Output ''
Write-Output 'Corrected terminal and valuation details:'
foreach ($id in $outcomes.Keys) {
    $c=$corrected[$id]
    Write-Output ("{0}: PVexplicit={1:N1}; PVterminal={2:N1}; equity={3:N1}; terminal NI={4:N1}; terminal interest={5:N1}; terminal net-loan investment={6:N1}; net investment={7:N1}; OCF={8:N1}; reinvestment={9}; RONIC={10}; BSROIC={11}; per-share={12:N2}" -f $id,$c.Value.PVExplicit,$c.Value.PVTerminal,$c.Value.Equity,$c.Terminal.NetIncome,$c.Terminal.Interest,$c.Terminal.NetLoanAssetInvestment,$c.Terminal.NetInvestment,$c.Terminal.OwnerCash,(P $c.Terminal.ReinvestmentRate),(P $c.Terminal.CashFlowRONIC),(P $c.Terminal.BalanceSheetROIC),$c.Value.PerShare)
}

Write-Output ''
Write-Output 'Corrected annual schedules:'
foreach ($id in $outcomes.Keys) {
    Write-Output ("{0}: P Revenue NetIncome NetLoanInvest OtherReinvest NetBorrow OwnerCash ICClose DebtClose" -f $id)
    foreach ($x in $corrected[$id].Rows) {
        Write-Output ("{0,2} {1,10:N1} {2,10:N1} {3,13:N1} {4,13:N1} {5,9:N1} {6,10:N1} {7,10:N1} {8,10:N1}" -f $x.Period,$x.Revenue,$x.NetIncome,$x.NetLoanAssetInvestment,$x.OtherReinvestment,$x.NetBorrowing,$x.OwnerCash,$x.ICClose,$x.DebtClose)
    }
}
