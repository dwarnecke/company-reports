Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# NBIS Stage 4 independent arithmetic audit. USD millions except ratios and
# per-share amounts. The Stage 3 file is loaded only for its stated driver
# arrays and its reported outputs; all cash flows below are re-derived here.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic test failed.' }

. "$PSScriptRoot\03-model-dcf.ps1" | Out-Null

function Audit-DiscountFactors([decimal]$rate) {
    $factor = [decimal]1
    $factors = @()
    foreach ($period in 1..10) {
        $factor *= ([decimal]1 + $rate)
        $factors += ([decimal]1 / $factor)
    }
    return $factors
}

function Audit-Outcome(
    $driver,
    [decimal]$lenderShare,
    [decimal]$auditOpeningDebt = $openingDebt,
    [decimal]$auditOpeningInvestedCapital = $openingInvestedCapital
) {
    $discountFactors = Audit-DiscountFactors $r
    $debt = $auditOpeningDebt
    $investedCapital = $auditOpeningInvestedCapital
    $nwc = $openingNWC
    $explicitPV = [decimal]0
    $rows = @()
    $maximumIdentityResidual = [decimal]0

    foreach ($i in 0..9) {
        $aiRevenue = $driver.OwnedMW[$i] * $driver.RevenuePerOwnedMW[$i] + $driver.PlatformRevenue[$i]
        $grossRevenue = $aiRevenue + $avrideRevenue[$i] + $tripleTenRevenue[$i]
        $revenue = $grossRevenue * ([decimal]1 - $eliminationRate)
        $ebit = $revenue * $driver.EBITMargin[$i]
        $interest = $debt * $driver.InterestRate[$i]
        $pretax = $ebit - $interest
        $tax = if ($pretax -gt 0) { $pretax * $taxRate } else { [decimal]0 }
        $netIncome = $pretax - $tax
        $workingCapitalInvestment = $driver.EndNWC[$i] - $nwc
        $netInvestment = $driver.Capex[$i] - $driver.DA[$i] + $workingCapitalInvestment
        $netBorrowing = $lenderShare * $netInvestment
        $ownerCash = $netIncome + $driver.DA[$i] - $driver.Capex[$i] - $workingCapitalInvestment + $netBorrowing
        $endDebt = $debt + $netBorrowing
        $endInvestedCapital = $investedCapital + $netInvestment
        $presentValue = $ownerCash * $discountFactors[$i]
        $explicitPV += $presentValue

        # Reconcile the owner-cash bridge to NI - owner-funded investment and
        # the two aggregate operating-balance-sheet roll-forwards.
        $bridgeResidual = $ownerCash - ($netIncome - $netInvestment + $netBorrowing)
        $debtResidual = $endDebt - ($debt + $netBorrowing)
        $capitalResidual = $endInvestedCapital - ($investedCapital + $netInvestment)
        foreach ($residual in @($bridgeResidual,$debtResidual,$capitalResidual)) {
            $absolute = [decimal][math]::Abs([double]$residual)
            if ($absolute -gt $maximumIdentityResidual) { $maximumIdentityResidual = $absolute }
        }

        $rows += [pscustomobject]@{
            Period=$i+1; Revenue=$revenue; EBIT=$ebit; Interest=$interest; Tax=$tax
            NetIncome=$netIncome; DA=$driver.DA[$i]; Capex=$driver.Capex[$i]
            WCInvestment=$workingCapitalInvestment; NetInvestment=$netInvestment
            NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; PV=$presentValue
            BeginDebt=$debt; EndDebt=$endDebt; BeginIC=$investedCapital
            EndIC=$endInvestedCapital; EndNWC=$driver.EndNWC[$i]
        }
        $debt = $endDebt
        $investedCapital = $endInvestedCapital
        $nwc = $driver.EndNWC[$i]
    }

    $last = $rows[-1]
    $terminalRevenue = $last.Revenue * ([decimal]1 + $driver.G)
    $period10NOPAT = $last.EBIT * ([decimal]1 - $taxRate)
    $period10RONIC = $period10NOPAT / $last.BeginIC
    $terminalRONIC = if ($period10RONIC -gt $r) { $r } else { $period10RONIC }
    if ($terminalRONIC -le 0) { $terminalRONIC = $r }
    $terminalNOPAT = $terminalRONIC * $last.EndIC
    $terminalEBIT = $terminalNOPAT / ([decimal]1 - $taxRate)
    $terminalNetInvestment = $terminalNOPAT * ($driver.G / $terminalRONIC)
    $terminalInterest = $last.EndDebt * $driver.InterestRate[-1]
    $terminalPretax = $terminalEBIT - $terminalInterest
    $terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * $taxRate } else { [decimal]0 }
    $terminalNetIncome = $terminalPretax - $terminalTax
    $terminalBorrowing = $lenderShare * $terminalNetInvestment
    $terminalOwnerCash = $terminalNetIncome - $terminalNetInvestment + $terminalBorrowing
    $terminalValue = $terminalOwnerCash / ($r - $driver.G)
    $terminalPV = $terminalValue * $discountFactors[-1]
    $unflooredEquity = $explicitPV + $terminalPV + $excessAssets
    $equity = if ($unflooredEquity -gt 0) { $unflooredEquity } else { [decimal]0 }

    return [pscustomobject]@{
        ID=$driver.ID; LenderShare=$lenderShare; Rows=$rows; ExplicitPV=$explicitPV
        TerminalOwnerCash=$terminalOwnerCash; TerminalPV=$terminalPV
        UnflooredEquity=$unflooredEquity; PerShare=$equity/$shares
        MaxIdentityResidual=$maximumIdentityResidual
    }
}

# Recompute the TTM baseline directly from the three filing-period input sets.
$baseline = [ordered]@{
    Revenue = @([decimal]529.8,[decimal]981.3,[decimal]156.0)
    NetIncome = @([decimal]9.8,[decimal]430.8,[decimal]398.2)
    DA = @([decimal]417.9,[decimal]471.7,[decimal]124.3)
    Capex = @([decimal]4066.0,[decimal]8130.3,[decimal]1054.5)
    WCInvestment = @([decimal]-363.4,[decimal]-4152.6,[decimal]325.6)
}

Write-Output ('KNOWN_TEST={0}' -f $known)
Write-Output 'BASELINE_RECOMPUTATION'
foreach ($line in $baseline.Keys) {
    $values = $baseline[$line]
    $trailing = $values[0] + $values[1] - $values[2]
    Write-Output ('{0}: FY2025={1:N1}; H12026={2:N1}; H12025={3:N1}; TTM={4:N1}' -f $line,$values[0],$values[1],$values[2],$trailing)
}
$ttmNetBorrowing = ([decimal]4162.5 - [decimal]0.8) + [decimal]4337.5 - [decimal]1000.0
$ttmOwnerCash = [decimal]42.4 + [decimal]765.3 - [decimal]11141.8 - [decimal]-4841.6 - [decimal]251.6 + $ttmNetBorrowing
Write-Output ('TTM_BRIDGE: NI=42.4; DA=765.3; capex=11141.8; WC=-4841.6; other=251.6; borrowing={0:N1}; OCF={1:N1}' -f $ttmNetBorrowing,$ttmOwnerCash)
Write-Output ('RATE: Treasury={0:P4}; ERP={1:P4}; r={2:P4}; probability={3:N9}' -f $treasury10Y,$impliedERP,$r,(($outcomes | Measure-Object Probability -Sum).Sum+[decimal]0.08))

$audits = @()
foreach ($driver in $outcomes) {
    $audit = Audit-Outcome $driver $driver.LenderShare
    $modeled = ($models | Where-Object ID -eq $driver.ID).Base
    $difference = $audit.PerShare - $modeled.PerShare
    $audits += $audit
    Write-Output ('RECOMPUTE {0}: modeled={1:N6}; audit={2:N6}; difference={3:N6}; identityResidual={4:N12}' -f $driver.ID,$modeled.PerShare,$audit.PerShare,$difference,$audit.MaxIdentityResidual)
}
$weightedBefore = [decimal]0
foreach ($driver in $outcomes) {
    $weightedBefore += $driver.Probability * (($audits | Where-Object ID -eq $driver.ID).PerShare)
}

# Applied refutation 1. The exchanged notes were $500m original principal per
# series. Exchanging $400m of each therefore removed 80% of each June carrying
# amount, not 400 divided by the accreted maturity-principal balances. A
# debt-for-equity exchange changes the financing mix but does not itself destroy
# invested capital. Under Stage 3's assumption that all August net proceeds had
# been deployed into operating construction by the valuation date, opening IC
# is June IC plus those net proceeds.
$correctedOpeningDebt = [decimal]8499.0 - [decimal]504.1*([decimal]400/[decimal]500) - [decimal]498.4*([decimal]400/[decimal]500) + [decimal]5680.0
$correctedOpeningInvestedCapital = $latestInvestedCapital + [decimal]5680.0
$debtCorrectedAudits = @()
foreach ($driver in $outcomes) {
    $debtCorrectedAudits += Audit-Outcome $driver $driver.LenderShare $correctedOpeningDebt $correctedOpeningInvestedCapital
}
$weightedAfterDebt = [decimal]0
foreach ($driver in $outcomes) {
    $weightedAfterDebt += $driver.Probability * (($debtCorrectedAudits | Where-Object ID -eq $driver.ID).PerShare)
}
Write-Output ('OPENING_CORRECTION: debt={0:N6}->{1:N6}; IC={2:N6}->{3:N6}' -f $openingDebt,$correctedOpeningDebt,$openingInvestedCapital,$correctedOpeningInvestedCapital)
foreach ($driver in $outcomes) {
    $before = ($audits | Where-Object ID -eq $driver.ID).PerShare
    $after = ($debtCorrectedAudits | Where-Object ID -eq $driver.ID).PerShare
    Write-Output ('OPENING_EFFECT {0}: {1:N6}->{2:N6}; effect={3:N6}' -f $driver.ID,$before,$after,($after-$before))
}
Write-Output ('OPENING_WEIGHTED: before={0:N6}; after={1:N6}; effect={2:N6}' -f $weightedBefore,$weightedAfterDebt,($weightedAfterDebt-$weightedBefore))

# Applied refutation 2: O3 has no evidence-supported alternative lender share,
# so the policy requires common latest-balance-sheet share L rather than 60%.
$o3Driver = $outcomes | Where-Object ID -eq 'O3'
$o3Original = $debtCorrectedAudits | Where-Object ID -eq 'O3'
$o3Corrected = Audit-Outcome $o3Driver $L $correctedOpeningDebt $correctedOpeningInvestedCapital
$o3Effect = $o3Corrected.PerShare - $o3Original.PerShare
$weightedAfter = [decimal]0
foreach ($driver in $outcomes) {
    $valueBefore = ($debtCorrectedAudits | Where-Object ID -eq $driver.ID).PerShare
    $valueAfter = if ($driver.ID -eq 'O3') { $o3Corrected.PerShare } else { $valueBefore }
    $weightedAfter += $driver.Probability * $valueAfter
}
Write-Output ('O3_CORRECTION: lenderShare={0:P6}->{1:P6}; value={2:N6}->{3:N6}; effect={4:N6}' -f $o3Original.LenderShare,$L,$o3Original.PerShare,$o3Corrected.PerShare,$o3Effect)
Write-Output ('O3_WEIGHTED: before={0:N6}; after={1:N6}; effect={2:N6}' -f $weightedAfterDebt,$weightedAfter,($weightedAfter-$weightedAfterDebt))

# Unapplied mechanical sensitivity for the unsupported O1 partner/software
# revenue path. This is not a replacement outcome: zeroing the path causes O1
# to fail its own platform test. It only bounds how much of the stated value is
# mechanically exposed to the undisclosed commercial assumption.
$o1Driver = $outcomes | Where-Object ID -eq 'O1'
$o1NoPlatformDriver = $o1Driver.PSObject.Copy()
$o1NoPlatformDriver.PlatformRevenue = DArray @(0,0,0,0,0,0,0,0,0,0)
$o1Corrected = $debtCorrectedAudits | Where-Object ID -eq 'O1'
$o1NoPlatform = Audit-Outcome $o1NoPlatformDriver $L $correctedOpeningDebt $correctedOpeningInvestedCapital
Write-Output ('O1_NO_PLATFORM_SENSITIVITY: corrected={0:N6}; zeroPartnerSoftwareRevenue={1:N6}; effect={2:N6}; weightedEffect={3:N6}' -f $o1Corrected.PerShare,$o1NoPlatform.PerShare,($o1NoPlatform.PerShare-$o1Corrected.PerShare),([decimal]0.18*($o1NoPlatform.PerShare-$o1Corrected.PerShare)))
Write-Output ('EXCESS_ASSET_UNIT_SENSITIVITY: 1000m/share={0:N6}' -f ([decimal]1000/$shares))

# O5 is re-derived independently from the stated two-period distress inputs.
$o5P1NI = -[decimal]600.0 - $correctedOpeningDebt*[decimal]0.085
$o5P1OCF = $o5P1NI + [decimal]3000 - [decimal]10000 - [decimal]2500 + [decimal]1000
$o5P2NI = -[decimal]700.0 - ($correctedOpeningDebt+[decimal]1000)*[decimal]0.10
$o5P2OCF = $o5P2NI + [decimal]2500 - [decimal]5000 - [decimal]3000
$auditDF = Audit-DiscountFactors $r
$o5PV = $o5P1OCF*$auditDF[0] + $o5P2OCF*$auditDF[1]
$o5Unfloored = $o5PV + $excessAssets
$o5PerShare = if ($o5Unfloored -gt 0) { $o5Unfloored/$shares } else { [decimal]0 }
Write-Output ('RECOMPUTE O5: P1={0:N6}; P2={1:N6}; PV={2:N6}; unfloored={3:N6}; perShare={4:N6}' -f $o5P1OCF,$o5P2OCF,$o5PV,$o5Unfloored,$o5PerShare)
