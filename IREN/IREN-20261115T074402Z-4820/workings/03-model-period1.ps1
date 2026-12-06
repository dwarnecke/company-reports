# IREN model-stage period-1 comparison calculations
# Units: USD millions except percentages.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$test = ([decimal]1.25 + [decimal]2.75) / [decimal]2
if ($test -ne [decimal]2) { throw 'Decimal arithmetic test failed' }

$q1Revenue = [decimal]228
$q1NormalizedNetIncome = [decimal]-216
$q1Capex = [decimal]4824
$q1DA = [decimal]148
$q1Tax = [decimal]2
$annualizedRevenue = $q1Revenue * [decimal]4
$annualizedNormalizedNetIncome = $q1NormalizedNetIncome * [decimal]4
$annualizedNormalizedNetMargin = $q1NormalizedNetIncome / $q1Revenue
$annualizedCapex = $q1Capex * [decimal]4
$annualizedDA = $q1DA * [decimal]4
$annualizedTax = $q1Tax * [decimal]4
$targetArr = [decimal]4000
$remainingFy27CapexTarget = [decimal]15000

$period1 = @(
    [pscustomobject]@{ID='O1';Revenue=[decimal]4645;NetIncome=[decimal]843.67;Capex=[decimal]14000;DA=[decimal]1858;Tax=[decimal]0},
    [pscustomobject]@{ID='O2';Revenue=[decimal]3842;NetIncome=[decimal]435.62;Capex=[decimal]9000;DA=[decimal]1613.64;Tax=[decimal]0},
    [pscustomobject]@{ID='O3';Revenue=[decimal]3842;NetIncome=[decimal]397.20;Capex=[decimal]8000;DA=[decimal]1613.64;Tax=[decimal]0},
    [pscustomobject]@{ID='O4';Revenue=[decimal]1520;NetIncome=[decimal]-1199.62;Capex=[decimal]5000;DA=[decimal]1368;Tax=[decimal]0}
)

"Decimal arithmetic test=$test"
"Latest-quarter annualized revenue=$annualizedRevenue"
"Latest-quarter normalized net income=$annualizedNormalizedNetIncome"
"Latest-quarter normalized net margin={0:N2}%" -f ($annualizedNormalizedNetMargin*[decimal]100)
"Latest-quarter annualized capex=$annualizedCapex"
"Latest-quarter annualized D&A=$annualizedDA"
"Latest-quarter annualized tax=$annualizedTax"

$period1 | ForEach-Object {
    [pscustomobject]@{
        ID=$_.ID
        Revenue=$_.Revenue
        NormalizedNetMarginPct=[math]::Round(($_.NetIncome/$_.Revenue)*[decimal]100,2)
        Capex=$_.Capex
        DA=$_.DA
        Tax=$_.Tax
        RevenueVsAnnualizedRunRatePct=[math]::Round((($_.Revenue/$annualizedRevenue)-[decimal]1)*[decimal]100,2)
        RevenueVsTargetArrPct=[math]::Round((($_.Revenue/$targetArr)-[decimal]1)*[decimal]100,2)
        CapexVsAnnualizedRunRatePct=[math]::Round((($_.Capex/$annualizedCapex)-[decimal]1)*[decimal]100,2)
        CapexVsFy27TargetPct=[math]::Round((($_.Capex/$remainingFy27CapexTarget)-[decimal]1)*[decimal]100,2)
        DAVsAnnualizedRunRatePct=[math]::Round((($_.DA/$annualizedDA)-[decimal]1)*[decimal]100,2)
    }
} | Format-Table -AutoSize
