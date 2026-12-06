Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Independent stage-04 reconstruction of the stated NTLA stage-03 drivers.
# USD millions except per-share amounts. This script does not import or call
# any function or calculated output from 03-model-dcf.ps1.

[decimal]$Treasury10Y = 0.0510
[decimal]$ERP = 0.0441
[decimal]$R = $Treasury10Y + $ERP
[decimal]$G = 0
[decimal]$DebtRate = 0.111
[decimal]$Shares = 152.357158
[decimal]$ReportedExcess = 426.304
[decimal]$StubCashUse = (85.430 + 0.888) * 43 / 92
[decimal]$ExcessAtValuation = $ReportedExcess - $StubCashUse
[decimal]$DebtOpening = 73.731
[decimal]$BookEquity = 613.089
[decimal]$ICOpening = $BookEquity + $DebtOpening - $ReportedExcess
[decimal]$L = $DebtOpening / $ICOpening
[decimal]$PPEOpening = 13.919
[decimal]$NWCOpening = 7.499 + 24.741 - 12.553 - 46.774
[decimal]$OperatingCash = 200
[decimal]$OtherOpening = $ICOpening - $OperatingCash - $PPEOpening - $NWCOpening

[decimal]$Control = 1
1..2 | ForEach-Object { $Control *= [decimal]1.10 }
if ($Control -ne [decimal]1.21) { throw "Decimal control failed" }

function DecArray([string]$Values) {
    return @($Values.Split(',') | ForEach-Object { [decimal]$_.Trim() })
}

function New-Case {
    param(
        [string]$Id, [decimal]$Probability, [decimal[]]$HAEVolume,
        [decimal]$HAEPrice, [decimal]$HAEGrowth, [decimal[]]$NexVolume,
        [decimal]$NexPrice, [decimal]$NexGrowth, [decimal[]]$Collab,
        [decimal[]]$EBIT, [decimal[]]$DA, [decimal[]]$Capex,
        [decimal]$WCRatio, [decimal]$FinanceShare, [decimal]$DebtCap,
        [bool]$RepayAtFive, [bool]$Terminal, [decimal]$Growth,
        [int]$ExitAfter
    )
    [pscustomobject]@{
        Id=$Id; Probability=$Probability; HAEVolume=$HAEVolume
        HAEPrice=$HAEPrice; HAEGrowth=$HAEGrowth; NexVolume=$NexVolume
        NexPrice=$NexPrice; NexGrowth=$NexGrowth; Collab=$Collab
        EBIT=$EBIT; DA=$DA; Capex=$Capex; WCRatio=$WCRatio
        FinanceShare=$FinanceShare; DebtCap=$DebtCap
        RepayAtFive=$RepayAtFive; Terminal=$Terminal; Growth=$Growth
        ExitAfter=$ExitAfter
    }
}

$Z = DecArray '0,0,0,0,0,0,0,0,0,0'
$BroadHAE = DecArray '50,300,600,750,700,600,500,425,390,380'
$NicheHAE = DecArray '5,40,100,160,190,150,100,70,60,59'
$DualNex = DecArray '0,0,25,150,400,700,950,1100,1150,1150'
$RescueNex = DecArray '0,0,0,50,250,550,800,950,1025,1050'

$Cases = @(
    (New-Case 'O1' .20 $BroadHAE 2.25 .02 $DualNex 1.75 .02 `
        (DecArray '20,15,10,8,8,8,8,8,8,8') `
        (DecArray '-460,-250,-100,100,350,600,700,600,450,330') `
        (DecArray '7.692,8,10,14,20,28,35,42,46,47') `
        (DecArray '5,12,22,35,45,50,55,55,50,45') `
        .12 $L 400 $false $true .015 0),
    (New-Case 'O2' .32 $BroadHAE 2.25 .02 $Z 1.75 .02 `
        (DecArray '20,15,10,8,8,8,8,8,8,8') `
        (DecArray '-460,-250,-80,100,260,330,300,240,180,120') `
        (DecArray '7.692,8,9,11,15,20,24,27,28,27') `
        (DecArray '5,10,18,25,32,35,35,32,28,25') `
        .12 $L 400 $false $true .005 0),
    (New-Case 'O3' .20 $NicheHAE 2.00 .01 $Z 1.75 .02 `
        (DecArray '20,15,10,8,8,8,8,8,8,8') `
        (DecArray '-420,-300,-200,-100,-30,0,8,8,6,5') `
        (DecArray '7.692,7,7,8,9,10,10,9,8,7') `
        (DecArray '5,6,8,10,12,12,10,8,7,6') `
        .15 $L 150 $true $true 0 0),
    (New-Case 'O4' .08 $Z 2.25 .02 $RescueNex 1.75 .02 `
        (DecArray '20,15,10,8,8,8,8,8,8,8') `
        (DecArray '-420,-330,-280,-240,-150,0,180,280,250,200') `
        (DecArray '7.692,7,7,8,10,14,20,28,34,38') `
        (DecArray '4,5,8,15,25,35,45,48,45,40') `
        .12 0 75 $true $true .03 0),
    (New-Case 'O5' .14 $Z 2.25 .02 $Z 1.75 .02 `
        (DecArray '20,15,10,60,10,10,40,10,10,10') `
        (DecArray '-350,-220,-140,-100,-80,-60,-40,-30,-20,-10') `
        (DecArray '7,5,3,2,2,2,2,2,2,2') `
        (DecArray '3,2,2,2,2,2,2,2,2,2') `
        0 0 75 $true $false 0 0),
    (New-Case 'O6' .06 $Z 2.25 .02 $Z 1.75 .02 `
        (DecArray '15,5,0,0,0,0,0,0,0,0') `
        (DecArray '-420,-180,0,0,0,0,0,0,0,0') `
        (DecArray '7,5,0,0,0,0,0,0,0,0') `
        (DecArray '3,1,0,0,0,0,0,0,0,0') `
        0 0 75 $false $false 0 2)
)

function GrowthFactor([decimal]$Rate, [int]$Periods) {
    [decimal]$Factor = 1
    if ($Periods -gt 0) { 1..$Periods | ForEach-Object { $Factor *= (1 + $Rate) } }
    return $Factor
}

$Results = @()
foreach ($Case in $Cases) {
    [decimal]$Debt = $DebtOpening
    [decimal]$IC = $ICOpening
    [decimal]$PPE = $PPEOpening
    [decimal]$NWC = $NWCOpening
    [decimal]$Factor = 1
    [decimal]$PVExplicit = 0
    $Rows = @()

    for ($i=0; $i -lt 10; $i++) {
        [int]$T = $i + 1
        if ($Case.ExitAfter -gt 0 -and $T -gt $Case.ExitAfter) {
            $Factor *= (1 + $R)
            $Rows += [pscustomobject]@{T=$T; Revenue=[decimal]0; Interest=[decimal]0; Tax=[decimal]0; OwnerCash=[decimal]0; Debt=[decimal]0; IC=[decimal]0; BSGap=[decimal]0}
            continue
        }

        [decimal]$HAERevenue = $Case.HAEVolume[$i] * $Case.HAEPrice * (GrowthFactor $Case.HAEGrowth $i)
        [int]$NexPricePeriods = [math]::Max(0, $i - 2)
        [decimal]$NexRevenue = $Case.NexVolume[$i] * $Case.NexPrice * (GrowthFactor $Case.NexGrowth $NexPricePeriods) * .75
        [decimal]$Revenue = $HAERevenue + $NexRevenue + $Case.Collab[$i]
        [decimal]$Interest = $Debt * $DebtRate
        # The stated schedule has no explicit cash tax in any outcome.
        [decimal]$Tax = 0
        [decimal]$NetIncome = $Case.EBIT[$i] - $Interest - $Tax
        [decimal]$NewNWC = ($HAERevenue + $NexRevenue) * $Case.WCRatio
        [decimal]$WCInvestment = $NewNWC - $NWC
        [decimal]$NetInvestment = $Case.Capex[$i] - $Case.DA[$i] + $WCInvestment
        [decimal]$NetBorrowing = $Case.FinanceShare * $NetInvestment
        if ($Debt + $NetBorrowing -gt $Case.DebtCap) { $NetBorrowing = $Case.DebtCap - $Debt }
        if ($Debt + $NetBorrowing -lt 0) { $NetBorrowing = -$Debt }
        if ($Case.RepayAtFive -and $T -eq 5) { $NetBorrowing = -$Debt }
        [decimal]$OwnerCash = $NetIncome + $Case.DA[$i] - $Case.Capex[$i] - $WCInvestment + $NetBorrowing

        $Debt += $NetBorrowing
        $IC += $NetInvestment
        $PPE += $Case.Capex[$i] - $Case.DA[$i]
        $NWC = $NewNWC
        [decimal]$Equity = $IC - $Debt
        [decimal]$BSGap = $IC - ($OperatingCash + $PPE + $NWC + $OtherOpening)
        if ([math]::Abs([double]$BSGap) -gt 0.0000001) { throw "$($Case.Id) T$T asset-side balance gap $BSGap" }
        if ([math]::Abs([double]($IC - ($Debt + $Equity))) -gt 0.0000001) { throw "$($Case.Id) T$T liability-side balance gap" }
        $Factor *= (1 + $R)
        $PVExplicit += $OwnerCash / $Factor
        $Rows += [pscustomobject]@{T=$T; Revenue=$Revenue; Interest=$Interest; Tax=$Tax; OwnerCash=$OwnerCash; Debt=$Debt; IC=$IC; BSGap=$BSGap}
    }

    [decimal]$TV = 0
    [decimal]$PVTV = 0
    if ($Case.Terminal) {
        $Last = $Rows[9]
        [decimal]$Margin = $Case.EBIT[9] / $Last.Revenue
        [decimal]$TerminalRevenue = $Last.Revenue * (1 + $Case.Growth)
        [decimal]$TerminalEBIT = $TerminalRevenue * $Margin
        [decimal]$NOPAT10 = $Case.EBIT[9] * .75
        [decimal]$TerminalNetInvestment = 0
        if ($Case.Growth -ne 0) { $TerminalNetInvestment = $NOPAT10 * $Case.Growth / $R }
        [decimal]$TerminalDA = $Case.DA[9] * (1 + $Case.Growth)
        [decimal]$TerminalWCInvestment = $NWC * $Case.Growth
        [decimal]$TerminalCapex = $TerminalDA + $TerminalNetInvestment - $TerminalWCInvestment
        [decimal]$TerminalBorrowing = $Case.FinanceShare * $TerminalNetInvestment
        [decimal]$TerminalPretax = $TerminalEBIT - $Debt * $DebtRate
        [decimal]$TerminalTax = 0
        if ($TerminalPretax -gt 0) { $TerminalTax = $TerminalPretax * .25 }
        [decimal]$TerminalOwnerCash = $TerminalPretax - $TerminalTax + $TerminalDA - $TerminalCapex - $TerminalWCInvestment + $TerminalBorrowing
        $TV = $TerminalOwnerCash / ($R - $Case.Growth)
        $PVTV = $TV / $Factor
    }
    [decimal]$Unfloored = $ExcessAtValuation + $PVExplicit + $PVTV
    [decimal]$EquityValue = [math]::Max([decimal]0, $Unfloored)
    [decimal]$PerShare = $EquityValue / $Shares
    $Results += [pscustomobject]@{Id=$Case.Id; Probability=$Case.Probability; Rows=$Rows; PVExplicit=$PVExplicit; TV=$TV; PVTV=$PVTV; Unfloored=$Unfloored; PerShare=$PerShare}
}

[decimal]$ProbabilityTotal = 0
[decimal]$Weighted = 0
foreach ($Result in $Results) {
    $ProbabilityTotal += $Result.Probability
    $Weighted += $Result.Probability * $Result.PerShare
    Write-Output ("{0}|pv_explicit={1:F6}|tv={2:F6}|pv_tv={3:F6}|unfloored={4:F6}|per_share={5:F6}" -f $Result.Id,$Result.PVExplicit,$Result.TV,$Result.PVTV,$Result.Unfloored,$Result.PerShare)
}
if ($ProbabilityTotal -ne [decimal]1) { throw "Probability total $ProbabilityTotal" }
Write-Output ("CONTROL={0:F4}|R={1:P4}|stub={2:F6}|excess={3:F6}|IC={4:F6}|L={5:P8}|prob={6:F10}|weighted={7:F6}" -f $Control,$R,$StubCashUse,$ExcessAtValuation,$ICOpening,$L,$ProbabilityTotal,$Weighted)

# Zero-stub-use sensitivity: actual 10/1-11/12 cash use was not reported.
[decimal]$StubPerShare = $StubCashUse / $Shares
[decimal]$ZeroStubWeighted = 0
foreach ($Result in $Results) {
    [decimal]$ZeroStubPS = [math]::Max([decimal]0,($Result.Unfloored+$StubCashUse))/$Shares
    $ZeroStubWeighted += $Result.Probability*$ZeroStubPS
    Write-Output ("ZERO_STUB|{0}|per_share={1:F6}|effect={2:F6}" -f $Result.Id,$ZeroStubPS,($ZeroStubPS-$Result.PerShare))
}
Write-Output ("ZERO_STUB|per_share_input={0:F6}|weighted={1:F6}|weighted_effect={2:F6}" -f $StubPerShare,$ZeroStubWeighted,($ZeroStubWeighted-$Weighted))

# Standalone maturity-cash sensitivity: O3/O4/O5 repay the reported carrying
# amount in T5, while the filing shows $75.000 principal plus a recorded
# $3.563 exit fee due, versus the $73.731 opening carrying amount. This is not
# applied as a correction because the model simultaneously charges the 11.1%
# effective rate (which embeds discount/fee accretion) as an owner-cash cost;
# the filing does not provide a future contractual cash-rate/accretion split.
[decimal]$MaturityCashObligation = 75.000 + 3.563
[decimal]$RepaymentOmission = $MaturityCashObligation - $DebtOpening
[decimal]$DF5 = 1
1..5 | ForEach-Object { $DF5 *= (1 + $R) }
[decimal]$PVRepaymentOmission = $RepaymentOmission / $DF5
[decimal]$PerShareRepaymentOmission = $PVRepaymentOmission / $Shares
[decimal]$MaturityOnlyWeighted = $Weighted
foreach ($Result in $Results) {
    [decimal]$MaturityOnlyUnfloored = $Result.Unfloored
    if ($Result.Id -in @('O3','O4','O5')) { $MaturityOnlyUnfloored -= $PVRepaymentOmission }
    [decimal]$MaturityOnlyPerShare = [math]::Max([decimal]0,$MaturityOnlyUnfloored) / $Shares
    $MaturityOnlyWeighted += $Result.Probability * ($MaturityOnlyPerShare - $Result.PerShare)
    Write-Output ("MATURITY_ONLY|{0}|unfloored={1:F6}|per_share={2:F6}|effect={3:F6}" -f $Result.Id,$MaturityOnlyUnfloored,$MaturityOnlyPerShare,($MaturityOnlyPerShare-$Result.PerShare))
}
Write-Output ("DEBT_SENSITIVITY|cash_obligation={0:F3}|carrying={1:F3}|omission={2:F3}|df5={3:F9}|pv={4:F6}|per_share={5:F6}|maturity_only_weighted={6:F6}|weighted_effect={7:F6}" -f $MaturityCashObligation,$DebtOpening,$RepaymentOmission,$DF5,$PVRepaymentOmission,$PerShareRepaymentOmission,$MaturityOnlyWeighted,($MaturityOnlyWeighted-$Weighted))

# Tax robustness check: do not create any new NOL from forecast book losses.
# Use only the tax attributes reported at FY2025 and the model's 80% rule.
for ($c=0; $c -lt $Cases.Count; $c++) {
    $Case = $Cases[$c]
    $Result = $Results[$c]
    [decimal]$Pre2018 = 36.9
    [decimal]$Post2017 = 1634.4
    [decimal]$Credits = 175.5
    [decimal]$TotalTax = 0
    for ($i=0; $i -lt 10; $i++) {
        if ($Case.ExitAfter -gt 0 -and ($i+1) -gt $Case.ExitAfter) { continue }
        [decimal]$Pretax = $Case.EBIT[$i] - $Result.Rows[$i].Interest
        if ($Pretax -le 0) { continue }
        [decimal]$PreUse = [math]::Min($Pre2018,$Pretax)
        $Pre2018 -= $PreUse
        [decimal]$Remaining = $Pretax - $PreUse
        [decimal]$PostUse = [math]::Min($Post2017,[math]::Min($Remaining,$Pretax*.80))
        $Post2017 -= $PostUse
        [decimal]$GrossTax = ($Pretax-$PreUse-$PostUse)*.25
        [decimal]$CreditUse = [math]::Min($Credits,$GrossTax)
        $Credits -= $CreditUse
        $TotalTax += ($GrossTax-$CreditUse)
    }
    Write-Output ("TAX_ROBUSTNESS|{0}|explicit_tax={1:F6}|pre_NOL={2:F6}|post_NOL={3:F6}|credits={4:F6}" -f $Case.Id,$TotalTax,$Pre2018,$Post2017,$Credits)
}

# Reproduce the model's own tax-attribute roll, including its assumption that
# each forecast book pretax loss creates an equal post-2017 tax NOL.
for ($c=0; $c -lt $Cases.Count; $c++) {
    $Case = $Cases[$c]
    $Result = $Results[$c]
    [decimal]$Pre2018 = 36.9
    [decimal]$Post2017 = 1634.4
    [decimal]$Credits = 175.5
    for ($i=0; $i -lt 10; $i++) {
        if ($Case.ExitAfter -gt 0 -and ($i+1) -gt $Case.ExitAfter) { continue }
        [decimal]$Pretax = $Case.EBIT[$i] - $Result.Rows[$i].Interest
        if ($Pretax -le 0) { $Post2017 += -$Pretax; continue }
        [decimal]$PreUse = [math]::Min($Pre2018,$Pretax)
        $Pre2018 -= $PreUse
        [decimal]$Remaining = $Pretax - $PreUse
        [decimal]$PostUse = [math]::Min($Post2017,[math]::Min($Remaining,$Pretax*.80))
        $Post2017 -= $PostUse
        [decimal]$GrossTax = ($Pretax-$PreUse-$PostUse)*.25
        [decimal]$CreditUse = [math]::Min($Credits,$GrossTax)
        $Credits -= $CreditUse
        if ($Case.Id -eq 'O1') { Write-Output ("TAX_MODEL_ROLL|{0}|T={1}|pretax={2:F6}|tax={3:F6}|pre_NOL={4:F6}|post_NOL={5:F6}|credits={6:F6}" -f $Case.Id,($i+1),$Pretax,($GrossTax-$CreditUse),$Pre2018,$Post2017,$Credits) }
    }
}
