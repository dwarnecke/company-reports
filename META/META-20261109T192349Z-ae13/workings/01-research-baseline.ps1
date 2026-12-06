$ErrorActionPreference = 'Stop'

# META research-stage calculations. All monetary inputs are USD millions unless noted.
# Sources: Meta 2021-2025 Forms 10-K and Form 10-Q for the nine months ended 2026-09-30.

function D([string]$n) { [decimal]::Parse($n, [Globalization.CultureInfo]::InvariantCulture) }
function Pct([decimal]$n, [decimal]$d) { if ($d -eq 0) { return $null }; [decimal]100 * $n / $d }
function F2([decimal]$n) { $n.ToString('0.00', [Globalization.CultureInfo]::InvariantCulture) }

# Required arithmetic smoke test.
$smoke = (D '12.5') + (D '7.5')
if ($smoke -ne (D '20.0')) { throw 'Decimal arithmetic smoke test failed.' }
Write-Output "Decimal arithmetic smoke test: 12.5 + 7.5 = $smoke (PASS)"

$annual = @(
    [pscustomobject]@{Year=2021; Revenue=D '117929'; NetIncome=D '39370'; OperatingIncome=D '46753'; DA=D '7967'; Capex=D '19244'; WCInvestment=D '-700'; SBC=D '9164'; FoARevenue=D '115655'; FoAOperatingIncome=D '56946'; RLRevenue=D '2274'; RLOperatingIncome=D '-10193'; DilutedShares=D '2859'; Buybacks=D '44537'; Dividends=D '0'; NetDebtIssued=D '0'},
    [pscustomobject]@{Year=2022; Revenue=D '116609'; NetIncome=D '23200'; OperatingIncome=D '28944'; DA=D '8686'; Capex=D '32036'; WCInvestment=D '-5683'; SBC=D '11992'; FoARevenue=D '114450'; FoAOperatingIncome=D '42661'; RLRevenue=D '2159'; RLOperatingIncome=D '-13717'; DilutedShares=D '2702'; Buybacks=D '27956'; Dividends=D '0'; NetDebtIssued=D '9921'},
    [pscustomobject]@{Year=2023; Revenue=D '134902'; NetIncome=D '39098'; OperatingIncome=D '46751'; DA=D '11178'; Capex=D '28103'; WCInvestment=D '-3836'; SBC=D '14027'; FoARevenue=D '133006'; FoAOperatingIncome=D '62871'; RLRevenue=D '1896'; RLOperatingIncome=D '-16120'; DilutedShares=D '2629'; Buybacks=D '19774'; Dividends=D '0'; NetDebtIssued=D '8455'},
    [pscustomobject]@{Year=2024; Revenue=D '164501'; NetIncome=D '62360'; OperatingIncome=D '69380'; DA=D '15498'; Capex=D '39225'; WCInvestment=D '-1048'; SBC=D '16690'; FoARevenue=D '162355'; FoAOperatingIncome=D '87109'; RLRevenue=D '2146'; RLOperatingIncome=D '-17729'; DilutedShares=D '2614'; Buybacks=D '30125'; Dividends=D '5072'; NetDebtIssued=D '10432'},
    [pscustomobject]@{Year=2025; Revenue=D '200966'; NetIncome=D '60458'; OperatingIncome=D '83276'; DA=D '18616'; Capex=D '72215'; WCInvestment=D '885'; SBC=D '20427'; FoARevenue=D '198759'; FoAOperatingIncome=D '102469'; RLRevenue=D '2207'; RLOperatingIncome=D '-19193'; DilutedShares=D '2574'; Buybacks=D '26248'; Dividends=D '5324'; NetDebtIssued=D '29906'}
)

Write-Output "`nAnnual history and ratios"
$annual | ForEach-Object {
    [pscustomobject]@{
        Year = $_.Year
        Revenue = $_.Revenue
        NetIncome = $_.NetIncome
        OperatingMarginPct = F2 (Pct $_.OperatingIncome $_.Revenue)
        NetMarginPct = F2 (Pct $_.NetIncome $_.Revenue)
        CapexPctRevenue = F2 (Pct $_.Capex $_.Revenue)
        DAPctRevenue = F2 (Pct $_.DA $_.Revenue)
        WCInvestmentPctRevenue = F2 (Pct $_.WCInvestment $_.Revenue)
        SBCPctRevenue = F2 (Pct $_.SBC $_.Revenue)
        FoAMarginPct = F2 (Pct $_.FoAOperatingIncome $_.FoARevenue)
        RLMarginPct = F2 (Pct $_.RLOperatingIncome $_.RLRevenue)
    }
} | Format-Table -AutoSize | Out-String -Width 320 | Write-Output
Write-Output 'Reality Labs operating margins (%)'
$annual | ForEach-Object { Write-Output ("{0}: {1}" -f $_.Year,(F2 (Pct $_.RLOperatingIncome $_.RLRevenue))) }

# TTM = FY 2025 + 9M 2026 - 9M 2025.
# Capex includes purchases of PP&E plus principal payments on finance leases.
# Working-capital investment is the negative of the aggregate cash-flow-statement changes in
# receivables, prepaid/current assets, other assets, payables, accrued/current liabilities, and other liabilities.
$ttmLines = @(
    [pscustomobject]@{Line='Revenue'; FY2025=D '200966'; CYTD2026=D '181712'; PYTD2025=D '141073'},
    [pscustomobject]@{Line='Net income'; FY2025=D '60458'; CYTD2026=D '52481'; PYTD2025=D '37690'},
    [pscustomobject]@{Line='D&A'; FY2025=D '18616'; CYTD2026=D '19509'; PYTD2025=D '13205'},
    [pscustomobject]@{Line='Capex'; FY2025=(D '69691')+(D '2524'); CYTD2026=(D '83055')+(D '2769'); PYTD2025=(D '48308')+(D '1770')},
    [pscustomobject]@{Line='Working-capital investment'; FY2025=D '885'; CYTD2026=D '657'; PYTD2025=D '2549'},
    [pscustomobject]@{Line='SBC'; FY2025=D '20427'; CYTD2026=D '21053'; PYTD2025=D '14537'},
    [pscustomobject]@{Line='FoA revenue'; FY2025=D '198759'; CYTD2026=D '180436'; PYTD2025=D '139821'},
    [pscustomobject]@{Line='FoA operating income'; FY2025=D '102469'; CYTD2026=D '67410'; PYTD2025=D '71702'},
    [pscustomobject]@{Line='RL revenue'; FY2025=D '2207'; CYTD2026=D '1276'; PYTD2025=D '1252'},
    [pscustomobject]@{Line='RL operating income'; FY2025=D '-19193'; CYTD2026=D '-12775'; PYTD2025=D '-13171'},
    [pscustomobject]@{Line='Net borrowing'; FY2025=D '29906'; CYTD2026=D '24910'; PYTD2025=D '0'},
    [pscustomobject]@{Line='Acquisitions + non-marketable investments'; FY2025=(D '4231')+(D '18330'); CYTD2026=(D '584')+(D '2544'); PYTD2025=(D '815')+(D '18260')}
)

$ttm = @{}
Write-Output "TTM bridge"
$ttmLines | ForEach-Object {
    $v = $_.FY2025 + $_.CYTD2026 - $_.PYTD2025
    $ttm[$_.Line] = $v
    [pscustomobject]@{Line=$_.Line; FY2025=$_.FY2025; NineMonths2026=$_.CYTD2026; NineMonths2025=$_.PYTD2025; TTM=$v}
} | Format-Table -AutoSize | Out-String -Width 220 | Write-Output

$ownerCash = $ttm['Net income'] + $ttm['D&A'] - $ttm['Capex'] - $ttm['Working-capital investment'] - $ttm['Acquisitions + non-marketable investments'] + $ttm['Net borrowing']
Write-Output "Mechanical reported owner-cash bridge (not normalized):"
Write-Output ("{0} + {1} - {2} - ({3}) - {4} + {5} = {6}" -f $ttm['Net income'],$ttm['D&A'],$ttm['Capex'],$ttm['Working-capital investment'],$ttm['Acquisitions + non-marketable investments'],$ttm['Net borrowing'],$ownerCash)

Write-Output "`nFive-year capital-allocation totals"
$capexTotal = ($annual | Measure-Object Capex -Sum).Sum
$rlLossTotal = -1 * ($annual | Measure-Object RLOperatingIncome -Sum).Sum
$buybackTotal = ($annual | Measure-Object Buybacks -Sum).Sum
$dividendTotal = ($annual | Measure-Object Dividends -Sum).Sum
$debtTotal = ($annual | Measure-Object NetDebtIssued -Sum).Sum
$sbcTotal = ($annual | Measure-Object SBC -Sum).Sum
Write-Output "Capex: $capexTotal"
Write-Output "Cumulative RL operating loss: $rlLossTotal"
Write-Output "Buybacks: $buybackTotal"
Write-Output "Dividends: $dividendTotal"
Write-Output "Net debt issued: $debtTotal"
Write-Output "SBC expense: $sbcTotal"

Write-Output "`nBalance-sheet classification at 2026-09-30"
$cash = D '11222'
$marketable = D '71227'
$minimumOperatingLiquidity = D '25000' # Research-stage judgment, not a sourced company target.
$excessLiquid = $cash + $marketable - $minimumOperatingLiquidity
$nonMarketableEquity = D '32624'
$restrictedCash = D '12826'
$debtFace = D '84000'
$candidateExcessAtCarrying = $excessLiquid + $nonMarketableEquity
$netCandidateLessDebt = $candidateExcessAtCarrying - $debtFace
Write-Output "Cash + marketable securities: $($cash + $marketable)"
Write-Output "Judgmental minimum operating liquidity: $minimumOperatingLiquidity"
Write-Output "Excess liquid assets: $excessLiquid"
Write-Output "Non-marketable equity investments (separate carrying-value bucket): $nonMarketableEquity"
Write-Output "Candidate excess assets at carrying value: $candidateExcessAtCarrying"
Write-Output "Face debt: $debtFace"
Write-Output "Candidate excess less face debt: $netCandidateLessDebt"
Write-Output "Restricted cash excluded: $restrictedCash"

Write-Output "`nDiluted share estimate at valuation date"
$classA = D '2214472367'
$classB = D '341768886'
$coverBasic = $classA + $classB
$q3DilutiveIncrement = D '21000000'
$dilutedDateEstimate = $coverBasic + $q3DilutiveIncrement
Write-Output "Cover-page Class A + Class B shares (2026-10-16): $coverBasic"
Write-Output "Q3 treasury-stock-method diluted increment: $q3DilutiveIncrement"
Write-Output "Derived valuation-date diluted share estimate: $dilutedDateEstimate"

Write-Output "`nUnit-economics proxies"
$dap2025Bn = D '3.58'
$dapQ32026Bn = D '3.64'
$foaRevPerDAP2025 = (D '198759') / ((D '1000') * $dap2025Bn)
$foaOIperDAP2025 = (D '102469') / ((D '1000') * $dap2025Bn)
$q3FoARevAnnualizedPerDAP = ((D '64158') * (D '4')) / ((D '1000') * $dapQ32026Bn)
$q3FoAOIAnnualizedPerDAP = ((D '17117') * (D '4')) / ((D '1000') * $dapQ32026Bn)
$ttmFoAMargin = Pct $ttm['FoA operating income'] $ttm['FoA revenue']
$ttmFoAMarginLegalAdjusted = Pct ($ttm['FoA operating income'] + (D '11890')) $ttm['FoA revenue']
Write-Output "2025 FoA revenue per year-end DAP (USD): $(F2 $foaRevPerDAP2025)"
Write-Output "2025 FoA operating income per year-end DAP (USD): $(F2 $foaOIperDAP2025)"
Write-Output "Q3 2026 annualized FoA revenue per quarter-end DAP (USD): $(F2 $q3FoARevAnnualizedPerDAP)"
Write-Output "Q3 2026 annualized FoA operating income per quarter-end DAP (USD): $(F2 $q3FoAOIAnnualizedPerDAP)"
Write-Output "Company-reported 2025 annual ARPP (USD): 57.03"
Write-Output "Company-reported Q3 2026 ARPP (USD): 17.72"
Write-Output "TTM reported FoA operating margin (%): $(F2 $ttmFoAMargin)"
Write-Output "TTM FoA margin adding back only the 2026 multistate settlement charge (%): $(F2 $ttmFoAMarginLegalAdjusted)"
Write-Output "9M 2026 FoA operating margin (%): $(F2 (Pct (D '67410') (D '180436')))"
Write-Output "9M 2026 RL operating margin (%): $(F2 (Pct (D '-12775') (D '1276')))"
Write-Output "TTM RL operating margin (%): $(F2 (Pct $ttm['RL operating income'] $ttm['RL revenue']))"

Write-Output "`n2025 competitor scale/economics (public-company primary filings)"
$competitors = @(
    [pscustomobject]@{Company='Meta FoA'; Revenue=D '198759'; OperatingIncome=D '102469'; RevenueBasis='FoA total'},
    [pscustomobject]@{Company='Alphabet Google Services'; Revenue=D '342721'; OperatingIncome=D '139404'; RevenueBasis='Google Services total'},
    [pscustomobject]@{Company='Snap'; Revenue=D '5931.447'; OperatingIncome=D '-532.167'; RevenueBasis='Consolidated'},
    [pscustomobject]@{Company='Pinterest'; Revenue=D '4221.767'; OperatingIncome=D '319.883'; RevenueBasis='Consolidated'}
)
$competitors | ForEach-Object {
    [pscustomobject]@{Company=$_.Company; Revenue=$_.Revenue; OperatingIncome=$_.OperatingIncome; OperatingMarginPct=F2 (Pct $_.OperatingIncome $_.Revenue); RevenueBasis=$_.RevenueBasis}
} | Format-Table -AutoSize | Out-String -Width 180 | Write-Output
Write-Output "Alphabet Google advertising revenue: 294691"
Write-Output "Amazon advertising-services revenue: 68635"
