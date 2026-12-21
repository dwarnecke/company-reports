param([string]$RunFile='03-refute-Final.json')
$ErrorActionPreference='Stop'
# S&P Global estimates distributed by Simply Wall St, November 27 series.
$consensus = @{
    FY26Revenue=3682d; FY27Revenue=6772d; FY28Revenue=9015d
    FY26Income=-725.3d; FY27Income=-539d; FY28Income=-457.4d
}
# Q3 2026 10-Q nine-month GAAP actuals.
$nineMonthRevenue=2625d
$nineMonthIncome=-553d
$penmark = @{
    Q4Revenue=1050d; Q4Income=-230d; FY27Revenue=6545d; FY27Income=-470d
    FY28Revenue=6414d; FY28Income=-284d; Q4OpeningCash=910d; Q4EndingCash=694d
}
$run=Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot $RunFile) | ConvertFrom-Json
$shares=[decimal]$run.Shares
$p1Q4 = 15d/92d
$p1FY27 = 350d/365d
$p2FY27 = 15d/365d
$p2FY28 = 351d/366d
$stubRevenue = $consensus.FY26Revenue-$nineMonthRevenue
$stubIncome = $consensus.FY26Income-$nineMonthIncome
function View([int]$period,[string]$series,[decimal]$revenue,[decimal]$income) {
    [pscustomobject]@{Period=$period; Series=$series; Revenue=$revenue; Income=$income; EPS=$income/$shares}
}
$outside = @(
    (View 1 'S&P via Simply Wall St' ($stubRevenue*$p1Q4+$consensus.FY27Revenue*$p1FY27) ($stubIncome*$p1Q4+$consensus.FY27Income*$p1FY27))
    (View 2 'S&P via Simply Wall St' ($consensus.FY27Revenue*$p2FY27+$consensus.FY28Revenue*$p2FY28) ($consensus.FY27Income*$p2FY27+$consensus.FY28Income*$p2FY28))
    (View 1 'Penmark GAAP' ($penmark.Q4Revenue*$p1Q4+$penmark.FY27Revenue*$p1FY27) ($penmark.Q4Income*$p1Q4+$penmark.FY27Income*$p1FY27))
    (View 2 'Penmark GAAP' ($penmark.FY27Revenue*$p2FY27+$penmark.FY28Revenue*$p2FY28) ($penmark.FY27Income*$p2FY27+$penmark.FY28Income*$p2FY28))
)
$output = @($outside)
$gaps = @()
foreach ($year in @(1,2)) {
    $contributingRevenue=0d
    $contributingIncome=0d
    $goingWeight=0d
    foreach ($scenario in $run.Results) {
        if ($scenario.Id -eq 'E') { continue }
        $data = $scenario.Schedule[$year-1]
        $w = [decimal]$scenario.Weight
        $contributingRevenue += [decimal]$data.Revenue*$w
        $contributingIncome += [decimal]$data.NI*$w
        $goingWeight += $w
    }
    $typical = $run.Results[0].Schedule[$year-1]
    $output += View $year 'A only' $typical.Revenue $typical.NI
    $output += View $year 'Weighted A-D contribution' $contributingRevenue $contributingIncome
    $output += View $year 'Conditional on going concern' ($contributingRevenue/$goingWeight) ($contributingIncome/$goingWeight)
    $street = $outside[$year-1]
    $gap = $street.Income-[decimal]$typical.NI
    $scale = ($street.Revenue-[decimal]$typical.Revenue)*[decimal]$typical.NI/[decimal]$typical.Revenue
    $gaps += [pscustomobject]@{ Period=$year; Gap=$gap; Scale=$scale; UnsplitBasisAndMargin=$gap-$scale }
}
$alignedCash = $penmark.Q4OpeningCash + (77d/92d)*($penmark.Q4EndingCash-$penmark.Q4OpeningCash)
[pscustomobject]@{Rows=$output; Gaps=$gaps; Q4Revenue=$stubRevenue; Q4Income=$stubIncome; PenmarkCashDec16=$alignedCash} | ConvertTo-Json -Depth 6
