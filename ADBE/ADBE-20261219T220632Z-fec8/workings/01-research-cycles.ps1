# Census 2004 and 2009 Service Annual Survey, nominal USD billions.
$CrossIndustryPeak = [decimal[]]@(13.490,12.949)
$CrossIndustryTrough = [decimal[]]@(12.303,11.354)
$BroadPeak = [decimal[]]@(90.591,144.248)
$BroadTrough = [decimal[]]@(88.846,142.237)
$QuarterPeak = [decimal]36.884
$QuarterTrough = [decimal]34.159
# Adobe 10-K statements, in USD thousands.
$CycleYears = @(
    @{Year=2000; Revenue=1266378; Ebit=408083; Working=@(-88487,-5407,4588,46760,-8003,31730,2020)},
    @{Year=2001; Revenue=1229720; Ebit=378457; Working=@(16273,-3552,-9389,-61083,9573,60175,4005)},
    @{Year=2002; Revenue=1164788; Ebit=287027; Working=@(5910,1856,-2277,-8312,-15435,30157,7124)},
    @{Year=2003; Revenue=1294749; Ebit=379447; Working=@(-29148,-2055,-328,32929,-9300,20173,14415)},
    @{Year=2007; Revenue=3157881; Ebit=857585; Working=@(46332,6418,3518,83281,-13796,61448,43137)},
    @{Year=2008; Revenue=3579889; Ebit=1028271; Working=@(-153386,-5584,14078,-13904,24330,-57656,65879)},
    @{Year=2009; Revenue=2945853; Ebit=690513; Working=@(172287,21814,-13601,-53320,-8446,109620,-45142)},
    @{Year=2010; Revenue=3800000; Ebit=993074; Working=@(-134276,-39963,-10092,127814,-26811,-48656,109348)}
)

function Get-Decline([decimal]$Peak, [decimal]$Trough) {
    [decimal]::Round((1 - $Trough / $Peak) * 100, 1)
}

if ((Get-Decline 8 6) -ne 25) { throw 'Decline calculation check failed.' }

[pscustomobject]@{
    CrossIndustry2001To2003 = Get-Decline $CrossIndustryPeak[0] $CrossIndustryTrough[0]
    CrossIndustry2007To2009 = Get-Decline $CrossIndustryPeak[1] $CrossIndustryTrough[1]
    Broad2001To2002 = Get-Decline $BroadPeak[0] $BroadTrough[0]
    Broad2008To2009 = Get-Decline $BroadPeak[1] $BroadTrough[1]
    BroadQuarter2008To2009 = Get-Decline $QuarterPeak $QuarterTrough
    Adobe2000To2002 = Get-Decline $CycleYears[0].Revenue $CycleYears[2].Revenue
    Adobe2008To2009 = Get-Decline $CycleYears[5].Revenue $CycleYears[6].Revenue
} | Format-List

$Margins = foreach ($Year in $CycleYears) {
    $CashChange = [decimal]0
    foreach ($Change in $Year.Working) { $CashChange += [decimal]$Change }
    [pscustomobject]@{
        Year = $Year.Year
        Margin = [decimal]$Year.Ebit / $Year.Revenue * 100
        WorkingInvestmentMillions = -$CashChange / 1000
    }
}
$Margins | Format-Table Year,@{Label='Margin %'; Expression={[decimal]::Round($_.Margin,1)}},WorkingInvestmentMillions
$FirstCycle = ($Margins[0].Margin + $Margins[1].Margin + $Margins[2].Margin + $Margins[3].Margin) / 4
$SecondCycle = ($Margins[5].Margin + $Margins[6].Margin + $Margins[7].Margin) / 3
"Average 2000-2003 Adobe margin: $([decimal]::Round($FirstCycle,1))%"
"Average 2008-2010 Adobe margin: $([decimal]::Round($SecondCycle,1))%"
