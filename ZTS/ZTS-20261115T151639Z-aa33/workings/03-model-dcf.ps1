[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ZTS Model stage. All dollar amounts are USD millions except per-share values.
# Primary inputs:
# - Treasury Daily Par Yield Curve, 2026-11-13: 10-year nominal par yield 5.15%.
# - Damodaran/NYU, 2026-11-01: TTM adjusted-payout implied U.S. ERP 4.41%.
# - Zoetis 2026 Q3 Form 10-Q: 2026-09-30 balance sheet and cash flow.
# - Zoetis 2026 supplemental: recast FY2025 revenue and net income.
# - Research and Weigh stages: outcome probabilities and business mechanisms.

[decimal]$Treasury10Y = 0.0515
[decimal]$ImpliedERP = 0.0441
[decimal]$HurdleRate = $Treasury10Y + $ImpliedERP
[decimal]$Shares = 406.316147
[decimal]$ExcessAssets = 531
[decimal]$OpeningDebt = 9150
[decimal]$OpeningEquity = 3303
[decimal]$OpeningInvestedCapital = $OpeningDebt + $OpeningEquity - $ExcessAssets
[decimal]$LeverageShare = $OpeningDebt / $OpeningInvestedCapital
[decimal]$BaseRevenue = 9380
[decimal]$BaseUS = 4838
[decimal]$BaseInternational = 4434
[decimal]$BaseOther = 108
[datetime]$ValuationDate = [datetime]'2026-11-15'

# 2026-09-30 operating balance sheet. Other net operating assets is the residual
# that makes operating invested capital equal debt + equity - excess assets.
[decimal]$BS_NWC_0930 = 2828
[decimal]$BS_PPandE_0930 = 3782
[decimal]$BS_ProductiveAssets_0930 = 3738 # goodwill + identifiable intangibles
[decimal]$BS_OtherNetOperating_0930 = 1574

# Estimated 2026-10-01 through 2026-11-15 (past at valuation date), using half
# of Q3 run-rate capex/D&A and half of Q3 WC investment. It is excluded from
# future receipts, but rolls the operating balance sheet to the valuation date.
[decimal]$PastStubCapex = 53.5
[decimal]$PastStubDA = 59.5
[decimal]$PastStubAmort = 15.5
[decimal]$PastStubWC = 20
[decimal]$PastStubOther = 10.75
[decimal]$OpeningNWC = $BS_NWC_0930 + $PastStubWC
[decimal]$OpeningPPandE = $BS_PPandE_0930 + $PastStubCapex - ($PastStubDA - $PastStubAmort)
[decimal]$OpeningProductiveAssets = $BS_ProductiveAssets_0930 + $PastStubOther - $PastStubAmort
[decimal]$OpeningOtherNetOperating = $BS_OtherNetOperating_0930
[decimal]$OpeningICAtValuation = $OpeningNWC + $OpeningPPandE + $OpeningProductiveAssets + $OpeningOtherNetOperating

[decimal[]]$InterestRatePath = @(
    0.0270, 0.0320, 0.0360, 0.0400, 0.0430,
    0.0460, 0.0480, 0.0500, 0.0520, 0.0520
)
[decimal]$TerminalInterestRate = 0.0520

if (([decimal]2 + [decimal]3) -ne [decimal]5) {
    throw 'Decimal arithmetic self-test failed.'
}

function DArray([object[]]$Values) {
    return [decimal[]]$Values
}

function New-Scenario {
    param(
        [string]$ID,
        [string]$Name,
        [decimal]$Probability,
        [decimal]$TerminalGrowth,
        [decimal[]]$Growth,
        [decimal[]]$USGrowth,
        [decimal[]]$OtherGrowth,
        [decimal[]]$NIMargin,
        [decimal[]]$GrossMargin,
        [decimal[]]$DARatio,
        [decimal[]]$AmortRatio,
        [decimal[]]$CapexRatio,
        [decimal[]]$WCRatio,
        [decimal[]]$OtherRatio,
        [decimal[]]$TaxRate,
        [decimal]$Period1Acquisition
    )
    foreach ($array in @($Growth,$USGrowth,$OtherGrowth,$NIMargin,$GrossMargin,$DARatio,$AmortRatio,$CapexRatio,$WCRatio,$OtherRatio,$TaxRate)) {
        if ($array.Count -ne 10) { throw "$ID scenario array does not have ten periods." }
    }
    [pscustomobject]@{
        ID=$ID; Name=$Name; Probability=$Probability; TerminalGrowth=$TerminalGrowth
        Growth=$Growth; USGrowth=$USGrowth; OtherGrowth=$OtherGrowth
        NIMargin=$NIMargin; GrossMargin=$GrossMargin; DARatio=$DARatio
        AmortRatio=$AmortRatio; CapexRatio=$CapexRatio; WCRatio=$WCRatio
        OtherRatio=$OtherRatio; TaxRate=$TaxRate; Period1Acquisition=$Period1Acquisition
    }
}

$Scenarios = @(
    New-Scenario -ID 'O1' -Name 'Category Expansion' -Probability 0.22 -TerminalGrowth 0.030 `
        -Growth (DArray @(0.01,0.04,0.07,0.08,0.08,0.06,0.055,0.05,0.05,0.05)) `
        -USGrowth (DArray @(-0.02,0.02,0.06,0.08,0.09,0.07,0.06,0.05,0.05,0.05)) `
        -OtherGrowth (DArray @(0,0.01,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02)) `
        -NIMargin (DArray @(0.270,0.275,0.280,0.285,0.290,0.291,0.292,0.293,0.294,0.295)) `
        -GrossMargin (DArray @(0.710,0.715,0.720,0.725,0.730,0.732,0.734,0.736,0.738,0.740)) `
        -DARatio (DArray @(0.051,0.051,0.051,0.050,0.050,0.049,0.048,0.047,0.046,0.045)) `
        -AmortRatio (DArray @(0.013,0.013,0.013,0.0125,0.0125,0.012,0.0115,0.011,0.0105,0.010)) `
        -CapexRatio (DArray @(0.067,0.067,0.067,0.066,0.065,0.064,0.063,0.062,0.061,0.060)) `
        -WCRatio (DArray @(0.030,0.030,0.028,0.026,0.025,0.024,0.023,0.022,0.021,0.020)) `
        -OtherRatio (DArray @(0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010)) `
        -TaxRate (DArray @(0.200,0.200,0.200,0.200,0.200,0.200,0.200,0.200,0.200,0.200)) `
        -Period1Acquisition 160
    New-Scenario -ID 'O2' -Name 'Portfolio Defense' -Probability 0.46 -TerminalGrowth 0.025 `
        -Growth (DArray @(0,0.02,0.04,0.04,0.04,0.035,0.035,0.035,0.035,0.035)) `
        -USGrowth (DArray @(-0.03,0,0.03,0.04,0.04,0.03,0.03,0.03,0.03,0.03)) `
        -OtherGrowth (DArray @(0,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01)) `
        -NIMargin (DArray @(0.260,0.260,0.265,0.268,0.270,0.270,0.270,0.270,0.270,0.270)) `
        -GrossMargin (DArray @(0.705,0.705,0.708,0.710,0.710,0.711,0.712,0.713,0.714,0.715)) `
        -DARatio (DArray @(0.051,0.051,0.051,0.050,0.050,0.050,0.050,0.050,0.050,0.050)) `
        -AmortRatio (DArray @(0.013,0.013,0.013,0.0125,0.0125,0.0125,0.0125,0.012,0.012,0.012)) `
        -CapexRatio (DArray @(0.065,0.065,0.065,0.065,0.065,0.065,0.065,0.065,0.065,0.065)) `
        -WCRatio (DArray @(0.035,0.035,0.035,0.035,0.035,0.035,0.035,0.035,0.035,0.035)) `
        -OtherRatio (DArray @(0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010)) `
        -TaxRate (DArray @(0.200,0.200,0.200,0.200,0.200,0.200,0.200,0.200,0.200,0.200)) `
        -Period1Acquisition 160
    New-Scenario -ID 'O3' -Name 'Competitive Erosion' -Probability 0.26 -TerminalGrowth 0.020 `
        -Growth (DArray @(-0.02,-0.01,0,0.01,0.01,0.02,0.02,0.02,0.02,0.02)) `
        -USGrowth (DArray @(-0.05,-0.03,-0.01,0,0.005,0.015,0.015,0.015,0.015,0.015)) `
        -OtherGrowth (DArray @(0,0,0,0,0,0.005,0.005,0.005,0.005,0.005)) `
        -NIMargin (DArray @(0.245,0.240,0.235,0.230,0.230,0.231,0.232,0.233,0.234,0.235)) `
        -GrossMargin (DArray @(0.695,0.690,0.685,0.685,0.685,0.686,0.687,0.688,0.689,0.690)) `
        -DARatio (DArray @(0.051,0.051,0.050,0.050,0.050,0.049,0.048,0.047,0.046,0.045)) `
        -AmortRatio (DArray @(0.013,0.013,0.013,0.0125,0.0125,0.012,0.0115,0.011,0.0105,0.010)) `
        -CapexRatio (DArray @(0.062,0.062,0.061,0.060,0.060,0.059,0.058,0.057,0.056,0.055)) `
        -WCRatio (DArray @(0.035,0.034,0.033,0.032,0.030,0.030,0.030,0.030,0.030,0.030)) `
        -OtherRatio (DArray @(0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015)) `
        -TaxRate (DArray @(0.205,0.205,0.205,0.205,0.205,0.205,0.205,0.205,0.205,0.205)) `
        -Period1Acquisition 0
    New-Scenario -ID 'O4' -Name 'Safety Restriction' -Probability 0.06 -TerminalGrowth 0.015 `
        -Growth (DArray @(-0.05,-0.03,-0.02,0,0,0.01,0.01,0.01,0.01,0.01)) `
        -USGrowth (DArray @(-0.08,-0.05,-0.03,-0.01,0,0.005,0.005,0.005,0.005,0.005)) `
        -OtherGrowth (DArray @(0,0,0,0,0,0,0,0,0,0)) `
        -NIMargin (DArray @(0.180,0.170,0.180,0.190,0.200,0.204,0.208,0.212,0.216,0.220)) `
        -GrossMargin (DArray @(0.680,0.670,0.670,0.675,0.680,0.682,0.684,0.686,0.688,0.690)) `
        -DARatio (DArray @(0.055,0.055,0.055,0.055,0.055,0.054,0.053,0.052,0.051,0.050)) `
        -AmortRatio (DArray @(0.013,0.013,0.013,0.013,0.013,0.0128,0.0126,0.0124,0.0122,0.012)) `
        -CapexRatio (DArray @(0.055,0.055,0.055,0.055,0.055,0.055,0.055,0.055,0.055,0.055)) `
        -WCRatio (DArray @(0.015,0.015,0.015,0.015,0.015,0.018,0.021,0.024,0.027,0.030)) `
        -OtherRatio (DArray @(0.025,0.025,0.025,0.025,0.025,0.023,0.021,0.019,0.017,0.015)) `
        -TaxRate (DArray @(0.210,0.210,0.210,0.210,0.210,0.210,0.210,0.210,0.210,0.210)) `
        -Period1Acquisition 0
)

function Get-DiscountFactor {
    param([decimal]$Rate,[int]$Period)
    [decimal]$factor = 1
    1..$Period | ForEach-Object { $factor = $factor * (1 + $Rate) }
    return $factor
}

function Calculate-Scenario {
    param([pscustomobject]$Scenario)

    [decimal]$prevRevenue = $BaseRevenue
    [decimal]$prevUS = $BaseUS
    [decimal]$prevInternational = $BaseInternational
    [decimal]$prevOther = $BaseOther
    [decimal]$nwc = $OpeningNWC
    [decimal]$ppande = $OpeningPPandE
    [decimal]$productive = $OpeningProductiveAssets
    [decimal]$otherNetOperating = $OpeningOtherNetOperating
    [decimal]$debt = $OpeningDebt
    [decimal]$discountFactor = 1
    [decimal]$pvFlows = 0
    [decimal]$pvFlowsNoBorrow = 0
    $rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        $period = $i + 1
        [decimal]$revenue = $prevRevenue * (1 + $Scenario.Growth[$i])
        [decimal]$usRevenue = $prevUS * (1 + $Scenario.USGrowth[$i])
        [decimal]$otherRevenue = $prevOther * (1 + $Scenario.OtherGrowth[$i])
        [decimal]$internationalRevenue = $revenue - $usRevenue - $otherRevenue
        [decimal]$internationalGrowth = ($internationalRevenue / $prevInternational) - 1

        [decimal]$grossProfit = $revenue * $Scenario.GrossMargin[$i]
        [decimal]$costOfSales = $revenue - $grossProfit
        [decimal]$interest = $debt * $InterestRatePath[$i]
        [decimal]$netIncome = $revenue * $Scenario.NIMargin[$i]
        [decimal]$pretax = $netIncome / (1 - $Scenario.TaxRate[$i])
        [decimal]$taxExpense = $pretax * $Scenario.TaxRate[$i]
        [decimal]$ebit = $pretax + $interest
        [decimal]$operatingExpenses = $grossProfit - $ebit
        [decimal]$nopat = $ebit * (1 - $Scenario.TaxRate[$i])
        [decimal]$sbc = $revenue * [decimal]0.009

        [decimal]$da = $revenue * $Scenario.DARatio[$i]
        [decimal]$amortization = $revenue * $Scenario.AmortRatio[$i]
        [decimal]$depreciation = $da - $amortization
        [decimal]$capex = $revenue * $Scenario.CapexRatio[$i]
        [decimal]$wcInvestment = $revenue * $Scenario.WCRatio[$i]
        [decimal]$otherReinvestment = $revenue * $Scenario.OtherRatio[$i]
        if ($i -eq 0) { $otherReinvestment += $Scenario.Period1Acquisition }
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        [decimal]$netBorrowing = $LeverageShare * $netInvestment
        [decimal]$ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        [decimal]$ownerCashNoBorrow = $ownerCash - $netBorrowing

        [decimal]$openingDebtForPeriod = $debt
        [decimal]$openingICForPeriod = $nwc + $ppande + $productive + $otherNetOperating
        $nwc += $wcInvestment
        $ppande += $capex - $depreciation
        $productive += $otherReinvestment - $amortization
        [decimal]$investedCapital = $nwc + $ppande + $productive + $otherNetOperating
        $debt += $netBorrowing

        [decimal]$checkRevenue = $usRevenue + $internationalRevenue + $otherRevenue - $revenue
        [decimal]$checkIC = $investedCapital - $openingICForPeriod - $netInvestment
        [decimal]$checkDebt = $debt - $openingDebtForPeriod - $netBorrowing
        [decimal]$checkOwnerCash = $ownerCash - ($netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing)
        foreach ($check in @($checkRevenue,$checkIC,$checkDebt,$checkOwnerCash)) {
            if ([math]::Abs($check) -gt [decimal]0.000001) { throw "$($Scenario.ID) period $period roll-forward check failed: $check" }
        }

        $discountFactor *= (1 + $HurdleRate)
        [decimal]$pvCash = $ownerCash / $discountFactor
        [decimal]$pvCashNoBorrow = $ownerCashNoBorrow / $discountFactor
        $pvFlows += $pvCash
        $pvFlowsNoBorrow += $pvCashNoBorrow

        $rows += [pscustomobject]@{
            Period=$period; EndDate=$ValuationDate.AddYears($period).ToString('yyyy-MM-dd')
            USRevenue=$usRevenue; InternationalRevenue=$internationalRevenue; OtherRevenue=$otherRevenue
            Revenue=$revenue; RevenueGrowth=$Scenario.Growth[$i]; USGrowth=$Scenario.USGrowth[$i]
            InternationalGrowth=$internationalGrowth; OtherGrowth=$Scenario.OtherGrowth[$i]
            GrossMargin=$Scenario.GrossMargin[$i]; CostOfSales=$costOfSales; GrossProfit=$grossProfit
            OperatingExpenses=$operatingExpenses; EBIT=$ebit; OperatingMargin=($ebit/$revenue)
            OpeningDebt=$openingDebtForPeriod; InterestRate=$InterestRatePath[$i]; Interest=$interest
            Pretax=$pretax; TaxRate=$Scenario.TaxRate[$i]; Tax=$taxExpense; NetIncome=$netIncome
            NIMargin=$Scenario.NIMargin[$i]; SBC=$sbc; DandA=$da; Amortization=$amortization
            Capex=$capex; WCInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            OwnerCashNoBorrow=$ownerCashNoBorrow; NOPAT=$nopat; NWC=$nwc; PPandE=$ppande
            ProductiveAssets=$productive; OtherNetOperating=$otherNetOperating
            InvestedCapital=$investedCapital; EndingDebt=$debt; DiscountFactor=$discountFactor
            PVCash=$pvCash; PVCashNoBorrow=$pvCashNoBorrow
        }

        $prevRevenue=$revenue; $prevUS=$usRevenue; $prevInternational=$internationalRevenue; $prevOther=$otherRevenue
    }

    $last = $rows[-1]
    [decimal]$terminalRevenue = $last.Revenue * (1 + $Scenario.TerminalGrowth)
    [decimal]$terminalNI = $terminalRevenue * $Scenario.NIMargin[9]
    [decimal]$terminalInterest = $last.EndingDebt * $TerminalInterestRate
    [decimal]$terminalPretax = $terminalNI / (1 - $Scenario.TaxRate[9])
    [decimal]$terminalTax = $terminalPretax * $Scenario.TaxRate[9]
    [decimal]$terminalEBIT = $terminalPretax + $terminalInterest
    [decimal]$terminalNOPAT = $terminalEBIT * (1 - $Scenario.TaxRate[9])
    [decimal]$terminalDA = $terminalRevenue * $Scenario.DARatio[9]
    [decimal]$terminalCapex = $terminalRevenue * $Scenario.CapexRatio[9]
    [decimal]$terminalWC = $terminalRevenue * $Scenario.WCRatio[9]
    [decimal]$terminalOther = $terminalRevenue * $Scenario.OtherRatio[9]
    [decimal]$terminalNetInvestment = $terminalCapex - $terminalDA + $terminalWC + $terminalOther
    [decimal]$terminalBorrowing = $LeverageShare * $terminalNetInvestment
    [decimal]$terminalOwnerCash = $terminalNI + $terminalDA - $terminalCapex - $terminalWC - $terminalOther + $terminalBorrowing
    [decimal]$terminalOwnerCashNoBorrow = $terminalOwnerCash - $terminalBorrowing
    [decimal]$terminalValue = $terminalOwnerCash / ($HurdleRate - $Scenario.TerminalGrowth)
    [decimal]$terminalValueNoBorrow = $terminalOwnerCashNoBorrow / ($HurdleRate - $Scenario.TerminalGrowth)
    [decimal]$pvTerminal = $terminalValue / $discountFactor
    [decimal]$pvTerminalNoBorrow = $terminalValueNoBorrow / $discountFactor
    [decimal]$unflooredEquity = $pvFlows + $pvTerminal + $ExcessAssets
    [decimal]$unflooredEquityNoBorrow = $pvFlowsNoBorrow + $pvTerminalNoBorrow + $ExcessAssets
    [decimal]$equity = [decimal][math]::Max([double]$unflooredEquity,0)
    [decimal]$equityNoBorrow = [decimal][math]::Max([double]$unflooredEquityNoBorrow,0)

    [decimal]$terminalReinvestmentRate = $terminalNetInvestment / $terminalNOPAT
    [decimal]$impliedRONIC = $Scenario.TerminalGrowth / $terminalReinvestmentRate
    [decimal]$balanceSheetRONIC = ($terminalNOPAT - $last.NOPAT) / $terminalNetInvestment

    $rateSensitivity = @()
    foreach ($rate in @(($HurdleRate-[decimal]0.01),$HurdleRate,($HurdleRate+[decimal]0.01))) {
        [decimal]$pv = 0
        foreach ($row in $rows) {
            [decimal]$df = Get-DiscountFactor -Rate $rate -Period $row.Period
            $pv += $row.OwnerCash / $df
        }
        [decimal]$df10 = Get-DiscountFactor -Rate $rate -Period 10
        [decimal]$tvAtRate = $terminalOwnerCash / ($rate - $Scenario.TerminalGrowth)
        [decimal]$value = $pv + ($tvAtRate/$df10) + $ExcessAssets
        $rateSensitivity += [pscustomobject]@{Rate=$rate; PerShare=($value/$Shares)}
    }

    [pscustomobject]@{
        Scenario=$Scenario; Rows=$rows; PVFlows=$pvFlows; PVTerminal=$pvTerminal
        TerminalRevenue=$terminalRevenue; TerminalNI=$terminalNI; TerminalInterest=$terminalInterest
        TerminalPretax=$terminalPretax; TerminalTax=$terminalTax; TerminalEBIT=$terminalEBIT
        TerminalNOPAT=$terminalNOPAT; TerminalDA=$terminalDA; TerminalCapex=$terminalCapex
        TerminalWC=$terminalWC; TerminalOther=$terminalOther; TerminalNetInvestment=$terminalNetInvestment
        TerminalBorrowing=$terminalBorrowing; TerminalOwnerCash=$terminalOwnerCash
        TerminalOwnerCashNoBorrow=$terminalOwnerCashNoBorrow; TerminalValue=$terminalValue
        TerminalReinvestmentRate=$terminalReinvestmentRate; ImpliedRONIC=$impliedRONIC
        BalanceSheetRONIC=$balanceSheetRONIC; UnflooredEquity=$unflooredEquity
        Equity=$equity; PerShare=($equity/$Shares); EquityNoBorrow=$equityNoBorrow
        PerShareNoBorrow=($equityNoBorrow/$Shares); RateSensitivity=$rateSensitivity
    }
}

function Get-PreFadeScenario {
    param([pscustomobject]$Scenario)
    $clone = [pscustomobject]@{}
    foreach ($p in $Scenario.PSObject.Properties) {
        if ($p.Value -is [array]) { $clone | Add-Member -NotePropertyName $p.Name -NotePropertyValue $p.Value.Clone() }
        else { $clone | Add-Member -NotePropertyName $p.Name -NotePropertyValue $p.Value }
    }
    foreach ($name in @('Growth','USGrowth','OtherGrowth','NIMargin','GrossMargin','DARatio','AmortRatio','CapexRatio','WCRatio','OtherRatio','TaxRate')) {
        for ($i=5; $i -lt 10; $i++) { $clone.$name[$i] = $clone.$name[4] }
    }
    return $clone
}

$Results = @()
foreach ($scenario in $Scenarios) {
    $result = Calculate-Scenario -Scenario $scenario
    $preFade = Calculate-Scenario -Scenario (Get-PreFadeScenario -Scenario $scenario)
    $result | Add-Member -NotePropertyName PreFadePerShare -NotePropertyValue $preFade.PerShare
    $Results += $result
}

[decimal]$probabilitySum = 0
[decimal]$weightedPerShare = 0
[decimal]$weightedPerShareNoBorrow = 0
foreach ($result in $Results) {
    $probabilitySum += $result.Scenario.Probability
    $weightedPerShare += $result.Scenario.Probability * $result.PerShare
    $weightedPerShareNoBorrow += $result.Scenario.Probability * $result.PerShareNoBorrow
}
if ([math]::Abs($probabilitySum - 1) -gt [decimal]0.000000001) {
    throw "Probability sum failed: $probabilitySum"
}

function F([decimal]$n,[int]$digits=1) { return $n.ToString("N$digits") }
function Pct([decimal]$n,[int]$digits=2) { return ($n*[decimal]100).ToString("N$digits") + '%' }

Write-Output "DECIMAL_TEST=2+3=$([decimal]2+[decimal]3)"
Write-Output "ACCOUNTING_ROLL_FORWARD_CHECKS=PASS"
Write-Output "RATE=$(Pct $HurdleRate 2) TREASURY=$(Pct $Treasury10Y 2) ERP=$(Pct $ImpliedERP 2)"
Write-Output "OPENING_IC=$(F $OpeningInvestedCapital 3) L=$(Pct $LeverageShare 6)"
Write-Output "VALUATION_OPENING_IC=$(F $OpeningICAtValuation 3) PAST_STUB_NET_INVESTMENT=$(F ($PastStubCapex-$PastStubDA+$PastStubWC+$PastStubOther) 3)"
Write-Output "PROBABILITY_SUM=$(F $probabilitySum 9) WEIGHTED_PER_SHARE=$(F $weightedPerShare 2) WEIGHTED_ZERO_BORROW=$(F $weightedPerShareNoBorrow 2)"
Write-Output "PERIOD1_COMPARISON_INPUTS"
[decimal]$guidanceRevenueMid = (9220 + 9320) / 2
[decimal]$guidanceReportedNIMid = (2300 + 2340) / 2
[decimal]$guidanceAdjustedNIMid = (2600 + 2640) / 2
[decimal]$q4GuidanceRevenue = $guidanceRevenueMid - 7121
[decimal]$futureQ4RevenueAfterValuation = $q4GuidanceRevenue * 46 / 92
[decimal]$q3RevenueAnnualized = 2391 * 4
[decimal]$q3NormalizedNIAnnualized = (591 + 103 + 2) * 4
[decimal]$q3CapexAnnualized = (334 - 227) * 4
[decimal]$q3DAAnnualized = (357 - 238) * 4
[decimal]$q3TaxRate = 138 / 729
Write-Output "GuidanceRevenueMid=$(F $guidanceRevenueMid 1) GuidanceReportedNIMargin=$(Pct ($guidanceReportedNIMid/$guidanceRevenueMid) 2) GuidanceAdjustedNIMargin=$(Pct ($guidanceAdjustedNIMid/$guidanceRevenueMid) 2)"
Write-Output "Q4GuidanceRevenue=$(F $q4GuidanceRevenue 1) Future46of92=$(F $futureQ4RevenueAfterValuation 1) Q3RevenueRun=$(F $q3RevenueAnnualized 1) Q3NormalizedNIMargin=$(Pct ($q3NormalizedNIAnnualized/$q3RevenueAnnualized) 2) Q3CapexRun=$(F $q3CapexAnnualized 1) Q3DARun=$(F $q3DAAnnualized 1) Q3Tax=$(Pct $q3TaxRate 2)"
foreach ($result in $Results) {
    $x=$result.Rows[0]
    [decimal]$nextYearResidual = $x.Revenue - $futureQ4RevenueAfterValuation
    Write-Output "$($result.Scenario.ID)|Revenue=$(F $x.Revenue 1)|Post2026Stub=$(F $nextYearResidual 1)|NIMargin=$(Pct $x.NIMargin 2)|Capex=$(F $x.Capex 1)|D&A=$(F $x.DandA 1)|Tax=$(Pct $x.TaxRate 2)"
    Write-Output "$($result.Scenario.ID)_DEVIATIONS|RevenueVsGuidance=$(Pct (($x.Revenue/$guidanceRevenueMid)-1) 2)|RevenueVsRun=$(Pct (($x.Revenue/$q3RevenueAnnualized)-1) 2)|NIMarginVsNormalizedRun=$(Pct (($x.NIMargin/($q3NormalizedNIAnnualized/$q3RevenueAnnualized))-1) 2)|CapexVsRun=$(Pct (($x.Capex/$q3CapexAnnualized)-1) 2)|DAVsRun=$(Pct (($x.DandA/$q3DAAnnualized)-1) 2)|TaxVsRun=$(Pct (($x.TaxRate/$q3TaxRate)-1) 2)"
}

foreach ($result in $Results) {
    $s=$result.Scenario
    Write-Output ""
    Write-Output "=== $($s.ID) $($s.Name) ==="
    Write-Output "VALUE_PER_SHARE=$(F $result.PerShare 2) ZERO_BORROW_PER_SHARE=$(F $result.PerShareNoBorrow 2) UNFLOORED_EQUITY=$(F $result.UnflooredEquity 1) PREFade_PER_SHARE=$(F $result.PreFadePerShare 2)"
    Write-Output "PV_EXPLICIT=$(F $result.PVFlows 1) PV_TERMINAL=$(F $result.PVTerminal 1) EXCESS=$(F $ExcessAssets 1)"
    Write-Output "REVENUE_SCHEDULE"
    Write-Output "T|End|US|International|Other|Total|Growth|US g|Intl g"
    foreach ($x in $result.Rows) {
        Write-Output "$($x.Period)|$($x.EndDate)|$(F $x.USRevenue 1)|$(F $x.InternationalRevenue 1)|$(F $x.OtherRevenue 1)|$(F $x.Revenue 1)|$(Pct $x.RevenueGrowth 2)|$(Pct $x.USGrowth 2)|$(Pct $x.InternationalGrowth 2)"
    }
    Write-Output "INCOME_OWNER_CASH_SCHEDULE"
    Write-Output "T|GM|COGS|Opex|EBIT|Op margin|Interest|Tax rate|Tax|NI|NI margin|D&A|Capex|WC|Other reinv|Net borrow|Owner cash|Owner cash 0 borrow"
    foreach ($x in $result.Rows) {
        Write-Output "$($x.Period)|$(Pct $x.GrossMargin 2)|$(F $x.CostOfSales 1)|$(F $x.OperatingExpenses 1)|$(F $x.EBIT 1)|$(Pct $x.OperatingMargin 2)|$(F $x.Interest 1)|$(Pct $x.TaxRate 2)|$(F $x.Tax 1)|$(F $x.NetIncome 1)|$(Pct $x.NIMargin 2)|$(F $x.DandA 1)|$(F $x.Capex 1)|$(F $x.WCInvestment 1)|$(F $x.OtherReinvestment 1)|$(F $x.NetBorrowing 1)|$(F $x.OwnerCash 1)|$(F $x.OwnerCashNoBorrow 1)"
    }
    Write-Output "OPERATING_BALANCE_SHEET"
    Write-Output "T|NWC|Net PP&E|Productive assets|Other net operating|Invested capital|Ending debt"
    foreach ($x in $result.Rows) {
        Write-Output "$($x.Period)|$(F $x.NWC 1)|$(F $x.PPandE 1)|$(F $x.ProductiveAssets 1)|$(F $x.OtherNetOperating 1)|$(F $x.InvestedCapital 1)|$(F $x.EndingDebt 1)"
    }
    Write-Output "TERMINAL"
    Write-Output "Revenue=$(F $result.TerminalRevenue 1) g=$(Pct $s.TerminalGrowth 2) EBIT=$(F $result.TerminalEBIT 1) OpMargin=$(Pct ($result.TerminalEBIT/$result.TerminalRevenue) 2) NI=$(F $result.TerminalNI 1) NIMargin=$(Pct ($result.TerminalNI/$result.TerminalRevenue) 2) D&A=$(F $result.TerminalDA 1) Capex=$(F $result.TerminalCapex 1) WC=$(F $result.TerminalWC 1) Other=$(F $result.TerminalOther 1) NetInv=$(F $result.TerminalNetInvestment 1) Borrow=$(F $result.TerminalBorrowing 1) OwnerCash=$(F $result.TerminalOwnerCash 1) OwnerCash0=$(F $result.TerminalOwnerCashNoBorrow 1) TV=$(F $result.TerminalValue 1) PVTV=$(F $result.PVTerminal 1) ReinvRate=$(Pct $result.TerminalReinvestmentRate 2) RONIC=$(Pct $result.ImpliedRONIC 2) BS_RONIC=$(Pct $result.BalanceSheetRONIC 2)"
    Write-Output "RATE_SENSITIVITY"
    foreach ($rs in $result.RateSensitivity) { Write-Output "r=$(Pct $rs.Rate 2) value=$(F $rs.PerShare 2)" }
}

Write-Output ""
Write-Output "OUTCOME_TABLE"
foreach ($result in $Results) {
    Write-Output "$($result.Scenario.ID)|$($result.Scenario.Name)|$(Pct $result.Scenario.Probability 2)|$(F $result.PerShare 2)"
}
