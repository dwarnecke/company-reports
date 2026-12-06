$ErrorActionPreference = 'Stop'
# Nominal USD billions. Annual flows end December 4. Market sizes and scenario inputs are judgments.
# P5 and P10 columns comprise Azure, commercial workplace, and remaining revenue.
$cases = @(
    @{ID='A'; P=[decimal]0.45; P5=@(335,210,165); P10=@(600,360,270); Cloud=2600; Outsourced=[decimal]0.80; Seats=740},
    @{ID='B'; P=[decimal]0.30; P5=@(245,185,140); P10=@(340,300,190); Cloud=2400; Outsourced=[decimal]0.75; Seats=720},
    @{ID='C'; P=[decimal]0.15; P5=@(335,125,125); P10=@(520,170,185); Cloud=2600; Outsourced=[decimal]0.80; Seats=450},
    @{ID='D'; P=[decimal]0.09; P5=@(205,115,130); P10=@(260,130,175); Cloud=2400; Outsourced=[decimal]0.75; Seats=400},
    @{ID='E'; P=[decimal]0.01}
)
$marketSeatsMillions = [decimal]1250
$ttmRevenue = [decimal]346.445
$fy26Azure = [decimal]101.938
$sep26Azure = [decimal]33.165
$sep25Azure = [decimal]22.384

if (([decimal]30 / 120) -ne [decimal]0.25) { throw 'Decimal arithmetic check failed' }
[decimal]$totalProbability = 0
foreach ($case in $cases) {
    $totalProbability += $case.P
    if ($null -eq $case.P5) {
        [pscustomobject]@{ID=$case.ID; Probability=$case.P}
        continue
    }
    $p5 = [decimal]$case.P5[0] + [decimal]$case.P5[1] + [decimal]$case.P5[2]
    $p10 = [decimal]$case.P10[0] + [decimal]$case.P10[1] + [decimal]$case.P10[2]
    [pscustomobject]@{
        ID=$case.ID
        Probability=$case.P
        Period5=$p5
        Period10=$p10
        Period5VsTTM=[decimal]::Round($p5/$ttmRevenue, 2)
        BroadCloudShare='{0:P1}' -f ([decimal]$case.P10[0] / $case.Cloud)
        OutsourcedCloudShare='{0:P1}' -f ([decimal]$case.P10[0] / ($case.Cloud * $case.Outsourced))
        WorkplaceShare='{0:P1}' -f ([decimal]$case.Seats / $marketSeatsMillions)
        WorkplaceAnnualRevenuePerSeat=[decimal]::Round([decimal]$case.P10[1] * 1000 / $case.Seats)
        ShareOfRevenueCovered='{0:P1}' -f (([decimal]$case.P10[0] + [decimal]$case.P10[1]) / $p10)
    }
}
if ($totalProbability -ne 1) { throw "Probability total is $totalProbability" }
Write-Output "Probability total: $totalProbability"
Write-Output ("TTM Azure in USD billions: {0}" -f ($fy26Azure + $sep26Azure - $sep25Azure))

