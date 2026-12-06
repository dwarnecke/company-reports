# Aurora Innovation (AUR) research-stage baseline calculations
# Currency inputs are USD millions except shares and per-truck figures.
# Source inputs: Aurora 2025 Form 10-K; 2026 Q3 Form 10-Q; Aurora 2023 Form 10-K.

$ErrorActionPreference = 'Stop'

function Pct([decimal]$Numerator, [decimal]$Denominator) {
    if ($Denominator -eq 0) { return 'n/m' }
    return ('{0:N3}%' -f (($Numerator / $Denominator) * [decimal]100))
}

# Required arithmetic sanity check using decimal arithmetic.
$sanity = ([decimal]7 + [decimal]3) / [decimal]2
if ($sanity -ne [decimal]5) { throw "Decimal sanity check failed." }
Write-Output "Decimal sanity check: (7 + 3) / 2 = $sanity"

# TTM = FY 2025 + nine months ended September 30, 2026
#                    - nine months ended September 30, 2025.
$ttmLines = @(
    [pscustomobject]@{ Line='Revenue';                         FY2025=[decimal]3;    YTD2026=[decimal]6;    YTD2025=[decimal]2 },
    [pscustomobject]@{ Line='Net income (loss)';               FY2025=[decimal]-816; YTD2026=[decimal]-727; YTD2025=[decimal]-610 },
    [pscustomobject]@{ Line='Depreciation and amortization';   FY2025=[decimal]30;   YTD2026=[decimal]18;   YTD2025=[decimal]17 },
    [pscustomobject]@{ Line='Capital expenditures';            FY2025=[decimal]31;   YTD2026=[decimal]92;   YTD2025=[decimal]23 },
    [pscustomobject]@{ Line='Working-capital investment';      FY2025=[decimal]-58;  YTD2026=[decimal]0;    YTD2025=[decimal]-40 },
    [pscustomobject]@{ Line='Stock-based compensation';        FY2025=[decimal]188;  YTD2026=[decimal]160;  YTD2025=[decimal]140 },
    [pscustomobject]@{ Line='Cost of revenue';                 FY2025=[decimal]17;   YTD2026=[decimal]21;   YTD2025=[decimal]11 },
    [pscustomobject]@{ Line='Operating income (loss)';         FY2025=[decimal]-901; YTD2026=[decimal]-767; YTD2025=[decimal]-663 },
    [pscustomobject]@{ Line='Gain (loss) on derivative liabilities'; FY2025=[decimal]29; YTD2026=[decimal]-4; YTD2025=[decimal]12 }
)

$ttmLines = $ttmLines | ForEach-Object {
    $_ | Add-Member -NotePropertyName TTM -NotePropertyValue ($_.FY2025 + $_.YTD2026 - $_.YTD2025) -PassThru
}

Write-Output "`nTTM bridge (USD millions)"
$ttmLines | Format-Table Line,FY2025,YTD2026,YTD2025,TTM -AutoSize | Out-String | Write-Output

$lookup = @{}
$ttmLines | ForEach-Object { $lookup[$_.Line] = $_.TTM }
$ttmRevenue = [decimal]$lookup['Revenue']
$ttmGrossProfit = $ttmRevenue - [decimal]$lookup['Cost of revenue']
$ttmOwnerCashFlow = [decimal]$lookup['Net income (loss)'] +
                    [decimal]$lookup['Depreciation and amortization'] -
                    [decimal]$lookup['Capital expenditures'] -
                    [decimal]$lookup['Working-capital investment'] +
                    [decimal]0 # net borrowing

Write-Output "TTM gross profit (loss): $ttmGrossProfit"
Write-Output "TTM gross margin: $(Pct $ttmGrossProfit $ttmRevenue)"
Write-Output "TTM operating margin: $(Pct ([decimal]$lookup['Operating income (loss)']) $ttmRevenue)"
Write-Output "TTM net margin: $(Pct ([decimal]$lookup['Net income (loss)']) $ttmRevenue)"
Write-Output "TTM D&A / revenue: $(Pct ([decimal]$lookup['Depreciation and amortization']) $ttmRevenue)"
Write-Output "TTM capex / revenue: $(Pct ([decimal]$lookup['Capital expenditures']) $ttmRevenue)"
Write-Output "TTM working-capital investment / revenue: $(Pct ([decimal]$lookup['Working-capital investment']) $ttmRevenue)"
Write-Output "TTM SBC / revenue: $(Pct ([decimal]$lookup['Stock-based compensation']) $ttmRevenue)"
Write-Output "TTM reported owner cash flow: $ttmOwnerCashFlow"
Write-Output "Owner-cash bridge: net loss $($lookup['Net income (loss)']) + D&A $($lookup['Depreciation and amortization']) - capex $($lookup['Capital expenditures']) - WC investment $($lookup['Working-capital investment']) + net borrowing 0"

# Working-capital investment is the negative of the cash-flow statement contribution
# from operating assets and other operating liabilities. The separately reported
# operating-lease-liability movement is excluded because it is not working capital.
$history = @(
    [pscustomobject]@{ Year=2021; Revenue=[decimal]82; NetLoss=[decimal]-755;  OpLoss=[decimal]-731;  DA=[decimal]16; Capex=[decimal]48; WCInvestment=[decimal]84;  SBC=[decimal]220 },
    [pscustomobject]@{ Year=2022; Revenue=[decimal]68; NetLoss=[decimal]-1723; OpLoss=[decimal]-1852; DA=[decimal]22; Capex=[decimal]15; WCInvestment=[decimal]-37; SBC=[decimal]156 },
    [pscustomobject]@{ Year=2023; Revenue=[decimal]0;  NetLoss=[decimal]-796;  OpLoss=[decimal]-835;  DA=[decimal]21; Capex=[decimal]15; WCInvestment=[decimal]-23; SBC=[decimal]160 },
    [pscustomobject]@{ Year=2024; Revenue=[decimal]0;  NetLoss=[decimal]-748;  OpLoss=[decimal]-786;  DA=[decimal]21; Capex=[decimal]34; WCInvestment=[decimal]25;  SBC=[decimal]144 },
    [pscustomobject]@{ Year=2025; Revenue=[decimal]3;  NetLoss=[decimal]-816;  OpLoss=[decimal]-901;  DA=[decimal]30; Capex=[decimal]31; WCInvestment=[decimal]-58; SBC=[decimal]188 }
)

$historyRatios = $history | ForEach-Object {
    [pscustomobject]@{
        Year=$_.Year
        Revenue=$_.Revenue
        NetMargin=(Pct $_.NetLoss $_.Revenue)
        OperatingMargin=(Pct $_.OpLoss $_.Revenue)
        DAtoRevenue=(Pct $_.DA $_.Revenue)
        CapexToRevenue=(Pct $_.Capex $_.Revenue)
        WCInvestmentToRevenue=(Pct $_.WCInvestment $_.Revenue)
        SBCToRevenue=(Pct $_.SBC $_.Revenue)
    }
}

Write-Output "`nFive-year history and ratios (USD millions; n/m when revenue is zero)"
$historyRatios | Format-Table -AutoSize | Out-String -Width 220 | Write-Output

# Liquidity and excess-assets judgment at September 30, 2026.
$cash = [decimal]141
$shortTermInvestments = [decimal]893
$restrictedCash = [decimal]17
$minimumOperatingLiquidity = [decimal]1000
$unrestrictedLiquidity = $cash + $shortTermInvestments
$excessAssets = $unrestrictedLiquidity - $minimumOperatingLiquidity
Write-Output "Liquidity: cash $cash + short-term investments $shortTermInvestments = $unrestrictedLiquidity"
Write-Output "Restricted cash excluded: $restrictedCash"
Write-Output "Minimum operating liquidity judgment: $minimumOperatingLiquidity"
Write-Output "Excess cash and investments judgment: $excessAssets"

# Share count at November 9, 2026 using the latest disclosed basic count and
# September 30 unvested/dilutive instruments. Public/private warrants expired November 3.
$classA = [decimal]1730329427
$classB = [decimal]290118430
$basicShares = $classA + $classB
$rsus = [decimal]109000000
$options = [decimal]77000000
$earnouts = [decimal]5000000
$grossFullyDiluted = $basicShares + $rsus + $options + $earnouts
$optionExerciseCash = $options * [decimal]2.26
Write-Output "`nLatest disclosed basic shares: $classA Class A + $classB Class B = $basicShares"
Write-Output "Gross fully diluted shares: basic $basicShares + RSUs $rsus + options $options + earnouts $earnouts = $grossFullyDiluted"
Write-Output "Potential option exercise cash (not netted from the gross count): $optionExerciseCash"

$end2021Shares = [decimal]1123000000
$basicShareGrowth = (($basicShares / $end2021Shares) - [decimal]1) * [decimal]100
$equityProceeds2023toYTD2026 = [decimal]840 + [decimal]497 + [decimal]916 + [decimal]293
Write-Output "Basic share growth from approximately $end2021Shares at 2021 year-end to ${basicShares}: $([math]::Round([double]$basicShareGrowth, 3))%"
Write-Output "Common-stock proceeds, 2023 through nine months 2026: $equityProceeds2023toYTD2026"

# Management target illustrations from the September 2026 Investor Day.
$taasAnnualRevenue = [decimal]2.00 * [decimal]200000
$daasAnnualRevenue = [decimal]0.85 * [decimal]250000
Write-Output "`nManagement target illustrations (USD per truck per year)"
Write-Output "TaaS: 2.00 per mile * 200,000 miles = $taasAnnualRevenue"
Write-Output "DaaS: 0.85 per mile * 250,000 miles = $daasAnnualRevenue"
