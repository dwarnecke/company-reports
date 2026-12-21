$ErrorActionPreference = 'Stop'

# USD millions. Q3 2026 Form 10-Q cover, notes 10 and 15 and Item 2.
$basicShares = [decimal] 532.047720
$q2BasicShares = [decimal] 532.6
$q2DilutedShares = [decimal] 533.7
$shortDebt = [decimal] 1254
$longDebt = [decimal] 25809
$cash = [decimal] 545
$availableCash = [decimal] 193
$facility = [decimal] 8000
$drawn = [decimal] 240
$commercialPaper = [decimal] 1610
$seniorNotes = [ordered]@{
    '2027' = [decimal[]] (234, 1000, 569)
    '2028' = [decimal[]] (900, 852, 700, 1000)
    '2029' = [decimal[]] (3000)
    '2030' = [decimal[]] (850, 1000, 569, 569)
    '2031+' = [decimal[]] (1000, 500, 910, 696, 880, 900, 1300, 750, 569, 900, 1000, 738, 1006)
}
$buybacks = @(@(5600, 32.2), @(300, 5.0))
# 2025 and 2024 fiscal year-end balance sheet. Use total equity including NCI.
$fy25Capital = [decimal[]] (25809, 28997, 798)
$fy24Capital = [decimal[]] (27686, 24840, 1236)
$fy25NormalizedEbit = [decimal] 5698
$taxProxy = [decimal] 0.25

# Fiserv figures from FY2009, FY2020 and FY2022 Forms 10-K.
$history = @(
    @{ Year = 2007; Revenue = 3677; Ebit = 736; Net = 439; DA1 = 143; DA2 = 33; Capex = 152; Software = 53; WC = @(-41,-32,22,8); SBC = 23; Acq = 4333; CFO = 547 }
    @{ Year = 2008; Revenue = 4587; Ebit = 908; Net = 569; DA1 = 200; DA2 = 150; Capex = 198; Software = 74; WC = @(-39,-4,44,11); SBC = 34; Acq = 85; CFO = 766 }
    @{ Year = 2009; Revenue = 4077; Ebit = 946; Net = 476; DA1 = 188; DA2 = 145; Capex = 198; Software = 81; WC = @(44,-9,-71,-7); SBC = 36; Acq = 0; CFO = 850 }
    @{ Year = 2019; Revenue = 10187; Ebit = 1609; Net = 914; DA1 = 615; DA2 = 1036; Capex = 721; Software = 339; WC = @(-7,-82,-212,238,99); SBC = 229; Acq = 16005; CFO = 2795 }
    @{ Year = 2020; Revenue = 14852; Ebit = 1852; Net = 975; DA1 = 1077; DA2 = 2133; Capex = 900; Software = 462; WC = @(320,-167,-289,-146,71); SBC = 369; Acq = 139; CFO = 4147 }
    @{ Year = 2021; Revenue = 16226; Ebit = 2288; Net = 1403; DA1 = 1158; DA2 = 2038; Capex = 1160; Software = 613; WC = @(-358,-248,-269,303,77); SBC = 239; Acq = 848; CFO = 4034 }
    @{ Year = 2022; Revenue = 17737; Ebit = 3740; Net = 2582; DA1 = 1320; DA2 = 1849; Capex = 1479; Software = 807; WC = @(-770,-253,-290,511,58); SBC = 323; Acq = 988; CFO = 4618 }
)
$industry2008 = [decimal] 1219
$industry2009 = [decimal] 1099

function Get-DecimalSum($Values) {
    $total = [decimal] 0
    foreach ($value in $Values) { $total += [decimal] $value }
    $total
}
if ((Get-DecimalSum @(1.25, -0.25, 0.5)) -ne [decimal] 1.5) { throw 'Decimal sum check failed.' }

'Diluted proxy in millions = {0:N3}' -f ($basicShares + $q2DilutedShares - $q2BasicShares)
'Gross debt = {0:N0}, net of all company cash = {1:N0}, net of parent-available cash = {2:N0}' -f ($shortDebt + $longDebt), ($shortDebt + $longDebt - $cash), ($shortDebt + $longDebt - $availableCash)
'Undrawn revolver = {0:N0}, less CP backstop = {1:N0}' -f ($facility - $drawn), ($facility - $drawn - $commercialPaper)
foreach ($bucket in $seniorNotes.GetEnumerator()) { '{0} note principal = {1:N0}' -f $bucket.Key, (Get-DecimalSum $bucket.Value) }
foreach ($purchase in $buybacks) { 'Repurchase price per share = {0:N2}' -f ([decimal] $purchase[0] / [decimal] $purchase[1]) }
$averageCapital = (($fy25Capital[0] + $fy25Capital[1] - $fy25Capital[2]) + ($fy24Capital[0] + $fy24Capital[1] - $fy24Capital[2])) / 2
'FY25 rough ROIC including goodwill = {0:P2}, average capital {1:N0}' -f ($fy25NormalizedEbit * (1 - $taxProxy) / $averageCapital), $averageCapital
'Global payments revenue change 2008 to 2009 = {0:P2}' -f ($industry2009 / $industry2008 - 1)

$history | ForEach-Object {
    [pscustomobject]@{
        Year = $_.Year; Revenue = $_.Revenue; EBIT = $_.Ebit; NetIncome = $_.Net
        OperatingDA = $_.DA1 + $_.DA2; Capex = $_.Capex; CapitalizedSoftware = $_.Software
        WorkingCapital = -(Get-DecimalSum $_.WC); SBC = $_.SBC; CashAcquisitions = $_.Acq
        OperatingCash = $_.CFO; EBITMargin = '{0:P2}' -f ([decimal] $_.Ebit / [decimal] $_.Revenue)
    }
} | Format-Table -AutoSize

'2008-09 simple average EBIT margin = {0:P2}' -f (([decimal] 908 / 4587 + [decimal] 946 / 4077) / 2)
'2019-21 simple average EBIT margin = {0:P2}' -f (([decimal] 1609 / 10187 + [decimal] 1852 / 14852 + [decimal] 2288 / 16226) / 3)
