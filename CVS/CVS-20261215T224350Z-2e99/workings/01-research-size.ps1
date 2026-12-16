$ErrorActionPreference = 'Stop'

# USD billions, millions of insurance members, and billions of 30-day equivalents.
# The dated base lines come from the CVS 2025 10-K and the Q3 2026 10-Q,
# IQVIA's November 2026 GRx conference deck p.49, CMS projections Exhibit 2,
# and the CBO July 2026 Medicare enrollment chart (rounded).
$fy23Revenue = [decimal]'357.776'
$fy24Revenue = [decimal]'372.809'
$fy25Revenue = [decimal]'402.067'
$ttmRevenue = [decimal]'420.614'
$revenueYtd26 = [decimal]'314.921'
$revenueYtd25 = [decimal]'296.374'
$fy25AdjustedFills = [decimal]'1.8088'
$retailFillsYtd26 = [decimal]'1.3782'
$retailFillsYtd25 = [decimal]'1.3350'
$fy25Caremark = [decimal]'1.9007'
$caremarkYtd26 = [decimal]'1.4194'
$caremarkYtd25 = [decimal]'1.4088'
$iqviaRetail = [decimal]'6.28'
$iqviaMail = [decimal]'0.2748'
$iqviaLongTermCare = [decimal]'0.5361'
$aetnaMAToday = [decimal]'4.229'
$medicareToday = [decimal]70
$medicareP10 = [decimal]'80.5'
$cmsRxDollarToday = [decimal]'561.5'
$cmsRxDollar2034 = [decimal]'814.3'
$scriptGrowth = [decimal]'0.018'
$post2034DollarGrowth = [decimal]'0.057'

# Midpoint judgments. Pharmacy, care and corporate are combined after eliminating
# all intra-perimeter trade. The benefits component includes Aetna investments.
$cases = @(
    @{Id='S1'; P='0.40'; Pharmacy5=332; Benefits5=198; Pharmacy10=424; Benefits10=256; Retail10='2.20'; PBM10='2.35'; MA10='5.3'}
    @{Id='S2'; P='0.15'; Pharmacy5=363; Benefits5=212; Pharmacy10=510; Benefits10=290; Retail10='2.65'; PBM10='2.65'; MA10='6.0'}
    @{Id='S3'; P='0.20'; Pharmacy5=275; Benefits5=190; Pharmacy10=311; Benefits10=239; Retail10='1.75'; PBM10='1.35'; MA10='5.0'}
    @{Id='S4'; P='0.08'; Pharmacy5=325; Benefits5=190; Pharmacy10=398; Benefits10=247; Retail10='2.15'; PBM10='2.25'; MA10='5.1'}
    @{Id='S5'; P='0.15'; Pharmacy5=317; Benefits5=168; Pharmacy10=405; Benefits10=185; Retail10='2.20'; PBM10='2.25'; MA10='3.1'}
    @{Id='S6'; P='0.02'}
)

function Get-CompoundedFactor([decimal]$Factor, [int]$Years) {
    [decimal]$result = 1
    for ($year = 0; $year -lt $Years; $year++) { $result *= $Factor }
    $result
}

function Get-Growth([decimal]$Start, [decimal]$End, [int]$Years) {
    [decimal]$lower = 0
    [decimal]$upper = 2
    for ($step = 0; $step -lt 65; $step++) {
        [decimal]$middle = ($lower + $upper)/2
        if ((Get-CompoundedFactor $middle $Years) -lt $End/$Start) {
            $lower = $middle
        } else {
            $upper = $middle
        }
    }
    (($lower + $upper)/2 - 1) * 100
}

if ((Get-CompoundedFactor ([decimal]'1.10') 2) -ne [decimal]'1.21') {
    throw 'Decimal compounding check failed'
}
if ([decimal]::Round((Get-Growth 100 121 2),10) -ne 10) {
    throw 'Decimal growth check failed'
}
[decimal]$sum = 0
foreach ($case in $cases) { $sum += [decimal]$case.P }
if ($sum -ne [decimal]1) { throw 'Invalid probabilities' }

$rxToday = $iqviaRetail + $iqviaMail + $iqviaLongTermCare
$rxP10 = $rxToday * (Get-CompoundedFactor (1 + $scriptGrowth) 10)
$rxDollarsP10 = $cmsRxDollar2034 * (Get-CompoundedFactor (1 + $post2034DollarGrowth) 2)
$retailToday = $fy25AdjustedFills + $retailFillsYtd26 - $retailFillsYtd25
$pbmToday = $fy25Caremark + $caremarkYtd26 - $caremarkYtd25
'Probability sum: {0}' -f $sum
'Historical revenue growth FY24/FY25/FY23-FY25 annualized: {0:N2}% / {1:N2}% / {2:N2}%' -f (Get-Growth $fy23Revenue $fy24Revenue 1), (Get-Growth $fy24Revenue $fy25Revenue 1), (Get-Growth $fy23Revenue $fy25Revenue 2)
'Nine-month 2026 revenue growth: {0:N2}%' -f (Get-Growth $revenueYtd25 $revenueYtd26 1)
'Rx market in billion fills now/P10: {0:N4} / {1:N4}; CMS retail spending in USD bn now/P10: {2:N1} / {3:N1}' -f $rxToday, $rxP10, $cmsRxDollarToday, $rxDollarsP10
'Current volume shares dispensed / administered / MA as a share of all Medicare: {0:N1}% / {1:N1}% / {2:N1}%' -f (100*$retailToday/$rxToday), (100*$pbmToday/$rxToday), (100*$aetnaMAToday/$medicareToday)

$table = foreach ($case in $cases) {
    if ($case.Id -eq 'S6') { continue }
    $p5 = [decimal]$case.Pharmacy5 + $case.Benefits5
    $p10 = [decimal]$case.Pharmacy10 + $case.Benefits10
    [pscustomobject]@{
        ID = $case.Id
        P5 = $p5
        P10 = $p10
        GrowthBaseTo5 = '{0:N2}%' -f (Get-Growth $ttmRevenue $p5 5)
        GrowthBaseTo10 = '{0:N2}%' -f (Get-Growth $ttmRevenue $p10 10)
        Growth5To10 = '{0:N2}%' -f (Get-Growth $p5 $p10 5)
        Retail10 = '{0:N1}%' -f (100*[decimal]$case.Retail10/$rxP10)
        PBM10 = '{0:N1}%' -f (100*[decimal]$case.PBM10/$rxP10)
        MA10 = '{0:N1}%' -f (100*[decimal]$case.MA10/$medicareP10)
    }
}
$table | Format-Table -AutoSize
