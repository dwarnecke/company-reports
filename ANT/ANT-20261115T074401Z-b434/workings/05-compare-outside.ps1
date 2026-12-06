$ErrorActionPreference = 'Stop'

# Stage 05 outside-comparison calculations for Anthropic, PBC (ANT).
# Monetary values are USD millions; share counts are millions.
# The corrected stage-04 engine supplies the model schedules and valuations.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

# Outside inputs, stated once.
[decimal]$ConsensusRevenue2026 = D '54511'       # S&P/Simply Wall St, one analyst
[decimal]$ConsensusRevenue2027 = D '137527'
[decimal]$ConsensusRevenue2028 = D '289210'
[decimal]$MorningstarEquity = D '1700000'
[decimal]$MorningstarPerShare = D '92'
[decimal]$DamodaranEquityPostElection = D '1258055'
[decimal]$DamodaranRate = D '0.0974'
[decimal]$DamodaranCommitmentDebt = D '376004'
[decimal]$AardvarkEquity = D '1300000'
[decimal]$AardvarkRate = D '0.12'
[decimal]$AardvarkDilution = D '0.02'
[decimal]$FundamentalEdgeBear = D '47'
[decimal]$FundamentalEdgeBase = D '114'
[decimal]$FundamentalEdgeBull = D '211'
[decimal]$FundamentalEdgeBearWeight = D '0.25'
[decimal]$FundamentalEdgeBaseWeight = D '0.55'
[decimal]$FundamentalEdgeBullWeight = D '0.20'
[decimal]$FundamentalEdgeBaseShares = D '18500'
[decimal]$IdcBasicShares = D '13086.672591'

# Required decimal smoke test.
if (((D '7') * (D '3')) -ne (D '21')) { throw 'Decimal multiplication test failed.' }
[decimal]$SmokeFactor = 1
1..3 | ForEach-Object { $SmokeFactor *= (1 + (D '0.10')) }
Write-Output ('TEST|7x3={0}|1.10^3={1}' -f ((D '7')*(D '3')),$SmokeFactor)

function Get-NetIncome {
    param($Valuation, [int]$Index)
    $Row = $Valuation.Rows[$Index]
    [decimal]$OpeningDebtForPeriod = if ($Index -eq 0) { $OpeningDebt } else { $Valuation.Rows[$Index-1].Debt }
    [decimal]$OperatingIncome = $Row.Revenue * $Row.MarginBeforeOneOff
    [decimal]$Interest = $OpeningDebtForPeriod * $DebtRate
    return $OperatingIncome - $Row.OneOffSbc - $Interest - $Row.Tax
}

function Get-WeightedPeriod {
    param($Set, [int]$Index)
    [decimal]$Revenue = 0
    [decimal]$NetIncome = 0
    foreach ($V in $Set) {
        $Revenue += $V.Probability * $V.Rows[$Index].Revenue
        $NetIncome += $V.Probability * (Get-NetIncome -Valuation $V -Index $Index)
    }
    return [pscustomobject]@{ Revenue=$Revenue; NetIncome=$NetIncome; Eps=$NetIncome/$Shares }
}

function Get-WeightedValue {
    param($Set, [decimal]$Denominator=$Shares)
    [decimal]$Value = 0
    foreach ($V in $Set) { $Value += $V.Probability * ($V.Equity/$Denominator) }
    return $Value
}

function Print-ShareConvention {
    param([string]$Label,[decimal]$NewShares)
    [decimal]$WeightedOld = Get-WeightedValue -Set $Final
    [decimal]$WeightedNew = Get-WeightedValue -Set $Final -Denominator $NewShares
    Write-Output ('SHARES|{0}|shares={1:F6}|weighted={2:F9}|effect={3:F9}' -f $Label,$NewShares,$WeightedNew,($WeightedNew-$WeightedOld))
    foreach ($V in $Final) {
        [decimal]$Old = $V.Equity/$Shares
        [decimal]$New = $V.Equity/$NewShares
        Write-Output ('SHARES_OUTCOME|{0}|{1}|value={2:F9}|effect={3:F9}' -f $Label,$V.Id,$New,($New-$Old))
    }
}

# Rebase the one-analyst calendar revenue feed to valuation-year periods.
# Period 1: 46 days of 2026 and 319 days of 2027.
# Period 2: 46 days of 2027 and 320 days of leap-year 2028.
[decimal]$ConsensusP1Revenue = $ConsensusRevenue2026*46/365 + $ConsensusRevenue2027*319/365
[decimal]$ConsensusP2Revenue = $ConsensusRevenue2027*46/365 + $ConsensusRevenue2028*320/366
$WeightedP1 = Get-WeightedPeriod -Set $Final -Index 0
$WeightedP2 = Get-WeightedPeriod -Set $Final -Index 1
$O2P1 = [pscustomobject]@{ Revenue=$Final[1].Rows[0].Revenue; NetIncome=(Get-NetIncome $Final[1] 0) }
$O2P2 = [pscustomobject]@{ Revenue=$Final[1].Rows[1].Revenue; NetIncome=(Get-NetIncome $Final[1] 1) }

Write-Output ('CONSENSUS_REBASE|P1|revenue={0:F3}|net_income=NA|eps=NA' -f $ConsensusP1Revenue)
Write-Output ('CONSENSUS_REBASE|P2|revenue={0:F3}|net_income=NA|eps=NA' -f $ConsensusP2Revenue)
Write-Output ('MODEL_WEIGHTED|P1|revenue={0:F3}|net_income={1:F3}|eps={2:F6}' -f $WeightedP1.Revenue,$WeightedP1.NetIncome,$WeightedP1.Eps)
Write-Output ('MODEL_WEIGHTED|P2|revenue={0:F3}|net_income={1:F3}|eps={2:F6}' -f $WeightedP2.Revenue,$WeightedP2.NetIncome,$WeightedP2.Eps)
Write-Output ('MODEL_O2|P1|revenue={0:F3}|net_income={1:F3}|eps={2:F6}' -f $O2P1.Revenue,$O2P1.NetIncome,($O2P1.NetIncome/$Shares))
Write-Output ('MODEL_O2|P2|revenue={0:F3}|net_income={1:F3}|eps={2:F6}' -f $O2P2.Revenue,$O2P2.NetIncome,($O2P2.NetIncome/$Shares))
Write-Output ('REVENUE_GAP|P1|consensus_minus_weighted={0:F3}|consensus_minus_O2={1:F3}' -f ($ConsensusP1Revenue-$WeightedP1.Revenue),($ConsensusP1Revenue-$O2P1.Revenue))
Write-Output ('REVENUE_GAP|P2|consensus_minus_weighted={0:F3}|consensus_minus_O2={1:F3}' -f ($ConsensusP2Revenue-$WeightedP2.Revenue),($ConsensusP2Revenue-$O2P2.Revenue))

# Outside fair values aligned to this run's fixed diluted denominator only.
Write-Output ('OUTSIDE_VALUE|Morningstar|equity={0:F0}|reported_per_share={1:F2}|aligned_per_share={2:F9}|implied_shares={3:F6}' -f $MorningstarEquity,$MorningstarPerShare,($MorningstarEquity/$Shares),($MorningstarEquity/$MorningstarPerShare))
Write-Output ('OUTSIDE_VALUE|DamodaranPostElection|equity={0:F0}|aligned_per_share={1:F9}' -f $DamodaranEquityPostElection,($DamodaranEquityPostElection/$Shares))
Write-Output ('OUTSIDE_VALUE|Aardvark|equity={0:F0}|aligned_per_share={1:F9}' -f $AardvarkEquity,($AardvarkEquity/$Shares))
[decimal]$FeWeighted = $FundamentalEdgeBearWeight*$FundamentalEdgeBear + $FundamentalEdgeBaseWeight*$FundamentalEdgeBase + $FundamentalEdgeBullWeight*$FundamentalEdgeBull
Write-Output ('OUTSIDE_VALUE|FundamentalEdge|weighted_per_share={0:F9}' -f $FeWeighted)

# One-convention-at-a-time diagnostics.
$DamodaranRateSet = Get-Set -ExcessAssets $CorrectedExcessAssets -CatchupSbc $IpoSbcCatchup -AmortizeO4 -Rate $DamodaranRate
$AardvarkRateSet = Get-Set -ExcessAssets $CorrectedExcessAssets -CatchupSbc $IpoSbcCatchup -AmortizeO4 -Rate $AardvarkRate
[decimal]$CorrectedWeighted = Get-WeightedValue -Set $Final
[decimal]$DamodaranRateWeighted = Get-WeightedValue -Set $DamodaranRateSet
[decimal]$AardvarkRateWeighted = Get-WeightedValue -Set $AardvarkRateSet
Write-Output ('BRIDGE_RATE|Damodaran|from={0:P4}|to={1:P4}|value={2:F9}|effect={3:F9}' -f $R,$DamodaranRate,$DamodaranRateWeighted,($DamodaranRateWeighted-$CorrectedWeighted))
Write-Output ('BRIDGE_RATE|Aardvark|from={0:P4}|to={1:P4}|value={2:F9}|effect={3:F9}' -f $R,$AardvarkRate,$AardvarkRateWeighted,($AardvarkRateWeighted-$CorrectedWeighted))
for ($i=0; $i -lt $Final.Count; $i++) {
    Write-Output ('BRIDGE_RATE_OUTCOME|Damodaran|{0}|value={1:F9}|effect={2:F9}' -f $Final[$i].Id,$DamodaranRateSet[$i].PerShare,($DamodaranRateSet[$i].PerShare-$Final[$i].PerShare))
    Write-Output ('BRIDGE_RATE_OUTCOME|Aardvark|{0}|value={1:F9}|effect={2:F9}' -f $Final[$i].Id,$AardvarkRateSet[$i].PerShare,($AardvarkRateSet[$i].PerShare-$Final[$i].PerShare))
}

Print-ShareConvention -Label 'MorningstarImplied' -NewShares ($MorningstarEquity/$MorningstarPerShare)
Print-ShareConvention -Label 'FundamentalEdgeBase' -NewShares $FundamentalEdgeBaseShares
Print-ShareConvention -Label 'AardvarkPlus2Pct' -NewShares ($Shares*(1+$AardvarkDilution))
Print-ShareConvention -Label 'IdcBasic' -NewShares $IdcBasicShares

# Standalone diagnostic: capitalize Damodaran's PV of compute commitments as
# debt without changing this run's cash-flow forecasts. Floors remain binding.
[decimal]$CommitmentWeighted = 0
foreach ($V in $Final) {
    [decimal]$NewEquity = $V.Equity-$DamodaranCommitmentDebt
    if ($NewEquity -lt 0) { $NewEquity=0 }
    [decimal]$OldValue = $V.Equity/$Shares
    [decimal]$NewValue = $NewEquity/$Shares
    $CommitmentWeighted += $V.Probability*$NewValue
    Write-Output ('COMMITMENT_DEBT|{0}|value={1:F9}|effect={2:F9}' -f $V.Id,$NewValue,($NewValue-$OldValue))
}
Write-Output ('COMMITMENT_DEBT|WEIGHTED|value={0:F9}|effect={1:F9}' -f $CommitmentWeighted,($CommitmentWeighted-$CorrectedWeighted))

Write-Output ('CONSTANTS|model_weighted={0:F9}|shares={1:F6}|r={2:P4}' -f $CorrectedWeighted,$Shares,$R)
