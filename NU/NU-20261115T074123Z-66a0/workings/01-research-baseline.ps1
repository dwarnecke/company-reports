# Nu Holdings research-stage baseline calculations
# Currency inputs are US$ millions unless a line says otherwise.

$decimalTest = [decimal]'1.2' + [decimal]'3.4'
if ($decimalTest -ne [decimal]'4.6') { throw "Decimal arithmetic test failed." }
"DECIMAL TEST: 1.2 + 3.4 = $decimalTest"

$annual = @(
    [pscustomobject]@{ Year=2021; Revenue=[decimal]'1698.0'; GrossProfit=[decimal]'732.9'; NetIncomeCommon=[decimal]'-164.993'; DA=[decimal]'17.339'; CapexPPE=[decimal]'6.025'; CapexIntangibles=[decimal]'22.473'; SBC=[decimal]'225.445'; WCNetCashChange=([decimal]'-4666.792'-[decimal]'924.889'-[decimal]'2568.423'-[decimal]'1522.217'-[decimal]'64.072'+[decimal]'4001.856'+[decimal]'1602.485'+[decimal]'4.848'+[decimal]'417.225') },
    [pscustomobject]@{ Year=2022; Revenue=[decimal]'4792.2'; GrossProfit=[decimal]'1663.0'; NetIncomeCommon=[decimal]'-364.634'; DA=[decimal]'35.581'; CapexPPE=[decimal]'20.001'; CapexIntangibles=[decimal]'94.305'; SBC=([decimal]'286.450'+[decimal]'355.573'); WCNetCashChange=([decimal]'-1102.864'-[decimal]'1880.347'-[decimal]'5213.669'-[decimal]'1889.278'-[decimal]'481.824'-[decimal]'772.415'+[decimal]'6278.088'+[decimal]'2221.037'+[decimal]'11.277'+[decimal]'979.277') },
    [pscustomobject]@{ Year=2023; Revenue=[decimal]'8028.976'; GrossProfit=[decimal]'3490.903'; NetIncomeCommon=[decimal]'1030.530'; DA=[decimal]'62.895'; CapexPPE=[decimal]'20.243'; CapexIntangibles=[decimal]'156.760'; SBC=[decimal]'255.614'; WCNetCashChange=([decimal]'699.076'-[decimal]'7878.307'-[decimal]'3577.534'-[decimal]'1136.488'-[decimal]'4540.463'-[decimal]'60.982'+[decimal]'7664.820'+[decimal]'2818.592'+[decimal]'25.935'+[decimal]'1279.987') },
    [pscustomobject]@{ Year=2024; Revenue=[decimal]'11517.075'; GrossProfit=[decimal]'5252.909'; NetIncomeCommon=[decimal]'1972.112'; DA=[decimal]'77.128'; CapexPPE=[decimal]'5.418'; CapexIntangibles=[decimal]'169.572'; SBC=[decimal]'372.669'; WCNetCashChange=([decimal]'-2552.241'-[decimal]'5873.063'-[decimal]'7024.003'+[decimal]'385.192'+[decimal]'805.963'+[decimal]'369.190'+[decimal]'5910.612'-[decimal]'528.511'+[decimal]'3.750'+[decimal]'1111.830') },
    [pscustomobject]@{ Year=2025; Revenue=[decimal]'15774.741'; GrossProfit=[decimal]'6625.002'; NetIncomeCommon=[decimal]'2868.892'; DA=[decimal]'97.968'; CapexPPE=[decimal]'7.215'; CapexIntangibles=[decimal]'333.554'; SBC=[decimal]'329.456'; WCNetCashChange=([decimal]'-4812.896'-[decimal]'12445.835'-[decimal]'10306.930'+[decimal]'406.251'-[decimal]'2749.819'-[decimal]'828.600'+[decimal]'12861.282'+[decimal]'4132.411'+[decimal]'5.791'+[decimal]'2659.676') }
)

# TTM = FY2025 + nine months 2026 - nine months 2025.
$fy = [ordered]@{
    Revenue=[decimal]'15774.741'
    NetIncomeCommon=[decimal]'2868.892'
    DA=[decimal]'97.968'
    Capex=([decimal]'7.215'+[decimal]'333.554')
    WCNetCashChange=([decimal]'-4812.896'-[decimal]'12445.835'-[decimal]'10306.930'+[decimal]'406.251'-[decimal]'2749.819'-[decimal]'828.600'+[decimal]'12861.282'+[decimal]'4132.411'+[decimal]'5.791'+[decimal]'2659.676')
    SBC=[decimal]'329.456'
    NewBorrowing=[decimal]'2823.472'
    DebtPrincipalRepaid=[decimal]'532.755'
}
$cytd = [ordered]@{
    Revenue=[decimal]'16301.539'
    NetIncomeCommon=[decimal]'3023.091'
    DA=[decimal]'120.553'
    Capex=([decimal]'38.847'+[decimal]'305.881')
    WCNetCashChange=([decimal]'-4874.138'-[decimal]'11659.724'-[decimal]'9893.393'+[decimal]'555.299'-[decimal]'686.307'-[decimal]'897.811'+[decimal]'5591.089'+[decimal]'3207.093'+[decimal]'12.766'+[decimal]'2009.086')
    SBC=[decimal]'330.852'
    NewBorrowing=[decimal]'1484.526'
    DebtPrincipalRepaid=[decimal]'1126.561'
}
$pytd = [ordered]@{
    Revenue=[decimal]'11088.875'
    NetIncomeCommon=[decimal]'1976.514'
    DA=[decimal]'69.962'
    Capex=([decimal]'6.949'+[decimal]'271.213')
    WCNetCashChange=([decimal]'-3643.301'-[decimal]'8605.990'-[decimal]'7706.230'+[decimal]'401.170'-[decimal]'1340.493'-[decimal]'780.969'+[decimal]'9347.544'+[decimal]'2436.827'+[decimal]'36.215'+[decimal]'2490.960')
    SBC=[decimal]'253.074'
    NewBorrowing=[decimal]'1533.630'
    DebtPrincipalRepaid=[decimal]'524.213'
}

function Pct([decimal]$numerator, [decimal]$denominator) {
    return [decimal]100 * $numerator / $denominator
}

"ANNUAL HISTORY (US`$mm; working-capital investment is the negative of the net cash effect of all filed changes in operating assets and liabilities, excluding interest and tax cash flows)"
$annualHistory = $annual | ForEach-Object {
    $capex = $_.CapexPPE + $_.CapexIntangibles
    $wcInvestment = -$_.WCNetCashChange
    [pscustomobject]@{
        Year=$_.Year
        Revenue=$_.Revenue
        GrossMarginPct=[math]::Round([double](Pct $_.GrossProfit $_.Revenue),2)
        NetMarginPct=[math]::Round([double](Pct $_.NetIncomeCommon $_.Revenue),2)
        DA=$_.DA
        DAtoRevenuePct=[math]::Round([double](Pct $_.DA $_.Revenue),2)
        Capex=$capex
        CapexToRevenuePct=[math]::Round([double](Pct $capex $_.Revenue),2)
        WCInvestment=$wcInvestment
        WCInvestmentToRevenuePct=[math]::Round([double](Pct $wcInvestment $_.Revenue),2)
        SBC=$_.SBC
        SBCToRevenuePct=[math]::Round([double](Pct $_.SBC $_.Revenue),2)
    }
}
$annualHistory | Format-Table -AutoSize
"ANNUAL SBC AND REINVESTMENT RATIOS"
$annualHistory | Select-Object Year,CapexToRevenuePct,WCInvestmentToRevenuePct,SBC,SBCToRevenuePct | Format-Table -AutoSize

"TTM BRIDGE (US`$mm)"
$lines = 'Revenue','NetIncomeCommon','DA','Capex','WCNetCashChange','SBC'
$ttmBridge = foreach ($line in $lines) {
    $ttm = $fy[$line] + $cytd[$line] - $pytd[$line]
    [pscustomobject]@{ Line=$line; FY2025=$fy[$line]; YTD2026=$cytd[$line]; YTD2025=$pytd[$line]; TTM=$ttm }
}
$ttmBridge | Format-Table -AutoSize

$ttmRevenue = $fy.Revenue + $cytd.Revenue - $pytd.Revenue
$ttmNI = $fy.NetIncomeCommon + $cytd.NetIncomeCommon - $pytd.NetIncomeCommon
$ttmDA = $fy.DA + $cytd.DA - $pytd.DA
$ttmCapex = $fy.Capex + $cytd.Capex - $pytd.Capex
$ttmWCInvestment = -($fy.WCNetCashChange + $cytd.WCNetCashChange - $pytd.WCNetCashChange)
$ttmSBC = $fy.SBC + $cytd.SBC - $pytd.SBC
$fyNetBorrowing = $fy.NewBorrowing - $fy.DebtPrincipalRepaid
$cytdNetBorrowing = $cytd.NewBorrowing - $cytd.DebtPrincipalRepaid
$pytdNetBorrowing = $pytd.NewBorrowing - $pytd.DebtPrincipalRepaid
$ttmNetBorrowing = $fyNetBorrowing + $cytdNetBorrowing - $pytdNetBorrowing

"TTM CHECKS AND RATIOS"
[pscustomobject]@{
    Revenue=$ttmRevenue
    NetIncomeCommon=$ttmNI
    NetMarginPct=[math]::Round([double](Pct $ttmNI $ttmRevenue),2)
    DA=$ttmDA
    DAtoRevenuePct=[math]::Round([double](Pct $ttmDA $ttmRevenue),2)
    Capex=$ttmCapex
    CapexToRevenuePct=[math]::Round([double](Pct $ttmCapex $ttmRevenue),2)
    WCInvestment=$ttmWCInvestment
    WCInvestmentToRevenuePct=[math]::Round([double](Pct $ttmWCInvestment $ttmRevenue),2)
    SBC=$ttmSBC
    SBCToRevenuePct=[math]::Round([double](Pct $ttmSBC $ttmRevenue),2)
    NetBorrowing=$ttmNetBorrowing
} | Format-List

"WORKING-CAPITAL INVESTMENT BRIDGE (US`$mm; positive means investment/use of cash)"
[pscustomobject]@{
    FY2025=-$fy.WCNetCashChange
    YTD2026=-$cytd.WCNetCashChange
    YTD2025=-$pytd.WCNetCashChange
    TTM=$ttmWCInvestment
} | Format-List

"MECHANICAL OWNER-CASH BRIDGE (US`$mm; not an economically valid bank valuation measure without replacing aggregate working capital with bank capital/reinvestment needs)"
$mechanicalOwnerCash = $ttmNI + $ttmDA - $ttmCapex - $ttmWCInvestment + $ttmNetBorrowing
[pscustomobject]@{
    NetIncomeCommon=$ttmNI
    PlusDA=$ttmDA
    LessCapex=-$ttmCapex
    LessWCInvestment=-$ttmWCInvestment
    PlusNetBorrowing=$ttmNetBorrowing
    MechanicalOwnerCash=$mechanicalOwnerCash
    SBCAddedBack=[decimal]'0'
} | Format-List

"NET BORROWING BRIDGE (US`$mm)"
[pscustomobject]@{ Period='FY2025'; NewBorrowing=$fy.NewBorrowing; PrincipalRepaid=$fy.DebtPrincipalRepaid; NetBorrowing=$fyNetBorrowing }
[pscustomobject]@{ Period='YTD2026'; NewBorrowing=$cytd.NewBorrowing; PrincipalRepaid=$cytd.DebtPrincipalRepaid; NetBorrowing=$cytdNetBorrowing }
[pscustomobject]@{ Period='YTD2025'; NewBorrowing=$pytd.NewBorrowing; PrincipalRepaid=$pytd.DebtPrincipalRepaid; NetBorrowing=$pytdNetBorrowing }
[pscustomobject]@{ Period='TTM'; NewBorrowing='n/a'; PrincipalRepaid='n/a'; NetBorrowing=$ttmNetBorrowing }

"DILUTED SHARE COUNT AT 2026-09-30 (millions)"
$periodEndOutstanding = [decimal]'4838.534315'
$q3DilutiveSharePayments = [decimal]'44.299'
$q3DilutiveAcquisition = [decimal]'2.108'
$periodEndDiluted = $periodEndOutstanding + $q3DilutiveSharePayments + $q3DilutiveAcquisition
[pscustomobject]@{ Outstanding=$periodEndOutstanding; SharePayments=$q3DilutiveSharePayments; Acquisition=$q3DilutiveAcquisition; Diluted=$periodEndDiluted } | Format-List

"HOLDCO/CAPITAL POSITION AT 2026-09-30 (US`$bn; company non-IFRS disclosure)"
$holdcoCashSecurities=[decimal]'2.1'
$regulatedCapitalExcess=[decimal]'3.6'
$regulatedCapitalRequirement=[decimal]'4.2'
$capitalPosition=$holdcoCashSecurities+$regulatedCapitalExcess+$regulatedCapitalRequirement
[pscustomobject]@{ HoldcoCashAndSecurities=$holdcoCashSecurities; RegulatedCapitalExcess=$regulatedCapitalExcess; RegulatedCapitalRequirement=$regulatedCapitalRequirement; TotalCapitalPosition=$capitalPosition } | Format-List

"Q3 2026 UNIT ECONOMICS (US dollars per active customer per month; company non-IFRS definitions)"
$arpac=[decimal]'17.7'
$costToServe=[decimal]'1.1'
$preCreditFundingContribution=$arpac-$costToServe
[pscustomobject]@{
    ARPAC=$arpac
    CostToServe=$costToServe
    ARPACLessCostToServe=$preCreditFundingContribution
    CostToServeAsPctARPAC=[math]::Round([double](Pct $costToServe $arpac),2)
} | Format-List

"2026 REPURCHASE AVERAGE (US dollars per Class A share through 2026-09-30)"
$repurchaseCostMillions=[decimal]'500.393'
$repurchasedSharesMillions=[decimal]'40.6596'
[pscustomobject]@{
    CostMillions=$repurchaseCostMillions
    SharesMillions=$repurchasedSharesMillions
    AverageCostPerShare=($repurchaseCostMillions/$repurchasedSharesMillions)
} | Format-List
