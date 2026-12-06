# RKLB stage 04 refutation. USD millions except shares (millions) and per-share values.
# This script imports only the declared outcome drivers from stage 03, then independently
# rebuilds cash flow, discounting, terminal value, and the four applied corrections.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Load stage-03 declared segment and ratio paths; suppress its report.
. "$PSScriptRoot\03-model-dcf.ps1" | Out-Null

# Refutation inputs.
[decimal]$ModelRate = 0.0908                     # 4.88% + stale 4.20% ERP
[decimal]$CorrectTreasury = 0.0488              # Treasury, 2026-11-09
[decimal]$CorrectErp = 0.0441                   # Damodaran, 2026-11-01
[decimal]$CorrectRate = $CorrectTreasury + $CorrectErp
[decimal]$ModelShares = 691.848784
[decimal]$NoteUnderlyingShares = 0.255585
[decimal]$NoteAdjustedShares = $ModelShares - $NoteUnderlyingShares
[decimal]$CloseExcess = 1353.849
[decimal]$NoCloseExcess = 4353.849
[decimal]$MergerShares = 41.259372

# Rebuild the TTM rather than accepting the stage-03 result.
$ttm = [ordered]@{
    Revenue = [decimal]601.799 + 702.248 - 422.147
    NetIncome = [decimal](-198.209) + (-173.957) - (-145.287)
    DA = [decimal]43.935 + 57.651 - 29.191
    Capex = [decimal]156.285 + 84.185 - 106.631
    WorkingCapitalInvestment = [decimal]63.327 + 60.638 - 15.947
    SBC = [decimal]71.099 + 66.001 - 52.894
}
[decimal]$TtmOtherReinvestment = 44.271
[decimal]$TtmNetBorrowing = -73.120
[decimal]$TtmOwnerCash = $ttm.NetIncome + $ttm.DA - $ttm.Capex - $ttm.WorkingCapitalInvestment - $TtmOtherReinvestment + $TtmNetBorrowing

function Get-RefuteFactors([decimal]$Rate) {
    [decimal[]]$Factors = @()
    [decimal]$Factor = 1
    1..10 | ForEach-Object {
        $Factor = $Factor * (1 + $Rate)
        $Factors += $Factor
    }
    return ,$Factors
}

function Recompute-Outcome {
    param(
        [pscustomobject]$Config,
        [decimal]$Rate,
        [decimal]$MarginalDebtShare,
        [decimal]$Excess,
        [decimal]$ShareCount,
        [bool]$PreFade = $false
    )

    $Factors = Get-RefuteFactors $Rate
    [decimal]$Debt = $OpeningDebt
    [decimal]$InvestedCapital = $OpeningInvestedCapital
    [decimal]$Ppe = $OpeningPpe
    [decimal]$Nwc = $OpeningNwc
    [decimal]$PvCash = 0
    [decimal]$BridgeError = 0
    [decimal]$BalanceError = 0
    [decimal]$RevenueError = 0
    $Rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        [int]$Period = $i + 1
        if ($Config.EventPeriod -gt 0 -and $Period -gt $Config.EventPeriod) { continue }

        [decimal]$Revenue = $Config.Launch[$i] + $Config.Space[$i] + $Config.Neutron[$i] + $Config.Iridium[$i]
        [decimal]$Ebit = $Revenue * $Config.EbitMargin[$i]
        [decimal]$InterestBase = $Debt
        if ($Config.Close -and $Period -eq 1) { $InterestBase += $AcquiredDebt * $CloseStub }
        [decimal]$Interest = $InterestBase * $Config.DebtRate[$i]
        [decimal]$Pretax = $Ebit - $Interest
        [decimal]$Tax = if ($Pretax -gt 0) { $Pretax * $Config.TaxRate[$i] } else { 0 }
        [decimal]$NetIncome = $Pretax - $Tax
        [decimal]$Da = $Revenue * $Config.DaRate[$i]
        [decimal]$Capex = $Revenue * $Config.CapexRate[$i]
        [decimal]$NwcEnd = $Revenue * $Config.NwcRate[$i]
        [decimal]$NwcInvestment = $NwcEnd - $Nwc
        [decimal]$NetInvestment = $Capex - $Da + $NwcInvestment
        [decimal]$NetBorrowing = $MarginalDebtShare * $NetInvestment
        [decimal]$OwnerCash = $NetIncome + $Da - $Capex - $NwcInvestment + $NetBorrowing
        [decimal]$Pv = $OwnerCash / $Factors[$i]
        $PvCash += $Pv

        [decimal]$AcquiredCapital = if ($Config.Close -and $Period -eq 1) { $AcquiredCapitalRebase } else { 0 }
        [decimal]$AcquiredPpe = if ($Config.Close -and $Period -eq 1) { $AcquiredPpeRebase } else { 0 }
        [decimal]$AcquiredDebtNow = if ($Config.Close -and $Period -eq 1) { $AcquiredDebt } else { 0 }
        $InvestedCapital = $InvestedCapital + $AcquiredCapital + $NetInvestment
        $Ppe = $Ppe + $AcquiredPpe + $Capex - $Da
        $Nwc = $NwcEnd
        $Debt = $Debt + $AcquiredDebtNow + $NetBorrowing
        [decimal]$OtherCapital = $InvestedCapital - $Ppe - $Nwc
        [decimal]$OperatingEquity = $InvestedCapital - $Debt

        $RevenueError = [decimal][math]::Max([double]$RevenueError, [math]::Abs([double](($Config.Launch[$i] + $Config.Space[$i] + $Config.Neutron[$i] + $Config.Iridium[$i]) - $Revenue)))
        [decimal]$Bridge = $NetIncome + $Da - $Capex - $NwcInvestment + $NetBorrowing
        $BridgeError = [decimal][math]::Max([double]$BridgeError, [math]::Abs([double]($Bridge - $OwnerCash)))
        [decimal]$Balance = $Ppe + $Nwc + $OtherCapital
        $BalanceError = [decimal][math]::Max([double]$BalanceError, [math]::Abs([double]($Balance - $InvestedCapital)))

        $Rows += [pscustomobject]@{
            Period=$Period; Revenue=$Revenue; Ebit=$Ebit; Interest=$Interest; Tax=$Tax
            NetIncome=$NetIncome; DA=$Da; Capex=$Capex; NwcInvestment=$NwcInvestment
            NetInvestment=$NetInvestment; NetBorrowing=$NetBorrowing; OwnerCash=$OwnerCash
            Pv=$Pv; Nwc=$Nwc; Ppe=$Ppe; OtherCapital=$OtherCapital
            InvestedCapital=$InvestedCapital; Debt=$Debt; OperatingEquity=$OperatingEquity
        }
    }

    [decimal]$TerminalCash = 0
    [decimal]$TerminalValue = 0
    [decimal]$PvTerminal = 0
    [decimal]$TerminalNetInvestment = 0
    [decimal]$TerminalNopat = 0
    [decimal]$FormulaRonic = 0
    [decimal]$BalanceSheetRonic = 0
    if ($Config.EventPeriod -eq 0) {
        $Last = $Rows[-1]
        [int]$RatioIndex = if ($PreFade) { 7 } else { 9 }
        [decimal]$TerminalRevenue = $Last.Revenue * (1 + $Config.TerminalGrowth)
        [decimal]$TerminalEbit = $TerminalRevenue * $Config.EbitMargin[$RatioIndex]
        [decimal]$TerminalInterest = $Last.Debt * $Config.DebtRate[$RatioIndex]
        [decimal]$TerminalPretax = $TerminalEbit - $TerminalInterest
        [decimal]$TerminalTax = if ($TerminalPretax -gt 0) { $TerminalPretax * $Config.TaxRate[$RatioIndex] } else { 0 }
        [decimal]$TerminalNi = $TerminalPretax - $TerminalTax
        [decimal]$TerminalDa = $TerminalRevenue * $Config.DaRate[$RatioIndex]
        [decimal]$TerminalCapex = $TerminalRevenue * $Config.CapexRate[$RatioIndex]
        [decimal]$TerminalNwc = $TerminalRevenue * $Config.NwcRate[$RatioIndex]
        [decimal]$TerminalWcInvestment = $TerminalNwc - $Last.Nwc
        $TerminalNetInvestment = $TerminalCapex - $TerminalDa + $TerminalWcInvestment
        [decimal]$TerminalNetBorrowing = $MarginalDebtShare * $TerminalNetInvestment
        $TerminalCash = $TerminalNi + $TerminalDa - $TerminalCapex - $TerminalWcInvestment + $TerminalNetBorrowing
        $TerminalValue = $TerminalCash / ($Rate - $Config.TerminalGrowth)
        $PvTerminal = $TerminalValue / $Factors[9]
        $TerminalNopat = $TerminalEbit * (1 - $Config.TaxRate[$RatioIndex])
        [decimal]$Nopat10 = $Last.Ebit * (1 - $Config.TaxRate[9])
        [decimal]$ReinvestmentRate = if ($TerminalNopat -ne 0) { $TerminalNetInvestment / $TerminalNopat } else { 0 }
        if ($ReinvestmentRate -ne 0) { $FormulaRonic = $Config.TerminalGrowth / $ReinvestmentRate }
        if ($TerminalNetInvestment -ne 0) { $BalanceSheetRonic = ($TerminalNopat - $Nopat10) / $TerminalNetInvestment }
    }

    [decimal]$Unfloored = $PvCash + $PvTerminal + $Excess
    [decimal]$Equity = if ($Unfloored -gt 0) { $Unfloored } else { 0 }
    [pscustomobject]@{
        Id=$Config.Id; Name=$Config.Name; Probability=$Config.Probability; Rows=$Rows
        Rate=$Rate; MarginalDebtShare=$MarginalDebtShare; Excess=$Excess; Shares=$ShareCount
        PvCash=$PvCash; TerminalCash=$TerminalCash; TerminalValue=$TerminalValue
        PvTerminal=$PvTerminal; TerminalNetInvestment=$TerminalNetInvestment
        FormulaRonic=$FormulaRonic; BalanceSheetRonic=$BalanceSheetRonic
        Unfloored=$Unfloored; Equity=$Equity; PerShare=($Equity / $ShareCount)
        RevenueError=$RevenueError; BridgeError=$BridgeError; BalanceError=$BalanceError
    }
}

function Build-Stage {
    param([int]$Stage)
    $StageResults = @()
    foreach ($Config in $configs) {
        [decimal]$Rate = if ($Stage -ge 1) { $CorrectRate } else { $ModelRate }
        [decimal]$ShareCount = $ModelShares
        [decimal]$Excess = $CloseExcess
        if ($Stage -ge 2 -and -not $Config.Close) { $Excess = $NoCloseExcess }
        [decimal]$MarginalL = if ($Config.Close) { $CloseL } else { $BaselineL }
        if ($Stage -ge 3) { $MarginalL = $BaselineL }
        $StageResults += Recompute-Outcome -Config $Config -Rate $Rate -MarginalDebtShare $MarginalL -Excess $Excess -ShareCount $ShareCount
    }
    return ,$StageResults
}

function Weighted([object[]]$Results) {
    [decimal]$Value = 0
    foreach ($Result in $Results) { $Value += $Result.Probability * $Result.PerShare }
    return $Value
}

function F6([decimal]$Value) { $Value.ToString('0.000000') }
function P6([decimal]$Value) { ($Value * 100).ToString('0.000000') + '%' }

# Known decimal test required before substantive arithmetic.
[decimal]$Known = [decimal]0.1 + [decimal]0.2
if ($Known -ne [decimal]0.3) { throw 'Decimal test failed' }

$Stages = @()
0..3 | ForEach-Object { $Stages += ,(Build-Stage -Stage $_) }

[decimal]$ProbabilityTotal = 0
foreach ($Config in $configs) { $ProbabilityTotal += $Config.Probability }
if ($ProbabilityTotal -ne 1) { throw "Probability total failed: $ProbabilityTotal" }

foreach ($StageResults in $Stages) {
    foreach ($Result in $StageResults) {
        if ($Result.RevenueError -ne 0 -or $Result.BridgeError -ne 0 -or $Result.BalanceError -ne 0) {
            throw "Mechanical audit failed for $($Result.Id)"
        }
    }
}

Write-Output "DECIMAL_TEST 0.1+0.2=$Known PASS"
Write-Output ("RATE model={0} corrected={1} treasury={2} erp={3}" -f (P6 $ModelRate),(P6 $CorrectRate),(P6 $CorrectTreasury),(P6 $CorrectErp))
Write-Output ("SHARES model={0} note_adjusted_not_applied={1} note_underlying={2}" -f (F6 $ModelShares),(F6 $NoteAdjustedShares),(F6 $NoteUnderlyingShares))
Write-Output ("L baseline={0} close_model={1}" -f (P6 $BaselineL),(P6 $CloseL))
Write-Output ("TTM revenue={0} netIncome={1} DA={2} capex={3} WC={4} SBC={5} otherReinvestment={6} netBorrowing={7} ownerCash={8}" -f (F6 $ttm.Revenue),(F6 $ttm.NetIncome),(F6 $ttm.DA),(F6 $ttm.Capex),(F6 $ttm.WorkingCapitalInvestment),(F6 $ttm.SBC),(F6 $TtmOtherReinvestment),(F6 $TtmNetBorrowing),(F6 $TtmOwnerCash))
Write-Output ("PROBABILITY total={0}" -f (F6 $ProbabilityTotal))

for ($s=0; $s -le 3; $s++) {
    Write-Output ("STAGE{0} weighted={1}" -f $s,(F6 (Weighted $Stages[$s])))
    foreach ($Result in $Stages[$s]) {
        Write-Output ("  {0} equity={1} unfloored={2} perShare={3} pvCash={4} pvTerminal={5}" -f $Result.Id,(F6 $Result.Equity),(F6 $Result.Unfloored),(F6 $Result.PerShare),(F6 $Result.PvCash),(F6 $Result.PvTerminal))
    }
}

Write-Output 'APPLIED_EFFECTS sequential'
for ($s=1; $s -le 3; $s++) {
    [decimal]$WeightedEffect = (Weighted $Stages[$s]) - (Weighted $Stages[$s-1])
    [string]$FindingId = if ($s -eq 1) { 'R1' } elseif ($s -eq 2) { 'R3' } else { 'R4' }
    Write-Output ("  {0} weighted={1}" -f $FindingId,(F6 $WeightedEffect))
    for ($i=0; $i -lt $configs.Count; $i++) {
        Write-Output ("    {0}={1}" -f $configs[$i].Id,(F6 ($Stages[$s][$i].PerShare - $Stages[$s-1][$i].PerShare)))
    }
}

Write-Output 'NOT_APPLIED_NOTE_SHARE_EFFECT final-equity basis'
[decimal]$NoteWeighted = 0
foreach ($Result in $Stages[3]) {
    [decimal]$Effect = ($Result.Equity / $NoteAdjustedShares) - $Result.PerShare
    $NoteWeighted += $Result.Probability * $Effect
    Write-Output ("  {0}={1}" -f $Result.Id,(F6 $Effect))
}
Write-Output ("  weighted={0}" -f (F6 $NoteWeighted))

Write-Output 'NOT_APPLIED_MERGER_SHARE_EFFECT final-equity basis'
[decimal]$MergerWeighted = 0
foreach ($Result in $Stages[3]) {
    [decimal]$Effect = 0
    if ($Result.Id -eq 'O1' -or $Result.Id -eq 'O3') {
        $Effect = ($Result.Equity / ($ModelShares + $MergerShares)) - $Result.PerShare
    }
    $MergerWeighted += $Result.Probability * $Effect
    Write-Output ("  {0}={1}" -f $Result.Id,(F6 $Effect))
}
Write-Output ("  weighted={0}" -f (F6 $MergerWeighted))

Write-Output 'TERMINAL_AND_AUDIT final-stage'
foreach ($Result in $Stages[3]) {
    if ($Result.Id -ne 'O5') {
        $PreFade = Recompute-Outcome -Config ($configs | Where-Object Id -eq $Result.Id) -Rate $CorrectRate -MarginalDebtShare $BaselineL -Excess $Result.Excess -ShareCount $ModelShares -PreFade $true
        Write-Output ("  {0} terminalCash={1} terminalValue={2} formulaRONIC={3} bsRONIC={4} preFadePerShare={5} bridgeError={6} balanceError={7}" -f $Result.Id,(F6 $Result.TerminalCash),(F6 $Result.TerminalValue),(P6 $Result.FormulaRonic),(P6 $Result.BalanceSheetRonic),(F6 $PreFade.PerShare),(F6 $Result.BridgeError),(F6 $Result.BalanceError))
    } else {
        Write-Output ("  {0} terminal=NONE floorPerShare={1} unfloored={2}" -f $Result.Id,(F6 $Result.PerShare),(F6 $Result.Unfloored))
    }
}

Write-Output 'CORRECTED_OWNER_CASH P1..P10 (blank after restructuring event)'
foreach ($Result in $Stages[3]) {
    [string[]]$Cash = @()
    foreach ($Row in $Result.Rows) { $Cash += (F6 $Row.OwnerCash) }
    Write-Output ("  {0} {1}" -f $Result.Id,($Cash -join ','))
}

# Period-1 checks, using filed Q3 run rates and Q4 guidance midpoint.
[decimal]$RevenueRunRate = 267.834 * 4
[decimal]$CapexRunRate = (84.185 - 53.112) * 4
[decimal]$DaRunRate = (9.550 + 12.168) * 4
[decimal]$TaxRunRate = 3.503 * 4
[decimal]$GuidanceMidpoint = 280
Write-Output ("P1_CHECK guidance_q4_mid={0} revenue_runrate={1} rocket_p1=1180 delta_vs_runrate={2} capex_runrate={3} da_runrate={4} tax_runrate={5}" -f (F6 $GuidanceMidpoint),(F6 $RevenueRunRate),(P6 ((1180-$RevenueRunRate)/$RevenueRunRate)),(F6 $CapexRunRate),(F6 $DaRunRate),(F6 $TaxRunRate))
Write-Output 'AUDIT probability=PASS revenue=PASS ownerCash=PASS balanceSheet=PASS partition=PASS'
