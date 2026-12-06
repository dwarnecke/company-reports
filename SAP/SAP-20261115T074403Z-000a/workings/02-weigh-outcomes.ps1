$ErrorActionPreference = 'Stop'

# SAP weigh-stage outcome sizing. EUR millions unless stated otherwise.
# This script does not discount cash flows or calculate fair value.
# Baseline is the TTM through September 2026 from 01-research-baseline.ps1.

function Grow-Revenue([decimal]$StartRevenue, [decimal[]]$GrowthRates) {
    $revenue = $StartRevenue
    foreach ($rate in $GrowthRates) {
        $revenue = $revenue * (1 + $rate)
    }
    return $revenue
}

function Show-Bridge(
    [string]$Name,
    [decimal]$Revenue,
    [decimal]$NetIncomeMargin,
    [decimal]$DAMargin,
    [decimal]$CapexMargin,
    [decimal]$WorkingCapitalInvestmentMargin,
    [decimal]$OtherReinvestmentMargin,
    [decimal]$NetBorrowingMargin
) {
    $ownerCashMargin = $NetIncomeMargin + $DAMargin - $CapexMargin - $WorkingCapitalInvestmentMargin - $OtherReinvestmentMargin + $NetBorrowingMargin
    $ownerCash = $Revenue * $ownerCashMargin
    '{0,-32} Revenue={1,12:N0}  NI={2,6:P1}  D&A={3,6:P1}  Capex={4,6:P1}  WCInv={5,6:P1}  OtherReinv={6,6:P1}  NetBorrow={7,6:P1}  OwnerCash={8,12:N0}  OCMargin={9,6:P1}' -f $Name,$Revenue,$NetIncomeMargin,$DAMargin,$CapexMargin,$WorkingCapitalInvestmentMargin,$OtherReinvestmentMargin,$NetBorrowingMargin,$ownerCash,$ownerCashMargin
}

'KNOWN DECIMAL TEST'
'10 / 4 = {0}' -f ([decimal]10 / [decimal]4)

$ttmRevenue = [decimal]39387
$ttmOwnerCash = [decimal]7615
''
'BASELINE'
'TTM revenue = {0:N0}' -f $ttmRevenue
'TTM owner cash = {0:N0}' -f $ttmOwnerCash
'TTM owner-cash margin = {0:P2}' -f ($ttmOwnerCash / $ttmRevenue)

$outcomes = @(
    [pscustomobject]@{
        ID='O1'; Name='Suite migration compounding'; Probability=[decimal]0.47
        GrowthYears1to5=[decimal[]]@(0.10,0.10,0.10,0.08,0.08)
        GrowthYears6to10=[decimal[]]@(0.06,0.06,0.06,0.06,0.06)
        Y5Bridge=[decimal[]]@(0.220,0.025,0.020,0.004,0.011,0.000)
        Y10Bridge=[decimal[]]@(0.230,0.020,0.018,0.003,0.009,0.000)
    },
    [pscustomobject]@{
        ID='O2'; Name='Migration deferral'; Probability=[decimal]0.25
        GrowthYears1to5=[decimal[]]@(0.06,0.06,0.06,0.04,0.04)
        GrowthYears6to10=[decimal[]]@(0.03,0.03,0.03,0.03,0.03)
        Y5Bridge=[decimal[]]@(0.170,0.030,0.022,0.001,0.017,0.000)
        Y10Bridge=[decimal[]]@(0.180,0.025,0.020,0.000,0.015,0.000)
    },
    [pscustomobject]@{
        ID='O3'; Name='AI platform breakout'; Probability=[decimal]0.18
        GrowthYears1to5=[decimal[]]@(0.13,0.13,0.13,0.11,0.11)
        GrowthYears6to10=[decimal[]]@(0.09,0.09,0.09,0.09,0.09)
        Y5Bridge=[decimal[]]@(0.250,0.025,0.022,0.006,0.017,0.000)
        Y10Bridge=[decimal[]]@(0.270,0.020,0.022,0.004,0.014,0.000)
    },
    [pscustomobject]@{
        ID='O4'; Name='Agent disintermediation'; Probability=[decimal]0.10
        GrowthYears1to5=[decimal[]]@(0.01,0.01,-0.02,-0.02,-0.02)
        GrowthYears6to10=[decimal[]]@(-0.03,-0.03,-0.03,-0.03,-0.03)
        Y5Bridge=[decimal[]]@(0.100,0.035,0.025,-0.002,0.020,-0.012)
        Y10Bridge=[decimal[]]@(0.070,0.030,0.022,-0.002,0.015,-0.005)
    }
)

''
'OUTCOME SIZING'
foreach ($o in $outcomes) {
    $revenueY5 = Grow-Revenue $ttmRevenue $o.GrowthYears1to5
    $allGrowth = [decimal[]]@($o.GrowthYears1to5 + $o.GrowthYears6to10)
    $revenueY10 = Grow-Revenue $ttmRevenue $allGrowth
    '{0} {1} probability={2:P1}' -f $o.ID,$o.Name,$o.Probability
    Show-Bridge "$($o.ID) year 5" $revenueY5 $o.Y5Bridge[0] $o.Y5Bridge[1] $o.Y5Bridge[2] $o.Y5Bridge[3] $o.Y5Bridge[4] $o.Y5Bridge[5]
    Show-Bridge "$($o.ID) year 10" $revenueY10 $o.Y10Bridge[0] $o.Y10Bridge[1] $o.Y10Bridge[2] $o.Y10Bridge[3] $o.Y10Bridge[4] $o.Y10Bridge[5]
}

$probabilitySum = [decimal]0
foreach ($o in $outcomes) { $probabilitySum += $o.Probability }
$probabilityDifference = $probabilitySum - [decimal]1
if ($probabilityDifference -lt [decimal]0) { $probabilityDifference = -$probabilityDifference }
''
'PROBABILITY CHECK'
'Sum = {0}' -f $probabilitySum
'Absolute difference from 1 = {0}' -f $probabilityDifference
if ($probabilityDifference -gt [decimal]0.000000001) {
    throw 'Outcome probabilities do not sum to 1 within 1e-9.'
}
