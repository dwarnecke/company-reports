# Gildan Activewear Inc. research-stage baseline calculations
# Units: USD millions except ratios and share counts.
# Primary inputs: FY2021-FY2025 audited IFRS statements and Q3 2026 interim IFRS statements.

$known = [decimal]1 + [decimal]2
if ($known -ne [decimal]3) { throw 'Decimal arithmetic self-test failed.' }

$history = @(
    [pscustomobject]@{ Year=2021; Revenue=[decimal]2922.570; GrossProfit=[decimal]940.209; OperatingIncome=[decimal]651.889; AdjustedOperatingIncome=[decimal]591.4; NetIncome=[decimal]607.183; DA=[decimal]135.402; Capex=[decimal]130.223; WorkingCapitalInvestment=[decimal]96.739; SBC=[decimal]37.659; AdjustedRONA=[decimal]23.1 },
    [pscustomobject]@{ Year=2022; Revenue=[decimal]3240.482; GrossProfit=[decimal]992.412; OperatingIncome=[decimal]603.385; AdjustedOperatingIncome=[decimal]639.274; NetIncome=[decimal]541.540; DA=[decimal]124.926; Capex=[decimal]244.554; WorkingCapitalInvestment=[decimal]307.094; SBC=[decimal]32.393; AdjustedRONA=[decimal]21.0 },
    [pscustomobject]@{ Year=2023; Revenue=[decimal]3195.911; GrossProfit=[decimal]880.054; OperatingIncome=[decimal]643.853; AdjustedOperatingIncome=[decimal]552.9; NetIncome=[decimal]533.580; DA=[decimal]121.644; Capex=[decimal]208.009; WorkingCapitalInvestment=[decimal]84.468; SBC=[decimal]26.957; AdjustedRONA=[decimal]16.2 },
    [pscustomobject]@{ Year=2024; Revenue=[decimal]3270.590; GrossProfit=[decimal]1003.679; OperatingIncome=[decimal]618.239; AdjustedOperatingIncome=[decimal]695.6; NetIncome=[decimal]400.865; DA=[decimal]138.202; Capex=[decimal]150.352; WorkingCapitalInvestment=[decimal]65.921; SBC=[decimal]64.529; AdjustedRONA=[decimal]17.9 },
    [pscustomobject]@{ Year=2025; Revenue=[decimal]3619.236; GrossProfit=[decimal]1129.867; OperatingIncome=[decimal]619.938; AdjustedOperatingIncome=[decimal]778.7; NetIncome=[decimal]398.879; DA=[decimal]147.566; Capex=[decimal]113.807; WorkingCapitalInvestment=[decimal]11.177; SBC=[decimal]47.951; AdjustedRONA=[decimal]15.4 }
)

function Pct([decimal]$numerator, [decimal]$denominator) {
    return [decimal]100 * $numerator / $denominator
}

'DECIMAL SELF-TEST: 1 + 2 = ' + $known
'HISTORY (USDm and percent of revenue)'
$history | ForEach-Object {
    [pscustomobject]@{
        Year = $_.Year
        Revenue = $_.Revenue
        GrossMarginPct = [math]::Round((Pct $_.GrossProfit $_.Revenue), 3)
        OperatingMarginPct = [math]::Round((Pct $_.OperatingIncome $_.Revenue), 3)
        AdjustedOperatingMarginPct = [math]::Round((Pct $_.AdjustedOperatingIncome $_.Revenue), 3)
        NetMarginPct = [math]::Round((Pct $_.NetIncome $_.Revenue), 3)
        DAPct = [math]::Round((Pct $_.DA $_.Revenue), 3)
        CapexPct = [math]::Round((Pct $_.Capex $_.Revenue), 3)
        WorkingCapitalInvestmentPct = [math]::Round((Pct $_.WorkingCapitalInvestment $_.Revenue), 3)
        SBCPct = [math]::Round((Pct $_.SBC $_.Revenue), 3)
        AdjustedRONAPct = $_.AdjustedRONA
    }
} | Format-Table -AutoSize

# TTM = FY2025 + nine months ended September 27, 2026 - nine months ended September 28, 2025.
# Working-capital inputs below are expressed as investment (cash use): the sign is the
# opposite of the 'changes in working capital balances' cash-flow-statement line.
$ttmLines = @(
    [pscustomobject]@{ Line='Revenue'; FY2025=[decimal]3619.236; YTD2026=[decimal]4215.067; YTD2025=[decimal]2540.743 },
    [pscustomobject]@{ Line='Net income - total'; FY2025=[decimal]398.879; YTD2026=[decimal]143.626; YTD2025=[decimal]342.766 },
    [pscustomobject]@{ Line='Net income - continuing operations'; FY2025=[decimal]393.935; YTD2026=[decimal]288.474; YTD2025=[decimal]342.766 },
    [pscustomobject]@{ Line='Depreciation and amortization'; FY2025=[decimal]147.566; YTD2026=[decimal]179.007; YTD2025=[decimal]105.072 },
    [pscustomobject]@{ Line='Capital expenditures'; FY2025=[decimal]113.807; YTD2026=[decimal]78.495; YTD2025=[decimal]81.885 },
    [pscustomobject]@{ Line='Working-capital investment'; FY2025=[decimal]11.177; YTD2026=[decimal]-100.459; YTD2025=[decimal]229.504 },
    [pscustomobject]@{ Line='Share-based compensation'; FY2025=[decimal]47.951; YTD2026=[decimal]29.055; YTD2025=[decimal]35.978 },
    [pscustomobject]@{ Line='Gross profit'; FY2025=[decimal]1129.867; YTD2026=[decimal]1363.068; YTD2025=[decimal]817.909 },
    [pscustomobject]@{ Line='Operating income'; FY2025=[decimal]619.938; YTD2026=[decimal]528.283; YTD2025=[decimal]521.245 },
    [pscustomobject]@{ Line='Restructuring and acquisition-related costs'; FY2025=[decimal]120.578; YTD2026=[decimal]182.596; YTD2025=[decimal]32.344 }
)

'TTM BRIDGE (USDm): FY2025 + YTD2026 - YTD2025'
$ttmResults = $ttmLines | ForEach-Object {
    [pscustomobject]@{
        Line=$_.Line
        FY2025=$_.FY2025
        YTD2026=$_.YTD2026
        YTD2025=$_.YTD2025
        TTM=$_.FY2025 + $_.YTD2026 - $_.YTD2025
    }
}
$ttmResults | Format-Table -AutoSize

$ttmRevenue = ($ttmResults | Where-Object Line -eq 'Revenue').TTM
'TTM RATIOS'
$ttmResults | Where-Object Line -in @(
    'Net income - total',
    'Net income - continuing operations',
    'Depreciation and amortization',
    'Capital expenditures',
    'Working-capital investment',
    'Share-based compensation',
    'Gross profit',
    'Operating income',
    'Restructuring and acquisition-related costs'
) | ForEach-Object {
    [pscustomobject]@{
        Line=$_.Line
        TTM=$_.TTM
        PercentOfRevenue=[math]::Round((Pct $_.TTM $ttmRevenue), 3)
    }
} | Format-Table -AutoSize

# Mechanical pre-net-borrowing owner-cash-flow bridge. This is not normalized: it
# includes discontinued operations, HAA impairment, acquisition integration costs,
# and the acquisition-related working-capital release.
$ttmNI = ($ttmResults | Where-Object Line -eq 'Net income - total').TTM
$ttmDA = ($ttmResults | Where-Object Line -eq 'Depreciation and amortization').TTM
$ttmCapex = ($ttmResults | Where-Object Line -eq 'Capital expenditures').TTM
$ttmWCI = ($ttmResults | Where-Object Line -eq 'Working-capital investment').TTM
$mechanicalOCF = $ttmNI + $ttmDA - $ttmCapex - $ttmWCI
'MECHANICAL TTM OWNER-CASH-FLOW BEFORE OTHER REINVESTMENT AND NET BORROWING'
[pscustomobject]@{ NetIncome=$ttmNI; PlusDA=$ttmDA; LessCapex=$ttmCapex; LessWorkingCapitalInvestment=$ttmWCI; Result=$mechanicalOCF } | Format-List

# Valuation-date share basis: November 2, 2026 outstanding shares plus all November 2
# Treasury RSUs disclosed by Gildan. This is conservative: accounting diluted shares
# include only 0.033m incremental instruments in Q3 because 1.6m performance RSUs had
# not met their contingencies at September 27.
$commonShares = [decimal]185.203126
$treasuryRSUs = [decimal]1.606456
$stockOptions = [decimal]0.027999
$fullyDilutedConservative = $commonShares + $treasuryRSUs + $stockOptions
'SHARE COUNTS (millions)'
[pscustomobject]@{ CommonShares=$commonShares; TreasuryRSUs=$treasuryRSUs; StockOptions=$stockOptions; ConservativeFullyDiluted=$fullyDilutedConservative; Q3AccountingDilutedWASO=[decimal]185.223 } | Format-List

# Valuation-date debt bridge: September 27 carrying value less the $500m term loan
# that the interim statements say was repaid on October 30 after the HAA sale.
$sepDebt = [decimal]3980.813
$postQuarterRepayment = [decimal]500.000
$proFormaDebt = $sepDebt - $postQuarterRepayment
'VALUATION-DATE DEBT BRIDGE (USDm)'
[pscustomobject]@{ September27Debt=$sepDebt; LessOctober30Repayment=$postQuarterRepayment; ProFormaDebt=$proFormaDebt } | Format-List
'PRO FORMA DEBT MATURITY BUCKETS (USDm)'
$debtMaturities = @(
    [pscustomobject]@{ Maturity='Commercial paper, <=397 days'; Amount=[decimal]390.593 },
    [pscustomobject]@{ Maturity='2028'; Amount=[decimal]106.095 + [decimal]141.460 + [decimal]600.000 },
    [pscustomobject]@{ Maturity='2029'; Amount=[decimal]300.000 + [decimal]353.650 },
    [pscustomobject]@{ Maturity='2030'; Amount=[decimal]247.555 + [decimal]600.000 },
    [pscustomobject]@{ Maturity='2031'; Amount=[decimal]141.460 },
    [pscustomobject]@{ Maturity='2035'; Amount=[decimal]600.000 }
)
$debtMaturities | Format-Table -AutoSize
[pscustomobject]@{ Maturity='Total'; Amount=($debtMaturities | Measure-Object -Property Amount -Sum).Sum } | Format-List

# Excess-cash judgment. September 27 unrestricted corporate cash excludes $10m
# held in assets for sale. The $200m minimum is a research-stage judgment, not a
# filing figure: it scales the legacy company's roughly $90m-$180m year-end cash
# range for the much larger combined business while recognizing committed credit.
$corporateCash = [decimal]249.908
$minimumOperatingCash = [decimal]200.000
$excessCash = [math]::Max([decimal]0, $corporateCash - $minimumOperatingCash)
'EXCESS-CASH JUDGMENT (USDm)'
[pscustomobject]@{ September27CorporateCash=$corporateCash; MinimumOperatingCash=$minimumOperatingCash; ExcessCash=$excessCash } | Format-List

# TTM identifiable one-offs whose exact TTM amounts can be bridged from FY2025 and
# the two nine-month periods. Positive values are expenses; negative values are
# benefits. The IEEPA amount below is the total cost-of-sales benefit; management
# says approximately half of the expected $220m full-year refund is non-recurring.
'TTM IDENTIFIABLE ONE-OFFS (USDm; positive expense, negative benefit)'
@(
    [pscustomobject]@{ Item='Restructuring and acquisition-related costs'; Amount=[decimal]270.830; Basis='FY25 120.578 + 9M26 182.596 - 9M25 32.344' },
    [pscustomobject]@{ Item='Hanes inventory fair-value step-up'; Amount=[decimal]236.900; Basis='Q4 2025 35.4 + 9M26 201.6' },
    [pscustomobject]@{ Item='HAA impairment in discontinued operations'; Amount=[decimal]153.000; Basis='9M26' },
    [pscustomobject]@{ Item='Champion Japan disposal loss'; Amount=[decimal]12.799; Basis='9M26' },
    [pscustomobject]@{ Item='Proxy/leadership costs'; Amount=[decimal]3.500; Basis='FY25 2.8 + 9M26 2.9 - 9M25 2.2' },
    [pscustomobject]@{ Item='EDGF subsidy'; Amount=[decimal]-43.700; Basis='9M26 SG&A reduction' },
    [pscustomobject]@{ Item='IEEPA tariff refunds in cost of sales'; Amount=[decimal]-202.000; Basis='9M26 approximate amount' },
    [pscustomobject]@{ Item='IEEPA refund interest income'; Amount=[decimal]-9.460; Basis='9M26' },
    [pscustomobject]@{ Item='Pre-close bond interest'; Amount=[decimal]2.895; Basis='Q4 2025' },
    [pscustomobject]@{ Item='Gain on debt redemption net of breakage fee'; Amount=[decimal]-3.475; Basis='Q4 2025' },
    [pscustomobject]@{ Item='Foreign tax credit benefit'; Amount=[decimal]-9.500; Basis='Q4 2025' }
) | Format-Table -AutoSize
