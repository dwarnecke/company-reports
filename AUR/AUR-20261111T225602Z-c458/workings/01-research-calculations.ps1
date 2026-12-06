# Aurora Innovation (AUR) research-stage calculations
# All financial statement inputs are USD millions unless stated otherwise.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$Value) { return [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture) }
function Pct([decimal]$Numerator, [decimal]$Denominator) {
    if ($Denominator -eq 0) { return 'NM' }
    return ('{0:N1}%' -f (($Numerator / $Denominator) * (D '100')))
}

# Known-value arithmetic test required by the analytical policy.
$known = (D '10') + (D '5') - (D '3')
if ($known -ne (D '12')) { throw "Decimal arithmetic test failed: $known" }

# TTM bridge: FY 2025 + nine months ended September 30, 2026 - comparable 2025 period.
$fy25 = [ordered]@{
    Revenue = D '3'; CostOfRevenue = D '17'; NetIncome = D '-816';
    DepreciationAmortization = D '30'; Capex = D '31';
    WorkingCapitalInvestment = D '-58'; StockCompensation = D '188';
    OperatingIncome = D '-901'; DerivativeGain = D '29'
}
$ytd26 = [ordered]@{
    Revenue = D '6'; CostOfRevenue = D '21'; NetIncome = D '-727';
    DepreciationAmortization = D '18'; Capex = D '92';
    WorkingCapitalInvestment = D '0'; StockCompensation = D '160';
    OperatingIncome = D '-785'; DerivativeGain = D '-4'
}
$ytd25 = [ordered]@{
    Revenue = D '2'; CostOfRevenue = D '11'; NetIncome = D '-610';
    DepreciationAmortization = D '17'; Capex = D '23';
    WorkingCapitalInvestment = D '-40'; StockCompensation = D '140';
    OperatingIncome = D '-668'; DerivativeGain = D '12'
}

$ttm = [ordered]@{}
foreach ($line in $fy25.Keys) {
    $ttm[$line] = $fy25[$line] + $ytd26[$line] - $ytd25[$line]
}

Write-Output 'Decimal arithmetic test: 10 + 5 - 3 = 12 (passed)'
Write-Output ''
Write-Output 'TTM bridge ($m)'
Write-Output ('{0,-29} {1,10} {2,10} {3,10} {4,10}' -f 'Line','FY2025','9M2026','9M2025','TTM')
foreach ($line in $fy25.Keys) {
    Write-Output ('{0,-29} {1,10:N0} {2,10:N0} {3,10:N0} {4,10:N0}' -f $line,$fy25[$line],$ytd26[$line],$ytd25[$line],$ttm[$line])
}
$ttmGrossProfit = $ttm.Revenue - $ttm.CostOfRevenue
Write-Output ('TTM gross profit: ${0:N0}m; gross margin: {1}' -f $ttmGrossProfit,(Pct $ttmGrossProfit $ttm.Revenue))
$ttmNetBorrowing = D '0'
$ttmOtherIdentifiedReinvestment = D '0'
$ttmOwnerCashFlowUnnormalized = $ttm.NetIncome + $ttm.DepreciationAmortization - $ttm.Capex - $ttm.WorkingCapitalInvestment - $ttmOtherIdentifiedReinvestment + $ttmNetBorrowing
Write-Output ('TTM unnormalized owner cash flow: {0:N0} + {1:N0} - {2:N0} - ({3:N0}) - {4:N0} + {5:N0} = ${6:N0}m' -f $ttm.NetIncome,$ttm.DepreciationAmortization,$ttm.Capex,$ttm.WorkingCapitalInvestment,$ttmOtherIdentifiedReinvestment,$ttmNetBorrowing,$ttmOwnerCashFlowUnnormalized)
Write-Output ''

# Working-capital investment is the negative of the cash-flow statement contribution
# from changes in other assets plus changes in other liabilities. Lease liabilities are
# excluded because leases are analyzed separately from operating working capital.
$history = @(
    [pscustomobject]@{ Year=2021; Revenue=D '82'; OperatingIncome=D '-731'; DA=D '16'; Capex=D '48'; WCInvestment=D '84'; SBC=D '220' },
    [pscustomobject]@{ Year=2022; Revenue=D '68'; OperatingIncome=D '-1852'; DA=D '22'; Capex=D '15'; WCInvestment=D '-37'; SBC=D '156' },
    [pscustomobject]@{ Year=2023; Revenue=D '0'; OperatingIncome=D '-835'; DA=D '21'; Capex=D '15'; WCInvestment=D '-23'; SBC=D '160' },
    [pscustomobject]@{ Year=2024; Revenue=D '0'; OperatingIncome=D '-786'; DA=D '21'; Capex=D '34'; WCInvestment=D '25'; SBC=D '144' },
    [pscustomobject]@{ Year=2025; Revenue=D '3'; OperatingIncome=D '-901'; DA=D '30'; Capex=D '31'; WCInvestment=D '-58'; SBC=D '188' }
)

Write-Output 'Five-year history and revenue ratios'
Write-Output ('{0,6} {1,8} {2,10} {3,10} {4,10} {5,10} {6,10} {7,10} {8,10} {9,10} {10,10}' -f 'Year','Revenue','OpInc','OpMargin','D&A','D&A/Rev','Capex','Capex/Rev','WCInv/Rev','SBC','SBC/Rev')
foreach ($row in $history) {
    Write-Output ('{0,6} {1,8:N0} {2,10:N0} {3,10} {4,10:N0} {5,10} {6,10:N0} {7,10} {8,10} {9,10:N0} {10,10}' -f $row.Year,$row.Revenue,$row.OperatingIncome,(Pct $row.OperatingIncome $row.Revenue),$row.DA,(Pct $row.DA $row.Revenue),$row.Capex,(Pct $row.Capex $row.Revenue),(Pct $row.WCInvestment $row.Revenue),$row.SBC,(Pct $row.SBC $row.Revenue))
}
Write-Output ''

# Balance sheet and share-count bridge at the latest filing date.
$cash = D '141'
$shortTermInvestments = D '893'
$restrictedCash = D '17'
$minimumOperatingLiquidity = D '300' # judgment; see report rationale
$unrestrictedLiquidity = $cash + $shortTermInvestments
$excessLiquidity = $unrestrictedLiquidity - $minimumOperatingLiquidity

$classAOct21 = D '1730.329427'
$classBOct21 = D '290.118430'
$coverShares = $classAOct21 + $classBOct21
$rsus = D '109'
$options = D '77'
$earnout = D '5'
$expiredWarrants = D '21'
$grossDilutedShares = $coverShares + $rsus + $options + $earnout

Write-Output 'Liquidity and share count'
Write-Output ('Unrestricted liquidity: ${0:N0}m' -f $unrestrictedLiquidity)
Write-Output ('Restricted cash excluded: ${0:N0}m' -f $restrictedCash)
Write-Output ('Minimum operating liquidity (judgment): ${0:N0}m' -f $minimumOperatingLiquidity)
Write-Output ('Excess liquidity (derived): ${0:N0}m' -f $excessLiquidity)
Write-Output ('Cover-page Class A + Class B shares: {0:N6}m' -f $coverShares)
Write-Output ('Gross diluted shares after excluding expired warrants: {0:N6}m' -f $grossDilutedShares)
Write-Output ('Expired warrants excluded: {0:N0}m' -f $expiredWarrants)
Write-Output ''

# Capital allocation / dilution indicators.
$sharesDec2021 = D '1123'
$sharesSep2026 = D '2015'
$shareIncrease = $sharesSep2026 - $sharesDec2021
$shareIncreasePct = ($shareIncrease / $sharesDec2021) * (D '100')
$equityRaised2023To9M26 = (D '840') + (D '497') + (D '916') + (D '293')
$grossFinancingSincePublic = (D '1540') + (D '13') + $equityRaised2023To9M26
Write-Output 'Capital allocation indicators'
Write-Output ('Common shares: {0:N0}m (Dec. 2021) to {1:N0}m (Sep. 2026), increase {2:N0}m / {3:N1}%' -f $sharesDec2021,$sharesSep2026,$shareIncrease,$shareIncreasePct)
Write-Output ('Gross equity raised 2023 through 9M 2026 from disclosed transactions: ${0:N0}m' -f $equityRaised2023To9M26)
Write-Output ('Gross financing proceeds from 2021 public transaction through 9M 2026: ${0:N0}m' -f $grossFinancingSincePublic)
