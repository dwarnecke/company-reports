$ErrorActionPreference = 'Stop'

# Year-end balance sheet book capital. USD millions.
$Balances = @(
    @{ Year = 2021; Equity = '5805.607'; Debt = '2394.239'; Cash = '439.272' }
    @{ Year = 2022; Equity = '8190.847'; Debt = '3217.100'; Cash = '1499.142' }
    @{ Year = 2023; Equity = '9665.099'; Debt = '4166.763'; Cash = '889.900' }
    @{ Year = 2024; Equity = '10199.688'; Debt = '3516.165'; Cash = '1192.230' }
    @{ Year = 2025; Equity = '9781.461'; Debt = '3193.541'; Cash = '1618.001' }
)
$Income = @(
    @{ Year = 2022; EBIT = '2470.061'; Affiliates = '772.275'; WriteOffAdjustment = '0' }
    @{ Year = 2023; EBIT = '251.881'; Affiliates = '1854.082'; WriteOffAdjustment = '-71.190' }
    @{ Year = 2024; EBIT = '-1776.545'; Affiliates = '715.433'; WriteOffAdjustment = '1134.316' }
    @{ Year = 2025; EBIT = '-367.084'; Affiliates = '243.744'; WriteOffAdjustment = '434.369' }
)
$Tax = [decimal]'.25'
$TotalRaw = [decimal]0
$TotalAdjusted = [decimal]0
$Capital = foreach ($Row in $Balances) {
    [decimal]$Row.Equity + [decimal]$Row.Debt - [decimal]$Row.Cash
}
'Year | Avg. cash-net book capital | Reported EBIT excess affiliates | Selected items adjusted'
for ($Index = 0; $Index -lt $Income.Count; $Index++) {
    $Row = $Income[$Index]
    $Denominator = ($Capital[$Index] + $Capital[$Index + 1]) / 2
    $NOPAT = [decimal]$Row.EBIT * (1 - $Tax) + [decimal]$Row.Affiliates
    $Adjusted = $NOPAT + [decimal]$Row.WriteOffAdjustment * (1 - $Tax)
    $RawRate = $NOPAT / $Denominator
    $AdjustedRate = $Adjusted / $Denominator
    $TotalRaw += $RawRate
    $TotalAdjusted += $AdjustedRate
    '{0} | {1:N3} | {2:P2} | {3:P2}' -f $Row.Year,$Denominator,$RawRate,$AdjustedRate
}
'Arithmetic average | {0:P2} | {1:P2}' -f ($TotalRaw / $Income.Count),($TotalAdjusted / $Income.Count)

# Comparables use published USD figures and 6.74 tonnes SC6 per tonne of contained LCE.
$ConcentratePerLCE = [decimal]'6.74'
$HistoricalAlturaCash = [decimal]155
$ChileExemption = [decimal]24
$PLS = [decimal]2077
$Elevra = [decimal]1524
$Greenbushes = [decimal]1668
$ALBQ3 = [decimal]'20.02'
$ALBQ1 = [decimal]'16.89'
$Cauchari = [decimal]'17.58'
'SC6 contained-price ratios PLS {0:P1}; North American Lithium {1:P1}; IGO {2:P1}' -f ($PLS*$ConcentratePerLCE/1000/$ALBQ3),($Elevra*$ConcentratePerLCE/1000/$Cauchari),($Greenbushes*$ConcentratePerLCE/1000/$ALBQ1)
$SyntheticTrough = @(
    ,@([decimal]7,[decimal]13,[decimal]18,[decimal]22,[decimal]24)
    ,@([decimal]7,[decimal]'13.5',[decimal]'18.9',[decimal]'22.5',[decimal]'25.4')
    ,@([decimal]'6.75',[decimal]10,[decimal]13,[decimal]17,[decimal]17)
    ,@([decimal]'6.65',[decimal]12,[decimal]17,[decimal]20,[decimal]21)
)
$Count = @(1,2,4,2,1)
$Labels = @('A','B','C','D')
for ($Index = 0; $Index -lt $SyntheticTrough.Count; $Index++) {
    $Total = [decimal]0
    for ($Stage = 0; $Stage -lt $Count.Count; $Stage++) {
        $Total += $SyntheticTrough[$Index][$Stage] * $Count[$Stage]
    }
    '{0} illustrative cycle mean realized USD/kg {1:N2}' -f $Labels[$Index],($Total / 10)
}
