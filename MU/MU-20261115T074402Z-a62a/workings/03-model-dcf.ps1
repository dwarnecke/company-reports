# Micron Technology (MU) model-stage DCF.
# All dollar figures are USD millions, except per-share amounts. Rates are decimals.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Required known-answer decimal test.
[decimal]$known = ([decimal]100 + [decimal]20 - [decimal]5) / [decimal]5
if ($known -ne [decimal]23) { throw 'Decimal arithmetic test failed' }
"Known test: (100 + 20 - 5) / 5 = $known"

# Common constants and sourced opening balances.
[decimal]$treasury10Y = 0.0515       # U.S. Treasury, 2026-11-13
[decimal]$impliedERP = 0.0441        # Damodaran, 2026-11-01, TTM adjusted payout
[decimal]$r = $treasury10Y + $impliedERP
[decimal]$g = 0.0300                 # terminal nominal growth judgment
[decimal]$shares = 1147.423212       # cover shares plus supported incremental dilution
[decimal]$researchExcessAssets = 43527
[decimal]$openingDebt = 5179
[decimal]$openingPPE = 63310
[decimal]$openingNWC = 36197 + 10372 - 22605 - 4386
[decimal]$openingOtherOperating = 1300 + 1150 # non-marketable tech investments + goodwill
[decimal]$openingInvestedCapital = $openingPPE + $openingNWC + $openingOtherOperating
[decimal]$L = $openingDebt / $openingInvestedCapital

# The customer deposits and an equal amount of cash reserved to repay them are paired and
# excluded from both excess assets and invested capital. No future deposit funding is assumed.
[decimal]$customerDeposits = 12747

# Roll the latest balance sheet (2026-09-03) to the valuation date (2026-11-15).
# Q1 guidance covers approximately 91 days; 73 had elapsed. The estimate is explicitly
# separated from the research-stage excess-assets fact.
[decimal]$q1Days = 91
[decimal]$elapsedDays = 73
[decimal]$q1RevenueGuide = 61500
[decimal]$q1GuidedEPS = 37.84
[decimal]$q1GuidedNetIncome = $q1GuidedEPS * $shares
[decimal]$q1DAEstimate = 2800
[decimal]$q1NetCapexGuide = 11500
[decimal]$q1WCInvestmentEstimate = 2500
[decimal]$q1OtherReinvestment = 300
[decimal]$q1NetInvestment = $q1NetCapexGuide - $q1DAEstimate + $q1WCInvestmentEstimate + $q1OtherReinvestment
[decimal]$q1NetBorrowing = $L * $q1NetInvestment
[decimal]$q1OwnerCash = $q1GuidedNetIncome + $q1DAEstimate - $q1NetCapexGuide - $q1WCInvestmentEstimate - $q1OtherReinvestment + $q1NetBorrowing
[decimal]$stubDividend = 0.15 * 1147 # paid 2026-10-29
[decimal]$stubOwnerCash = ($q1OwnerCash * $elapsedDays / $q1Days) - $stubDividend
[decimal]$valuationDateExcessAssets = $researchExcessAssets + $stubOwnerCash

# Latest quarter annualized run rates, excluding the identified $500 patent charge for margin.
[decimal]$q4RevenueAnnualized = 54229 * 4
[decimal]$q4GrossMargin = 0.868
[decimal]$q4NormalizedOperatingMargin = (43751 + 500) / 54229
[decimal]$q4NetCapexAnnualized = 10774 * 4
[decimal]$q4DAAnnualized = (9503 - 6862) * 4
[decimal]$q4TaxRate = 6583 / 44238

$segmentNames = @('CMBU','CDBU','MCBU','AEBU')
$q4SegmentAnnualized = @{
    CMBU = [decimal](16283 * 4)
    CDBU = [decimal](18002 * 4)
    MCBU = [decimal](13114 * 4)
    AEBU = [decimal](6824 * 4)
}

# Interest is charged on opening debt. The path blends the effective rates on existing notes
# (2.77%-6.14%) with refinancing/new borrowing near the current Treasury yield. It is the same
# for every outcome; excess-asset interest income is deliberately omitted.
$interestRates = @([decimal]0.0450,0.0475,0.0500,0.0525,0.0550,0.0565,0.0565,0.0565,0.0565,0.0565)

# Outcome definitions retain the weigh-stage IDs and probabilities. Period-one revenue is
# assembled from: 18/91 of Q1 guidance + Q2-Q4 + 74/91 of the next Q1.
$outcomes = @(
    [pscustomobject]@{
        ID='O1'; Name='Contracted scarcity'; Probability=[decimal]0.30
        P1QuarterRevenue=@(([decimal]61500*18/91),[decimal]66000,[decimal]72000,[decimal]78000,([decimal]85000*74/91))
        P1SegmentFactors=@{CMBU=[decimal]1.42;CDBU=[decimal]1.42;MCBU=[decimal]1.28;AEBU=[decimal]1.30}
        Growth=@{
            CMBU=@([decimal]0,0.18,0.16,0.14,0.12,0.10,0.08,0.06,0.045,0.04)
            CDBU=@([decimal]0,0.17,0.15,0.13,0.10,0.08,0.07,0.055,0.045,0.04)
            MCBU=@([decimal]0,0.10,0.09,0.08,0.07,0.06,0.05,0.045,0.04,0.035)
            AEBU=@([decimal]0,0.10,0.09,0.08,0.07,0.06,0.05,0.045,0.04,0.035)
        }
        GrossMargin=@([decimal]0.84,0.80,0.76,0.72,0.68,0.64,0.61,0.59,0.57,0.56)
        OpexRate=@([decimal]0.045,0.050,0.052,0.055,0.058,0.060,0.062,0.064,0.065,0.065)
        CapexRate=@([decimal]0.219,0.200,0.180,0.170,0.160,0.150,0.145,0.140,0.135,0.130)
        DARate=@([decimal]0.044,0.055,0.060,0.065,0.070,0.072,0.073,0.073,0.072,0.070)
        NWCRate=@([decimal]0.090,0.090,0.090,0.090,0.090,0.090,0.090,0.090,0.090,0.090)
        OtherRate=@([decimal]0.0040,0.0040,0.0040,0.0035,0.0035,0.0030,0.0030,0.0030,0.0030,0.0030)
        SBCRate=@([decimal]0.008,0.009,0.010,0.011,0.012,0.012,0.012,0.012,0.012,0.012)
        TaxRate=@([decimal]0.15,0.15,0.15,0.15,0.16,0.16,0.17,0.17,0.18,0.18)
    }
    [pscustomobject]@{
        ID='O2'; Name='Orderly normalization'; Probability=[decimal]0.45
        P1QuarterRevenue=@(([decimal]61500*18/91),[decimal]64000,[decimal]67000,[decimal]68000,([decimal]75000*74/91))
        P1SegmentFactors=@{CMBU=[decimal]1.30;CDBU=[decimal]1.30;MCBU=[decimal]1.18;AEBU=[decimal]1.18}
        Growth=@{
            CMBU=@([decimal]0,0.10,0.08,0.06,0.05,0.045,0.040,0.035,0.030,0.030)
            CDBU=@([decimal]0,0.09,0.07,0.055,0.045,0.040,0.035,0.030,0.030,0.030)
            MCBU=@([decimal]0,0.04,0.035,0.030,0.030,0.030,0.030,0.030,0.030,0.030)
            AEBU=@([decimal]0,0.05,0.045,0.040,0.035,0.030,0.030,0.030,0.030,0.030)
        }
        GrossMargin=@([decimal]0.82,0.68,0.56,0.50,0.46,0.43,0.41,0.40,0.40,0.40)
        OpexRate=@([decimal]0.045,0.060,0.070,0.078,0.082,0.085,0.088,0.090,0.090,0.090)
        CapexRate=@([decimal]0.228,0.220,0.205,0.190,0.180,0.170,0.165,0.160,0.160,0.160)
        DARate=@([decimal]0.048,0.060,0.075,0.085,0.090,0.095,0.098,0.100,0.100,0.100)
        NWCRate=@([decimal]0.090,0.090,0.090,0.095,0.095,0.095,0.100,0.100,0.100,0.100)
        OtherRate=@([decimal]0.0040,0.0040,0.0040,0.0035,0.0035,0.0030,0.0030,0.0030,0.0030,0.0030)
        SBCRate=@([decimal]0.008,0.009,0.010,0.011,0.012,0.012,0.013,0.013,0.013,0.013)
        TaxRate=@([decimal]0.15,0.15,0.15,0.15,0.16,0.16,0.17,0.17,0.18,0.18)
    }
    [pscustomobject]@{
        ID='O3'; Name='Contract unwind'; Probability=[decimal]0.17
        P1QuarterRevenue=@(([decimal]61500*18/91),[decimal]61000,[decimal]55000,[decimal]48000,([decimal]60000*74/91))
        P1SegmentFactors=@{CMBU=[decimal]1.17;CDBU=[decimal]1.12;MCBU=[decimal]0.84;AEBU=[decimal]0.86}
        Growth=@{
            CMBU=@([decimal]0,-0.18,-0.12,0.08,0.08,0.07,0.06,0.05,0.04,0.03)
            CDBU=@([decimal]0,-0.20,-0.15,0.10,0.08,0.07,0.06,0.05,0.04,0.03)
            MCBU=@([decimal]0,-0.15,-0.08,0.05,0.05,0.045,0.04,0.035,0.03,0.03)
            AEBU=@([decimal]0,-0.12,-0.05,0.04,0.05,0.045,0.04,0.035,0.03,0.03)
        }
        GrossMargin=@([decimal]0.72,0.15,-0.05,0.10,0.25,0.34,0.38,0.40,0.42,0.42)
        OpexRate=@([decimal]0.050,0.100,0.140,0.130,0.120,0.115,0.110,0.105,0.100,0.100)
        CapexRate=@([decimal]0.245,0.250,0.200,0.150,0.130,0.140,0.145,0.150,0.155,0.160)
        DARate=@([decimal]0.054,0.080,0.130,0.160,0.150,0.140,0.130,0.120,0.110,0.100)
        NWCRate=@([decimal]0.090,0.080,0.070,0.080,0.090,0.100,0.100,0.100,0.100,0.100)
        OtherRate=@([decimal]0.0040,0.0035,0.0025,0.0025,0.0030,0.0030,0.0030,0.0030,0.0030,0.0030)
        SBCRate=@([decimal]0.009,0.012,0.016,0.016,0.015,0.014,0.013,0.013,0.012,0.012)
        TaxRate=@([decimal]0.15,0.15,0.15,0.15,0.16,0.16,0.17,0.17,0.18,0.18)
    }
    [pscustomobject]@{
        ID='O4'; Name='Micron displacement'; Probability=[decimal]0.08
        P1QuarterRevenue=@(([decimal]61500*18/91),[decimal]58000,[decimal]50000,[decimal]45000,([decimal]52000*74/91))
        P1SegmentFactors=@{CMBU=[decimal]1.10;CDBU=[decimal]0.93;MCBU=[decimal]0.86;AEBU=[decimal]0.88}
        Growth=@{
            CMBU=@([decimal]0,-0.12,-0.08,0.02,0.025,0.03,0.03,0.03,0.025,0.025)
            CDBU=@([decimal]0,-0.20,-0.12,0.01,0.02,0.025,0.025,0.025,0.025,0.025)
            MCBU=@([decimal]0,-0.10,-0.05,0.02,0.025,0.03,0.03,0.03,0.025,0.025)
            AEBU=@([decimal]0,-0.05,-0.02,0.03,0.03,0.03,0.03,0.03,0.025,0.025)
        }
        GrossMargin=@([decimal]0.70,0.10,0.00,0.08,0.12,0.18,0.23,0.27,0.30,0.32)
        OpexRate=@([decimal]0.055,0.100,0.130,0.130,0.125,0.120,0.115,0.110,0.105,0.100)
        CapexRate=@([decimal]0.241,0.200,0.180,0.160,0.150,0.150,0.155,0.160,0.170,0.180)
        DARate=@([decimal]0.058,0.080,0.110,0.120,0.120,0.115,0.110,0.105,0.100,0.095)
        NWCRate=@([decimal]0.090,0.080,0.080,0.090,0.100,0.100,0.100,0.100,0.100,0.100)
        OtherRate=@([decimal]0.0040,0.0035,0.0030,0.0025,0.0025,0.0025,0.0025,0.0025,0.0025,0.0025)
        SBCRate=@([decimal]0.009,0.012,0.016,0.016,0.015,0.014,0.013,0.013,0.012,0.012)
        TaxRate=@([decimal]0.15,0.15,0.15,0.15,0.16,0.16,0.17,0.17,0.18,0.18)
    }
)

function Get-DiscountFactors([decimal]$Rate) {
    $factors = @()
    [decimal]$factor = 1
    1..10 | ForEach-Object {
        $factor = $factor * (1 + $Rate)
        $factors += $factor
    }
    return ,$factors
}

function Get-ValueAtRate($Rows, [decimal]$TerminalCash, [decimal]$Rate) {
    $dfs = Get-DiscountFactors $Rate
    [decimal]$pvCash = 0
    for ($i=0; $i -lt 10; $i++) { $pvCash += [decimal]$Rows[$i].OwnerCash / [decimal]$dfs[$i] }
    [decimal]$tv = $TerminalCash / ($Rate - $g)
    [decimal]$pvTv = $tv / [decimal]$dfs[9]
    [decimal]$equity = $pvCash + $pvTv + $valuationDateExcessAssets
    return [pscustomobject]@{PVCash=$pvCash;TV=$tv;PVTV=$pvTv;Equity=$equity;PerShare=$equity/$shares}
}

function Build-Outcome($o, [bool]$ZeroNetBorrowing=$false) {
    [decimal]$p1Revenue = ($o.P1QuarterRevenue | Measure-Object -Sum).Sum
    [decimal]$rawP1 = 0
    foreach ($s in $segmentNames) { $rawP1 += $q4SegmentAnnualized[$s] * $o.P1SegmentFactors[$s] }
    [decimal]$scale = $p1Revenue / $rawP1
    $segmentRevenue = @{}
    foreach ($s in $segmentNames) { $segmentRevenue[$s] = @([decimal]($q4SegmentAnnualized[$s] * $o.P1SegmentFactors[$s] * $scale)) }

    for ($i=1; $i -lt 10; $i++) {
        foreach ($s in $segmentNames) {
            $segmentRevenue[$s] += [decimal]($segmentRevenue[$s][$i-1] * (1 + $o.Growth[$s][$i]))
        }
    }

    $rows = @()
    [decimal]$openingPPEBalance = $openingPPE
    [decimal]$openingNWCBalance = $openingNWC
    [decimal]$otherOperatingBalance = $openingOtherOperating
    [decimal]$debt = $openingDebt
    [decimal]$nol = 0
    for ($i=0; $i -lt 10; $i++) {
        [decimal]$revenue = 0
        foreach ($s in $segmentNames) { $revenue += $segmentRevenue[$s][$i] }
        [decimal]$grossProfit = $revenue * $o.GrossMargin[$i]
        [decimal]$opex = $revenue * $o.OpexRate[$i]
        [decimal]$sbc = $revenue * $o.SBCRate[$i] # already inside opex; never added back
        [decimal]$operatingIncome = $grossProfit - $opex
        [decimal]$openingDebtForInterest = $debt
        [decimal]$interestExpense = $openingDebtForInterest * $interestRates[$i]
        [decimal]$pretax = $operatingIncome - $interestExpense
        [decimal]$taxable = 0
        if ($pretax -lt 0) {
            $nol += -$pretax
        } else {
            [decimal]$nolUsed = if ($nol -lt $pretax) { $nol } else { $pretax }
            $nol -= $nolUsed
            $taxable = $pretax - $nolUsed
        }
        [decimal]$tax = $taxable * $o.TaxRate[$i]
        [decimal]$netIncome = $pretax - $tax
        [decimal]$da = $revenue * $o.DARate[$i]
        [decimal]$capex = $revenue * $o.CapexRate[$i]
        [decimal]$closingNWC = $revenue * $o.NWCRate[$i]
        [decimal]$wcInvestment = $closingNWC - $openingNWCBalance
        [decimal]$otherReinvestment = $revenue * $o.OtherRate[$i]
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        [decimal]$netBorrowing = if ($ZeroNetBorrowing) { 0 } else { $L * $netInvestment }
        [decimal]$ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        [decimal]$closingPPE = $openingPPEBalance + $capex - $da
        $otherOperatingBalance += $otherReinvestment
        [decimal]$investedCapital = $closingPPE + $closingNWC + $otherOperatingBalance
        $debt += $netBorrowing
        [decimal]$nopat = $operatingIncome * (1 - $o.TaxRate[$i])
        [decimal]$averageIC = if ($i -eq 0) { ($openingInvestedCapital + $investedCapital)/2 } else { ([decimal]$rows[$i-1].InvestedCapital + $investedCapital)/2 }
        [decimal]$roic = if ($averageIC -eq 0) { 0 } else { $nopat / $averageIC }
        $rows += [pscustomobject]@{
            Period=$i+1; EndDate=([datetime]'2026-11-15').AddYears($i+1).ToString('yyyy-MM-dd')
            CMBU=$segmentRevenue.CMBU[$i]; CDBU=$segmentRevenue.CDBU[$i]; MCBU=$segmentRevenue.MCBU[$i]; AEBU=$segmentRevenue.AEBU[$i]
            Revenue=$revenue; GrossMargin=$o.GrossMargin[$i]; GrossProfit=$grossProfit; Opex=$opex; SBC=$sbc
            OperatingIncome=$operatingIncome; Interest=$interestExpense; Pretax=$pretax; Tax=$tax; NetIncome=$netIncome
            DA=$da; Capex=$capex; NWC=$closingNWC; WCInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            PPE=$closingPPE; OtherOperatingAssets=$otherOperatingBalance; InvestedCapital=$investedCapital; Debt=$debt
            NOPAT=$nopat; ROIC=$roic
        }
        $openingPPEBalance=$closingPPE
        $openingNWCBalance=$closingNWC
    }

    # Terminal year 11 from period 10 ratios and 3% growth.
    $last=$rows[9]
    [decimal]$terminalRevenue=$last.Revenue*(1+$g)
    [decimal]$terminalOperatingIncome=$terminalRevenue*($o.GrossMargin[9]-$o.OpexRate[9])
    [decimal]$terminalInterest=$last.Debt*$interestRates[9]
    [decimal]$terminalPretax=$terminalOperatingIncome-$terminalInterest
    [decimal]$terminalTax=if (($terminalPretax*$o.TaxRate[9]) -gt 0) { $terminalPretax*$o.TaxRate[9] } else { 0 }
    [decimal]$terminalNI=$terminalPretax-$terminalTax
    [decimal]$terminalDA=$terminalRevenue*$o.DARate[9]
    [decimal]$terminalCapex=$terminalRevenue*$o.CapexRate[9]
    [decimal]$terminalNWC=$terminalRevenue*$o.NWCRate[9]
    [decimal]$terminalWCInvestment=$terminalNWC-$last.NWC
    [decimal]$terminalOther=$terminalRevenue*$o.OtherRate[9]
    [decimal]$terminalNetInvestment=$terminalCapex-$terminalDA+$terminalWCInvestment+$terminalOther
    [decimal]$terminalNetBorrowing=if($ZeroNetBorrowing){0}else{$L*$terminalNetInvestment}
    [decimal]$terminalOwnerCash=$terminalNI+$terminalDA-$terminalCapex-$terminalWCInvestment-$terminalOther+$terminalNetBorrowing
    [decimal]$terminalNOPAT=$terminalOperatingIncome*(1-$o.TaxRate[9])
    [decimal]$reinvestmentRate=if($terminalNOPAT -eq 0){0}else{$terminalNetInvestment/$terminalNOPAT}
    [decimal]$impliedRONIC=if($reinvestmentRate -eq 0){0}else{$g/$reinvestmentRate}
    [decimal]$terminalIC=$last.InvestedCapital+$terminalNetInvestment
    [decimal]$balanceSheetROIC=$terminalNOPAT/(($last.InvestedCapital+$terminalIC)/2)

    # Pre-terminal-fade sensitivity: period-5 operating/capital ratios carried into terminal.
    [int]$pf=4
    [decimal]$pfOpIncome=$terminalRevenue*($o.GrossMargin[$pf]-$o.OpexRate[$pf])
    [decimal]$pfPretax=$pfOpIncome-$terminalInterest
    [decimal]$pfTax=if (($pfPretax*$o.TaxRate[9]) -gt 0) { $pfPretax*$o.TaxRate[9] } else { 0 }
    [decimal]$pfNI=$pfPretax-$pfTax
    [decimal]$pfDA=$terminalRevenue*$o.DARate[$pf]
    [decimal]$pfCapex=$terminalRevenue*$o.CapexRate[$pf]
    [decimal]$pfNWC=$terminalRevenue*$o.NWCRate[$pf]
    [decimal]$pfWCInvestment=$pfNWC-$last.NWC
    [decimal]$pfOther=$terminalRevenue*$o.OtherRate[$pf]
    [decimal]$pfNetInvestment=$pfCapex-$pfDA+$pfWCInvestment+$pfOther
    [decimal]$pfNetBorrowing=if($ZeroNetBorrowing){0}else{$L*$pfNetInvestment}
    [decimal]$pfOwnerCash=$pfNI+$pfDA-$pfCapex-$pfWCInvestment-$pfOther+$pfNetBorrowing

    $value=Get-ValueAtRate $rows $terminalOwnerCash $r
    $lowRate=Get-ValueAtRate $rows $terminalOwnerCash ($r-[decimal]0.01)
    $highRate=Get-ValueAtRate $rows $terminalOwnerCash ($r+[decimal]0.01)
    $preFade=Get-ValueAtRate $rows $pfOwnerCash $r
    return [pscustomobject]@{
        Outcome=$o; Rows=$rows; Terminal=[pscustomobject]@{
            Revenue=$terminalRevenue; OperatingMargin=$terminalOperatingIncome/$terminalRevenue; NI=$terminalNI; DA=$terminalDA; Capex=$terminalCapex
            NWC=$terminalNWC; WCInvestment=$terminalWCInvestment; OtherReinvestment=$terminalOther; NetInvestment=$terminalNetInvestment
            NetBorrowing=$terminalNetBorrowing; OwnerCash=$terminalOwnerCash; NOPAT=$terminalNOPAT; ReinvestmentRate=$reinvestmentRate
            ImpliedRONIC=$impliedRONIC; InvestedCapital=$terminalIC; BalanceSheetROIC=$balanceSheetROIC
        }; Value=$value; LowRate=$lowRate; HighRate=$highRate; PreFade=$preFade; PreFadeTerminalCash=$pfOwnerCash
    }
}

$results=@()
$zeroBorrowResults=@()
foreach($o in $outcomes){
    $results += Build-Outcome $o $false
    $zeroBorrowResults += Build-Outcome $o $true
}

[decimal]$probSum=($outcomes|Measure-Object Probability -Sum).Sum
if([math]::Abs([double]($probSum-1)) -gt 0.000000001){throw "Probabilities do not sum to one: $probSum"}

"`nCONSTANTS"
[pscustomobject]@{Treasury10Y=$treasury10Y;ERP=$impliedERP;Hurdle=$r;TerminalGrowth=$g;Shares=$shares;ResearchExcessAssets=$researchExcessAssets;StubOwnerCash=$stubOwnerCash;ValuationDateExcessAssets=$valuationDateExcessAssets;OpeningInvestedCapital=$openingInvestedCapital;OpeningDebt=$openingDebt;DebtShare=$L;CustomerDepositsExcluded=$customerDeposits}|Format-List

"`nPERIOD-1 COMPARISON"
@(
foreach($res in $results){
    $p1=$res.Rows[0]
    [pscustomobject]@{ID=$res.Outcome.ID;Revenue=$p1.Revenue;RevenueVsQ1AnnualizedPct=100*($p1.Revenue/($q1RevenueGuide*4)-1);RevenueVsQ4RunRatePct=100*($p1.Revenue/$q4RevenueAnnualized-1);GrossMarginPct=100*$p1.GrossMargin;OperatingMarginPct=100*$p1.OperatingIncome/$p1.Revenue;NetCapex=$p1.Capex;CapexVsQ1AnnualizedPct=100*($p1.Capex/($q1NetCapexGuide*4)-1);CapexVsQ4RunRatePct=100*($p1.Capex/$q4NetCapexAnnualized-1);DA=$p1.DA;DAVsQ4RunRatePct=100*($p1.DA/$q4DAAnnualized-1);TaxRatePct=100*$res.Outcome.TaxRate[0]}
})|Format-Table -AutoSize
"Guidance: Q1 revenue midpoint=$q1RevenueGuide; GM=85.95%; capex=$q1NetCapexGuide. Run rates: revenue=$q4RevenueAnnualized; GM=$($q4GrossMargin*100)%; normalized OM=$($q4NormalizedOperatingMargin*100)%; capex=$q4NetCapexAnnualized; D&A=$q4DAAnnualized; tax=$($q4TaxRate*100)%"

foreach($res in $results){
    "`n$($res.Outcome.ID) $($res.Outcome.Name) SEGMENT AND INCOME/CASH SCHEDULE"
    $res.Rows|Select-Object Period,EndDate,@{n='CMBU';e={[math]::Round($_.CMBU,0)}},@{n='CDBU';e={[math]::Round($_.CDBU,0)}},@{n='MCBU';e={[math]::Round($_.MCBU,0)}},@{n='AEBU';e={[math]::Round($_.AEBU,0)}},@{n='Revenue';e={[math]::Round($_.Revenue,0)}},@{n='GM%';e={[math]::Round(100*$_.GrossMargin,1)}},@{n='OpInc';e={[math]::Round($_.OperatingIncome,0)}},@{n='Interest';e={[math]::Round($_.Interest,0)}},@{n='Tax';e={[math]::Round($_.Tax,0)}},@{n='NetIncome';e={[math]::Round($_.NetIncome,0)}}|Format-Table -AutoSize
    "`n$($res.Outcome.ID) OWNER CASH AND OPERATING BALANCE SHEET"
    $res.Rows|Select-Object Period,@{n='NI';e={[math]::Round($_.NetIncome,0)}},@{n='D&A';e={[math]::Round($_.DA,0)}},@{n='Capex';e={[math]::Round($_.Capex,0)}},@{n='WCinv';e={[math]::Round($_.WCInvestment,0)}},@{n='OtherReinv';e={[math]::Round($_.OtherReinvestment,0)}},@{n='NetBorrow';e={[math]::Round($_.NetBorrowing,0)}},@{n='OwnerCash';e={[math]::Round($_.OwnerCash,0)}},@{n='PPE';e={[math]::Round($_.PPE,0)}},@{n='NWC';e={[math]::Round($_.NWC,0)}},@{n='InvestedCap';e={[math]::Round($_.InvestedCapital,0)}},@{n='Debt';e={[math]::Round($_.Debt,0)}},@{n='ROIC%';e={[math]::Round(100*$_.ROIC,1)}}|Format-Table -AutoSize
    "Terminal: "
    $res.Terminal|Format-List
    [int]$idx=[array]::IndexOf($results,$res)
    [decimal]$troughMargin=($res.Rows|ForEach-Object{$_.OwnerCash/$_.Revenue}|Measure-Object -Minimum).Minimum
    [pscustomobject]@{ID=$res.Outcome.ID;P1OwnerCashMarginPct=100*$res.Rows[0].OwnerCash/$res.Rows[0].Revenue;TroughOwnerCashMarginPct=100*$troughMargin;P10OwnerCashMarginPct=100*$res.Rows[9].OwnerCash/$res.Rows[9].Revenue;PVCash=$res.Value.PVCash;PVTerminal=$res.Value.PVTV;ExcessAssets=$valuationDateExcessAssets;Equity=$res.Value.Equity;PerShare=$res.Value.PerShare;PerShareNoNetBorrow=$zeroBorrowResults[$idx].Value.PerShare;PerShareAt8_56=$res.LowRate.PerShare;PerShareAt10_56=$res.HighRate.PerShare;PerSharePreFadeP5Ratios=$res.PreFade.PerShare}|Format-List
}

"`nOUTCOME VALUES"
[decimal]$weighted=0
@(
for($i=0;$i -lt $results.Count;$i++){
    $weighted += $results[$i].Outcome.Probability*$results[$i].Value.PerShare
    [pscustomobject]@{ID=$results[$i].Outcome.ID;Name=$results[$i].Outcome.Name;Probability=$results[$i].Outcome.Probability;PerShare=$results[$i].Value.PerShare;NoNetBorrow=$zeroBorrowResults[$i].Value.PerShare;WeightedContribution=$results[$i].Outcome.Probability*$results[$i].Value.PerShare}
})|Format-Table -AutoSize
"Probability sum=$probSum; scenario value per share=$weighted"
