# Compare-stage consensus rebasing for Aurora Innovation, Inc. (AUR).
# Units: USD millions except per-share amounts.
# All financial arithmetic is [decimal].

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Inputs: valuation periods and the run's constant diluted-share denominator.
[decimal]$Shares = 2211.447857d
[decimal]$P1Fy2026Days = 37d
[decimal]$P1Fy2027Days = 328d
[decimal]$P2Fy2027Days = 37d
[decimal]$P2Fy2028Days = 329d
[decimal]$Days2026 = 365d
[decimal]$Days2027 = 365d
[decimal]$Days2028 = 366d

# S&P-derived consensus displayed by MarketScreener, fiscal years ending Dec. 31.
[decimal]$ConsensusRevenue2026 = 9.115d
[decimal]$ConsensusRevenue2027 = 150d
[decimal]$ConsensusRevenue2028 = 803.5d
[decimal]$ConsensusEbit2026 = -1004d
[decimal]$ConsensusEbit2027 = -1024d
[decimal]$ConsensusEbit2028 = -771.1d
[decimal]$ConsensusEbt2026 = -977.3d
[decimal]$ConsensusEbt2027 = -1018d
[decimal]$ConsensusEbt2028 = -773.1d
[decimal]$ConsensusNetIncome2026 = -976.9d
[decimal]$ConsensusNetIncome2027 = -1018d
[decimal]$ConsensusNetIncome2028 = -772.9d

# Refute-stage outcome schedules for the two valuation periods.
$Model = @(
    [pscustomobject]@{ Id='A'; Probability=0.25d; P1Revenue=214.375d; P1NetIncome=-825.625d; P2Revenue=531.71875d; P2NetIncome=-508.28125d },
    [pscustomobject]@{ Id='B'; Probability=0.35d; P1Revenue=173.125d; P1NetIncome=-866.875d; P2Revenue=375.8625d; P2NetIncome=-664.1375d },
    [pscustomobject]@{ Id='C'; Probability=0.20d; P1Revenue=76.75d; P1NetIncome=-690.75d; P2Revenue=124.91375d; P2NetIncome=-499.655d },
    [pscustomobject]@{ Id='D'; Probability=0.10d; P1Revenue=41.6d; P1NetIncome=-748.8d; P2Revenue=23.332d; P2NetIncome=-233.32d },
    [pscustomobject]@{ Id='E'; Probability=0.10d; P1Revenue=0d; P1NetIncome=0d; P2Revenue=0d; P2NetIncome=0d }
)

function Get-Rebased([decimal]$First,[decimal]$Second,[decimal]$FirstDays,[decimal]$SecondDays,[decimal]$FirstYearDays,[decimal]$SecondYearDays) {
    ($First*$FirstDays/$FirstYearDays) + ($Second*$SecondDays/$SecondYearDays)
}

# Small known-value control before the calculations.
[decimal]$Known = (100d*37d/365d) + (200d*328d/365d)
[decimal]$KnownExpected = 189.86301369863013698630136986d
[decimal]$KnownError = $Known - $KnownExpected
if ($KnownError -lt 0d) { $KnownError = -$KnownError }
if ($KnownError -gt 0.00000000000000000000000001d) { throw 'Known calculation failed' }
Write-Output ("KNOWN_CHECK={0:N12} PASS" -f $Known)

$Consensus = @(
    [pscustomobject]@{
        Period='P1';
        Revenue=(Get-Rebased $ConsensusRevenue2026 $ConsensusRevenue2027 $P1Fy2026Days $P1Fy2027Days $Days2026 $Days2027);
        Ebit=(Get-Rebased $ConsensusEbit2026 $ConsensusEbit2027 $P1Fy2026Days $P1Fy2027Days $Days2026 $Days2027);
        Ebt=(Get-Rebased $ConsensusEbt2026 $ConsensusEbt2027 $P1Fy2026Days $P1Fy2027Days $Days2026 $Days2027);
        NetIncome=(Get-Rebased $ConsensusNetIncome2026 $ConsensusNetIncome2027 $P1Fy2026Days $P1Fy2027Days $Days2026 $Days2027)
    },
    [pscustomobject]@{
        Period='P2';
        Revenue=(Get-Rebased $ConsensusRevenue2027 $ConsensusRevenue2028 $P2Fy2027Days $P2Fy2028Days $Days2027 $Days2028);
        Ebit=(Get-Rebased $ConsensusEbit2027 $ConsensusEbit2028 $P2Fy2027Days $P2Fy2028Days $Days2027 $Days2028);
        Ebt=(Get-Rebased $ConsensusEbt2027 $ConsensusEbt2028 $P2Fy2027Days $P2Fy2028Days $Days2027 $Days2028);
        NetIncome=(Get-Rebased $ConsensusNetIncome2027 $ConsensusNetIncome2028 $P2Fy2027Days $P2Fy2028Days $Days2027 $Days2028)
    }
)

[decimal]$ExpectedP1Revenue = 0d
[decimal]$ExpectedP1NetIncome = 0d
[decimal]$ExpectedP2Revenue = 0d
[decimal]$ExpectedP2NetIncome = 0d
foreach ($Case in $Model) {
    $ExpectedP1Revenue += $Case.Probability*$Case.P1Revenue
    $ExpectedP1NetIncome += $Case.Probability*$Case.P1NetIncome
    $ExpectedP2Revenue += $Case.Probability*$Case.P2Revenue
    $ExpectedP2NetIncome += $Case.Probability*$Case.P2NetIncome
}
$MostLikely = $Model | Where-Object Id -eq 'B'

Write-Output ("CONSENSUS P1 revenue={0:N9}; EBIT={1:N9}; net-income={2:N9}; EPS={3:N9}; basis-NI-minus-EBIT={4:N9}; nonoperating={5:N9}; tax={6:N9}; implied-op-cost={7:N9}" -f $Consensus[0].Revenue,$Consensus[0].Ebit,$Consensus[0].NetIncome,($Consensus[0].NetIncome/$Shares),($Consensus[0].NetIncome-$Consensus[0].Ebit),($Consensus[0].Ebt-$Consensus[0].Ebit),($Consensus[0].NetIncome-$Consensus[0].Ebt),($Consensus[0].Revenue-$Consensus[0].Ebit))
Write-Output ("MODEL_EXPECTED P1 revenue={0:N9}; net-income={1:N9}; EPS={2:N9}" -f $ExpectedP1Revenue,$ExpectedP1NetIncome,($ExpectedP1NetIncome/$Shares))
Write-Output ("MOST_LIKELY_B P1 revenue={0:N9}; net-income={1:N9}; EPS={2:N9}" -f $MostLikely.P1Revenue,$MostLikely.P1NetIncome,($MostLikely.P1NetIncome/$Shares))

Write-Output ("CONSENSUS P2 revenue={0:N9}; EBIT={1:N9}; net-income={2:N9}; EPS={3:N9}; basis-NI-minus-EBIT={4:N9}; nonoperating={5:N9}; tax={6:N9}; implied-op-cost={7:N9}" -f $Consensus[1].Revenue,$Consensus[1].Ebit,$Consensus[1].NetIncome,($Consensus[1].NetIncome/$Shares),($Consensus[1].NetIncome-$Consensus[1].Ebit),($Consensus[1].Ebt-$Consensus[1].Ebit),($Consensus[1].NetIncome-$Consensus[1].Ebt),($Consensus[1].Revenue-$Consensus[1].Ebit))
Write-Output ("MODEL_EXPECTED P2 revenue={0:N9}; net-income={1:N9}; EPS={2:N9}" -f $ExpectedP2Revenue,$ExpectedP2NetIncome,($ExpectedP2NetIncome/$Shares))
Write-Output ("MOST_LIKELY_B P2 revenue={0:N9}; net-income={1:N9}; EPS={2:N9}" -f $MostLikely.P2Revenue,$MostLikely.P2NetIncome,($MostLikely.P2NetIncome/$Shares))

for ($i=0; $i -lt 2; $i++) {
    $Period = if ($i -eq 0) { 'P1' } else { 'P2' }
    [decimal]$BRevenue = if ($i -eq 0) { $MostLikely.P1Revenue } else { $MostLikely.P2Revenue }
    [decimal]$BNetIncome = if ($i -eq 0) { $MostLikely.P1NetIncome } else { $MostLikely.P2NetIncome }
    [decimal]$BNetMargin = $BNetIncome/$BRevenue
    [decimal]$Gap = $Consensus[$i].NetIncome-$BNetIncome
    [decimal]$Basis = $Consensus[$i].NetIncome-$Consensus[$i].Ebit
    [decimal]$Scale = ($Consensus[$i].Revenue-$BRevenue)*$BNetMargin
    [decimal]$Margin = $Gap-$Basis-$Scale
    [decimal]$Check = $Basis+$Scale+$Margin-$Gap
    Write-Output ("GAP {0}: gap={1:N9}; basis={2:N9}; scale={3:N9}; margin={4:N9}; B-net-margin={5:P6}; check={6:N12}" -f $Period,$Gap,$Basis,$Scale,$Margin,$BNetMargin,$Check)
}
