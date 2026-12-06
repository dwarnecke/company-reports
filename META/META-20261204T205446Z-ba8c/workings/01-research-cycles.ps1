$ErrorActionPreference = 'Stop'
# Historical source data in USD millions. Current working capital uses the signed cash-flow rows.
$years = @('2008','2009','2010','2019','2020','2021','2022')
$revenue = [decimal[]]@(272,777,1974,70697,85965,117929,116609)
$ebit = [decimal[]]@(-55,262,1032,23986,32671,46753,28944)
$netIncome = [decimal[]]@(-56,229,606,18485,29146,39370,23200)
$dAndA = @($null,78,139,5741,6862,7967,8686)
$sbc = @($null,27,20,4836,6536,9164,11992)
$cashCapex = @($null,33,293,15102,15163,18690,31431)
$acquisitions = @($null,-3,22,508,388,851,1312)
$investments = @($null,0,0,0,6361,47,5)
$components = @(
    ,@()
    ,@(-112,-30,-7,0,27)
    ,@(-209,-38,12,75,20)
    ,@(-1961,47,113,348,7300)
    ,@(-1512,135,-17,178,-946)
    ,@(-3110,-1750,1436,-12,3544)
    ,@(231,162,210,90,4210)
)
$crisisRevenue = [decimal[]]@(21082,17737,18687)
$crisisEbit = [decimal[]]@(8858,5893,5963)
for ($i=0; $i -lt $years.Count; $i++) {
    $workingCapital = $null
    if ($components[$i].Count -gt 0) {
        $workingCapital = [decimal]0
        foreach ($component in $components[$i]) { $workingCapital -= $component }
    }
    '{0}: Revenue {1}; EBIT {2}; NI {3}; D&A {4}; SBC {5}; PP&E {6}; working capital {7}; M&A {8}; equity investment {9}; operating margin {10:P1}' -f $years[$i],$revenue[$i],$ebit[$i],$netIncome[$i],$dAndA[$i],$sbc[$i],$cashCapex[$i],$workingCapital,$acquisitions[$i],$investments[$i],($ebit[$i]/$revenue[$i])
}
$quarterMargins = 0..2 | ForEach-Object { $crisisEbit[$_] / $crisisRevenue[$_] }
'2008-09 average margin: {0:P1}; 2019Q4-2020Q2 average margin: {1:P1}; 2021-22 average margin: {2:P1}' -f (($ebit[0]/$revenue[0]+$ebit[1]/$revenue[1])/2),(($quarterMargins[0]+$quarterMargins[1]+$quarterMargins[2])/3),(($ebit[5]/$revenue[5]+$ebit[6]/$revenue[6])/2)
