# Fiserv as filed at each episode. USD millions. Vintage differences are described in the report.
# Order: 2008, 2009, 2010, 2011; then 2019, 2020, 2021.
$year = @(2008,2009,2010,2011,2019,2020,2021)
$revenue = @(4587,4077,4133,4337,10187,14852,16226)
$operatingIncome = @(908,946,1007,996,1609,1852,2288)
$netIncome = @(569,476,496,472,914,975,1403)
$otherDA = @(200,188,191,192,615,1077,1158)
$acquisitionDA = @(150,145,148,157,1036,2133,2038)
$capex = @(198,198,175,192,721,900,1160)
$sbc = @(34,36,39,39,229,369,239)
$acquisitions = @(85,0,9,511,15083,139,848)
$workingCapitalChanges = @(
    @{ Rows=@(-39,-4,44,11) }
    @{ Rows=@(44,-9,-71,-7) }
    @{ Rows=@(-12,4,-26,26) }
    @{ Rows=@(-83,-25,78,10) }
    @{ Rows=@(-7,-82,-212,238,99) }
    @{ Rows=@(320,-167,-289,-146,71) }
    @{ Rows=@(-358,-248,-269,303,77) }
)
$industry2008 = [decimal]1219
$industry2009 = [decimal]1099
$acceptance2019 = [decimal]6085
$acceptance2020 = [decimal]5522
$netAcceptance2019 = [decimal]5702
$netAcceptance2020 = [decimal]5402
$coreCapital2024 = [decimal]24840 + 27686 - 1236
$coreCapital2025 = [decimal]28997 + 25809 - 798
$opTaxRate = [decimal]0.195
$ebit2025 = [decimal]5818
function Get-Change([decimal]$from, [decimal]$to) { $to / $from - 1 }
if ((Get-Change 100 90) -ne [decimal](-0.1)) { throw 'Known calculation failed' }
$margin = @(0..6 | ForEach-Object { [decimal]$operatingIncome[$_] / [decimal]$revenue[$_] })
'Year | Revenue | EBIT | GAAP op margin | Net income | Cash-flow D&A | Capex | WC investment | SBC | Acquisitions'
for ($i = 0; $i -lt $year.Count; $i++) {
    [decimal]$wc = 0
    foreach ($effect in $workingCapitalChanges[$i].Rows) { $wc -= [decimal]$effect }
    "$($year[$i]) | $($revenue[$i]) | $($operatingIncome[$i]) | $('{0:P1}' -f $margin[$i]) | $($netIncome[$i]) | $($otherDA[$i]+$acquisitionDA[$i]) | $($capex[$i]) | $wc | $($sbc[$i]) | $($acquisitions[$i])"
}
"Average 2008-11 GAAP op margin: $('{0:P1}' -f (($margin[0]+$margin[1]+$margin[2]+$margin[3])/4))"
"Average 2019-21 GAAP op margin: $('{0:P1}' -f (($margin[4]+$margin[5]+$margin[6])/3))"
"Industry 2008-09 change: $('{0:P1}' -f (Get-Change $industry2008 $industry2009))"
"2020 comparable Acceptance revenue change before and after pass-through adjustments: $('{0:P1}' -f (Get-Change $acceptance2019 $acceptance2020)), $('{0:P1}' -f (Get-Change $netAcceptance2019 $netAcceptance2020))"
"FY25 accounting ROIC proxy: $('{0:P1}' -f ($ebit2025*(1-$opTaxRate)/(($coreCapital2024+$coreCapital2025)/2)))"

