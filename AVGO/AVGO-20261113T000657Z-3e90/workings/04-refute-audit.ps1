# Broadcom (AVGO) refute-stage independent arithmetic audit
# Units: USD millions except shares (millions), ratios, and per-share amounts.
# Inputs are the filed-statement amounts reproduced below and the model-stage
# driver arrays stated in 03-model-dcf.ps1. The audit formulas below are
# independent of that script's Run-Schedule, Get-Terminal, and Value-Outcome.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
[System.Threading.Thread]::CurrentThread.CurrentCulture = [System.Globalization.CultureInfo]::InvariantCulture

# Required decimal arithmetic check.
$Known = [decimal]7 / [decimal]4
if ($Known -ne [decimal]'1.75') { throw "Decimal arithmetic test failed" }

# Reproduced filing inputs for the TTM bridge: FY2025 + YTD FY2026 - YTD FY2025.
$TTMInput = [ordered]@{
    Revenue       = @([decimal]63887, [decimal]71089, [decimal]45872)
    CommonNI      = @([decimal]23126, [decimal]29747, [decimal]14608)
    DA            = @([decimal]8775,  [decimal]6531,  [decimal]6542)
    Capex         = @([decimal]623,   [decimal]1013,  [decimal]386)
    WCInvestment  = @([decimal]4882,  [decimal]9996,  [decimal]3860)
    OtherReinvest = @([decimal]3618,  [decimal]-1036, [decimal]2295)
    NetBorrowing  = @([decimal]-2812, [decimal]-6054, [decimal]-4145)
}

# Corrected valuation-date dilution. The filing reports 4,773.629865m cover
# shares, a 121m GAAP treasury-stock increment, and a 50m non-GAAP adjustment
# that removes the assumed repurchase funded by unrecognized future SBC.
# Because the policy holds shares constant without buyback accretion, that
# assumed repurchase is not credited here.
$CoverShares = [decimal]'4773.629865'
$GAAPDilutiveAwards = [decimal]'121'
$FutureSBCRepurchaseAdjustment = [decimal]'50'
$CorrectedShares = $CoverShares + $GAAPDilutiveAwards + $FutureSBCRepurchaseAdjustment

# Load only the previously stated scenario driver arrays and constants. Suppress
# the model's printed schedules; no model calculation function is used below.
$null = . "$PSScriptRoot\03-model-dcf.ps1"

function TTM([decimal[]]$x) { return $x[0] + $x[1] - $x[2] }
function AbsD([decimal]$x) { if ($x -lt 0) { return -$x }; return $x }
function MaxD([decimal]$a, [decimal]$b) { if ($a -gt $b) { return $a }; return $b }
function F([decimal]$x, [int]$n = 6) { return $x.ToString("F$n", [Globalization.CultureInfo]::InvariantCulture) }

function Audit-Schedule($Outcome, [decimal]$Rate, [bool]$ZeroBorrowing, [bool]$HoldP3OperatingRatios) {
    $rows = @()
    [decimal]$debt = $OpeningDebtAtValuation
    [decimal]$ic = $OpeningInvestedCapital
    [decimal]$nwc = $OpeningNWC
    [decimal]$discountFactor = 1
    [decimal]$pvExplicit = 0
    [decimal]$maxBalanceError = 0
    [decimal]$maxRevenueAddError = 0

    for ($i = 0; $i -lt 10; $i++) {
        # The corrected fade sensitivity holds P3 operating ratios from P4 onward,
        # while preserving the stated revenue, tax, and refinancing paths.
        $ratioIndex = if ($HoldP3OperatingRatios -and $i -ge 3) { 2 } else { $i }
        [decimal]$revenue = $Outcome.AI[$i] + $Outcome.NonAI[$i] + $Outcome.Software[$i]
        [decimal]$ebit = $revenue * $Outcome.OpMargin[$ratioIndex]
        [decimal]$interest = $debt * $Outcome.InterestRate[$i]
        [decimal]$ebt = $ebit - $interest
        [decimal]$tax = if ($ebt -gt 0) { $ebt * $Outcome.Tax[$i] } else { 0 }
        [decimal]$netIncome = $ebt - $tax
        [decimal]$da = $revenue * $Outcome.DAPct[$ratioIndex]
        [decimal]$capex = $revenue * $Outcome.CapexPct[$ratioIndex]
        [decimal]$nwcEnd = $revenue * $Outcome.NWCPct[$ratioIndex]
        [decimal]$wcInvestment = $nwcEnd - $nwc
        [decimal]$other = $revenue * $Outcome.OtherPct[$ratioIndex]
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $other
        [decimal]$netBorrowing = if ($ZeroBorrowing) { 0 } else { $L * $netInvestment }
        [decimal]$ownerCash = $netIncome + $da - $capex - $wcInvestment - $other + $netBorrowing
        [decimal]$debtEnd = $debt + $netBorrowing
        [decimal]$icEnd = $ic + $netInvestment
        $discountFactor *= (1 + $Rate)
        [decimal]$pv = $ownerCash / $discountFactor
        $pvExplicit += $pv
        [decimal]$nopat = $ebit * (1 - $Outcome.Tax[$i])

        # Independent accounting identities.
        [decimal]$equityInvestment = ($icEnd - $debtEnd) - ($ic - $debt)
        [decimal]$cashIdentity = $ownerCash - ($netIncome - $equityInvestment)
        [decimal]$balanceIdentity = ($icEnd - $ic) - $netInvestment
        $maxBalanceError = MaxD $maxBalanceError (AbsD $cashIdentity)
        $maxBalanceError = MaxD $maxBalanceError (AbsD $balanceIdentity)
        $maxRevenueAddError = MaxD $maxRevenueAddError (AbsD ($revenue - $Outcome.AI[$i] - $Outcome.NonAI[$i] - $Outcome.Software[$i]))

        $rows += [pscustomobject]@{
            Period=$i+1; Revenue=$revenue; EBIT=$ebit; Interest=$interest; Tax=$tax; NetIncome=$netIncome
            DA=$da; Capex=$capex; NWCEnd=$nwcEnd; WCInvestment=$wcInvestment; Other=$other
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            ICOpen=$ic; ICEnd=$icEnd; DebtOpen=$debt; DebtEnd=$debtEnd; NOPAT=$nopat
            DiscountFactor=$discountFactor; PV=$pv
        }
        $debt = $debtEnd
        $ic = $icEnd
        $nwc = $nwcEnd
    }
    return [pscustomobject]@{
        Rows=$rows; PVExplicit=$pvExplicit; MaxBalanceError=$maxBalanceError; MaxRevenueAddError=$maxRevenueAddError
    }
}

function Audit-Terminal($Outcome, $Schedule, [decimal]$Rate, [bool]$ZeroBorrowing,
                        [bool]$HoldP3OperatingRatios, [bool]$CapNewCapitalAtHurdle) {
    $last = $Schedule.Rows[9]
    $ratioIndex = if ($HoldP3OperatingRatios) { 2 } else { 9 }
    [decimal]$revenue = $last.Revenue * (1 + $Outcome.G)
    [decimal]$ebit = $revenue * $Outcome.OpMargin[$ratioIndex]
    [decimal]$debtForInterest = if ($ZeroBorrowing) { $OpeningDebtAtValuation } else { $last.DebtEnd }
    # Tax and interest are not operating-ratio fade variables and remain on P10 paths.
    [decimal]$interest = $debtForInterest * $Outcome.InterestRate[9]
    [decimal]$ebt = $ebit - $interest
    [decimal]$tax = if ($ebt -gt 0) { $ebt * $Outcome.Tax[9] } else { 0 }
    [decimal]$netIncome = $ebt - $tax
    [decimal]$da = $revenue * $Outcome.DAPct[$ratioIndex]
    [decimal]$capex = $revenue * $Outcome.CapexPct[$ratioIndex]
    [decimal]$wcInvestment = ($revenue - $last.Revenue) * $Outcome.NWCPct[$ratioIndex]
    [decimal]$other = $revenue * $Outcome.OtherPct[$ratioIndex]
    [decimal]$originalNetInvestment = $capex - $da + $wcInvestment + $other
    [decimal]$nopat = $ebit * (1 - $Outcome.Tax[9])
    [decimal]$hurdleNetInvestment = ($Outcome.G / $R) * $nopat
    [decimal]$netInvestment = $originalNetInvestment
    [decimal]$extraReinvestment = 0
    if ($CapNewCapitalAtHurdle -and $originalNetInvestment -lt $hurdleNetInvestment) {
        $netInvestment = $hurdleNetInvestment
        $extraReinvestment = $netInvestment - $originalNetInvestment
    }
    [decimal]$netBorrowing = if ($ZeroBorrowing) { 0 } else { $L * $netInvestment }
    [decimal]$ownerCash = $netIncome + $da - $capex - $wcInvestment - $other - $extraReinvestment + $netBorrowing
    [decimal]$tv = $ownerCash / ($Rate - $Outcome.G)
    [decimal]$pvTV = $tv / $last.DiscountFactor
    [decimal]$reinvestmentRate = if ($nopat -ne 0) { $netInvestment / $nopat } else { 0 }
    [decimal]$ronic = if ($reinvestmentRate -ne 0) { $Outcome.G / $reinvestmentRate } else { 0 }
    return [pscustomobject]@{
        Revenue=$revenue; EBIT=$ebit; NOPAT=$nopat; NetIncome=$netIncome; DA=$da; Capex=$capex
        WCInvestment=$wcInvestment; Other=$other; ExtraReinvestment=$extraReinvestment
        NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
        TV=$tv; PVTV=$pvTV; ReinvestmentRate=$reinvestmentRate; RONIC=$ronic
    }
}

function Audit-Value($Outcome, [decimal]$Rate, [bool]$ZeroBorrowing,
                     [bool]$HoldP3OperatingRatios, [bool]$CapNewCapitalAtHurdle) {
    $schedule = Audit-Schedule $Outcome $Rate $ZeroBorrowing $HoldP3OperatingRatios
    $terminal = Audit-Terminal $Outcome $schedule $Rate $ZeroBorrowing $HoldP3OperatingRatios $CapNewCapitalAtHurdle
    [decimal]$equityPV = $schedule.PVExplicit + $terminal.PVTV + $ExcessAssets
    return [pscustomobject]@{
        Schedule=$schedule; Terminal=$terminal; EquityPV=$equityPV; PerShare=($equityPV / $Shares)
    }
}

function Compare-Schedule($Original, $Audit) {
    [decimal]$maxDiff = 0
    $fields = @('Total','EBIT','Interest','Tax','NetIncome','DA','Capex','NWCEnd','WCInvestment','Other','NetInvestment','NetBorrowing','OwnerCash','ICEnd','DebtEnd','NOPAT','DiscountFactor','PV')
    for ($i=0; $i -lt 10; $i++) {
        foreach ($field in $fields) {
            $auditField = if ($field -eq 'Total') { 'Revenue' } else { $field }
            $difference = AbsD ([decimal]$Original.Rows[$i].$field - [decimal]$Audit.Rows[$i].$auditField)
            $maxDiff = MaxD $maxDiff $difference
        }
    }
    return $maxDiff
}

"KNOWN|7/4=$(F $Known 2)"
"TTM|Line|FY2025|YTD2026|YTD2025|Result"
foreach ($line in $TTMInput.Keys) {
    $x = $TTMInput[$line]
    "TTM|$line|$($x[0])|$($x[1])|$($x[2])|$(TTM $x)"
}
[decimal]$ttmOwnerCash = (TTM $TTMInput.CommonNI) + (TTM $TTMInput.DA) - (TTM $TTMInput.Capex) - (TTM $TTMInput.WCInvestment) - (TTM $TTMInput.OtherReinvest) + (TTM $TTMInput.NetBorrowing)
"TTM|OwnerCash||||$ttmOwnerCash"
"CONSTANTS|r=$R|L=$L|IC=$OpeningInvestedCapital|shares=$Shares|excess=$ExcessAssets"

$AuditResults = [ordered]@{}
[decimal]$weightedAudit = 0
[decimal]$weightedReported = 0
[decimal]$weightedHurdleCap = 0
[decimal]$weightedCorrectPreFade = 0
[decimal]$weightedReportedPreFade = 0
[decimal]$weightedCorrectedShares = 0
[decimal]$weightedFullyCorrectedPreFade = 0
foreach ($id in $Outcomes.Keys) {
    $outcome = $Outcomes[$id]
    $base = Audit-Value $outcome $R $false $false $false
    $noBorrow = Audit-Value $outcome $R $true $false $false
    $lowRate = Audit-Value $outcome ($R-[decimal]'0.01') $false $false $false
    $highRate = Audit-Value $outcome ($R+[decimal]'0.01') $false $false $false
    $correctPreFade = Audit-Value $outcome $R $false $true $false
    $hurdleCap = Audit-Value $outcome $R $false $false $true
    $maxFieldDiff = Compare-Schedule $Results[$id].Base.Schedule $base.Schedule
    $terminalDiff = AbsD ($Results[$id].Base.Terminal.PVTV - $base.Terminal.PVTV)
    $AuditResults[$id] = [pscustomobject]@{
        Base=$base; NoBorrow=$noBorrow; LowRate=$lowRate; HighRate=$highRate
        CorrectPreFade=$correctPreFade; HurdleCap=$hurdleCap
    }
    $weightedAudit += $outcome.Probability * $base.PerShare
    $weightedReported += $outcome.Probability * $Results[$id].Base.PerShare
    $weightedHurdleCap += $outcome.Probability * $hurdleCap.PerShare
    $weightedCorrectPreFade += $outcome.Probability * $correctPreFade.PerShare
    $weightedReportedPreFade += $outcome.Probability * $Results[$id].PreFade.PerShare
    [decimal]$correctedShareValue = $base.EquityPV / $CorrectedShares
    [decimal]$fullyCorrectedPreFade = $correctPreFade.EquityPV / $CorrectedShares
    $weightedCorrectedShares += $outcome.Probability * $correctedShareValue
    $weightedFullyCorrectedPreFade += $outcome.Probability * $fullyCorrectedPreFade
    "AUDIT|$id|reported=$(F $Results[$id].Base.PerShare)|recomputed=$(F $base.PerShare)|diff=$(F ($base.PerShare-$Results[$id].Base.PerShare))|maxScheduleFieldDiff=$(F $maxFieldDiff 12)|terminalPVDiff=$(F $terminalDiff 12)|maxBalanceError=$(F $base.Schedule.MaxBalanceError 12)|maxRevenueAddError=$(F $base.Schedule.MaxRevenueAddError 12)"
    "AUDITSENS|$id|noBorrowReported=$(F $Results[$id].NoBorrow.PerShare)|noBorrowAudit=$(F $noBorrow.PerShare)|lowRateReported=$(F $Results[$id].LowRate.PerShare)|lowRateAudit=$(F $lowRate.PerShare)|highRateReported=$(F $Results[$id].HighRate.PerShare)|highRateAudit=$(F $highRate.PerShare)"
    "SENSITIVITY|$id|reportedTerminalOnlyP3=$(F $Results[$id].PreFade.PerShare)|correctP3HeldP4Onward=$(F $correctPreFade.PerShare)|hurdleCap=$(F $hurdleCap.PerShare)|hurdleCapEffect=$(F ($hurdleCap.PerShare-$base.PerShare))"
    "CORRECTED|$id|shares=$CorrectedShares|base=$(F $correctedShareValue)|baseEffect=$(F ($correctedShareValue-$base.PerShare))|preFade=$(F $fullyCorrectedPreFade)"
    "TERMINAL|$id|NOPAT=$(F $base.Terminal.NOPAT)|netInvestment=$(F $base.Terminal.NetInvestment)|RONIC=$(F $base.Terminal.RONIC 9)|hurdleCapNetInvestment=$(F $hurdleCap.Terminal.NetInvestment)|hurdleCapRONIC=$(F $hurdleCap.Terminal.RONIC 9)"
}

# Independently recompute O5 from its stated mechanism.
[decimal]$auditO5Revenue = 90000
[decimal]$auditO5EBIT = $auditO5Revenue * [decimal]'-0.20'
[decimal]$auditO5Interest = $OpeningDebtAtValuation * [decimal]'0.09'
[decimal]$auditO5NI = $auditO5EBIT - $auditO5Interest
[decimal]$auditO5OwnerCash = $auditO5NI + ($auditO5Revenue*[decimal]'0.08') - ($auditO5Revenue*[decimal]'0.01') - ($auditO5Revenue*[decimal]'0.05') - ($auditO5Revenue*[decimal]'0.50')
[decimal]$auditO5Unfloored = (($auditO5OwnerCash/(1+$R)) + $ExcessAssets) / $Shares
[decimal]$auditO5Value = if ($auditO5Unfloored -lt 0) { 0 } else { $auditO5Unfloored }
"AUDIT|O5|reported=$(F $O5PerShare)|recomputed=$(F $auditO5Value)|unfloored=$(F $auditO5Unfloored)|ownerCash=$(F $auditO5OwnerCash)"

[decimal]$probabilitySum = [decimal]'0.03'
foreach ($id in $Outcomes.Keys) { $probabilitySum += $Outcomes[$id].Probability }
"TOTAL|probability=$(F $probabilitySum 12)|reportedWeighted=$(F $weightedReported)|recomputedWeighted=$(F $weightedAudit)|correctedShareWeighted=$(F $weightedCorrectedShares)|reportedPreFadeWeighted=$(F $weightedReportedPreFade)|correctPreFadeWeighted=$(F $weightedCorrectPreFade)|fullyCorrectedPreFadeWeighted=$(F $weightedFullyCorrectedPreFade)|hurdleCapWeighted=$(F $weightedHurdleCap)"

# Price-sensitive alternative only: Q3 non-GAAP diluted weighted-average shares
# were 4.937bn; this is not adopted because it is a non-GAAP denominator.
foreach ($id in $Outcomes.Keys) {
    [decimal]$alt = $AuditResults[$id].Base.EquityPV / [decimal]4937
    "DILUTIONCHECK|$id|baseShares=$(F $AuditResults[$id].Base.PerShare)|shares4937=$(F $alt)|effect=$(F ($alt-$AuditResults[$id].Base.PerShare))"
}
