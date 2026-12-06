$ErrorActionPreference = 'Stop'

# $m unless noted. Intellia Q3 2026 10-Q cover, balance sheet and notes 10–11, FY2025 10-K F-5.
$cashAndEquivalents = [decimal]156.098
$currentSecurities = [decimal]318.012
$longTermSecurities = [decimal]140.697
$principal = [decimal]75
$approvalDraw = [decimal]75
$revenueDraw = [decimal]40
$revenueDrawCount = [decimal]3
$equityDraw = [decimal]30
$cashInterestFloor = [decimal]0.0915
$ttmEbit = [decimal]-434.327
$fy23Basic = [decimal]92997158
$fy24Basic = [decimal]102029594
$fy25Basic = [decimal]116317060
$oct26Basic = [decimal]140358512
$sep26Units = [decimal]6298156
$sep26Options = [decimal]5700490

if (([decimal]75 * [decimal]0.10) -ne [decimal]7.5) { throw 'Interest check failed.' }
$cash = $cashAndEquivalents + $currentSecurities + $longTermSecurities
$interestFloor = $principal * $cashInterestFloor
[pscustomobject]@{
    CashAndSecurities = $cash
    CashAndSecuritiesLessPrincipal = $cash - $principal
    ConditionalUndrawn = $approvalDraw + $revenueDrawCount * $revenueDraw + $equityDraw
    CashInterestFloorAnnual = $interestFloor
    FloorInterestCoverage = $ttmEbit / $interestFloor
    Fiscal2024BasicShareGrowth = $fy24Basic / $fy23Basic - 1
    Fiscal2025BasicShareGrowth = $fy25Basic / $fy24Basic - 1
    FY2023ToOctober2026BasicShareGrowth = $oct26Basic / $fy23Basic - 1
    BasicPlusUnvestedUnits = $oct26Basic + $sep26Units
    GrossDilutedShareProxy = $oct26Basic + $sep26Units + $sep26Options
} | Format-List
