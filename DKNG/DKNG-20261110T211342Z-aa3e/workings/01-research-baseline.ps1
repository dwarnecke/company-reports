# DraftKings research-stage baseline calculations.
# All monetary inputs are USD thousands except per-share and percentage outputs.
# Sources: DraftKings FY2025 Form 10-K (filed 2026-02-13), FY2023 Form 10-K
# (filed 2024-02-16), and Q3 2026 Form 10-Q (filed 2026-11-06).

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Pct([decimal]$numerator, [decimal]$denominator) {
    if ($denominator -eq 0) { return $null }
    return [math]::Round(($numerator / $denominator) * 100, 2)
}

function Ttm([decimal]$fy, [decimal]$currentYtd, [decimal]$priorYtd) {
    return $fy + $currentYtd - $priorYtd
}

# Required arithmetic check: 100 + 30 - 20 = 110.
$test = Ttm 100 30 20
if ($test -ne 110) { throw "TTM arithmetic test failed: $test" }
Write-Output "Arithmetic test (100 + 30 - 20): $test"

# Fiscal-year history. Cash-flow working-capital inputs use the filing's signs:
# positive = cash source; negative = cash use. Core WC is AR + prepaid + AP/accrued.
# User-reserved receivables and user liabilities are excluded because they are pass-through
# player funds; taxes and long-term items are excluded from core working capital.
$history = @(
    [pscustomobject]@{Year=2021; Revenue=[decimal]1296025; OperatingIncome=[decimal]-1561617; NetIncome=[decimal]-1523195; DA=[decimal]121138; PPE=[decimal]15925; Software=[decimal]46542; Licenses=[decimal]35809; ARCash=[decimal]-1787; PrepaidCash=[decimal]-10078; APCash=[decimal]167927; SBC=[decimal]683293; AdjustedEBITDA=[decimal]-676133},
    [pscustomobject]@{Year=2022; Revenue=[decimal]2240461; OperatingIncome=[decimal]-1511756; NetIncome=[decimal]-1377987; DA=[decimal]169252; PPE=[decimal]32402; Software=[decimal]64030; Licenses=[decimal]7213; ARCash=[decimal]2506; PrepaidCash=[decimal]-26217; APCash=[decimal]95269; SBC=[decimal]578799; AdjustedEBITDA=[decimal]-721781},
    [pscustomobject]@{Year=2023; Revenue=[decimal]3665393; OperatingIncome=[decimal]-789225; NetIncome=[decimal]-802142; DA=[decimal]201920; PPE=[decimal]20902; Software=[decimal]80378; Licenses=[decimal]12105; ARCash=[decimal]3558; PrepaidCash=[decimal]2451; APCash=[decimal]103593; SBC=[decimal]398463; AdjustedEBITDA=[decimal]-151035},
    [pscustomobject]@{Year=2024; Revenue=[decimal]4767699; OperatingIncome=[decimal]-608999; NetIncome=[decimal]-507285; DA=[decimal]270854; PPE=[decimal]10176; Software=[decimal]95698; Licenses=[decimal]14983; ARCash=[decimal]-10116; PrepaidCash=[decimal]-26266; APCash=[decimal]-18200; SBC=[decimal]381367; AdjustedEBITDA=[decimal]181307},
    [pscustomobject]@{Year=2025; Revenue=[decimal]6054525; OperatingIncome=[decimal]-15817; NetIncome=[decimal]3710; DA=[decimal]275488; PPE=[decimal]15352; Software=[decimal]131154; Licenses=[decimal]7956; ARCash=[decimal]-57695; PrepaidCash=[decimal]-16423; APCash=[decimal]132182; SBC=[decimal]339311; AdjustedEBITDA=[decimal]619987}
)

Write-Output "`nFive-year ratios and owner-cash-flow inputs"
$history | ForEach-Object {
    $capex = $_.PPE + $_.Software
    # A positive WCInvestment is a cash use; a negative amount is a cash release.
    $wcInvestment = -($_.ARCash + $_.PrepaidCash + $_.APCash)
    [pscustomobject]@{
        Year = $_.Year
        Revenue = $_.Revenue
        OperatingMarginPct = Pct $_.OperatingIncome $_.Revenue
        NetMarginPct = Pct $_.NetIncome $_.Revenue
        DA = $_.DA
        DARatioPct = Pct $_.DA $_.Revenue
        Capex = $capex
        CapexRatioPct = Pct $capex $_.Revenue
        LicenseInvestment = $_.Licenses
        WCInvestment = $wcInvestment
        WCInvestmentRatioPct = Pct $wcInvestment $_.Revenue
        SBC = $_.SBC
        SBCRatioPct = Pct $_.SBC $_.Revenue
        AdjustedEBITDAMarginPct = Pct $_.AdjustedEBITDA $_.Revenue
    }
} | Format-Table -AutoSize

Write-Output "`nFive-year ratio detail (CSV)"
Write-Output "Year,OperatingMarginPct,NetMarginPct,DARatioPct,CapexRatioPct,WCInvestmentRatioPct,SBCRatioPct,AdjustedEBITDAMarginPct"
$history | ForEach-Object {
    $capex = $_.PPE + $_.Software
    $wcInvestment = -($_.ARCash + $_.PrepaidCash + $_.APCash)
    Write-Output ("{0},{1},{2},{3},{4},{5},{6},{7}" -f $_.Year,
        (Pct $_.OperatingIncome $_.Revenue), (Pct $_.NetIncome $_.Revenue),
        (Pct $_.DA $_.Revenue), (Pct $capex $_.Revenue),
        (Pct $wcInvestment $_.Revenue), (Pct $_.SBC $_.Revenue),
        (Pct $_.AdjustedEBITDA $_.Revenue))
}

# TTM inputs: latest FY + current nine months - prior-year nine months.
$fy = [ordered]@{
    Revenue=[decimal]6054525; NetIncome=[decimal]3710; DA=[decimal]275488;
    PPE=[decimal]15352; Software=[decimal]131154; Licenses=[decimal]7956;
    ARCash=[decimal]-57695; PrepaidCash=[decimal]-16423; APCash=[decimal]132182;
    SBC=[decimal]339311; OperatingIncome=[decimal]-15817; AdjustedEBITDA=[decimal]619987;
    NetLoanProceeds=[decimal]583616
}
$cy = [ordered]@{
    Revenue=[decimal]4418374; NetIncome=[decimal]-515260; DA=[decimal]229383;
    PPE=[decimal]55431; Software=[decimal]113460; Licenses=[decimal]2068;
    ARCash=[decimal]13797; PrepaidCash=[decimal]-18092; APCash=[decimal]127675;
    SBC=[decimal]233794; OperatingIncome=[decimal]-555456; AdjustedEBITDA=[decimal]-34449;
    NetLoanProceeds=[decimal]382919
}
$py = [ordered]@{
    Revenue=[decimal]4065332; NetIncome=[decimal]-132716; DA=[decimal]201486;
    PPE=[decimal]11396; Software=[decimal]93432; Licenses=[decimal]4343;
    ARCash=[decimal]-17673; PrepaidCash=[decimal]-25097; APCash=[decimal]54988;
    SBC=[decimal]236020; OperatingIncome=[decimal]-167577; AdjustedEBITDA=[decimal]276785;
    NetLoanProceeds=[decimal]585116
}

$ttmRevenue = Ttm $fy.Revenue $cy.Revenue $py.Revenue
$ttmNI = Ttm $fy.NetIncome $cy.NetIncome $py.NetIncome
$ttmDA = Ttm $fy.DA $cy.DA $py.DA
$ttmPPE = Ttm $fy.PPE $cy.PPE $py.PPE
$ttmSoftware = Ttm $fy.Software $cy.Software $py.Software
$ttmCapex = $ttmPPE + $ttmSoftware
$ttmLicenses = Ttm $fy.Licenses $cy.Licenses $py.Licenses
$fyWC = -($fy.ARCash + $fy.PrepaidCash + $fy.APCash)
$cyWC = -($cy.ARCash + $cy.PrepaidCash + $cy.APCash)
$pyWC = -($py.ARCash + $py.PrepaidCash + $py.APCash)
$ttmWC = Ttm $fyWC $cyWC $pyWC
$ttmSBC = Ttm $fy.SBC $cy.SBC $py.SBC
$ttmOpIncome = Ttm $fy.OperatingIncome $cy.OperatingIncome $py.OperatingIncome
$ttmAdjustedEBITDA = Ttm $fy.AdjustedEBITDA $cy.AdjustedEBITDA $py.AdjustedEBITDA
$ttmNetBorrowing = Ttm $fy.NetLoanProceeds $cy.NetLoanProceeds $py.NetLoanProceeds

$baseline = @(
    [pscustomobject]@{Line='Revenue'; FY2025=$fy.Revenue; YTD2026=$cy.Revenue; YTD2025=$py.Revenue; TTM=$ttmRevenue},
    [pscustomobject]@{Line='Net income attributable to common'; FY2025=$fy.NetIncome; YTD2026=$cy.NetIncome; YTD2025=$py.NetIncome; TTM=$ttmNI},
    [pscustomobject]@{Line='D&A'; FY2025=$fy.DA; YTD2026=$cy.DA; YTD2025=$py.DA; TTM=$ttmDA},
    [pscustomobject]@{Line='PPE purchases'; FY2025=$fy.PPE; YTD2026=$cy.PPE; YTD2025=$py.PPE; TTM=$ttmPPE},
    [pscustomobject]@{Line='Capitalized software'; FY2025=$fy.Software; YTD2026=$cy.Software; YTD2025=$py.Software; TTM=$ttmSoftware},
    [pscustomobject]@{Line='Capex (PPE + software)'; FY2025=($fy.PPE+$fy.Software); YTD2026=($cy.PPE+$cy.Software); YTD2025=($py.PPE+$py.Software); TTM=$ttmCapex},
    [pscustomobject]@{Line='Core working-capital investment'; FY2025=$fyWC; YTD2026=$cyWC; YTD2025=$pyWC; TTM=$ttmWC},
    [pscustomobject]@{Line='Gaming access/license reinvestment'; FY2025=$fy.Licenses; YTD2026=$cy.Licenses; YTD2025=$py.Licenses; TTM=$ttmLicenses},
    [pscustomobject]@{Line='SBC expense (not added back)'; FY2025=$fy.SBC; YTD2026=$cy.SBC; YTD2025=$py.SBC; TTM=$ttmSBC},
    [pscustomobject]@{Line='Operating income (loss)'; FY2025=$fy.OperatingIncome; YTD2026=$cy.OperatingIncome; YTD2025=$py.OperatingIncome; TTM=$ttmOpIncome},
    [pscustomobject]@{Line='Adjusted EBITDA'; FY2025=$fy.AdjustedEBITDA; YTD2026=$cy.AdjustedEBITDA; YTD2025=$py.AdjustedEBITDA; TTM=$ttmAdjustedEBITDA},
    [pscustomobject]@{Line='Net borrowing'; FY2025=$fy.NetLoanProceeds; YTD2026=$cy.NetLoanProceeds; YTD2025=$py.NetLoanProceeds; TTM=$ttmNetBorrowing}
)

Write-Output "`nTTM bridge (USD thousands)"
$baseline | Format-Table -AutoSize

# Policy owner cash flow: NI + D&A - capex - WC investment - other reinvestment + net borrowing.
# SBC is already in NI and is not added back. This is reported, not normalized, owner cash flow.
$ownerCashFlow = $ttmNI + $ttmDA - $ttmCapex - $ttmWC - $ttmLicenses + $ttmNetBorrowing
Write-Output "`nReported TTM owner cash flow bridge (USD thousands)"
Write-Output "Net income: $ttmNI"
Write-Output "+ D&A: $ttmDA"
Write-Output "- Capex: $ttmCapex"
Write-Output "- Working-capital investment (negative means release): $ttmWC"
Write-Output "- Gaming access/license reinvestment: $ttmLicenses"
Write-Output "+ Net borrowing: $ttmNetBorrowing"
Write-Output "= Reported owner cash flow: $ownerCashFlow"

# Balance sheet and dilution, September 30 / November 4, 2026.
$cash = [decimal]1100921
$minimumOperatingCash = [decimal]600000
$excessCash = $cash - $minimumOperatingCash
$equityMethodInvestments = [decimal]46572
$otherNonoperatingInvestments = [decimal]7059 + [decimal]9127
$totalExcessAssets = $excessCash + $equityMethodInvestments + $otherNonoperatingInvestments
$debtPrincipal = [decimal]945000 + [decimal]591000 + [decimal]700000
$netDebtAfterExcessAssets = $debtPrincipal - $totalExcessAssets
$classAOutstandingNov4 = [decimal]498291.090
$optionsRSUsPotential = [decimal]47087
$grossDilutedExcludingConvertible = $classAOutstandingNov4 + $optionsRSUsPotential

Write-Output "`nBalance sheet and diluted share count"
Write-Output "Excess cash over 600000 minimum: $excessCash"
Write-Output "Equity-method investments: $equityMethodInvestments"
Write-Output "Other nonoperating derivatives and equity securities: $otherNonoperatingInvestments"
Write-Output "Total excess assets: $totalExcessAssets"
Write-Output "Debt principal: $debtPrincipal"
Write-Output "Net debt after excess cash and investments: $netDebtAfterExcessAssets"
Write-Output "Class A outstanding (thousands): $classAOutstandingNov4"
Write-Output "Potential options/RSUs (thousands): $optionsRSUsPotential"
Write-Output "Gross diluted shares, excluding convertible shares counted as debt (thousands): $grossDilutedExcludingConvertible"

# Scale check for the minimum-cash judgment: one month of TTM GAAP operating expense.
$ttmOperatingExpense = $ttmRevenue - $ttmOpIncome
$oneMonthOperatingExpense = $ttmOperatingExpense / [decimal]12
Write-Output "TTM operating expense: $ttmOperatingExpense"
Write-Output "One month TTM operating expense: $([math]::Round($oneMonthOperatingExpense, 2))"

# FY2025 vertical mix and expense structure.
$sportsRevenue2025 = [decimal]3827091
$iGamingRevenue2025 = [decimal]1804613
$otherRevenue2025 = [decimal]422821
$gamingTaxes2025 = [decimal]2110590
$costOfRevenue2025 = [decimal]3556947
$salesMarketing2025 = [decimal]1379880
$productTechnology2025 = [decimal]459912
$generalAdministrative2025 = [decimal]673603

Write-Output "`nFY2025 revenue mix and expense ratios"
Write-Output "Sports share: $(Pct $sportsRevenue2025 $fy.Revenue)%"
Write-Output "iGaming share: $(Pct $iGamingRevenue2025 $fy.Revenue)%"
Write-Output "Other share: $(Pct $otherRevenue2025 $fy.Revenue)%"
Write-Output "Gaming taxes / revenue: $(Pct $gamingTaxes2025 $fy.Revenue)%"
Write-Output "Cost of revenue / revenue: $(Pct $costOfRevenue2025 $fy.Revenue)%"
Write-Output "Sales and marketing / revenue: $(Pct $salesMarketing2025 $fy.Revenue)%"
Write-Output "Product and technology / revenue: $(Pct $productTechnology2025 $fy.Revenue)%"
Write-Output "G&A / revenue: $(Pct $generalAdministrative2025 $fy.Revenue)%"

# Company-identified adjustment history. Negative figures are gains/income.
$oneOffs = @(
    [pscustomobject]@{Year=2021; AcquiredAmort=[decimal]80100; Transaction=[decimal]25316; Litigation=[decimal]10392; Advocacy=[decimal]40415; Warrant=[decimal]-30065; Other=[decimal]-9739},
    [pscustomobject]@{Year=2022; AcquiredAmort=[decimal]106100; Transaction=[decimal]17315; Litigation=[decimal]7010; Advocacy=[decimal]16558; Warrant=[decimal]-29396; Other=[decimal]-16764},
    [pscustomobject]@{Year=2023; AcquiredAmort=[decimal]117300; Transaction=[decimal]3060; Litigation=[decimal]34500; Advocacy=[decimal]0; Warrant=[decimal]-57543; Other=[decimal]1190},
    [pscustomobject]@{Year=2024; AcquiredAmort=[decimal]159800; Transaction=[decimal]26386; Litigation=[decimal]81246; Advocacy=[decimal]16049; Warrant=[decimal]4945; Other=[decimal]38386},
    [pscustomobject]@{Year=2025; AcquiredAmort=[decimal]149300; Transaction=[decimal]13213; Litigation=[decimal]0; Advocacy=[decimal]2000; Warrant=[decimal]-4747; Other=[decimal]-33203}
)

Write-Output "`nCompany-identified one-off/adjustment history (USD thousands)"
$oneOffs | Format-Table -AutoSize

# TTM one-offs = FY2025 + 9M2026 - 9M2025.
$ttmAcquiredAmort = Ttm 149300 112700 113000
$ttmTransaction = Ttm 13213 0 6860
$ttmLitigation = Ttm 0 0 0
$ttmAdvocacy = Ttm 2000 59063 0
$ttmWarrant = Ttm -4747 0 -877
$ttmOther = Ttm -33203 -77831 -42626
$ttmNonDaAdjustments = $ttmTransaction + $ttmLitigation + $ttmAdvocacy + $ttmWarrant + $ttmOther
Write-Output "`nTTM company-identified adjustments (USD thousands)"
Write-Output "Acquired-intangible amortization (inside D&A): $ttmAcquiredAmort"
Write-Output "Transaction: $ttmTransaction"
Write-Output "Litigation: $ttmLitigation"
Write-Output "Advocacy: $ttmAdvocacy"
Write-Output "Warrant: $ttmWarrant"
Write-Output "Other: $ttmOther"
Write-Output "Net non-D&A adjustments before tax: $ttmNonDaAdjustments"

# Change in company guidance from Q2 to Q3 2026 (USD millions).
$q2RevenueMidpoint = ([decimal]6500 + [decimal]6900) / [decimal]2
$q3RevenueMidpoint = ([decimal]6350 + [decimal]6550) / [decimal]2
$q2EbitdaMidpoint = ([decimal]700 + [decimal]900) / [decimal]2
$q3EbitdaMidpoint = ([decimal]175 + [decimal]275) / [decimal]2
Write-Output "`nGuidance midpoint change (USD millions)"
Write-Output "Revenue: $q2RevenueMidpoint to $q3RevenueMidpoint; change $($q3RevenueMidpoint-$q2RevenueMidpoint), $(Pct ($q3RevenueMidpoint-$q2RevenueMidpoint) $q2RevenueMidpoint)%"
Write-Output "Adjusted EBITDA: $q2EbitdaMidpoint to $q3EbitdaMidpoint; change $($q3EbitdaMidpoint-$q2EbitdaMidpoint), $(Pct ($q3EbitdaMidpoint-$q2EbitdaMidpoint) $q2EbitdaMidpoint)%"
