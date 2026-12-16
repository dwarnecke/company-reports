param([switch]$WriteTable)

$ErrorActionPreference = 'Stop'
$history = @(
    @{ Year = 2022; Revenue = 256.7d; Expense = 551.5d; Net = -297.8d; DA = 12.2d; Capex = 10.1d; SBC = 59.3d; Software = 16.0d; CFO = -163d; WC = @(-43.8d,-52.6d,-14.9d,-0.8d,-7.0d,74.0d,65.1d,-0.7d,32.9d,3.2d,-12.4d,4.9d) }
    @{ Year = 2021; Revenue = 128.4d; Expense = 362.0d; Net = -241.3d; DA = 3.7d; Capex = 9.4d; SBC = 44.1d; Software = 8.1d; CFO = -144.6d; WC = @(-47.2d,-40.8d,-58.3d,-2.7d,-38.6d,51.6d,83.9d,-0.4d,41.0d,14.1d,5.7d,38.6d) }
    @{ Year = 2020; Revenue = 94.4d; Expense = 215.2d; Net = -122.3d; DA = 1.7d; Capex = 4.4d; SBC = 10.6d; Software = 3.2d; CFO = -91.7d; WC = @(-34.2d,-28.7d,-90.3d,-1.7d,-12.0d,18.1d,55.8d,0.7d,62.1d,22.4d,9.1d,2.9d) }
    @{ Year = 2019; Revenue = 67.3d; Expense = 175.2d; Net = -108.5d; DA = 0.6d; Capex = 2.7d; SBC = 4.3d; Software = 1.1d; CFO = -78.1d; WC = @(-29.1d,-8.5d,0.5d,-1.2d,-1.1d,15.1d,40.3d,-0.8d,9.9d) }
)
$autoGfcPremium = @(160.5d, 157.4d, 160.268677d, 163.3177d)
$autoCovidPremium = @((147.278690d + 100.407182d), (144.102547d + 99.548734d), (148.417736d + 104.464678d))
$capital = @{ SharesSep = 77864430d; SharesNov = 77921214d; Shares2023 = 70163703d; OptionsSep = 6669405d; RSUsSep = 5134939d; MarketRSUs = 360000d; Commitment2026 = 200d; Draws9M = 140.8d; TtmOp = -113.5d; TtmInterest = 26.7d; Fy25Book = 533.6d; Fy24Book = 593.4d; Fy25Net = -165.5d; Liquidity = 1109.7d; RegulatedLiquidity = 869.2d; ActualSurplus = 388.7d; RequiredSurplus = 350.0d }

if ((100d * 1.1d * 1.1d) -ne 121d) { throw 'Decimal check failed' }

$table = @(
    '| FY | Revenue | Operating proxy | Net income | D&A | Cash capex | WC investment | SBC | Internal-use software disclosure | CFO |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $history) {
        $wc = 0d
        foreach ($movement in $row.WC) { $wc -= $movement }
        $values = @($row.Year, $row.Revenue, ($row.Revenue - $row.Expense), $row.Net, $row.DA, $row.Capex, $wc, $row.SBC, $row.Software, $row.CFO)
        '| ' + ($values -join ' | ') + ' |'
    }
)
if ($WriteTable) { $table | Set-Content -LiteralPath (Join-Path $PSScriptRoot '01-research-history.md') -Encoding UTF8 }
$table
'2020 margin: ' + (($history[2].Revenue - $history[2].Expense) / $history[2].Revenue).ToString('0.0%')
'2019 margin: ' + (($history[3].Revenue - $history[3].Expense) / $history[3].Revenue).ToString('0.0%')
'2019–2020 average annual margin: ' + ((($history[2].Revenue - $history[2].Expense) / $history[2].Revenue + ($history[3].Revenue - $history[3].Expense) / $history[3].Revenue) / 2d).ToString('0.0%')
'Private auto GFC nominal premium decline: ' + ($autoGfcPremium[1] / $autoGfcPremium[0] - 1d).ToString('0.0%')
'Private auto COVID nominal premium decline: ' + ($autoCovidPremium[1] / $autoCovidPremium[0] - 1d).ToString('0.0%')
'Sep same-date gross diluted shares: ' + ($capital.SharesSep + $capital.OptionsSep + $capital.RSUsSep)
'Nov plus Sep gross diluted share proxy: ' + ($capital.SharesNov + $capital.OptionsSep + $capital.RSUsSep)
'Nov ordinary and service shares, before options and market RSUs: ' + ($capital.SharesNov + $capital.RSUsSep - $capital.MarketRSUs)
'Growth in basic shares from FY2023: ' + ($capital.SharesNov / $capital.Shares2023 - 1d).ToString('0.0%')
'Cash and investments outside named regulated subsidiaries, indicative: ' + ($capital.Liquidity - $capital.RegulatedLiquidity)
'Surplus above management-stated requirement, indicative: ' + ($capital.ActualSurplus - $capital.RequiredSurplus)
'Unused GC commitment at Sep 30, ceiling: ' + ($capital.Commitment2026 - $capital.Draws9M)
'TTM EBIT coverage: ' + ($capital.TtmOp / $capital.TtmInterest).ToString('0.00')
'FY2025 ROE on average GAAP equity: ' + ($capital.Fy25Net / (($capital.Fy24Book + $capital.Fy25Book) / 2d)).ToString('0.0%')
