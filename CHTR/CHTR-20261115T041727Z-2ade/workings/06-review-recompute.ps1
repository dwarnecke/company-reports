Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# CHTR review-stage verification of the final refute/compare model.
# Monetary values are USD millions except per-share amounts.
# The refute script rebuilds the outcomes from the stage-3 driver arrays. This
# script then re-derives each edited DCF from the printed cash-flow rows and
# verifies the final table, sequential finding effects, and exact JSON schema.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

function Assert-DecimalClose(
    [decimal]$Actual,
    [decimal]$Expected,
    [decimal]$Tolerance,
    [string]$Label
) {
    if ([math]::Abs([double]($Actual-$Expected)) -gt [double]$Tolerance) {
        throw "$Label failed: actual=$Actual expected=$Expected"
    }
}

function Round2([decimal]$Value) {
    return [decimal][math]::Round([double]$Value, 2, [MidpointRounding]::AwayFromZero)
}

$Reported = [ordered]@{
    O1 = [pscustomobject]@{Name='Convergence recovery'; Probability=[decimal]0.23; FairValue=[decimal]736.61}
    O2 = [pscustomobject]@{Name='Managed runoff'; Probability=[decimal]0.42; FairValue=[decimal]433.42}
    O3 = [pscustomobject]@{Name='Costly defense'; Probability=[decimal]0.20; FairValue=[decimal]108.73}
    O4 = [pscustomobject]@{Name='Network displacement'; Probability=[decimal]0.12; FairValue=[decimal]0.00}
    O5 = [pscustomobject]@{Name='Debt restructuring'; Probability=[decimal]0.03; FairValue=[decimal]0.00}
}

$SequentialExpected = [ordered]@{
    R1 = [pscustomobject]@{
        O1=[decimal]-6.89; O2=[decimal]-1.42; O3=[decimal]0.68; O4=[decimal]0; O5=[decimal]0; Weighted=[decimal]-2.04
    }
    R2 = [pscustomobject]@{
        O1=[decimal]0; O2=[decimal]6.40; O3=[decimal]-16.67; O4=[decimal]0; O5=[decimal]0; Weighted=[decimal]-0.65
    }
    R3 = [pscustomobject]@{
        O1=[decimal]-2.96; O2=[decimal]-2.39; O3=[decimal]-1.61; O4=[decimal]0; O5=[decimal]0; Weighted=[decimal]-2.01
    }
}

[decimal]$probabilityTotal = 0
[decimal]$weightedFromUnrounded = 0
[decimal]$weightedFromTable = 0
[decimal]$r1Weighted = 0
[decimal]$r2Weighted = 0
[decimal]$r3Weighted = 0
$VerificationRows = @()

foreach ($result in $Results) {
    $id = $result.ID
    $run = $result.Corrected
    $reportedRow = $Reported[$id]
    $revenueDetail = Get-RefuteRevenueRows $run.Config $true $true

    # Re-derive every changed schedule's explicit PV directly from its annual
    # owner-cash rows and repeated-decimal discount factors.
    [decimal]$factor = 1
    [decimal]$explicitPv = 0
    foreach ($row in $run.Rows) {
        $detail = $revenueDetail[$row.Period-1]
        $factor *= 1 + $R
        [decimal]$rowPv = $row.OwnerCash / $factor
        $explicitPv += $rowPv
        Assert-DecimalClose $row.DiscountFactor $factor 0.0000000001 "$id P$($row.Period) discount factor"
        Assert-DecimalClose $row.PV $rowPv 0.000001 "$id P$($row.Period) discounted cash flow"
        Assert-DecimalClose $row.Revenue ($detail.InternetRevenue+$detail.MobileRevenue+$detail.VideoRevenue+$detail.VoiceRevenue+$detail.CommercialRevenue+$detail.AdvertisingRevenue+$detail.OtherRevenue) 0.000001 "$id P$($row.Period) revenue total"
        Assert-DecimalClose $row.OwnerCash ($row.NetIncomeCommon+$row.DA-$row.Capex-$row.WCInvestment-$row.OtherReinvestment+$row.NetBorrowing) 0.000001 "$id P$($row.Period) owner-cash bridge"
        Assert-DecimalClose $row.InvestedCapital ($row.DepreciableAssets+$row.NWC+$row.OtherCapital) 0.000001 "$id P$($row.Period) operating balance sheet"
        Assert-DecimalClose $row.InvestedCapital ($row.Debt+$row.EquityCapital) 0.000001 "$id P$($row.Period) financing balance sheet"
    }
    Assert-DecimalClose $run.PVExplicit $explicitPv 0.000001 "$id explicit PV"

    [decimal]$terminalPv = 0
    if ($run.Terminal -ne $null) {
        [decimal]$terminalValue = if ($run.DeductPreferred) {
            ($run.Terminal.OwnerCash + $PreferredAnnualDividend) / ($R-$run.Config.G) - $PreferredAnnualDividend/$R
        } else {
            $run.Terminal.OwnerCash / ($R-$run.Config.G)
        }
        $terminalPv = $terminalValue / $factor
        Assert-DecimalClose $run.Terminal.TerminalValue $terminalValue 0.000001 "$id terminal value"
        Assert-DecimalClose $run.PVTerminal $terminalPv 0.000001 "$id terminal PV"
    }

    [decimal]$unfloored = $explicitPv + $terminalPv + $ExcessAssets
    [decimal]$floored = if ($unfloored -gt 0) { $unfloored } else { 0 }
    [decimal]$perShare = $floored / $run.ShareCount
    Assert-DecimalClose $run.UnflooredEquityValue $unfloored 0.000001 "$id unfloored equity value"
    Assert-DecimalClose $run.EquityValue $floored 0.000001 "$id floored equity value"
    Assert-DecimalClose $run.PerShare $perShare 0.000001 "$id independently recomputed per share"
    Assert-DecimalClose (Round2 $perShare) $reportedRow.FairValue 0.001 "$id final reported fair value"
    Assert-DecimalClose $result.Probability $reportedRow.Probability 0.000000001 "$id probability"

    [decimal]$r1 = $result.RevenueFixed.PerShare - $result.Original.PerShare
    [decimal]$r2 = $result.PreferredFixed.PerShare - $result.RevenueFixed.PerShare
    [decimal]$r3 = $result.Corrected.PerShare - $result.PreferredFixed.PerShare
    Assert-DecimalClose (Round2 $r1) ([decimal]$SequentialExpected.R1.PSObject.Properties[$id].Value) 0.001 "R1 $id signed effect"
    Assert-DecimalClose (Round2 $r2) ([decimal]$SequentialExpected.R2.PSObject.Properties[$id].Value) 0.001 "R2 $id signed effect"
    Assert-DecimalClose (Round2 $r3) ([decimal]$SequentialExpected.R3.PSObject.Properties[$id].Value) 0.001 "R3 $id signed effect"

    $probabilityTotal += $result.Probability
    $weightedFromUnrounded += $result.Probability * $perShare
    $weightedFromTable += $reportedRow.Probability * $reportedRow.FairValue
    $r1Weighted += $result.Probability * $r1
    $r2Weighted += $result.Probability * $r2
    $r3Weighted += $result.Probability * $r3

    $VerificationRows += [pscustomobject]@{
        ID=$id
        Name=$reportedRow.Name
        Probability=$result.Probability
        P1End=$run.Rows[0].EndDate
        P10End=$run.Rows[-1].EndDate
        P1Revenue=$run.Rows[0].Revenue
        PVExplicit=$explicitPv
        PVTerminal=$terminalPv
        UnflooredEquity=$unfloored
        Shares=$run.ShareCount
        RecomputedPerShare=$perShare
        ReportedPerShare=$reportedRow.FairValue
        R1Effect=$r1
        R2Effect=$r2
        R3Effect=$r3
    }
}

Assert-DecimalClose $probabilityTotal 1 0.000000001 'final probability total'
Assert-DecimalClose (Round2 $weightedFromUnrounded) 373.20 0.001 'unrounded-schedule weighted fair value'
Assert-DecimalClose (Round2 $weightedFromTable) 373.20 0.001 'printed-table weighted fair value'
Assert-DecimalClose (Round2 $r1Weighted) $SequentialExpected.R1.Weighted 0.001 'R1 weighted effect'
Assert-DecimalClose (Round2 $r2Weighted) $SequentialExpected.R2.Weighted 0.001 'R2 weighted effect'
Assert-DecimalClose (Round2 $r3Weighted) $SequentialExpected.R3.Weighted 0.001 'R3 weighted effect'

# R4 changed O4's operating description, not its value. Recheck the two stated
# schedule diagnostics from the corrected driver-based O4 schedule.
$o4 = ($Results | Where-Object ID -eq 'O4').Corrected
$o4Original = ($Results | Where-Object ID -eq 'O4').Original
[decimal]$o4P4InterestRevenue = $o4Original.Rows[3].Interest / $o4Original.Rows[3].Revenue
[decimal]$o4P10OwnerCashMargin = $o4.Rows[9].OwnerCash / $o4.Rows[9].Revenue
Assert-DecimalClose (Round2 (100*$o4P4InterestRevenue)) 15.80 0.01 'R4 O4 P4 interest/revenue'
Assert-DecimalClose (Round2 (100*$o4P10OwnerCashMargin)) -10.21 0.01 'R4 O4 P10 owner-cash margin'

# The compare stage adopted no outside discrepancy, so the refute-stage table
# is also the compare-stage and review-stage table.
$JsonText = @'
[
  {"name": "Convergence recovery", "probability": 0.23, "fair_value": 736.61},
  {"name": "Managed runoff", "probability": 0.42, "fair_value": 433.42},
  {"name": "Costly defense", "probability": 0.20, "fair_value": 108.73},
  {"name": "Network displacement", "probability": 0.12, "fair_value": 0.00},
  {"name": "Debt restructuring", "probability": 0.03, "fair_value": 0.00}
]
'@
$Parsed = $JsonText | ConvertFrom-Json
if ($Parsed.Count -ne $Reported.Count) { throw 'JSON outcome count mismatch' }
for ($i=0; $i -lt $Parsed.Count; $i++) {
    $properties = @($Parsed[$i].PSObject.Properties.Name)
    if (($properties -join ',') -ne 'name,probability,fair_value') {
        throw "JSON schema mismatch in row ${i}: $($properties -join ',')"
    }
    $id = "O$($i+1)"
    Assert-DecimalClose ([decimal]$Parsed[$i].probability) $Reported[$id].Probability 0.000000001 "JSON $id probability"
    Assert-DecimalClose ([decimal]$Parsed[$i].fair_value) $Reported[$id].FairValue 0.001 "JSON $id fair value"
    if ($Parsed[$i].name -ne $Reported[$id].Name) { throw "JSON $id name mismatch" }
}

Write-Output 'REVIEW_CHECKS'
foreach ($row in $VerificationRows) {
    Write-Output ("OUTCOME|{0}|Name={1}|Probability={2}|P1End={3}|P10End={4}|P1Revenue={5:N6}|PVExplicit={6:N6}|PVTerminal={7:N6}|UnflooredEquity={8:N6}|Shares={9:N6}|Recomputed={10:N8}|Reported={11:N2}" -f $row.ID,$row.Name,$row.Probability,$row.P1End,$row.P10End,$row.P1Revenue,$row.PVExplicit,$row.PVTerminal,$row.UnflooredEquity,$row.Shares,$row.RecomputedPerShare,$row.ReportedPerShare)
    Write-Output ("EFFECTS|{0}|R1={1:N8}|R2={2:N8}|R3={3:N8}" -f $row.ID,$row.R1Effect,$row.R2Effect,$row.R3Effect)
}
Write-Output ("TOTALS|Probability={0}|WeightedUnrounded={1:N8}|WeightedTable={2:N8}|RoundedWeighted={3:N2}" -f $probabilityTotal,$weightedFromUnrounded,$weightedFromTable,(Round2 $weightedFromUnrounded))
Write-Output ("WEIGHTED_EFFECTS|R1={0:N8}|R2={1:N8}|R3={2:N8}" -f $r1Weighted,$r2Weighted,$r3Weighted)
Write-Output ("R4|O4P4InterestRevenuePct={0:N8}|O4P10OwnerCashMarginPct={1:N8}" -f (100*$o4P4InterestRevenue),(100*$o4P10OwnerCashMargin))
Write-Output ("TRANSCRIPTION|O4|Field=PVExplicit|PreviouslyPrinted=-16733|Exact={0:N6}|CorrectedWholeMillions={1}|PerShareEffect=0.00" -f $o4.PVExplicit,[decimal][math]::Round([double]$o4.PVExplicit,0,[MidpointRounding]::AwayFromZero))
Write-Output ("TRANSCRIPTION|O4|Field=UnflooredPerShare|PreviouslyPrinted=-221.66|Exact={0:N8}|CorrectedCents={1:N2}|ReportedFlooredValue=0.00|PerShareEffect=0.00" -f ($o4.UnflooredEquityValue/$o4.ShareCount),([decimal][math]::Round([double]($o4.UnflooredEquityValue/$o4.ShareCount),2,[MidpointRounding]::AwayFromZero)))
Write-Output ("JSON|Parsed={0}|Rows={1}|Fields=name,probability,fair_value" -f $true,$Parsed.Count)
