$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

# Consensus estimates as of December 14-15, 2026. USD billions except EPS.
$fiscalConsensus = @(
    [pscustomobject]@{ Revenue=39.502d; Income=3.334d; EPS=4.924d },
    [pscustomobject]@{ Revenue=42.916d; Income=3.845d; EPS=5.801d },
    [pscustomobject]@{ Revenue=45.106d; Income=4.392d; EPS=6.690d }
)
[decimal]$Q4RevenueEstimate = 9.940
[decimal]$NineMonth2026Common = 2.555
[decimal]$FY2025Common = 3.753
[decimal]$NineMonth2025Common = 2.728
[decimal]$AuditCashReserve = 2.300
[decimal]$AuditOpeningOtherLiabilities = 4.969
[decimal]$AuditMinorityCapital = 1.428
[decimal]$ExpectedWeightedCents = 90.37
[decimal]$FiscalStubShare = 16d/92

$annual = Import-Csv (Join-Path $PSScriptRoot '03-refute-corrected-annual.csv')
$terminal = Import-Csv (Join-Path $PSScriptRoot '03-refute-corrected-terminal.csv')
$working = Import-Csv (Join-Path $PSScriptRoot '03-refute-working-values.csv')

function Assert-Equal([decimal]$Left,[decimal]$Right,[string]$Label) {
    if ([math]::Abs($Left-$Right) -gt 0.000000001d) { throw "$Label failed: $Left vs $Right" }
}

$verified = foreach ($id in $Cases.Keys) {
    $finalRow = $working | Where-Object { $_.Stage -eq '7' -and $_.ID -eq $id }
    if ($id -eq 'D') {
        Assert-Equal ([decimal]$finalRow.Raw) ((22.5d+2.3633708513634722222d-27.629d-1.428d-0.850d)/$Shares) 'D recovery'
        Assert-Equal ([decimal]$finalRow.Value) 0d 'D floor'
    } else {
        $yearRows = @($annual | Where-Object ID -eq $id)
        if ($yearRows.Count -ne 10) { throw "$id year count" }
        $trm = $terminal | Where-Object ID -eq $id
        [decimal]$accumulated = 0
        [decimal]$factor = 1
        foreach ($row in $yearRows) {
            $label = "$id P$($row.Period)"
            $factor /= 1+$DiscountRate
            Assert-Equal $factor $row.DF "$label timing"
            Assert-Equal ([decimal]$row.Mat+[decimal]$row.Build+[decimal]$row.Intl) $row.Revenue "$label segments"
            Assert-Equal ([decimal]$row.Revenue-[decimal]$row.CashCost-[decimal]$row.SBC-[decimal]$row.DDA-[decimal]$row.Central) $row.EBIT "$label costs"
            $ocf = [decimal]$row.NI+[decimal]$row.DDA-[decimal]$row.Capex-[decimal]$row.WCUse-[decimal]$row.Other+[decimal]$row.Borrow
            Assert-Equal $ocf $row.OwnerCash "$label owner cash flow"
            $capital = [decimal]$row.Productive+[decimal]$row.Goodwill+[decimal]$row.WC+$AuditCashReserve-$AuditOpeningOtherLiabilities
            Assert-Equal $capital $row.IC "$label operating assets"
            Assert-Equal $capital ([decimal]$row.Debt+[decimal]$row.ComEquity+$AuditMinorityCapital) "$label balance"
            Assert-Equal ($factor*$ocf) $row.PV "$label present value"
            $accumulated += $factor*$ocf
        }
        $investment = $TerminalGrowth/[decimal]$trm.R*[decimal]$trm.NOPAT
        Assert-Equal $investment $trm.Invest "$id terminal investment"
        Assert-Equal $accumulated $trm.ExplicitPV "$id sum of explicit PV"
        $terminalFlow = [decimal]$trm.NI-$investment+[decimal]$trm.Borrow
        Assert-Equal ($terminalFlow/($DiscountRate-$TerminalGrowth)*$factor) $trm.PV "$id terminal PV"
        Assert-Equal (($accumulated+[decimal]$trm.PV+[decimal]$trm.Excess)/$Shares) $finalRow.Value "$id equity bridge"
    }
    $probability = [decimal]$finalRow.Probability
    if ($probability % 0.01d -ne 0 -or ($probability -ge 0.10d -and $probability % 0.05d -ne 0)) { throw "$id probability step" }
    [pscustomobject]@{ ID=$id; Name=$Cases[$id].Name; Probability=$probability; Value=[decimal]::Round([decimal]$finalRow.Value,2) }
}

[decimal]$totalProbability = 0
[decimal]$fromPrinted = 0
foreach ($outcome in $verified) {
    $totalProbability += $outcome.Probability
    $fromPrinted += $outcome.Probability*$outcome.Value
}
Assert-Equal $totalProbability 1d 'Total probability'
Assert-Equal ([decimal]::Round($fromPrinted,2)) $ExpectedWeightedCents 'Weighted value from printed cents'
$jsonRows = @(foreach ($outcome in $verified) {
    $name = ConvertTo-Json $outcome.Name -Compress
    '  {'+('"name": {0}, "probability": {1}, "fair_value": {2}' -f $name,$outcome.Probability.ToString('F2',[cultureinfo]::InvariantCulture),$outcome.Value.ToString('F2',[cultureinfo]::InvariantCulture))+'}'
})
$jsonText = "[`n"+($jsonRows -join ",`n")+"`n]"
$parsed = ConvertFrom-Json $jsonText
if ($parsed.Count -ne $verified.Count) { throw 'JSON count' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    if (($parsed[$i].PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or $parsed[$i].name -cne $verified[$i].Name) { throw 'JSON shape' }
    Assert-Equal $parsed[$i].probability $verified[$i].Probability 'JSON probability'
    Assert-Equal $parsed[$i].fair_value $verified[$i].Value 'JSON fair value'
}
$jsonText | Set-Content (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Encoding UTF8

$revenueQuarterWeight = $Q4RevenueEstimate/$fiscalConsensus[0].Revenue
$commonQuarterWeight = ($FY2025Common-$NineMonth2025Common)/$FY2025Common
$consensusRows = foreach ($period in 1..2) {
    $fiscalYear = $fiscalConsensus[$period]
    $priorFiscalYear = $fiscalConsensus[$period-1]
    $priorQuarterIncome = $priorFiscalYear.Income*$commonQuarterWeight
    if ($period -eq 1) { $priorQuarterIncome = $priorFiscalYear.Income-$NineMonth2026Common }
    $sales = $fiscalYear.Revenue + $FiscalStubShare*$revenueQuarterWeight*($priorFiscalYear.Revenue-$fiscalYear.Revenue)
    $earnings = $fiscalYear.Income + $FiscalStubShare*($priorQuarterIncome-$fiscalYear.Income*$commonQuarterWeight)
    $years = $annual | Where-Object Period -eq $period
    $mostLikely = $years | Where-Object ID -eq 'A'
    [decimal]$weightedSales = 0
    [decimal]$weightedEarnings = 0
    foreach ($year in $years) {
        $weight = $Cases[$year.ID].Probability
        $weightedSales += [decimal]$year.Revenue*$weight
        $weightedEarnings += [decimal]$year.NI*$weight
    }
    $scale = ($sales-[decimal]$mostLikely.Revenue)*([decimal]$mostLikely.NI/[decimal]$mostLikely.Revenue)
    $gap = $earnings-[decimal]$mostLikely.NI
    [pscustomobject]@{ Period=$period; ConsensusRevenue=$sales; ConsensusNI=$earnings; ConsensusEPS=$earnings/$Shares;
        WeightedRevenue=$weightedSales; WeightedNI=$weightedEarnings; WeightedEPS=$weightedEarnings/$Shares;
        ARevenue=[decimal]$mostLikely.Revenue; ANI=[decimal]$mostLikely.NI; AEPS=[decimal]$mostLikely.NI/$Shares;
        NetIncomeGap=$gap; Scale=$scale; Unallocated=$gap-$scale }
}
$consensusRows | Export-Csv (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
$consensusRows | Format-List
'Rounded weighted value from printed table: {0:F2} ({1:F5} before final rounding)' -f $fromPrinted,$fromPrinted
$jsonText
