Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ADSK compare-stage diagnostics. Monetary values are USD millions except per-share amounts.
# The refute-stage script supplies the stated outcome drivers and corrected DCF function.
$null = . "$PSScriptRoot\04-refute-recompute.ps1"

[decimal]$Known = [decimal]7 / [decimal]4
if ($Known -ne [decimal]1.75) { throw 'Decimal arithmetic self-test failed.' }

# S&P Global consensus displayed by MarketScreener on 2026-11-13. The net-income
# series is GAAP; the separately displayed EPS series is adjusted/non-GAAP and is
# deliberately not used. EPS below is GAAP net income divided by this run's 210m shares.
$ConsensusAnnual = @(
    [pscustomobject]@{ FiscalYear='FY2027'; Revenue=[decimal]8324; NetIncome=[decimal]1798 },
    [pscustomobject]@{ FiscalYear='FY2028'; Revenue=[decimal]9242; NetIncome=[decimal]2020 },
    [pscustomobject]@{ FiscalYear='FY2029'; Revenue=[decimal]10208; NetIncome=[decimal]2433 }
)

# Rebase fiscal-year figures to the run's November 16-November 15 periods. With no
# public quarterly FY2028/FY2029 consensus, use the model's disclosed FY2027 seasonal
# weights consistently for revenue and net income.
[decimal]$Q4StubWeight = $P1Q4Fy27Fraction * $Fy27Q4Weight
[decimal]$FollowingFiscalWeight = $P1Fy28Weight

function Convert-ToModelPeriod {
    param([decimal]$CurrentFiscal, [decimal]$FollowingFiscal)
    return ($Q4StubWeight * $CurrentFiscal) + ($FollowingFiscalWeight * $FollowingFiscal)
}

$ConsensusPeriods = @(
    [pscustomobject]@{
        Period=1; EndDate='2027-11-15'
        Revenue=Convert-ToModelPeriod $ConsensusAnnual[0].Revenue $ConsensusAnnual[1].Revenue
        NetIncome=Convert-ToModelPeriod $ConsensusAnnual[0].NetIncome $ConsensusAnnual[1].NetIncome
    },
    [pscustomobject]@{
        Period=2; EndDate='2028-11-15'
        Revenue=Convert-ToModelPeriod $ConsensusAnnual[1].Revenue $ConsensusAnnual[2].Revenue
        NetIncome=Convert-ToModelPeriod $ConsensusAnnual[1].NetIncome $ConsensusAnnual[2].NetIncome
    }
)
foreach ($C in $ConsensusPeriods) { Add-Member -InputObject $C -NotePropertyName EPS -NotePropertyValue ($C.NetIncome / $Shares) }

function Get-CorrectedNearTermRows {
    param([Parameter(Mandatory=$true)][hashtable]$Outcome)
    [decimal]$Debt = $OpeningDebt
    [decimal]$Core = 0
    [decimal]$Platform = 0
    [decimal]$Operations = 0
    $Rows = @()
    for ($i=0; $i -lt 2; $i++) {
        if ($i -eq 0) {
            $Core=$Outcome.P1Core; $Platform=$Outcome.P1Platform; $Operations=$Outcome.P1Operations
        } else {
            $Core *= (1 + $Outcome.CoreGrowth[$i])
            $Platform *= (1 + $Outcome.PlatformGrowth[$i])
            $Operations *= (1 + $Outcome.OperationsGrowth[$i])
        }
        [decimal]$Revenue = $Core + $Platform + $Operations
        [decimal]$Ebit = $Revenue * $Outcome.OpMargin[$i]
        [decimal]$DebtInterest = $Debt * $InterestRates[$i]
        [decimal]$Pretax = $Ebit + $AnnualOperatingCashInterest - $DebtInterest
        [decimal]$Tax = if ($Pretax -gt 0) { $Pretax * $Outcome.Tax[$i] } else { 0 }
        [decimal]$NetIncome = $Pretax - $Tax
        [decimal]$NetInvestment = $Revenue * ($Outcome.Capex[$i] - $Outcome.DA[$i] + $Outcome.WC[$i] + $Outcome.Other[$i])
        [decimal]$NetBorrowing = $L * $NetInvestment
        $Rows += [pscustomobject]@{
            Id=$Outcome.Id; Period=$i+1; Revenue=$Revenue; Ebit=$Ebit
            CashInterest=$AnnualOperatingCashInterest; DebtInterest=$DebtInterest
            Tax=$Tax; NetIncome=$NetIncome; EPS=$NetIncome/$Shares
        }
        $Debt += $NetBorrowing
    }
    return $Rows
}

$NearTerm = @()
foreach ($O in $Outcomes) { $NearTerm += Get-CorrectedNearTermRows -Outcome $O }

$WeightedPeriods = @()
foreach ($Period in 1..2) {
    [decimal]$Revenue=0; [decimal]$NetIncome=0
    foreach ($O in $Outcomes) {
        $Row = $NearTerm | Where-Object { $_.Id -eq $O.Id -and $_.Period -eq $Period }
        $Revenue += $O.Probability * $Row.Revenue
        $NetIncome += $O.Probability * $Row.NetIncome
    }
    # O5's 1% funding-break path has no stable operating receipts and contributes zero.
    $WeightedPeriods += [pscustomobject]@{Period=$Period; Revenue=$Revenue; NetIncome=$NetIncome; EPS=$NetIncome/$Shares}
}

$CorePeriods = $NearTerm | Where-Object { $_.Id -eq 'O3' }
$GapRows = @()
foreach ($Period in 1..2) {
    $C = $ConsensusPeriods | Where-Object Period -eq $Period
    $M = $CorePeriods | Where-Object Period -eq $Period
    [decimal]$Gap = $C.NetIncome - $M.NetIncome
    [decimal]$Scale = ($C.Revenue - $M.Revenue) * ($M.NetIncome / $M.Revenue)
    [decimal]$UnallocatedBasisAndMargin = $Gap - $Scale
    $GapRows += [pscustomobject]@{
        Period=$Period; Gap=$Gap; Scale=$Scale
        Residual=$UnallocatedBasisAndMargin; Check=$Scale+$UnallocatedBasisAndMargin
    }
}

# Morningstar diagnostic conventions from its 2026-05-29 analyst report.
[decimal]$MorningstarWacc = [decimal]0.092
[decimal]$MorningstarStageTwoRonic = [decimal]0.07 / [decimal]0.10
[decimal]$MorningstarProjectedShares = 211

$Diagnostics = @()
[decimal]$SavedRonicReference = $TerminalRonicReference
foreach ($O in $Outcomes) {
    $Base = Get-RefuteValue -Outcome $O -IncludeOperatingCashInterest -CorrectTerminalRonic
    $Rate = Get-RefuteValue -Outcome $O -DiscountRate $MorningstarWacc -IncludeOperatingCashInterest -CorrectTerminalRonic
    $TerminalRonicReference = $MorningstarStageTwoRonic
    $Ronic = Get-RefuteValue -Outcome $O -IncludeOperatingCashInterest -CorrectTerminalRonic
    $TerminalRonicReference = $SavedRonicReference
    [decimal]$ShareValue = $Base.PerShare * $Shares / $MorningstarProjectedShares

    # Merely moving the perpetuity from year 10 to year 20 while retaining the same
    # terminal cash growth and return economics is an algebraic identity. Reproduce it.
    [decimal]$TerminalAtTen = $Base.TerminalOwnerCash / ($R - $O.G)
    [decimal]$ExtendedAtTen = 0
    [decimal]$DfExtension = 1
    [decimal]$Cash = $Base.TerminalOwnerCash
    for ($k=1; $k -le 10; $k++) {
        $DfExtension *= (1 + $R)
        $ExtendedAtTen += $Cash / $DfExtension
        $Cash *= (1 + $O.G)
    }
    # Cash is now period-21 cash; the terminal value sits at period 20.
    $ExtendedAtTen += ($Cash / ($R - $O.G)) / $DfExtension
    [decimal]$HorizonEffectPerShare = ($ExtendedAtTen - $TerminalAtTen) / $Shares

    $Diagnostics += [pscustomobject]@{
        Id=$O.Id; Probability=$O.Probability; Base=$Base.PerShare
        RateValue=$Rate.PerShare; RateEffect=$Rate.PerShare-$Base.PerShare
        RonicValue=$Ronic.PerShare; RonicEffect=$Ronic.PerShare-$Base.PerShare
        ShareValue=$ShareValue; ShareEffect=$ShareValue-$Base.PerShare
        HorizonEffect=$HorizonEffectPerShare
    }
}
$TerminalRonicReference = $SavedRonicReference

function Get-WeightedDiagnostic([string]$Property) {
    [decimal]$Total=0
    foreach ($Dg in $Diagnostics) { $Total += $Dg.Probability * [decimal]$Dg.$Property }
    return $Total # O5 remains zero.
}

'SELF TEST AND ALIGNMENT WEIGHTS'
"7 / 4 = $Known"
"q4_stub_weight=$($Q4StubWeight.ToString('0.000000000')); following_fiscal_weight=$($FollowingFiscalWeight.ToString('0.000000000')); total=$((($Q4StubWeight+$FollowingFiscalWeight)).ToString('0.000000000'))"
'RAW CONSENSUS INPUTS'
$ConsensusAnnual | Format-Table -AutoSize
'REBASED CONSENSUS'
$ConsensusPeriods | Format-Table -AutoSize
'CORRECTED MODEL NEAR TERM'
$NearTerm | Format-Table Id,Period,Revenue,Ebit,CashInterest,DebtInterest,Tax,NetIncome,EPS -AutoSize | Out-String -Width 220
'WEIGHTED MODEL NEAR TERM'
$WeightedPeriods | Format-Table -AutoSize
'O3 GAPS'
$GapRows | Format-Table -AutoSize
'OUTSIDE-METHOD DIAGNOSTICS'
$Diagnostics | Format-Table Id,Base,RateValue,RateEffect,RonicValue,RonicEffect,ShareValue,ShareEffect,HorizonEffect -AutoSize | Out-String -Width 240
"weighted_base=$((Get-WeightedDiagnostic 'Base').ToString('0.000000'))"
"weighted_rate_value=$((Get-WeightedDiagnostic 'RateValue').ToString('0.000000')); weighted_rate_effect=$((Get-WeightedDiagnostic 'RateEffect').ToString('0.000000'))"
"weighted_ronic_value=$((Get-WeightedDiagnostic 'RonicValue').ToString('0.000000')); weighted_ronic_effect=$((Get-WeightedDiagnostic 'RonicEffect').ToString('0.000000'))"
"weighted_share_value=$((Get-WeightedDiagnostic 'ShareValue').ToString('0.000000')); weighted_share_effect=$((Get-WeightedDiagnostic 'ShareEffect').ToString('0.000000'))"
"weighted_horizon_effect=$((Get-WeightedDiagnostic 'HorizonEffect').ToString('0.000000000'))"
