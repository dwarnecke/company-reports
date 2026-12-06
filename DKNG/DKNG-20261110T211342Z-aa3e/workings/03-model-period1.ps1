$ErrorActionPreference = 'Stop'

# Period-1 bridge and comparison inputs. USD millions except margins.
[decimal]$FY2026RevenueMid = 6450.000
[decimal]$NineMonth2026Revenue = 4418.374
[decimal]$FY2027RevenueMid = 7550.000
[decimal]$FY2026AdjEBITDAMid = 225.000
[decimal]$NineMonth2026AdjEBITDA = -34.449
[decimal]$FY2027AdjEBITDAMid = 900.000
[decimal]$Q4DaysAfterValuation = 51
[decimal]$Q4Days = 92
[decimal]$First2027Days = 314
[decimal]$Days2027 = 365

[decimal]$Q4RevenueImplied = $FY2026RevenueMid - $NineMonth2026Revenue
[decimal]$Q4AdjEBITDAImplied = $FY2026AdjEBITDAMid - $NineMonth2026AdjEBITDA
[decimal]$P1GuidanceRevenue = $Q4RevenueImplied*$Q4DaysAfterValuation/$Q4Days + $FY2027RevenueMid*$First2027Days/$Days2027
[decimal]$P1GuidanceAdjEBITDA = $Q4AdjEBITDAImplied*$Q4DaysAfterValuation/$Q4Days + $FY2027AdjEBITDAMid*$First2027Days/$Days2027
[decimal]$P1GuidanceMargin = $P1GuidanceAdjEBITDA/$P1GuidanceRevenue

[decimal]$Q3RevenueRunRate = 1329.063*4
[decimal]$Q3AdjEBITDARunRate = -316.899*4
[decimal]$Q3AdjEBITDAMargin = -316.899/1329.063
[decimal]$Q3CapexRunRate = ((55.431-11.671)+(113.460-75.064))*4
[decimal]$Q3DARunRate = 77.380*4
[decimal]$Q3TaxRunRate = 7.274*4

$rows = @(
    [pscustomobject]@{ID='O1'; Revenue=7708.000; Margin=.120; Capex=215.824; DA=308.320; Tax=11.077},
    [pscustomobject]@{ID='O2'; Revenue=7468.500; Margin=.120; Capex=209.118; DA=298.740; Tax=10.608},
    [pscustomobject]@{ID='O3'; Revenue=7522.000; Margin=.110; Capex=218.138; DA=300.880; Tax=6.247},
    [pscustomobject]@{ID='O4'; Revenue=6803.000; Margin=.060; Capex=170.075; DA=272.120; Tax=0},
    [pscustomobject]@{ID='O5'; Revenue=6510.000; Margin=-.020; Capex=195.300; DA=292.950; Tax=0}
)

Write-Output ("Guidance bridge: Q4 implied revenue={0:N3}; Q4 implied EBITDA={1:N3}; P1 revenue={2:N3}; P1 EBITDA={3:N3}; P1 margin={4:P3}" -f $Q4RevenueImplied,$Q4AdjEBITDAImplied,$P1GuidanceRevenue,$P1GuidanceAdjEBITDA,$P1GuidanceMargin)
Write-Output ("Q3 annualized: revenue={0:N3}; EBITDA={1:N3}; margin={2:P3}; capex={3:N3}; DA={4:N3}; tax={5:N3}" -f $Q3RevenueRunRate,$Q3AdjEBITDARunRate,$Q3AdjEBITDAMargin,$Q3CapexRunRate,$Q3DARunRate,$Q3TaxRunRate)
Write-Output "ID|Revenue|vsGuidance|vsRunRate|Margin|vsGuidanceMarginPpt|Capex|vsRunRate|DA|vsRunRate|Tax|vsRunRate"
foreach($x in $rows) {
    Write-Output ("{0}|{1:N3}|{2:P3}|{3:P3}|{4:P3}|{5:N3}|{6:N3}|{7:P3}|{8:N3}|{9:P3}|{10:N3}|{11:P3}" -f $x.ID,$x.Revenue,($x.Revenue/$P1GuidanceRevenue-1),($x.Revenue/$Q3RevenueRunRate-1),$x.Margin,(($x.Margin-$P1GuidanceMargin)*100),$x.Capex,($x.Capex/$Q3CapexRunRate-1),$x.DA,($x.DA/$Q3DARunRate-1),$x.Tax,($x.Tax/$Q3TaxRunRate-1))
}
