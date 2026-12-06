$ErrorActionPreference = 'Stop'

# lululemon outcome DCF. USD millions except per-share values and percentages.
# Period t is the twelve months ending November 12 in the displayed year.

Write-Output "Arithmetic control: $([decimal]1 + [decimal]2)"

# Common constants: primary-source observations as of the valuation date.
$treasury10Y = [decimal]0.0510   # U.S. Treasury, 2026-11-12, 5.10%
$impliedERP = [decimal]0.0441    # Damodaran, 2026-11-01, 4.41%, T12m adjusted payout
$r = $treasury10Y + $impliedERP
$valuationDate = [datetime]'2026-11-12'
$shares = [decimal]110.731025

# Research-stage excess cash was $300.637m at 2026-08-02. The share count is
# after the disclosed $118.8m repurchase through 2026-08-28, so the known cash
# use is deducted to put cash and shares on a consistent date.
$researchExcessCash = [decimal]300.637
$knownPostBalanceSheetRepurchase = [decimal]118.800
$excessAssets = $researchExcessCash - $knownPostBalanceSheetRepurchase

# Latest operating balance sheet, 2026-08-02.
$operatingCash = [decimal]1000.000
$nwcAug2 = [decimal]754.199
$netPPEAug2 = [decimal]2046.363
$netROU = [decimal]1947.077 - [decimal]366.649 - [decimal]1774.478
$goodwillAndIntangibles = [decimal]185.840 + [decimal]2.530
$netOtherNonCurrent = [decimal]24.537 + [decimal]332.644 - [decimal]56.987 - [decimal]60.288
$otherOperatingAssetsAug2 = $netROU + $goodwillAndIntangibles + $netOtherNonCurrent
$investedCapitalAug2 = $operatingCash + $nwcAug2 + $netPPEAug2 + $otherOperatingAssetsAug2
$financialDebtAug2 = [decimal]0
$L = $financialDebtAug2 / $investedCapitalAug2

# Estimated 2026-08-02 to 2026-11-12 operating roll-forward. It is before the
# valuation date and therefore is not a future receipt in the DCF.
$preValuationCapex = [decimal]210.000
$preValuationDA = [decimal]160.000
$preValuationWCInvestment = [decimal]40.000
$preValuationOtherInvestment = [decimal]20.000
$openingNWC = $nwcAug2 + $preValuationWCInvestment
$openingNetPPE = $netPPEAug2 + $preValuationCapex - $preValuationDA
$openingOtherOperatingAssets = $otherOperatingAssetsAug2 + $preValuationOtherInvestment
$openingInvestedCapital = $operatingCash + $openingNWC + $openingNetPPE + $openingOtherOperatingAssets

# Segment TTM revenue: FY2025 + H1 FY2026 - H1 FY2025.
$segmentBase = [ordered]@{
    Americas = [decimal]7652.251
    China = [decimal]1879.290
    RestOfWorld = [decimal]1562.414
}

function DArray([object[]]$values) {
    $answer = @()
    foreach ($v in $values) { $answer += [decimal]$v }
    return ,$answer
}

function New-Outcome {
    param(
        [string]$ID, [string]$Name, [decimal]$Probability, [decimal]$TerminalGrowth,
        [object[]]$AmericasComp, [object[]]$AmericasSpace,
        [object[]]$ChinaComp, [object[]]$ChinaSpace,
        [object[]]$ROWComp, [object[]]$ROWSpace,
        [object[]]$GrossMargin, [object[]]$OperatingMargin, [object[]]$TaxRate,
        [object[]]$DAPct, [object[]]$CapexPct, [object[]]$WCPct,
        [object[]]$OtherPct, [object[]]$SBCPct
    )
    return [pscustomobject]@{
        ID = $ID; Name = $Name; Probability = $Probability; TerminalGrowth = $TerminalGrowth
        AmericasComp = DArray $AmericasComp; AmericasSpace = DArray $AmericasSpace
        ChinaComp = DArray $ChinaComp; ChinaSpace = DArray $ChinaSpace
        ROWComp = DArray $ROWComp; ROWSpace = DArray $ROWSpace
        GrossMargin = DArray $GrossMargin; OperatingMargin = DArray $OperatingMargin
        TaxRate = DArray $TaxRate; DAPct = DArray $DAPct; CapexPct = DArray $CapexPct
        WCPct = DArray $WCPct; OtherPct = DArray $OtherPct; SBCPct = DArray $SBCPct
    }
}

$outcomes = @(
    New-Outcome -ID 'O1' -Name 'Product Renewal' -Probability 0.24 -TerminalGrowth 0.0300 `
        -AmericasComp @(-0.10,0.01,0.045,0.055,0.045,0.035,0.030,0.025,0.020,0.018) `
        -AmericasSpace @(0.02,0.02,0.015,0.015,0.015,0.015,0.015,0.015,0.013,0.012) `
        -ChinaComp @(0.02,0.04,0.05,0.05,0.045,0.04,0.035,0.03,0.025,0.02) `
        -ChinaSpace @(0.06,0.06,0.05,0.04,0.035,0.03,0.025,0.02,0.015,0.015) `
        -ROWComp @(0.02,0.04,0.045,0.04,0.035,0.03,0.025,0.023,0.022,0.02) `
        -ROWSpace @(0.05,0.05,0.045,0.04,0.035,0.03,0.025,0.022,0.018,0.015) `
        -GrossMargin @(0.550,0.560,0.570,0.580,0.585,0.590,0.590,0.590,0.588,0.588) `
        -OperatingMargin @(0.135,0.165,0.190,0.210,0.220,0.225,0.225,0.223,0.221,0.220) `
        -TaxRate @(0.300,0.300,0.298,0.297,0.296,0.295,0.295,0.295,0.295,0.295) `
        -DAPct @(0.052,0.050,0.048,0.046,0.044,0.043,0.042,0.042,0.042,0.042) `
        -CapexPct @(0.065,0.062,0.059,0.057,0.056,0.057,0.059,0.061,0.062,0.063) `
        -WCPct @(0.005,0.005,0.005,0.005,0.005,0.005,0.0045,0.004,0.004,0.004) `
        -OtherPct @(0.005,0.005,0.005,0.005,0.005,0.0045,0.004,0.004,0.004,0.004) `
        -SBCPct @(0.009,0.009,0.009,0.0085,0.008,0.008,0.0075,0.0075,0.007,0.007)

    New-Outcome -ID 'O2' -Name 'Global Rebalance' -Probability 0.36 -TerminalGrowth 0.0275 `
        -AmericasComp @(-0.13,-0.02,-0.01,0,0.01,0.015,0.015,0.015,0.015,0.015) `
        -AmericasSpace @(0.02,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01) `
        -ChinaComp @(0,0.03,0.035,0.035,0.03,0.025,0.025,0.022,0.020,0.018) `
        -ChinaSpace @(0.07,0.05,0.045,0.035,0.03,0.025,0.02,0.018,0.015,0.012) `
        -ROWComp @(0,0.025,0.03,0.03,0.025,0.025,0.022,0.02,0.018,0.018) `
        -ROWSpace @(0.06,0.045,0.04,0.03,0.025,0.02,0.018,0.015,0.012,0.012) `
        -GrossMargin @(0.545,0.550,0.555,0.560,0.563,0.565,0.566,0.566,0.565,0.565) `
        -OperatingMargin @(0.125,0.140,0.155,0.165,0.170,0.175,0.178,0.178,0.1775,0.1775) `
        -TaxRate @(0.300,0.300,0.299,0.298,0.297,0.296,0.295,0.295,0.295,0.295) `
        -DAPct @(0.053,0.052,0.051,0.050,0.049,0.048,0.047,0.047,0.047,0.047) `
        -CapexPct @(0.062,0.061,0.060,0.058,0.058,0.059,0.060,0.062,0.064,0.065) `
        -WCPct @(0.005,0.005,0.005,0.005,0.005,0.005,0.0045,0.004,0.004,0.004) `
        -OtherPct @(0.005,0.005,0.005,0.005,0.005,0.0045,0.004,0.004,0.004,0.004) `
        -SBCPct @(0.009,0.009,0.009,0.0085,0.008,0.008,0.0075,0.0075,0.007,0.007)

    New-Outcome -ID 'O3' -Name 'Managed Contraction' -Probability 0.28 -TerminalGrowth 0.0200 `
        -AmericasComp @(-0.18,-0.05,-0.03,-0.01,0.005,0.01,0.012,0.015,0.015,0.015) `
        -AmericasSpace @(0,-0.01,-0.01,-0.01,-0.005,0,0.003,0.005,0.005,0.005) `
        -ChinaComp @(-0.02,-0.04,-0.02,0,0.01,0.015,0.015,0.015,0.015,0.015) `
        -ChinaSpace @(0.02,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.005,0.005) `
        -ROWComp @(-0.03,-0.04,-0.02,0,0.01,0.015,0.015,0.015,0.015,0.015) `
        -ROWSpace @(0.01,0,0,0,0,0.005,0.01,0.01,0.005,0.005) `
        -GrossMargin @(0.525,0.515,0.515,0.520,0.525,0.530,0.535,0.535,0.535,0.535) `
        -OperatingMargin @(0.105,0.100,0.105,0.115,0.120,0.125,0.1285,0.1285,0.1285,0.1285) `
        -TaxRate @(0.300,0.300,0.300,0.300,0.300,0.300,0.300,0.300,0.300,0.300) `
        -DAPct @(0.055,0.055,0.054,0.053,0.052,0.051,0.050,0.050,0.050,0.050) `
        -CapexPct @(0.048,0.040,0.035,0.035,0.038,0.043,0.048,0.054,0.060,0.063) `
        -WCPct @(-0.010,-0.005,0,0.001,0.002,0.003,0.003,0.003,0.003,0.003) `
        -OtherPct @(0.008,0.010,0.008,0.005,0.003,0.003,0.003,0.003,0.003,0.003) `
        -SBCPct @(0.010,0.010,0.010,0.0095,0.009,0.009,0.0085,0.0085,0.008,0.008)

    New-Outcome -ID 'O4' -Name 'Brand Unwind' -Probability 0.12 -TerminalGrowth 0.0200 `
        -AmericasComp @(-0.26,-0.10,-0.08,-0.06,-0.04,-0.02,-0.01,0,0.005,0.01) `
        -AmericasSpace @(-0.02,-0.02,-0.02,-0.02,-0.02,-0.02,-0.01,0,0.005,0.01) `
        -ChinaComp @(-0.10,-0.08,-0.06,-0.04,-0.03,-0.02,-0.01,0,0.005,0.01) `
        -ChinaSpace @(-0.02,-0.02,-0.02,-0.02,-0.02,-0.01,0,0,0.005,0.01) `
        -ROWComp @(-0.10,-0.08,-0.06,-0.04,-0.03,-0.02,-0.01,0,0.005,0.01) `
        -ROWSpace @(-0.02,-0.02,-0.02,-0.02,-0.02,-0.01,0,0,0.005,0.01) `
        -GrossMargin @(0.470,0.430,0.400,0.420,0.440,0.450,0.460,0.470,0.475,0.475) `
        -OperatingMargin @(0.040,0.010,-0.010,0,0.020,0.035,0.045,0.050,0.050,0.050) `
        -TaxRate @(0.300,0.300,0.300,0.300,0.300,0.300,0.300,0.300,0.300,0.300) `
        -DAPct @(0.060,0.060,0.060,0.058,0.057,0.056,0.055,0.055,0.055,0.055) `
        -CapexPct @(0.035,0.025,0.020,0.020,0.025,0.035,0.045,0.052,0.057,0.060) `
        -WCPct @(-0.020,-0.010,0,0.002,0.003,0.003,0.003,0.002,0.002,0.002) `
        -OtherPct @(0.015,0.020,0.015,0.008,0.005,0.004,0.003,0.003,0.003,0.003) `
        -SBCPct @(0.010,0.010,0.010,0.010,0.0095,0.009,0.009,0.0085,0.008,0.008)
)

function Get-ValueAtRate {
    param([object[]]$Rows, [decimal]$TerminalOwnerCash, [decimal]$DiscountRate, [decimal]$TerminalGrowth, [decimal]$Excess)
    $factor = [decimal]1
    $pv = [decimal]0
    foreach ($row in $Rows) {
        $factor = $factor * ([decimal]1 + $DiscountRate)
        $pv += $row.OwnerCash / $factor
    }
    $terminalValue = $TerminalOwnerCash / ($DiscountRate - $TerminalGrowth)
    $pvTerminal = $terminalValue / $factor
    return $pv + $pvTerminal + $Excess
}

function Build-Outcome {
    param($Outcome)
    $priorAmericas = $segmentBase.Americas
    $priorChina = $segmentBase.China
    $priorROW = $segmentBase.RestOfWorld
    $nwc = $openingNWC
    $netPPE = $openingNetPPE
    $otherAssets = $openingOtherOperatingAssets
    $debt = $financialDebtAug2
    $discountFactor = [decimal]1
    $pvOwnerCash = [decimal]0
    $rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        $period = $i + 1
        $endDate = $valuationDate.AddYears($period)
        $americasGrowth = $Outcome.AmericasComp[$i] + $Outcome.AmericasSpace[$i]
        $chinaGrowth = $Outcome.ChinaComp[$i] + $Outcome.ChinaSpace[$i]
        $rowGrowth = $Outcome.ROWComp[$i] + $Outcome.ROWSpace[$i]
        $americas = $priorAmericas * ([decimal]1 + $americasGrowth)
        $china = $priorChina * ([decimal]1 + $chinaGrowth)
        $restOfWorld = $priorROW * ([decimal]1 + $rowGrowth)
        $revenue = $americas + $china + $restOfWorld
        $grossProfit = $revenue * $Outcome.GrossMargin[$i]
        $operatingIncome = $revenue * $Outcome.OperatingMargin[$i]
        $operatingExpenses = $grossProfit - $operatingIncome
        $openingDebt = $debt
        $interestExpense = [decimal]0 # No financial debt; L = 0.
        $preTaxIncome = $operatingIncome - $interestExpense
        $tax = $preTaxIncome * $Outcome.TaxRate[$i]
        $netIncome = $preTaxIncome - $tax
        $da = $revenue * $Outcome.DAPct[$i]
        $capex = $revenue * $Outcome.CapexPct[$i]
        $wcInvestment = $revenue * $Outcome.WCPct[$i]
        $otherInvestment = $revenue * $Outcome.OtherPct[$i]
        $netInvestment = $capex - $da + $wcInvestment + $otherInvestment
        $netBorrowing = $L * $netInvestment
        $ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherInvestment + $netBorrowing
        $debt = $openingDebt + $netBorrowing
        $nwc += $wcInvestment
        $netPPE += $capex - $da
        $otherAssets += $otherInvestment
        $investedCapital = $operatingCash + $nwc + $netPPE + $otherAssets
        $ownerCapital = $investedCapital - $debt
        $discountFactor = $discountFactor * ([decimal]1 + $r)
        $pv = $ownerCash / $discountFactor
        $pvOwnerCash += $pv
        $rows += [pscustomobject]@{
            Period = $period; EndDate = $endDate.ToString('yyyy-MM-dd')
            AmericasComp = $Outcome.AmericasComp[$i]; AmericasSpace = $Outcome.AmericasSpace[$i]
            AmericasGrowth = $americasGrowth; AmericasRevenue = $americas
            ChinaComp = $Outcome.ChinaComp[$i]; ChinaSpace = $Outcome.ChinaSpace[$i]
            ChinaGrowth = $chinaGrowth; ChinaRevenue = $china
            ROWComp = $Outcome.ROWComp[$i]; ROWSpace = $Outcome.ROWSpace[$i]
            ROWGrowth = $rowGrowth; ROWRevenue = $restOfWorld
            Revenue = $revenue; GrossMargin = $Outcome.GrossMargin[$i]; GrossProfit = $grossProfit
            OperatingExpenses = $operatingExpenses; OperatingMargin = $Outcome.OperatingMargin[$i]
            OperatingIncome = $operatingIncome; OpeningDebt = $openingDebt; InterestExpense = $interestExpense
            PreTaxIncome = $preTaxIncome; TaxRate = $Outcome.TaxRate[$i]; Tax = $tax; NetIncome = $netIncome
            SBCPct = $Outcome.SBCPct[$i]; DA = $da; Capex = $capex; WCInvestment = $wcInvestment
            OtherInvestment = $otherInvestment; NetInvestment = $netInvestment; NetBorrowing = $netBorrowing
            OwnerCash = $ownerCash; OperatingCash = $operatingCash; NWC = $nwc; NetPPE = $netPPE
            OtherOperatingAssets = $otherAssets; InvestedCapital = $investedCapital; Debt = $debt
            OwnerCapital = $ownerCapital; DiscountFactor = $discountFactor; PVOwnerCash = $pv
        }
        $priorAmericas = $americas
        $priorChina = $china
        $priorROW = $restOfWorld
    }

    $last = $rows[-1]
    $terminalRevenue = $last.Revenue * ([decimal]1 + $Outcome.TerminalGrowth)
    $terminalOperatingIncome = $terminalRevenue * $Outcome.OperatingMargin[-1]
    $terminalTax = $terminalOperatingIncome * $Outcome.TaxRate[-1]
    $terminalNetIncome = $terminalOperatingIncome - $terminalTax
    $terminalDA = $terminalRevenue * $Outcome.DAPct[-1]
    $terminalCapex = $terminalRevenue * $Outcome.CapexPct[-1]
    $terminalWC = $terminalRevenue * $Outcome.WCPct[-1]
    $terminalOther = $terminalRevenue * $Outcome.OtherPct[-1]
    $terminalNetInvestment = $terminalCapex - $terminalDA + $terminalWC + $terminalOther
    $terminalNetBorrowing = $L * $terminalNetInvestment
    $terminalOwnerCash = $terminalNetIncome + $terminalDA - $terminalCapex - $terminalWC - $terminalOther + $terminalNetBorrowing
    $terminalValue = $terminalOwnerCash / ($r - $Outcome.TerminalGrowth)
    $pvTerminal = $terminalValue / $last.DiscountFactor
    $equityValue = $pvOwnerCash + $pvTerminal + $excessAssets
    $unflooredPerShare = $equityValue / $shares
    $perShare = if ($unflooredPerShare -lt 0) { [decimal]0 } else { $unflooredPerShare }

    $zeroBorrowValue = Get-ValueAtRate -Rows $rows -TerminalOwnerCash ($terminalOwnerCash - $terminalNetBorrowing) -DiscountRate $r -TerminalGrowth $Outcome.TerminalGrowth -Excess $excessAssets
    $lowRateValue = Get-ValueAtRate -Rows $rows -TerminalOwnerCash $terminalOwnerCash -DiscountRate ($r - [decimal]0.01) -TerminalGrowth $Outcome.TerminalGrowth -Excess $excessAssets
    $highRateValue = Get-ValueAtRate -Rows $rows -TerminalOwnerCash $terminalOwnerCash -DiscountRate ($r + [decimal]0.01) -TerminalGrowth $Outcome.TerminalGrowth -Excess $excessAssets

    # Hold year-5 operating and reinvestment ratios through years 6-10 and the
    # terminal receipt. Segment revenue remains on the outcome path.
    $noFadeRows = @()
    foreach ($row in $rows) {
        if ($row.Period -le 5) {
            $noFadeRows += $row
        } else {
            $j = 4
            $opIncomeNF = $row.Revenue * $Outcome.OperatingMargin[$j]
            $taxNF = $opIncomeNF * $Outcome.TaxRate[$j]
            $niNF = $opIncomeNF - $taxNF
            $daNF = $row.Revenue * $Outcome.DAPct[$j]
            $capexNF = $row.Revenue * $Outcome.CapexPct[$j]
            $wcNF = $row.Revenue * $Outcome.WCPct[$j]
            $otherNF = $row.Revenue * $Outcome.OtherPct[$j]
            $ocfNF = $niNF + $daNF - $capexNF - $wcNF - $otherNF
            $clone = $row.PSObject.Copy()
            $clone.OwnerCash = $ocfNF
            $noFadeRows += $clone
        }
    }
    $j = 4
    $terminalOpNF = $terminalRevenue * $Outcome.OperatingMargin[$j]
    $terminalNINF = $terminalOpNF * ([decimal]1 - $Outcome.TaxRate[$j])
    $terminalOCFNF = $terminalNINF + ($terminalRevenue * $Outcome.DAPct[$j]) -
        ($terminalRevenue * $Outcome.CapexPct[$j]) - ($terminalRevenue * $Outcome.WCPct[$j]) -
        ($terminalRevenue * $Outcome.OtherPct[$j])
    $noFadeValue = Get-ValueAtRate -Rows $noFadeRows -TerminalOwnerCash $terminalOCFNF -DiscountRate $r -TerminalGrowth $Outcome.TerminalGrowth -Excess $excessAssets

    $terminalReinvestmentRate = $terminalNetInvestment / $terminalNetIncome
    $impliedRONIC = $Outcome.TerminalGrowth / $terminalReinvestmentRate
    $balanceSheetRONIC = ($terminalNetIncome - $last.NetIncome) / $terminalNetInvestment

    return [pscustomobject]@{
        Outcome = $Outcome; Rows = $rows; PVOwnerCash = $pvOwnerCash
        TerminalRevenue = $terminalRevenue; TerminalNetIncome = $terminalNetIncome
        TerminalDA = $terminalDA; TerminalCapex = $terminalCapex; TerminalWC = $terminalWC
        TerminalOther = $terminalOther; TerminalNetInvestment = $terminalNetInvestment
        TerminalNetBorrowing = $terminalNetBorrowing; TerminalOwnerCash = $terminalOwnerCash
        TerminalValue = $terminalValue; PVTerminal = $pvTerminal; EquityValue = $equityValue
        UnflooredPerShare = $unflooredPerShare; PerShare = $perShare
        ZeroBorrowPerShare = $zeroBorrowValue / $shares
        LowRatePerShare = $lowRateValue / $shares; HighRatePerShare = $highRateValue / $shares
        NoFadePerShare = $noFadeValue / $shares
        TerminalReinvestmentRate = $terminalReinvestmentRate; ImpliedRONIC = $impliedRONIC
        BalanceSheetRONIC = $balanceSheetRONIC
    }
}

Write-Output "Constants"
[pscustomobject]@{
    Treasury10Y = $treasury10Y; ImpliedERP = $impliedERP; EquityHurdle = $r
    SharesMillions = $shares; ResearchExcessCash = $researchExcessCash
    KnownPostBSRepurchase = $knownPostBalanceSheetRepurchase; ExcessAssets = $excessAssets
    InvestedCapitalAug2 = $investedCapitalAug2; OpeningInvestedCapitalNov12 = $openingInvestedCapital
    FinancialDebt = $financialDebtAug2; L = $L
} | Format-List

$results = @()
foreach ($outcome in $outcomes) {
    $result = Build-Outcome $outcome
    $results += $result
    Write-Output "RESULT $($outcome.ID) $($outcome.Name)"
    [pscustomobject]@{
        Probability = $outcome.Probability
        PVOwnerCash = $result.PVOwnerCash
        PVTerminal = $result.PVTerminal
        ExcessAssets = $excessAssets
        EquityValue = $result.EquityValue
        PerShare = $result.PerShare
        ZeroBorrowPerShare = $result.ZeroBorrowPerShare
        RateMinus100bp = $result.LowRatePerShare
        RatePlus100bp = $result.HighRatePerShare
        NoFadePerShare = $result.NoFadePerShare
        TerminalReinvestmentRate = $result.TerminalReinvestmentRate
        ImpliedRONIC = $result.ImpliedRONIC
        BalanceSheetRONIC = $result.BalanceSheetRONIC
    } | Format-List
    Write-Output "SCHEDULE $($outcome.ID)"
    $result.Rows | Select-Object Period,EndDate,AmericasRevenue,ChinaRevenue,ROWRevenue,Revenue,GrossMargin,OperatingMargin,OperatingIncome,TaxRate,Tax,NetIncome,DA,Capex,WCInvestment,OtherInvestment,NetBorrowing,OwnerCash,InvestedCapital,Debt,DiscountFactor,PVOwnerCash | Format-Table -AutoSize
    Write-Output "TERMINAL $($outcome.ID)"
    [pscustomobject]@{
        Revenue = $result.TerminalRevenue; NetIncome = $result.TerminalNetIncome
        DA = $result.TerminalDA; Capex = $result.TerminalCapex
        WCInvestment = $result.TerminalWC; OtherInvestment = $result.TerminalOther
        NetInvestment = $result.TerminalNetInvestment; NetBorrowing = $result.TerminalNetBorrowing
        OwnerCash = $result.TerminalOwnerCash
    } | Format-List
}

$probabilitySum = [decimal]0
$weightedValue = [decimal]0
foreach ($result in $results) {
    $probabilitySum += $result.Outcome.Probability
    $weightedValue += $result.Outcome.Probability * $result.PerShare
}
if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt 0.000000001) { throw "Probability check failed" }
Write-Output "Probability sum: $probabilitySum"
Write-Output "Weighted scenario value per share: $weightedValue"
Write-Output "TTM net-income/opening-invested-capital proxy: $([decimal]1417.977 / $openingInvestedCapital)"

# Period-1 timing reconciliation. Q3 ended before the valuation date and is not
# a future receipt. Period 1 contains the remaining 80/91 of FY2026 Q4 plus
# FY2027 Q1-Q3 and the first 11/91 of FY2027 Q4. Q4 is modeled as 31% of the
# annual total, consistent with the implied FY2026 Q4 share and seasonality.
$q4Share = [decimal]0.31
$remainingQ4Fraction = [decimal]80 / [decimal]91
$fy2027WindowFraction = [decimal]1 - ($q4Share * $remainingQ4Fraction)
$fy2026Q4ByOutcome = [ordered]@{
    O1 = [decimal]3232.766
    O2 = [decimal]3232.766
    O3 = [decimal]3000.000
    O4 = [decimal]2600.000
}
Write-Output "Period-1 timing reconciliation"
foreach ($result in $results) {
    $p1Revenue = $result.Rows[0].Revenue
    $remainingFY2026Q4 = $fy2026Q4ByOutcome[$result.Outcome.ID] * $remainingQ4Fraction
    $fy2027WindowRevenue = $p1Revenue - $remainingFY2026Q4
    $impliedFY2027Revenue = $fy2027WindowRevenue / $fy2027WindowFraction
    [pscustomobject]@{
        ID = $result.Outcome.ID
        Period1Revenue = $p1Revenue
        RemainingFY2026Q4 = $remainingFY2026Q4
        FY2027WindowRevenue = $fy2027WindowRevenue
        FY2027WindowFraction = $fy2027WindowFraction
        ImpliedFY2027Revenue = $impliedFY2027Revenue
    } | Format-List
}

$weightedLowRate = [decimal]0
$weightedHighRate = [decimal]0
$weightedNoFade = [decimal]0
foreach ($result in $results) {
    $weightedLowRate += $result.Outcome.Probability * $result.LowRatePerShare
    $weightedHighRate += $result.Outcome.Probability * $result.HighRatePerShare
    $weightedNoFade += $result.Outcome.Probability * $result.NoFadePerShare
}
Write-Output "Weighted sensitivities"
[pscustomobject]@{
    Base = $weightedValue
    RateMinus100bp = $weightedLowRate
    RatePlus100bp = $weightedHighRate
    Year5RatiosHeld = $weightedNoFade
} | Format-List
