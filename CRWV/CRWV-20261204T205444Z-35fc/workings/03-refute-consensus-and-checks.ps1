$ErrorActionPreference = 'Stop'
$auditFile = Join-Path $PSScriptRoot '03-refute-independent.json'
$model = Get-Content -Raw -LiteralPath $auditFile | ConvertFrom-Json
$result = $model.Steps[3]
$shares = [decimal]$model.Shares

# MarketScreener US-listed CRWV income statement as retrieved December 4, 2026.
# USD billions. The last 2028 quarter is a residual from FY less reported Q1-Q3.
$year27Revenue = [decimal]27.217
$year27Income = [decimal]-1.981
$year28Revenue = [decimal]45.451
$year28Income = [decimal]-0.4121
$q4_26 = @{Revenue=[decimal]4.844; Income=[decimal]-0.5379; Pretax=[decimal]-0.4576}
$q4_27 = @{Revenue=[decimal]8.422; Income=[decimal]-0.3093; Pretax=[decimal]-0.2872}
$q123_27 = @{Revenue=[decimal]5.414+[decimal]6.218+[decimal]7.253; Income=[decimal]-0.5334-[decimal]0.5079-[decimal]0.4496; Pretax=[decimal]-0.5498-[decimal]0.5032-[decimal]0.3826}
$q123_28 = @{Revenue=[decimal]9.496+[decimal]10.520+[decimal]11.831; Income=[decimal]-0.2269-[decimal]0.1137+[decimal]0.07887; Pretax=[decimal]-0.2839-[decimal]0.179-[decimal]0.02594}
$q4_28 = @{Revenue=$year28Revenue-$q123_28.Revenue; Income=$year28Income-$q123_28.Income; Pretax=[decimal]-0.7745-$q123_28.Pretax}
$early = [decimal]27/92
$late = 1-$early

$comparisons = @(for ($i=0; $i -lt 2; $i++) {
    $first = $q4_26; $middle = $q123_27; $last = $q4_27
    if ($i -eq 1) { $first = $q4_27; $middle = $q123_28; $last = $q4_28 }
    $rev=$first.Revenue*$early+$middle.Revenue+$last.Revenue*$late
    $inc=$first.Income*$early+$middle.Income+$last.Income*$late
    $pretax=$first.Pretax*$early+$middle.Pretax+$last.Pretax*$late
    $b = $result.Cases[1].Rows[$i]
    $bRev=[decimal]$b.Sales; $bInc=[decimal]$b.Income
    $contribRevenue=[decimal]0; $contribIncome=[decimal]0; $aliveWeight=[decimal]0
    foreach ($case in $result.Cases) {
        if ($null -eq $case.Rows) { continue }
        $prob = [decimal]$case.Probability
        $contribRevenue += [decimal]$case.Rows[$i].Sales*$prob
        $contribIncome += [decimal]$case.Rows[$i].Income*$prob
        $aliveWeight += $prob
    }
    $gap=$inc-$bInc
    $scale=($rev-$bRev)*($bInc/$bRev)
    [pscustomobject]@{
        P=$i+1; Revenue=$rev; NetIncome=$inc; EPS=$inc/$shares; ConsensusImpliedTax=$pretax-$inc; CaseBTax=[decimal]$b.Tax
        BRevenue=$bRev; BIncome=$bInc; BEPS=$bInc/$shares
        GoingConcernWeight=$aliveWeight; WeightedRevenueContribution=$contribRevenue; WeightedIncomeContribution=$contribIncome
        ConditionalRevenue=$contribRevenue/$aliveWeight; ConditionalIncome=$contribIncome/$aliveWeight
        ConditionalEPS=$contribIncome/$aliveWeight/$shares
        Gap=$gap; Scale=$scale; UnallocatedBasisAndMargin=$gap-$scale
    }
})

# Validate what is actually printed, including the two-decimal amounts.
$publication = '[' + (($result.Cases | ForEach-Object {
    $printedValue = ([decimal]$_.Value).ToString('0.00',[cultureinfo]::InvariantCulture)
    $printedP = ([decimal]$_.Probability).ToString('0.00',[cultureinfo]::InvariantCulture)
    $escapedName = $_.Name | ConvertTo-Json -Compress
    '{"name":'+$escapedName+',"probability":'+$printedP+',"fair_value":'+$printedValue+'}'
}) -join ',') + ']'
$parsed = ConvertFrom-Json -InputObject $publication
if ($parsed.Count -ne 4) { throw 'Unexpected outcome count.' }
$totalP=[decimal]0; $totalWeighted=[decimal]0
for ($i=0;$i -lt $parsed.Count;$i++) {
    $printed=$parsed[$i]
    if (($printed.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value') { throw 'Unexpected JSON fields.' }
    if ($printed.name -ne $result.Cases[$i].Name) { throw 'Name differs.' }
    $p=[decimal]$printed.probability
    if (($p % [decimal]0.05) -ne 0) { throw 'Probability step differs.' }
    $totalP+=$p; $totalWeighted+=$p*[decimal]$printed.fair_value
}
if ([math]::Abs($totalP-1) -gt [decimal]0.000000001) { throw 'Published probabilities do not sum to one.' }
if ([math]::Round($totalWeighted,2) -ne [math]::Round([decimal]$result.Weighted,2)) { throw 'Published weighted value differs.' }

$historical = @{
    Revenue = [decimal]5.131 + [decimal]8.314 - [decimal]3.559
    EBIT = [decimal]-0.046 + [decimal]0.014 - [decimal]0.044
    NetIncome = [decimal]-1.167 - [decimal]2.075 + [decimal]0.715
    CashCapex = [decimal]10.309 + [decimal]23.558 - [decimal]6.249
    NetDebtPrincipalSeptember = [decimal]47.505 - [decimal]4.184
    NetDebtCarryingIncludingFinanceLeasesSeptember = [decimal]46.873 + [decimal]0.649 - [decimal]4.184
    JuneNetDebtComparable = [decimal]35.068 + [decimal]0.221 - [decimal]5.539
    # Rebase the positive outside case before weighting. Base and bear are already floored.
    VertexBullSeptemberDebtAndShares = ([decimal]95.48*[decimal]0.5515-([decimal]43.338-[decimal]29.750))/$shares
    VertexWeightedSeptemberDebtAndShares = [decimal]0.20*([decimal]95.48*[decimal]0.5515-([decimal]43.338-[decimal]29.750))/$shares
}
[pscustomobject]@{
    Historical=$historical; Consensus=$comparisons; Printed=$publication; WeightedFromPrinted=$totalWeighted
} | ConvertTo-Json -Depth 6

