[CmdletBinding()]
param()
$ErrorActionPreference='Stop'
Set-StrictMode -Version Latest
$shareCount=516.470244d
$stub=12d/92
$annualRevenue=@(13473d,13502d,13867d)
$annualIncome=@(3007d,1336d,1820d)
$q4Revenue=@(3344d,3396d,($annualRevenue[2]-3357-3449-3570))
$q4Income=@(317d,361.1d,($annualIncome[2]-333.3d-373.6d-452))
$filedFrameworkSales=(7229+2620)*1.0075d+3351*.995d+330*.83d
$comparableModelAdjusted = (($filedFrameworkSales*(.4095d-.115d)-785*1.10d)*(1-.1225d)-3)/$shareCount
$outcomes=Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv')
$steps=Import-Csv (Join-Path $PSScriptRoot '03-refute-steps.csv')
$rowsByOutcome=@{}
foreach ($id in @('A','B','C','D','E')) {
    $rowsByOutcome[$id]=Import-Csv (Join-Path $PSScriptRoot "03-refute-$id.csv")
}
function Rounded ($n) { '{0:0}' -f [decimal]$n }
function Money ($n) { '{0:0.00}' -f [decimal]$n }
function Pct ($n) { '{0:0.00}%' -f ([decimal]$n*100) }
function Basis ($n,$precision) { [math]::Round([decimal]$n,$precision,[MidpointRounding]::AwayFromZero) }

$consensusRows=[System.Collections.Generic.List[object]]::new()
$gapRows=[System.Collections.Generic.List[object]]::new()
$revised=foreach ($step in 0..4) {
    $weighted=[decimal]0
    foreach ($branch in ($steps | Where-Object Step -eq $step)) { $weighted += [decimal]$branch.Prob*[decimal]$branch.Value }
    $weighted
}
foreach ($p in 1..2) {
    $streetSales=$annualRevenue[$p]+($q4Revenue[$p-1]-$q4Revenue[$p])*$stub
    $streetNI=$annualIncome[$p]+($q4Income[$p-1]-$q4Income[$p])*$stub
    $a=$rowsByOutcome.A[$p-1]
    $probSum=0d; $weightedSales=0d; $weightedIncome=0d
    foreach ($branch in ($outcomes | Where-Object ID -ne 'F')) {
        $prob=[decimal]$branch.P
        $row=$rowsByOutcome[$branch.ID][$p-1]
        $probSum+=$prob
        $weightedSales+=[decimal]$row.Revenue*$prob
        $weightedIncome+=[decimal]$row.NormalizedNet*$prob
    }
    foreach($series in @(@('Rebased consensus',$streetSales,$streetNI),
                         @('A Installed Base',[decimal]$a.Revenue,[decimal]$a.NormalizedNet),
                         @('Weighted model, going concerns',($weightedSales/$probSum),($weightedIncome/$probSum)))) {
        $consensusRows.Add([pscustomobject]@{P=$p; Series=$series[0]; Revenue=$series[1]; Income=$series[2]; EPS=$series[2]/$shareCount})
    }
    $gap=$streetNI-[decimal]$a.NormalizedNet
    $taxBasis=[decimal]$a.Tax-([decimal]$a.EBIT-[decimal]$a.Interest)*.2325d
    $earnoutBasis=-[decimal]$a.EarnoutAccretion
    $basis=$taxBasis+$earnoutBasis
    if ([math]::Abs($basis-([decimal]$a.BookNet-[decimal]$a.NormalizedNet)) -gt .000001d) { throw 'Basis check failed' }
    $scale=($streetSales-[decimal]$a.Revenue)*([decimal]$a.NormalizedNet/[decimal]$a.Revenue)
    $remaining=$gap-$basis-$scale
    $gapRows.Add([pscustomobject]@{P=$p; Gap=$gap; KnownBasis=$basis; Tax=$taxBasis; Earnout=$earnoutBasis; Scale=$scale; Residual=$remaining})
}
$consensusRows | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '03-refute-consensus.csv')
$gapRows | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '03-refute-gaps.csv')

$tableText=@(
    ("FY27 A EPS on company-adjusted proxy {0:N4}; FY28 vendor Q4 residual revenue {1:N1} and net income {2:N1}" -f $comparableModelAdjusted,$q4Revenue[2],$q4Income[2])
    ''
    '| Period | Series | Revenue | Net income | EPS |'
    '|---|---|---:|---:|---:|'
    foreach ($row in $consensusRows) { "| $($row.P) | $($row.Series) | $(Money $row.Revenue) | $(Money $row.Income) | $(Money $row.EPS) |" }
    ''
    '| Period | Gap | Identified basis | Tax basis | Earnout basis | Scale | Margin and unidentified basis |'
    '|---|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $gapRows) {
        $gapPrinted=Basis $row.Gap 2
        $basisPrinted=Basis $row.KnownBasis 2
        $scalePrinted=Basis $row.Scale 2
        $remainingPrinted=$gapPrinted-$basisPrinted-$scalePrinted
        "| $($row.P) | $(Money $gapPrinted) | $(Money $basisPrinted) | $(Money $row.Tax) | $(Money $row.Earnout) | $(Money $scalePrinted) | $(Money $remainingPrinted) |"
    }
    ''
    '| Finding | Before weighted | After weighted | Signed effect |'
    '|---|---:|---:|---:|'
    foreach ($s in 1..4) { "| F$s | $(Money $revised[$s-1]) | $(Money $revised[$s]) | $(Money ($revised[$s]-$revised[$s-1])) |" }
    ''
    '| Finding | ID | Before | After |'
    '|---|---|---:|---:|'
    foreach ($s in 1..4) {
        foreach($id in @('A','B','C','D','E')) {
            $a=$steps | Where-Object {$_.Step -eq ($s-1) -and $_.ID -eq $id}
            $b=$steps | Where-Object {$_.Step -eq $s -and $_.ID -eq $id}
            if ($a.Value -ne $b.Value) { "| F$s | $id | $(Money $a.Value) | $(Money $b.Value) |" }
        }
    }
    ''
    '| ID | -100 bp | +100 bp | No new borrowing | Pre-fade ratios |'
    '|---|---:|---:|---:|---:|'
    foreach($row in $outcomes | Where-Object ID -ne 'F') {
        "| $($row.ID) | $(Money $row.LowRate) | $(Money $row.HighRate) | $(Money $row.NoBorrow) | $(Money $row.PreFade) |"
    }
    ''
    '| ID | P5/P10 sales | P5/P10 size difference | R / share reinvested | Terminal NOPAT / net invest / borrow | Terminal FCFE / PV | Explicit PV |'
    '|---|---|---|---|---|---|---:|'
    foreach($row in $outcomes | Where-Object ID -ne 'F') {
        "| $($row.ID) | $(Rounded $row.P5) / $(Rounded $row.P10) | $(Pct $row.P5Gap) / $(Pct $row.P10Gap) | $(Pct $row.R) / $(Pct $row.ShareReinvested) | $(Rounded $row.NOPAT) / $(Rounded $row.Invest) / $(Rounded $row.TerminalBorrow) | $(Rounded $row.TerminalFCFE) / $(Rounded $row.TerminalPV) | $(Rounded $row.ExplicitPV) |"
    }
    ''
    '| ID | P2 growth | P10 margin | P1 coupon | P1 interest | P2 interest | P1 capex | P2 capex |'
    '|---|---|---|---|---:|---:|---:|---:|'
    foreach($id in @('A','B','C','D','E')) {
        $series=$rowsByOutcome[$id]
        "| $id | $(Pct $series[1].Growth) | $(Pct $series[9].Margin) | $(Pct $series[0].Coupon) | $(Rounded $series[0].Interest) | $(Rounded $series[1].Interest) | $(Rounded $series[0].Capex) | $(Rounded $series[1].Capex) |"
    }
)
$tableText | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '03-refute-comparisons.md')
$tableText

$changes=foreach($id in @('A','B','C','D','E')) {
    "### $id"
    ''
    '| P | Sales | EBITDA / EBIT | Interest / cash tax | Net income | D&A / capex | WC move / other invest / borrow | FCFE / PV | Operating IC | Debt / operating equity |'
    '|---:|---:|---|---|---:|---|---|---|---:|---|'
    foreach($row in $rowsByOutcome[$id]) {
        $other=[decimal]$row.ContractSpend+[decimal]$row.Acquisitions+[decimal]$row.EarnoutCash
        "| $($row.P) | $(Rounded $row.Revenue) | $(Rounded $row.EBITDA) / $(Rounded $row.EBIT) | $(Rounded $row.Interest) / $(Rounded $row.Tax) | $(Rounded $row.NormalizedNet) | $(Rounded $row.DA) / $(Rounded $row.Capex) | $(Rounded $row.WCMove) / $(Rounded $other) / $(Rounded $row.Borrowing) | $(Rounded $row.Owner) / $(Rounded $row.PV) | $(Rounded $row.Capital) | $(Rounded $row.Debt) / $(Rounded $row.Equity) |"
    }
    ''
}
$changes | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '03-refute-changed-schedules.md')
