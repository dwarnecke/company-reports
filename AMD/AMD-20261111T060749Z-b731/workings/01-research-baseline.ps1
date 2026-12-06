# AMD research-stage calculations. Dollar inputs are USD millions except shares.
# Sources: AMD 2025 Form 10-K, AMD Q3 2026 Form 10-Q, and AMD 2022 Form 10-K.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Pct([decimal]$numerator, [decimal]$denominator) {
    return [decimal]100 * $numerator / $denominator
}

function Ttm([decimal]$fy, [decimal]$currentYtd, [decimal]$priorYtd) {
    return $fy + $currentYtd - $priorYtd
}

# Sanity check requested by the analytical policy.
$known = [decimal]100 + [decimal]40 - [decimal]30
if ($known -ne [decimal]110) { throw "Decimal arithmetic sanity check failed." }

$annual = @(
    [pscustomobject]@{ Year=2021; Revenue=[decimal]16434; GrossProfit=[decimal]7929; OperatingIncome=[decimal]3648; NetIncome=[decimal]3162; DA=[decimal]407;  Capex=[decimal]301;  WCInvestment=[decimal]774;  SBC=[decimal]379  }
    [pscustomobject]@{ Year=2022; Revenue=[decimal]23601; GrossProfit=[decimal]10603;OperatingIncome=[decimal]1264; NetIncome=[decimal]1320; DA=[decimal]4174; Capex=[decimal]450;  WCInvestment=[decimal]1846; SBC=[decimal]1081 }
    [pscustomobject]@{ Year=2023; Revenue=[decimal]22680; GrossProfit=[decimal]10460;OperatingIncome=[decimal]401;  NetIncome=[decimal]854;  DA=[decimal]3453; Capex=[decimal]546;  WCInvestment=[decimal]3049; SBC=[decimal]1384 }
    [pscustomobject]@{ Year=2024; Revenue=[decimal]25785; GrossProfit=[decimal]12725;OperatingIncome=[decimal]1900; NetIncome=[decimal]1641; DA=[decimal]3064; Capex=[decimal]636;  WCInvestment=[decimal]2098; SBC=[decimal]1407 }
    [pscustomobject]@{ Year=2025; Revenue=[decimal]34639; GrossProfit=[decimal]17152;OperatingIncome=[decimal]3694; NetIncome=[decimal]4335; DA=[decimal]3004; Capex=[decimal]1012; WCInvestment=[decimal]2378; SBC=[decimal]1638 }
)

# TTM bridge inputs: FY 2025 + nine months ended Sep. 26, 2026 - nine months ended Sep. 27, 2025.
$baseline = [ordered]@{
    Revenue       = @([decimal]34639,[decimal]35166,[decimal]24369)
    GrossProfit   = @([decimal]17152,[decimal]18829,[decimal]11575)
    OperatingIncome = @([decimal]3694,[decimal]6298,[decimal]1942)
    NetIncome     = @([decimal]4335,[decimal]6108,[decimal]2824)
    DA            = @([decimal]3004,[decimal]2295,[decimal]2253)
    Capex         = @([decimal]1012,[decimal]1845,[decimal]782)
    WCInvestment  = @([decimal]2378,[decimal]3631,[decimal]1845)
    SBC           = @([decimal]1638,[decimal]1513,[decimal]1152)
    Acquisitions  = @([decimal]1760,[decimal]129,[decimal]1716)
    LongTermInvestments = @([decimal]502,[decimal]1082,[decimal]432)
    DebtProceeds  = @([decimal]2441,[decimal]4726,[decimal]2441)
    DebtRepayments= @([decimal]950,[decimal]875,[decimal]950)
    ResearchDevelopment = @([decimal]8091,[decimal]7728,[decimal]5761)
}

$ttm = [ordered]@{}
foreach ($name in $baseline.Keys) {
    $v = $baseline[$name]
    $ttm[$name] = Ttm $v[0] $v[1] $v[2]
}
$ttmNetBorrowing = $ttm.DebtProceeds - $ttm.DebtRepayments
$ttmOtherReinvestment = $ttm.Acquisitions + $ttm.LongTermInvestments
$ttmOwnerCashBeforeOther = $ttm.NetIncome + $ttm.DA - $ttm.Capex - $ttm.WCInvestment + $ttmNetBorrowing
$ttmOwnerCashAfterOther = $ttmOwnerCashBeforeOther - $ttmOtherReinvestment

$segments = @(
    [pscustomobject]@{Segment='Data Center'; FY25Revenue=[decimal]16635; CurrentYtdRevenue=[decimal]21039; PriorYtdRevenue=[decimal]11255; FY25Op=[decimal]3603; CurrentYtdOp=[decimal]6584; PriorYtdOp=[decimal]1851}
    [pscustomobject]@{Segment='Client & Gaming'; FY25Revenue=[decimal]14550; CurrentYtdRevenue=[decimal]11168; PriorYtdRevenue=[decimal]10610; FY25Op=[decimal]2855; CurrentYtdOp=[decimal]1730; PriorYtdOp=[decimal]2130}
    [pscustomobject]@{Segment='Embedded'; FY25Revenue=[decimal]3454; CurrentYtdRevenue=[decimal]2959; PriorYtdRevenue=[decimal]2504; FY25Op=[decimal]1243; CurrentYtdOp=[decimal]1177; PriorYtdOp=[decimal]886}
    [pscustomobject]@{Segment='All Other'; FY25Revenue=[decimal]0; CurrentYtdRevenue=[decimal]0; PriorYtdRevenue=[decimal]0; FY25Op=[decimal]-4007; CurrentYtdOp=[decimal]-3193; PriorYtdOp=[decimal]-2925}
)

$segmentHistory = @(
    [pscustomobject]@{Year=2021; DCRev=[decimal]3694;  DCOp=[decimal]991;  CGRev=[decimal]12494; CGOp=[decimal]3022; EmbRev=[decimal]246;  EmbOp=[decimal]44;   AllOther=[decimal]-409}
    [pscustomobject]@{Year=2022; DCRev=[decimal]6043;  DCOp=[decimal]1848; CGRev=[decimal]13006; CGOp=[decimal]2143; EmbRev=[decimal]4552; EmbOp=[decimal]2252; AllOther=[decimal]-4979}
    [pscustomobject]@{Year=2023; DCRev=[decimal]6496;  DCOp=[decimal]1267; CGRev=[decimal]10863; CGOp=[decimal]925;  EmbRev=[decimal]5321; EmbOp=[decimal]2628; AllOther=[decimal]-4419}
    [pscustomobject]@{Year=2024; DCRev=[decimal]12579; DCOp=[decimal]3482; CGRev=[decimal]9649;  CGOp=[decimal]1187; EmbRev=[decimal]3557; EmbOp=[decimal]1421; AllOther=[decimal]-4190}
    [pscustomobject]@{Year=2025; DCRev=[decimal]16635; DCOp=[decimal]3603; CGRev=[decimal]14550; CGOp=[decimal]2855; EmbRev=[decimal]3454; EmbOp=[decimal]1243; AllOther=[decimal]-4007}
)

$daHistory = @(
    [pscustomobject]@{Year=2021; Ordinary=[decimal]407; Acquired=[decimal]0}
    [pscustomobject]@{Year=2022; Ordinary=[decimal]626; Acquired=[decimal]3548}
    [pscustomobject]@{Year=2023; Ordinary=[decimal]642; Acquired=[decimal]2811}
    [pscustomobject]@{Year=2024; Ordinary=[decimal]671; Acquired=[decimal]2393}
    [pscustomobject]@{Year=2025; Ordinary=[decimal]750; Acquired=[decimal]2254}
)

# Balance sheet, excess-asset and share-count inputs at Sep. 26, 2026 unless stated.
$cash = [decimal]7404
$shortTermInvestments = [decimal]8372
$longTermMarketableInstruments = [decimal]1348
$saleRestrictedLongTermMarketable = [decimal]1100
$minimumOperatingLiquidity = [decimal]5000
$debtPrincipal = [decimal]7125
$coverSharesOct28 = [decimal]1640.087251
$q3EmployeeDilution = [decimal]25
$dilutedSharesEstimate = $coverSharesOct28 + $q3EmployeeDilution
$eligibleExcessAssets = $cash + $shortTermInvestments + ($longTermMarketableInstruments - $saleRestrictedLongTermMarketable) - $minimumOperatingLiquidity

"Decimal sanity check: 100 + 40 - 30 = $known"
""
"Annual history (USD millions; ratios are percent of revenue):"
$annual | ForEach-Object {
    [pscustomobject]@{
        Year=$_.Year
        Revenue=$_.Revenue
        GrossMargin=('{0:N3}%' -f (Pct $_.GrossProfit $_.Revenue))
        OperatingMargin=('{0:N3}%' -f (Pct $_.OperatingIncome $_.Revenue))
        NetMargin=('{0:N3}%' -f (Pct $_.NetIncome $_.Revenue))
        DA_Ratio=('{0:N3}%' -f (Pct $_.DA $_.Revenue))
        Capex_Ratio=('{0:N3}%' -f (Pct $_.Capex $_.Revenue))
        WCInvestment_Ratio=('{0:N3}%' -f (Pct $_.WCInvestment $_.Revenue))
        SBC_Ratio=('{0:N3}%' -f (Pct $_.SBC $_.Revenue))
    }
} | Format-Table -AutoSize

"TTM baseline bridge (FY25 + current YTD - prior YTD, USD millions):"
foreach ($name in $baseline.Keys) {
    $v = $baseline[$name]
    "{0,-24} {1,8} + {2,8} - {3,8} = {4,8}" -f $name,$v[0],$v[1],$v[2],$ttm[$name]
}
"TTM net borrowing: $ttmNetBorrowing"
"TTM other identified reinvestment (acquisitions + long-term investments): $ttmOtherReinvestment"
"TTM mechanical owner cash before other reinvestment: $ttmOwnerCashBeforeOther"
"TTM mechanical owner cash after other reinvestment: $ttmOwnerCashAfterOther"
"TTM gross margin: $('{0:N3}%' -f (Pct $ttm.GrossProfit $ttm.Revenue))"
"TTM operating margin: $('{0:N3}%' -f (Pct $ttm.OperatingIncome $ttm.Revenue))"
"TTM net margin: $('{0:N3}%' -f (Pct $ttm.NetIncome $ttm.Revenue))"
"TTM R&D/revenue: $('{0:N3}%' -f (Pct $ttm.ResearchDevelopment $ttm.Revenue))"
"TTM capex/revenue: $('{0:N3}%' -f (Pct $ttm.Capex $ttm.Revenue))"
"TTM working-capital investment/revenue: $('{0:N3}%' -f (Pct $ttm.WCInvestment $ttm.Revenue))"
"TTM SBC/revenue: $('{0:N3}%' -f (Pct $ttm.SBC $ttm.Revenue))"
"TTM D&A split: ordinary $([decimal]750+[decimal]666-[decimal]556); acquired-intangible $([decimal]2254+[decimal]1629-[decimal]1697)"
"TTM acquisition-related and other operating costs (residual): $([decimal]228+([decimal]3193-[decimal]1629-[decimal]1513)-([decimal]2925-[decimal]1697-[decimal]1152))"
"TTM gains on long-term investments: $([decimal]366+[decimal]616-[decimal]85)"
"TTM warrant-liability remeasurement loss: $([decimal]0+[decimal]1097-[decimal]0)"
"TTM discontinued-operations income (loss): $([decimal]66+[decimal]3-[decimal]175)"
""
"TTM segments (USD millions):"
$segments | ForEach-Object {
    $revenue = Ttm $_.FY25Revenue $_.CurrentYtdRevenue $_.PriorYtdRevenue
    $op = Ttm $_.FY25Op $_.CurrentYtdOp $_.PriorYtdOp
    [pscustomobject]@{
        Segment=$_.Segment
        Revenue=$revenue
        OperatingIncome=$op
        OperatingMargin=if ($revenue -ne 0) { '{0:N3}%' -f (Pct $op $revenue) } else { 'n/a' }
    }
} | Format-Table -AutoSize

"Five-year segment history (USD millions):"
$segmentHistory | ForEach-Object {
    [pscustomobject]@{
        Year=$_.Year
        DataCenterRevenue=$_.DCRev
        DataCenterMargin=('{0:N3}%' -f (Pct $_.DCOp $_.DCRev))
        ClientGamingRevenue=$_.CGRev
        ClientGamingMargin=('{0:N3}%' -f (Pct $_.CGOp $_.CGRev))
        EmbeddedRevenue=$_.EmbRev
        EmbeddedMargin=('{0:N3}%' -f (Pct $_.EmbOp $_.EmbRev))
        AllOther=$_.AllOther
    }
} | Format-Table -AutoSize

"Five-year D&A split (USD millions):"
$daHistory | Format-Table -AutoSize

"Eligible excess assets: $eligibleExcessAssets"
"Debt principal: $debtPrincipal"
"Eligible excess assets less debt principal: $($eligibleExcessAssets - $debtPrincipal)"
"Diluted-share estimate: $dilutedSharesEstimate million"
"Gross acquired goodwill + intangibles: $([decimal]25470 + [decimal]15101)"
"Gross acquired goodwill + intangibles / total assets: $('{0:N3}%' -f (Pct ([decimal]25470 + [decimal]15101) ([decimal]94812)))"
"Five-year repurchases (2021-2025): $([decimal]1762+[decimal]3702+[decimal]985+[decimal]862+[decimal]1316)"
