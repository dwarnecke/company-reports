# LPL Financial Holdings (LPLA) research-stage baseline calculations.
# All monetary inputs are USD thousands unless explicitly stated otherwise.
# Sources: LPLA 2025 Form 10-K (filed 2026-02-23), LPLA Q3 2026 Form 10-Q
# (filed 2026-10-29), and the 2023 Form 10-K for 2021-2022 history.

$ErrorActionPreference = 'Stop'

# Known-value decimal arithmetic test required by the analytical policy.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic test failed.' }

function Pct([decimal]$numerator, [decimal]$denominator) {
    if ($denominator -eq 0) { return $null }
    return [decimal]100 * $numerator / $denominator
}

function Sum-Values([hashtable]$values) {
    [decimal]$sum = 0
    foreach ($value in $values.Values) { $sum += [decimal]$value }
    return $sum
}

# Fiscal-year history. D&A includes both property/equipment D&A and acquired-
# intangible amortization. Working-capital cash-flow effects exclude advisor
# loans, which are shown separately as other identified reinvestment.
$history = @(
    [pscustomobject]@{
        Year=2021; Revenue=[decimal]7720830; GrossProfit=[decimal]2454717;
        NetIncome=[decimal]459866; DandA=[decimal](151428+79260);
        Capex=[decimal]215987; SBC=[decimal]44175;
        AdvisorLoanReinvestment=[decimal]526677; Advisors=[decimal]19876;
        ClientAssetsBn=[decimal]1206.4
    },
    [pscustomobject]@{
        Year=2022; Revenue=[decimal]8600825; GrossProfit=[decimal]3189935;
        NetIncome=[decimal]845702; DandA=[decimal](199817+87560);
        Capex=[decimal]306596; SBC=[decimal]52608;
        AdvisorLoanReinvestment=[decimal]341872; Advisors=[decimal]21275;
        ClientAssetsBn=[decimal]1110.8
    },
    [pscustomobject]@{
        Year=2023; Revenue=[decimal]10052848; GrossProfit=[decimal]4026956;
        NetIncome=[decimal]1066250; DandA=[decimal](246994+107211);
        Capex=[decimal]403286; SBC=[decimal]68669;
        AdvisorLoanReinvestment=[decimal]594438; Advisors=[decimal]22660;
        ClientAssetsBn=[decimal]1354.1
    },
    [pscustomobject]@{
        Year=2024; Revenue=[decimal]12385107; GrossProfit=[decimal]4501300;
        NetIncome=[decimal]1058616; DandA=[decimal](308527+135234);
        Capex=[decimal]562531; SBC=[decimal]91761;
        AdvisorLoanReinvestment=[decimal]1103933; Advisors=[decimal]28888;
        ClientAssetsBn=[decimal]1742.0
    },
    [pscustomobject]@{
        Year=2025; Revenue=[decimal]16989479; GrossProfit=[decimal]5597900;
        NetIncome=[decimal]863024; DandA=[decimal](393434+236578);
        Capex=[decimal]570376; SBC=[decimal]79362;
        AdvisorLoanReinvestment=[decimal]1751748; Advisors=[decimal]32178;
        ClientAssetsBn=[decimal]2370.6
    }
)

# Ordinary operating-working-capital cash-flow effects, exactly as presented in
# the cash-flow statements, but excluding advisor loans. A negative cash-flow
# effect is a positive investment; a positive effect is a release.
$wcCashFlowEffect = @{
    2021 = Sum-Values @{
        ClientReceivables=-174236; BrokerReceivables=-4764; OtherReceivables=-140021;
        TradingSecurities=-8732; OtherAssets=-136182; ClientPayables=177703;
        BrokerPayables=80376; AccruedAdvisorPayable=29771; AccountsPayable=12390;
        OtherLiabilities=211819; OperatingLeases=-2227
    }
    2022 = Sum-Values @{
        ClientReceivables=17254; BrokerReceivables=46227; OtherReceivables=-107588;
        TradingSecurities=-73; OtherAssets=-148263; ClientPayables=982705;
        BrokerPayables=-22367; AccruedAdvisorPayable=-19087; AccountsPayable=50664;
        OtherLiabilities=183381; OperatingLeases=-2574
    }
    2023 = Sum-Values @{
        ClientReceivables=-28070; BrokerReceivables=6207; OtherReceivables=-71328;
        TradingSecurities=-38956; OtherAssets=-213043; ClientPayables=-428753;
        BrokerPayables=15585; AccruedAdvisorPayable=11421; AccountsPayable=31256;
        OtherLiabilities=117805; OperatingLeases=-3112
    }
    2024 = Sum-Values @{
        ClientReceivables=-45808; BrokerReceivables=-12742; OtherReceivables=-126829;
        TradingSecurities=34183; OtherAssets=-435255; ClientPayables=-367511;
        BrokerPayables=-34149; AccruedAdvisorPayable=74699; AccountsPayable=36977;
        OtherLiabilities=336412; OperatingLeases=-1942
    }
    2025 = Sum-Values @{
        ClientReceivables=-175845; BrokerReceivables=7487; OtherReceivables=-270373;
        TradingSecurities=11640; OtherAssets=-413296; ClientPayables=409085;
        BrokerPayables=21292; AccruedAdvisorPayable=23187; AccountsPayable=161291;
        OtherLiabilities=-617789; OperatingLeases=-3019
    }
}

# TTM = FY 2025 + 9M 2026 - 9M 2025.
$ttmInputs = [ordered]@{
    Revenue = @([decimal]16989479, [decimal]15469087, [decimal]12057009)
    NetIncome = @([decimal]863024, [decimal]1092226, [decimal]562305)
    PropertyDandA = @([decimal]393434, [decimal]332843, [decimal]288309)
    IntangibleAmortization = @([decimal]236578, [decimal]210960, [decimal]154330)
    Capex = @([decimal]570376, [decimal]594897, [decimal]398695)
    GrossProfit = @([decimal]5597900, [decimal]4872900, [decimal]4056300)
    SBC = @([decimal]79362, [decimal]68693, [decimal]58979)
    AdvisorLoanReinvestment = @([decimal]1751748, [decimal]761403, [decimal]1565992)
    AdvisorLoanAmortization = @([decimal]430787, [decimal]435975, [decimal]295429)
    AcquisitionCash = @([decimal]1787592, [decimal]336295, [decimal]1730077)
    NetBorrowing = @([decimal]1776930, [decimal]537000, [decimal]2041930)
}

$ytd2026WcCashFlowEffect = Sum-Values @{
    ClientReceivables=-316180; BrokerReceivables=-39818; OtherReceivables=-129082;
    TradingSecurities=-61709; OtherAssets=-130288; ClientPayables=-51369;
    BrokerPayables=66535; AccruedAdvisorPayable=41418; AccountsPayable=-59182;
    OtherLiabilities=238904; OperatingLeases=-6824
}
$ytd2025WcCashFlowEffect = Sum-Values @{
    ClientReceivables=-144383; BrokerReceivables=-2881; OtherReceivables=-136921;
    TradingSecurities=-111473; OtherAssets=-238013; ClientPayables=97378;
    BrokerPayables=66500; AccruedAdvisorPayable=17028; AccountsPayable=110802;
    OtherLiabilities=-688300; OperatingLeases=-1007
}

$ttm = [ordered]@{}
foreach ($line in $ttmInputs.Keys) {
    $v = $ttmInputs[$line]
    $ttm[$line] = [decimal]$v[0] + [decimal]$v[1] - [decimal]$v[2]
}
$ttm['TotalDandA'] = [decimal]$ttm.PropertyDandA + [decimal]$ttm.IntangibleAmortization
$ttm['OrdinaryWorkingCapitalInvestment'] = -[decimal]$wcCashFlowEffect[2025] - $ytd2026WcCashFlowEffect + $ytd2025WcCashFlowEffect

# Owner-cash bridge. SBC is deliberately not added back. Advisor-loan
# amortization must be replaced by cash deployment to avoid counting the same
# recruiting investment once as an expense and again as deployment.
$ttm['OwnerCashBeforeLoanNormalizationAndMAndA'] =
    [decimal]$ttm.NetIncome + [decimal]$ttm.TotalDandA - [decimal]$ttm.Capex -
    [decimal]$ttm.OrdinaryWorkingCapitalInvestment - [decimal]$ttm.AdvisorLoanReinvestment +
    [decimal]$ttm.NetBorrowing
$ttm['OwnerCashBeforeMAndA'] =
    [decimal]$ttm.OwnerCashBeforeLoanNormalizationAndMAndA + [decimal]$ttm.AdvisorLoanAmortization
$ttm['OwnerCashAfterMAndA'] = [decimal]$ttm.OwnerCashBeforeMAndA - [decimal]$ttm.AcquisitionCash

# Spot diluted share count: cover-page shares on 2026-10-27 plus Q3 diluted
# common-share equivalents. Per-share arithmetic below is not a valuation.
$coverShares = [decimal]77868413
$dilutiveEquivalents = [decimal]310000
$spotDilutedShares = $coverShares + $dilutiveEquivalents

# Cash/excess-asset judgment. Corporate Cash is the company's available-cash
# measure; segregated and restricted cash and client-facilitation securities are
# excluded. $400m is a judgmental minimum operating reserve.
$corporateCash = [decimal]562800
$minimumOperatingCash = [decimal]400000
$excessCash = $corporateCash - $minimumOperatingCash

# Debt maturity schedule uses principal plus the revolver, not unamortized costs.
$debtMaturities = [ordered]@{
    2027=[decimal]900000
    2028=[decimal]2270000
    2029=[decimal]1516000
    2030=[decimal]1250000
    2031=[decimal]400000
    2034=[decimal]500000
    2035=[decimal]1000000
}

"Known decimal test: 2 + 3 = $known"
""
"FIVE-YEAR HISTORY AND RATIOS"
$history | ForEach-Object {
    $wcInvestment = -[decimal]$wcCashFlowEffect[$_.Year]
    [pscustomobject]@{
        Year=$_.Year
        Revenue_M=[math]::Round([double]($_.Revenue/1000),1)
        GrossProfit_M=[math]::Round([double]($_.GrossProfit/1000),1)
        GrossProfitMargin_Pct=[math]::Round([double](Pct $_.GrossProfit $_.Revenue),2)
        NetMargin_Pct=[math]::Round([double](Pct $_.NetIncome $_.Revenue),2)
        Capex_as_GP_Pct=[math]::Round([double](Pct $_.Capex $_.GrossProfit),2)
        TotalDA_as_GP_Pct=[math]::Round([double](Pct $_.DandA $_.GrossProfit),2)
        WCInvestment_as_GP_Pct=[math]::Round([double](Pct $wcInvestment $_.GrossProfit),2)
        SBC_as_GP_Pct=[math]::Round([double](Pct $_.SBC $_.GrossProfit),2)
        AdvisorLoanReinvestment_as_GP_Pct=[math]::Round([double](Pct $_.AdvisorLoanReinvestment $_.GrossProfit),2)
        GrossProfit_per_EndAdvisor=[math]::Round([double]($_.GrossProfit*1000/$_.Advisors),0)
        GrossProfitYield_on_EndAssets_bps=[math]::Round([double](10000*($_.GrossProfit/1000000)/$_.ClientAssetsBn),2)
    }
} | Format-Table -AutoSize | Out-String -Width 300
"UNIT ECONOMICS FROM FISCAL-YEAR END COUNTS"
$history | ForEach-Object {
    "{0}: gross profit/end advisor = {1}; gross-profit yield on end client assets = {2} bps" -f $_.Year,
        ([math]::Round([double]($_.GrossProfit*1000/$_.Advisors),0)),
        ([math]::Round([double](10000*($_.GrossProfit/1000000)/$_.ClientAssetsBn),2))
}

""
"TTM RECONCILIATION (FY2025 + 9M2026 - 9M2025)"
foreach ($line in $ttmInputs.Keys) {
    $v=$ttmInputs[$line]
    $result=$ttm[$line]
    "{0}: {1} + {2} - {3} = {4}" -f $line,$v[0],$v[1],$v[2],$result
}
"Total D&A: $($ttm.PropertyDandA) + $($ttm.IntangibleAmortization) = $($ttm.TotalDandA)"
"Ordinary WC investment: $(-$wcCashFlowEffect[2025]) + $(-$ytd2026WcCashFlowEffect) - $(-$ytd2025WcCashFlowEffect) = $($ttm.OrdinaryWorkingCapitalInvestment)"
""
"OWNER-CASH RESEARCH BRIDGE (UNNORMALIZED FOR OTHER ONE-OFFS)"
"Net income = $($ttm.NetIncome)"
"+ total D&A = $($ttm.TotalDandA)"
"- capex = $($ttm.Capex)"
"- ordinary WC investment = $($ttm.OrdinaryWorkingCapitalInvestment)"
"- advisor-loan cash deployment = $($ttm.AdvisorLoanReinvestment)"
"+ net borrowing = $($ttm.NetBorrowing)"
"= before loan-amortization replacement = $($ttm.OwnerCashBeforeLoanNormalizationAndMAndA)"
"+ advisor-loan amortization/forgiveness replaced by deployment = $($ttm.AdvisorLoanAmortization)"
"= before acquisitions = $($ttm.OwnerCashBeforeMAndA)"
"- acquisitions, net of acquired cash = $($ttm.AcquisitionCash)"
"= after acquisitions = $($ttm.OwnerCashAfterMAndA)"
"SBC added back = 0 (TTM SBC expense retained: $($ttm.SBC))"
""
"SPOT SHARES AND EXCESS CASH"
"Cover shares $coverShares + dilutive equivalents $dilutiveEquivalents = $spotDilutedShares"
"Corporate Cash $corporateCash - minimum operating cash $minimumOperatingCash = excess cash $excessCash"
"Excess cash per diluted share = $([math]::Round([double]($excessCash*1000/$spotDilutedShares),2))"
$managementPriorTarget = [decimal]200000
$excessAtManagementTarget = $corporateCash - $managementPriorTarget
"Sensitivity at prior management target: $corporateCash - $managementPriorTarget = $excessAtManagementTarget, or $([math]::Round([double]($excessAtManagementTarget*1000/$spotDilutedShares),2)) per diluted share"
""
"DEBT MATURITIES"
$debtMaturities.GetEnumerator() | ForEach-Object { "{0}: {1}" -f $_.Key,$_.Value }
"Total principal and revolver = $((($debtMaturities.Values | Measure-Object -Sum).Sum))"

""
"THREE-YEAR CAPITAL ALLOCATION (2023-2025)"
$capitalAllocation = [ordered]@{
    Capex = [decimal](403286+562531+570376)
    AdvisorLoanReinvestment = [decimal](594438+1103933+1751748)
    AcquisitionsNetOfCash = [decimal](453475+1020221+1787592)
    ShareRepurchases = [decimal](1100101+170096+100004)
    Dividends = [decimal](92190+89727+94411)
    NetBorrowing = [decimal]((1718000-1438000-10700+749468)+(1430000-663000+1020000-1027200+998325)+(876000-1844000+2744930))
}
$capitalAllocation.GetEnumerator() | ForEach-Object { "{0}: {1}" -f $_.Key,$_.Value }

""
"SELECTED PLATFORM ECONOMICS (DENOMINATORS DIFFER)"
$lpl2025Pretax = [decimal]1149507
$lpl2025GrossProfit = [decimal]5597900
$raymondJamesPcgRevenue = [decimal]10180
$raymondJamesPcgPretax = [decimal]1720
"LPL 2025 pre-tax income / gross profit = $([math]::Round([double](Pct $lpl2025Pretax $lpl2025GrossProfit),2))%"
"Raymond James FY2025 Private Client Group pre-tax income / net revenue = $([math]::Round([double](Pct $raymondJamesPcgPretax $raymondJamesPcgRevenue),2))%"
