$ErrorActionPreference = 'Stop'

# USD billions. Microsoft LTM to Sep 30 2026 and recast FY24-FY26 baseline.
$ttmSales = 346.445
$ttmAgentsAndInfra = 283.250
$priorSales = 245.122
$fy26Sales = 331.839
$fy25Sales = 281.724
$priorAgentsAndInfra = 186.910
$fy26AgentsAndInfra = 268.127
$fy25AgentsAndInfra = 218.783
$software2026 = 1464
$iaas2026 = 292
# Judgment carve-outs of Gartner's distinct data-center systems and IT services rows.
$directEnterpriseEquipment2026 = 220
$substitutableWorkflowServices2026 = 150
$marketToday = $software2026 + $iaas2026 + $directEnterpriseEquipment2026 + $substitutableWorkflowServices2026
$scenarios = @(
    [pscustomobject]@{Id='A'; Probability=0.35d; Agents5=550; Consumer5=75; Agents10=865; Consumer10=90; Market5=3600; Market10=5700},
    [pscustomobject]@{Id='B'; Probability=0.20d; Agents5=710; Consumer5=80; Agents10=1260; Consumer10=100; Market5=4300; Market10=7750},
    [pscustomobject]@{Id='C'; Probability=0.15d; Agents5=425; Consumer5=70; Agents10=575; Consumer10=90; Market5=3000; Market10=4400},
    [pscustomobject]@{Id='D'; Probability=0.10d; Agents5=505; Consumer5=75; Agents10=705; Consumer10=85; Market5=3600; Market10=5700},
    [pscustomobject]@{Id='E'; Probability=0.07d; Agents5=465; Consumer5=75; Agents10=715; Consumer10=90; Market5=3600; Market10=5700},
    [pscustomobject]@{Id='F'; Probability=0.07d; Agents5=460; Consumer5=70; Agents10=595; Consumer10=85; Market5=3600; Market10=5700},
    [pscustomobject]@{Id='G'; Probability=0.05d; Agents5=490; Consumer5=75; Agents10=775; Consumer10=90; Market5=3300; Market10=5400},
    [pscustomobject]@{Id='H'; Probability=0.01d; Agents5=$null; Consumer5=$null; Agents10=$null; Consumer10=$null; Market5=$null; Market10=$null}
)

function Get-CagrPercent([double]$start, [double]$end, [int]$years) {
    [math]::Round(100*([math]::Pow($end/$start,1.0/$years)-1),1)
}

[decimal]$total = 0
foreach ($scenario in $scenarios) { $total += $scenario.Probability }
if ($total -ne 1.00d) { throw "Scenario probabilities total $total" }
"Probability sum $total"
"Core end-market proxy USD bn $marketToday. Current A&I proxy share $([math]::Round(100*$ttmAgentsAndInfra/$marketToday,1))%."
"FY24-26 total and A&I CAGR: $(Get-CagrPercent $priorSales $fy26Sales 2)%, $(Get-CagrPercent $priorAgentsAndInfra $fy26AgentsAndInfra 2)%. FY26 year-on-year: $(Get-CagrPercent $fy25Sales $fy26Sales 1)%, $(Get-CagrPercent $fy25AgentsAndInfra $fy26AgentsAndInfra 1)%."

$sizing = foreach ($scenario in $scenarios) {
    if ($null -eq $scenario.Agents5) { continue }
    $p5 = $scenario.Agents5 + $scenario.Consumer5
    $p10 = $scenario.Agents10 + $scenario.Consumer10
    [pscustomobject]@{
        ID=$scenario.Id; P5=$p5; P10=$p10
        GrowthFirst5=Get-CagrPercent $ttmSales $p5 5
        GrowthSecond5=Get-CagrPercent $p5 $p10 5
        Growth10=Get-CagrPercent $ttmSales $p10 10
        MarketGrowthFirst5=Get-CagrPercent $marketToday $scenario.Market5 5
        MarketGrowthSecond5=Get-CagrPercent $scenario.Market5 $scenario.Market10 5
        MarketGrowth10=Get-CagrPercent $marketToday $scenario.Market10 10
        AgentsShare10=[math]::Round(100*$scenario.Agents10/$scenario.Market10,1)
    }
}
$sizing | Format-Table -AutoSize
