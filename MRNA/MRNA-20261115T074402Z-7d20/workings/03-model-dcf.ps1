# Moderna (MRNA) model-stage DCF
# All monetary amounts are USD millions except per-share values.
# Period t ends t years after the November 15, 2026 valuation date.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Decimal arithmetic smoke test required by the analytical policy.
$known = [decimal]1.00 + [decimal]2.00
if ($known -ne [decimal]3.00) { throw 'Decimal arithmetic smoke test failed.' }
Write-Output ("Decimal smoke test: 1.00 + 2.00 = {0:N2}" -f $known)

# Common constants.
$valuationDate = [datetime]'2026-11-15'
$treasury10Y = [decimal]0.0515       # Treasury, Daily Par Yield Curve, 2026-11-13.
$impliedERP = [decimal]0.0441        # Damodaran, 2026-11-01, TTM adjusted payout.
$r = $treasury10Y + $impliedERP
$shares = [decimal]442.621           # Research-stage diluted count, millions.
$minimumOperatingCash = [decimal]4000
$cashAndInvestments = [decimal]7976
$excessAssets = $cashAndInvestments - $minimumOperatingCash
$debtPrincipal = [decimal]3600
$financeLeaseDebt = [decimal]27
$openingDebt = $debtPrincipal + $financeLeaseDebt
$bookEquity = [decimal]6837
$investedCapital = $openingDebt + $bookEquity - $excessAssets
$L = $openingDebt / $investedCapital
$openingNWC = [decimal]127
$openingNetPPE = [decimal]2036
$openingOtherOperatingCapital = $investedCapital - $minimumOperatingCash - $openingNWC - $openingNetPPE

# Opening interest: $600m term loan at 8.48% after the announced 75 bp margin
# reduction, $3.0bn 0% convertible notes, and finance leases treated as debt.
$termLoanRateAfterAmendment = [decimal]0.0848
$openingBlendedRate = ([decimal]600 * $termLoanRateAfterAmendment) / $openingDebt
$refinanceRate = $termLoanRateAfterAmendment
$interestRates = @(
    $openingBlendedRate, $openingBlendedRate, $openingBlendedRate,
    $openingBlendedRate, $openingBlendedRate,
    $refinanceRate, $refinanceRate, $refinanceRate, $refinanceRate, $refinanceRate
)

Write-Output "`nConstants:"
[pscustomobject]@{
    Treasury10YPct = $treasury10Y * 100
    ImpliedERPPct = $impliedERP * 100
    EquityHurdlePct = $r * 100
    SharesMillions = $shares
    ExcessAssets = $excessAssets
    OpeningDebt = $openingDebt
    InvestedCapital = $investedCapital
    LeveragePct = $L * 100
    OpeningNWC = $openingNWC
    OpeningNetPPE = $openingNetPPE
    OpeningOtherOperatingCapital = $openingOtherOperatingCapital
} | Format-List | Out-String | Write-Output

function D([double]$value) { return [decimal]$value }

function New-OutcomeInput {
    param(
        [string]$ID,
        [string]$Name,
        [decimal]$Probability,
        [decimal]$TerminalGrowth,
        [object[]]$Respiratory,
        [object[]]$Melanoma,
        [object[]]$AdditionalOncology,
        [object[]]$OtherRevenue,
        [object[]]$GrossMargin,
        [object[]]$OwnerCashMargin,
        [object[]]$DARatio,
        [object[]]$CapexRatio,
        [object[]]$WCRatio,
        [object[]]$TaxRate,
        [object[]]$ForeignTax,
        [object[]]$SBC,
        [object[]]$RAndDShare,
        [bool]$FadeExcessReturns
    )
    foreach ($array in @($Respiratory,$Melanoma,$AdditionalOncology,$OtherRevenue,$GrossMargin,$OwnerCashMargin,$DARatio,$CapexRatio,$WCRatio,$TaxRate,$ForeignTax,$SBC,$RAndDShare)) {
        if ($array.Count -ne 10) { throw "$ID input array does not contain ten periods." }
    }
    return [pscustomobject]@{
        ID=$ID; Name=$Name; Probability=$Probability; TerminalGrowth=$TerminalGrowth
        Respiratory=$Respiratory; Melanoma=$Melanoma; AdditionalOncology=$AdditionalOncology
        OtherRevenue=$OtherRevenue; GrossMargin=$GrossMargin; OwnerCashMargin=$OwnerCashMargin
        DARatio=$DARatio; CapexRatio=$CapexRatio; WCRatio=$WCRatio; TaxRate=$TaxRate
        ForeignTax=$ForeignTax; SBC=$SBC; RAndDShare=$RAndDShare
        FadeExcessReturns=$FadeExcessReturns
    }
}

$outcomes = @(
    (New-OutcomeInput -ID 'O1' -Name 'Oncology Platform' -Probability (D 0.34) -TerminalGrowth (D 0.03) `
        -Respiratory @(2850,3000,3120,3245,3300,3350,3400,3450,3480,3500) `
        -Melanoma @(100,500,1100,1600,1900,1900,1900,1900,1900,1900) `
        -AdditionalOncology @(0,0,150,500,900,1500,2000,2400,2750,3000) `
        -OtherRevenue @(150,200,230,255,300,350,400,450,520,600) `
        -GrossMargin @(0.65,0.67,0.69,0.70,0.72,0.73,0.74,0.75,0.76,0.76) `
        -OwnerCashMargin @(-0.56,-0.30,-0.10,0.05,0.12,0.16,0.20,0.22,0.24,0.25) `
        -DARatio @(0.0806451612903226,0.075,0.070,0.065,0.060,0.058,0.056,0.054,0.052,0.050) `
        -CapexRatio @(0.0645161290322581,0.070,0.075,0.075,0.070,0.072,0.074,0.076,0.078,0.080) `
        -WCRatio @(0.020,0.020,0.020,0.020,0.020,0.018,0.015,0.012,0.010,0.010) `
        -TaxRate @(0,0,0,0,0.05,0.10,0.15,0.18,0.20,0.20) `
        -ForeignTax @(25,25,25,25,0,0,0,0,0,0) `
        -SBC @(400,390,380,365,350,335,325,315,305,290) `
        -RAndDShare @(0.72,0.71,0.70,0.69,0.68,0.67,0.66,0.65,0.64,0.63) `
        -FadeExcessReturns $true),

    (New-OutcomeInput -ID 'O2' -Name 'Melanoma Franchise' -Probability (D 0.41) -TerminalGrowth (D 0.03) `
        -Respiratory @(2800,2900,3050,3150,3200,3300,3400,3500,3700,3800) `
        -Melanoma @(50,350,700,900,950,1000,1050,1100,1150,1200) `
        -AdditionalOncology @(0,0,0,0,0,0,0,0,0,0) `
        -OtherRevenue @(150,150,150,150,150,150,150,150,200,200) `
        -GrossMargin @(0.64,0.66,0.68,0.69,0.70,0.70,0.71,0.72,0.72,0.72) `
        -OwnerCashMargin @(-0.58,-0.38,-0.20,-0.05,0.05,0.08,0.10,0.12,0.13,0.14) `
        -DARatio @(0.0833333333333333,0.075,0.065,0.055,0.050,0.048,0.046,0.044,0.042,0.040) `
        -CapexRatio @(0.0666666666666667,0.060,0.055,0.050,0.050,0.050,0.050,0.050,0.050,0.050) `
        -WCRatio @(0.020,0.015,0.015,0.012,0.010,0.010,0.010,0.010,0.010,0.010) `
        -TaxRate @(0,0,0,0,0,0.05,0.10,0.15,0.18,0.20) `
        -ForeignTax @(25,25,25,25,20,0,0,0,0,0) `
        -SBC @(400,390,375,360,345,330,315,300,280,260) `
        -RAndDShare @(0.72,0.71,0.70,0.69,0.68,0.67,0.66,0.65,0.64,0.63) `
        -FadeExcessReturns $true),

    (New-OutcomeInput -ID 'O3' -Name 'Vaccine Pivot' -Probability (D 0.17) -TerminalGrowth (D 0.02) `
        -Respiratory @(2550,2700,2825,2925,2925,3000,3050,3075,3100,3100) `
        -Melanoma @(0,0,0,0,0,0,0,0,0,0) `
        -AdditionalOncology @(0,0,0,0,0,0,0,0,0,0) `
        -OtherRevenue @(150,150,175,175,175,200,200,200,200,200) `
        -GrossMargin @(0.63,0.64,0.65,0.66,0.67,0.67,0.68,0.68,0.68,0.68) `
        -OwnerCashMargin @(-0.60,-0.40,-0.25,-0.10,0.00,0.02,0.03,0.04,0.045,0.05) `
        -DARatio @(0.0925925925925926,0.080,0.070,0.060,0.050,0.048,0.046,0.044,0.042,0.040) `
        -CapexRatio @(0.0592592592592593,0.050,0.040,0.035,0.030,0.035,0.040,0.045,0.0575,0.0626) `
        -WCRatio @(0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010) `
        -TaxRate @(0,0,0,0,0,0,0,0.10,0.15,0.20) `
        -ForeignTax @(20,20,20,20,20,15,10,0,0,0) `
        -SBC @(380,360,340,320,300,280,265,250,235,220) `
        -RAndDShare @(0.70,0.68,0.66,0.64,0.62,0.61,0.60,0.59,0.58,0.57) `
        -FadeExcessReturns $false),

    (New-OutcomeInput -ID 'O4' -Name 'Funded Retrenchment' -Probability (D 0.06) -TerminalGrowth (D 0.01) `
        -Respiratory @(2200,2050,1950,1850,1800,1750,1700,1680,1680,1700) `
        -Melanoma @(0,0,0,0,0,0,0,0,0,0) `
        -AdditionalOncology @(0,0,0,0,0,0,0,0,0,0) `
        -OtherRevenue @(100,100,100,100,100,100,100,100,100,100) `
        -GrossMargin @(0.55,0.50,0.48,0.50,0.52,0.54,0.55,0.56,0.56,0.56) `
        -OwnerCashMargin @(-1.15,-0.90,-0.65,-0.40,-0.25,-0.18,-0.12,-0.08,-0.06,-0.05) `
        -DARatio @(0.108695652173913,0.100,0.090,0.080,0.070,0.060,0.050,0.045,0.042,0.040) `
        -CapexRatio @(0.0543478260869565,0.040,0.030,0.020,0.020,0.015,0.012,0.010,0.010,0.010) `
        -WCRatio @(-0.010,-0.010,-0.010,-0.005,0,0,0,0,0,0) `
        -TaxRate @(0,0,0,0,0,0,0,0,0,0) `
        -ForeignTax @(20,20,20,20,15,15,10,10,10,10) `
        -SBC @(420,400,370,340,310,280,250,225,200,180) `
        -RAndDShare @(0.72,0.71,0.70,0.68,0.66,0.64,0.62,0.60,0.58,0.56) `
        -FadeExcessReturns $false)
)

$probabilitySum = [decimal]0
foreach ($outcome in $outcomes) { $probabilitySum += $outcome.Probability }
if ($probabilitySum -ne [decimal]1.00 - [decimal]0.02) {
    throw "O1-O4 probabilities should sum to 0.98 before adding O5; found $probabilitySum."
}

function Get-BaseOperatingSchedule {
    param([pscustomobject]$Outcome)

    $rows = @()
    $openingDebtForPeriod = $openingDebt
    for ($i=0; $i -lt 10; $i++) {
        $revenue = [decimal]$Outcome.Respiratory[$i] + [decimal]$Outcome.Melanoma[$i] + [decimal]$Outcome.AdditionalOncology[$i] + [decimal]$Outcome.OtherRevenue[$i]
        $da = $revenue * [decimal]$Outcome.DARatio[$i]
        $capex = $revenue * [decimal]$Outcome.CapexRatio[$i]
        $wcInvestment = $revenue * [decimal]$Outcome.WCRatio[$i]
        $otherReinvestment = [decimal]0
        $ownerCashBeforeBorrowing = $revenue * [decimal]$Outcome.OwnerCashMargin[$i]
        $targetNI = $ownerCashBeforeBorrowing - $da + $capex + $wcInvestment + $otherReinvestment
        $interest = $openingDebtForPeriod * [decimal]$interestRates[$i]
        $taxRate = [decimal]$Outcome.TaxRate[$i]
        if ($targetNI -gt 0 -and $taxRate -gt 0) {
            $pretax = $targetNI / ([decimal]1 - $taxRate)
            $tax = $pretax - $targetNI
        } else {
            $tax = [decimal]$Outcome.ForeignTax[$i]
            $pretax = $targetNI + $tax
        }
        $ebit = $pretax + $interest
        $grossProfit = $revenue * [decimal]$Outcome.GrossMargin[$i]
        $costOfSales = $revenue - $grossProfit
        $operatingExpense = $grossProfit - $ebit
        $rAndD = $operatingExpense * [decimal]$Outcome.RAndDShare[$i]
        $sgAndA = $operatingExpense - $rAndD
        if ([decimal]$Outcome.SBC[$i] -gt $operatingExpense) { throw "SBC exceeds operating expense for $($Outcome.ID) period $($i+1)." }
        $netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        $netBorrowing = $L * $netInvestment
        $closingDebt = $openingDebtForPeriod + $netBorrowing
        $rows += [pscustomobject]@{
            ID=$Outcome.ID; Period=$i+1; EndDate=$valuationDate.AddYears($i+1).ToString('yyyy-MM-dd')
            Respiratory=[decimal]$Outcome.Respiratory[$i]; Melanoma=[decimal]$Outcome.Melanoma[$i]
            AdditionalOncology=[decimal]$Outcome.AdditionalOncology[$i]; OtherRevenue=[decimal]$Outcome.OtherRevenue[$i]
            Revenue=$revenue; GrossMargin=[decimal]$Outcome.GrossMargin[$i]; CostOfSales=$costOfSales; GrossProfit=$grossProfit
            RAndD=$rAndD; SGAndA=$sgAndA; SBC=[decimal]$Outcome.SBC[$i]; EBIT=$ebit
            OpeningDebt=$openingDebtForPeriod; InterestRate=[decimal]$interestRates[$i]; Interest=$interest
            PreTax=$pretax; TaxRate=$taxRate; Tax=$tax; NetIncome=$targetNI
            DA=$da; Capex=$capex; WCInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; ClosingDebt=$closingDebt
            OwnerCashBeforeBorrowing=$ownerCashBeforeBorrowing; FCFE=$ownerCashBeforeBorrowing+$netBorrowing
            OperatingMargin=$ebit/$revenue
        }
        $openingDebtForPeriod = $closingDebt
    }
    return $rows
}

function Get-DiscountFactor {
    param([decimal]$Rate,[int]$Period)
    $factor = [decimal]1
    for ($i=1; $i -le $Period; $i++) { $factor = $factor * ([decimal]1 + $Rate) }
    return $factor
}

function Get-TerminalAtYear10 {
    param(
        [object[]]$Schedule,
        [pscustomobject]$Outcome,
        [decimal]$Rate,
        [decimal]$BorrowingShare
    )
    $y10 = $Schedule[9]
    $g = [decimal]$Outcome.TerminalGrowth
    $nopat10 = if ($y10.EBIT -gt 0) { $y10.EBIT * ([decimal]1 - $y10.TaxRate) } else { $y10.EBIT }
    $actualNetInvestment10 = $y10.Capex - $y10.DA + $y10.WCInvestment + $y10.OtherReinvestment
    $reinvestmentRate = if ($nopat10 -ne 0) { $actualNetInvestment10 / $nopat10 } else { $null }
    $impliedRONIC = if ($null -ne $reinvestmentRate -and $reinvestmentRate -ne 0) { $g / $reinvestmentRate } else { $null }
    $balanceSheetRONIC = if ($actualNetInvestment10 -ne 0) { ($nopat10 * $g) / $actualNetInvestment10 } else { $null }

    # Unfaded sensitivity: period-10 operating/reinvestment ratios persist forever.
    $simpleYear11NI = $y10.NetIncome * ([decimal]1 + $g)
    $simpleYear11Investment = $actualNetInvestment10 * ([decimal]1 + $g)
    $simpleYear11Borrowing = $BorrowingShare * $simpleYear11Investment
    $simpleYear11FCFE = $simpleYear11NI - $simpleYear11Investment + $simpleYear11Borrowing
    $unfadedTV10 = $simpleYear11FCFE / ($Rate - $g)

    if (-not $Outcome.FadeExcessReturns -or $null -eq $impliedRONIC -or $impliedRONIC -le $Rate) {
        return [pscustomobject]@{
            TerminalPVAt10=$unfadedTV10; UnfadedTVAt10=$unfadedTV10; NOPAT10=$nopat10
            ActualNetInvestment10=$actualNetInvestment10; ReinvestmentRate=$reinvestmentRate
            ImpliedRONIC=$impliedRONIC; BalanceSheetRONIC=$balanceSheetRONIC
            StableNetInvestmentRatio=$actualNetInvestment10/$y10.Revenue; RunoffYears=0
            StableFCFE=$simpleYear11FCFE; StableRevenue=$y10.Revenue*([decimal]1+$g)
        }
    }

    # O1/O2: patent/regulatory excess returns extend beyond period 10, but issued
    # rights do not justify a perpetual excess return. Fade the net-investment
    # ratio over five years (through 2041) until RONIC equals r, then capitalize.
    $actualNetInvestmentRatio = $actualNetInvestment10 / $y10.Revenue
    $stableNetInvestment10Equivalent = ($nopat10 * $g) / $Rate
    $stableNetInvestmentRatio = $stableNetInvestment10Equivalent / $y10.Revenue
    $revenue = $y10.Revenue
    $debt = $y10.ClosingDebt
    $terminalPVAt10 = [decimal]0
    $lastFCFE = [decimal]0
    $lastRevenue = [decimal]0
    for ($j=1; $j -le 5; $j++) {
        $revenue = $revenue * ([decimal]1 + $g)
        $mix = [decimal]$j / [decimal]5
        $netInvestmentRatio = $actualNetInvestmentRatio + ($stableNetInvestmentRatio - $actualNetInvestmentRatio) * $mix
        $netInvestment = $revenue * $netInvestmentRatio
        $netBorrowing = $BorrowingShare * $netInvestment
        $ebit = $revenue * $y10.OperatingMargin
        $interest = $debt * $refinanceRate
        $pretax = $ebit - $interest
        $tax = if ($pretax -gt 0) { $pretax * $y10.TaxRate } else { [decimal]0 }
        $ni = $pretax - $tax
        $fcfe = $ni - $netInvestment + $netBorrowing
        $factor = Get-DiscountFactor -Rate $Rate -Period $j
        $terminalPVAt10 += $fcfe / $factor
        $debt += $netBorrowing
        $lastFCFE = $fcfe
        $lastRevenue = $revenue
    }
    $year16Revenue = $lastRevenue * ([decimal]1 + $g)
    $year16NetInvestment = $year16Revenue * $stableNetInvestmentRatio
    $year16Borrowing = $BorrowingShare * $year16NetInvestment
    $year16EBIT = $year16Revenue * $y10.OperatingMargin
    $year16Interest = $debt * $refinanceRate
    $year16Pretax = $year16EBIT - $year16Interest
    $year16Tax = if ($year16Pretax -gt 0) { $year16Pretax * $y10.TaxRate } else { [decimal]0 }
    $year16NI = $year16Pretax - $year16Tax
    $year16FCFE = $year16NI - $year16NetInvestment + $year16Borrowing
    $tvAt15 = $year16FCFE / ($Rate - $g)
    $terminalPVAt10 += $tvAt15 / (Get-DiscountFactor -Rate $Rate -Period 5)
    return [pscustomobject]@{
        TerminalPVAt10=$terminalPVAt10; UnfadedTVAt10=$unfadedTV10; NOPAT10=$nopat10
        ActualNetInvestment10=$actualNetInvestment10; ReinvestmentRate=$reinvestmentRate
        ImpliedRONIC=$impliedRONIC; BalanceSheetRONIC=$balanceSheetRONIC
        StableNetInvestmentRatio=$stableNetInvestmentRatio; RunoffYears=5
        StableFCFE=$year16FCFE; StableRevenue=$year16Revenue
    }
}

function Evaluate-Schedule {
    param(
        [object[]]$BaseSchedule,
        [pscustomobject]$Outcome,
        [decimal]$Rate,
        [decimal]$BorrowingShare
    )
    $rows = @()
    $debt = $openingDebt
    $nwc = $openingNWC
    $netPPE = $openingNetPPE
    $otherCapital = $openingOtherOperatingCapital
    $pvExplicit = [decimal]0
    for ($i=0; $i -lt 10; $i++) {
        $base = $BaseSchedule[$i]
        $interest = $debt * [decimal]$interestRates[$i]
        $pretax = $base.EBIT - $interest
        if ($pretax -gt 0 -and $base.TaxRate -gt 0) {
            $tax = $pretax * $base.TaxRate
        } else {
            $tax = [decimal]$Outcome.ForeignTax[$i]
        }
        $ni = $pretax - $tax
        $netInvestment = $base.Capex - $base.DA + $base.WCInvestment + $base.OtherReinvestment
        $netBorrowing = $BorrowingShare * $netInvestment
        $ownerCashBeforeBorrowing = $ni + $base.DA - $base.Capex - $base.WCInvestment - $base.OtherReinvestment
        $fcfe = $ownerCashBeforeBorrowing + $netBorrowing
        $discountFactor = Get-DiscountFactor -Rate $Rate -Period ($i+1)
        $pv = $fcfe / $discountFactor
        $pvExplicit += $pv
        $closingDebt = $debt + $netBorrowing
        $closingNWC = $nwc + $base.WCInvestment
        $closingNetPPE = $netPPE + $base.Capex - $base.DA
        $closingOtherCapital = $otherCapital + $base.OtherReinvestment
        $closingInvestedCapital = $minimumOperatingCash + $closingNWC + $closingNetPPE + $closingOtherCapital
        $rows += [pscustomobject]@{
            ID=$Outcome.ID; Period=$i+1; EndDate=$base.EndDate
            Respiratory=$base.Respiratory; Melanoma=$base.Melanoma; AdditionalOncology=$base.AdditionalOncology
            OtherRevenue=$base.OtherRevenue; Revenue=$base.Revenue; GrossMargin=$base.GrossMargin
            CostOfSales=$base.CostOfSales; GrossProfit=$base.GrossProfit; RAndD=$base.RAndD; SGAndA=$base.SGAndA
            SBC=$base.SBC; EBIT=$base.EBIT; OpeningDebt=$debt; InterestRate=[decimal]$interestRates[$i]
            Interest=$interest; PreTax=$pretax; TaxRate=$base.TaxRate; Tax=$tax; NetIncome=$ni
            DA=$base.DA; Capex=$base.Capex; WCInvestment=$base.WCInvestment; OtherReinvestment=$base.OtherReinvestment
            NetInvestment=$netInvestment; OwnerCashBeforeBorrowing=$ownerCashBeforeBorrowing
            NetBorrowing=$netBorrowing; FCFE=$fcfe; DiscountFactor=$discountFactor; PV=$pv
            ClosingDebt=$closingDebt; ClosingNWC=$closingNWC; ClosingNetPPE=$closingNetPPE
            ClosingOtherCapital=$closingOtherCapital; ClosingOperatingCash=$minimumOperatingCash
            ClosingInvestedCapital=$closingInvestedCapital; OwnerDistributionOrFunding=$fcfe
            OperatingMargin=$base.OperatingMargin
        }
        $debt = $closingDebt
        $nwc = $closingNWC
        $netPPE = $closingNetPPE
        $otherCapital = $closingOtherCapital
    }
    $terminal = Get-TerminalAtYear10 -Schedule $rows -Outcome $Outcome -Rate $Rate -BorrowingShare $BorrowingShare
    $terminalPVAtDate = $terminal.TerminalPVAt10 / (Get-DiscountFactor -Rate $Rate -Period 10)
    $unfadedTerminalPVAtDate = $terminal.UnfadedTVAt10 / (Get-DiscountFactor -Rate $Rate -Period 10)
    $equityValue = $pvExplicit + $terminalPVAtDate + $excessAssets
    $unfadedEquityValue = $pvExplicit + $unfadedTerminalPVAtDate + $excessAssets
    $perShareUnfloored = $equityValue / $shares
    $perShare = if ($perShareUnfloored -lt 0) { [decimal]0 } else { $perShareUnfloored }
    return [pscustomobject]@{
        Rows=$rows; Terminal=$terminal; PVExplicit=$pvExplicit; TerminalPV=$terminalPVAtDate
        EquityValue=$equityValue; PerShareUnfloored=$perShareUnfloored; PerShare=$perShare
        UnfadedPerShare=$unfadedEquityValue/$shares
    }
}

function Evaluate-PreFadeHold {
    param(
        [object[]]$BaseSchedule,
        [pscustomobject]$Outcome,
        [decimal]$Rate,
        [decimal]$BorrowingShare
    )
    # Periods 1-5 are unchanged. In periods 6-10, hold the period-5 EBIT,
    # D&A, capex and working-capital ratios against each period's revenue.
    $synthetic = @()
    $year5 = $BaseSchedule[4]
    $year5EBITRatio = $year5.EBIT / $year5.Revenue
    $year5DARatio = $year5.DA / $year5.Revenue
    $year5CapexRatio = $year5.Capex / $year5.Revenue
    $year5WCRatio = $year5.WCInvestment / $year5.Revenue
    for ($i=0; $i -lt 10; $i++) {
        if ($i -lt 5) {
            $synthetic += $BaseSchedule[$i]
        } else {
            $b = $BaseSchedule[$i]
            $synthetic += [pscustomobject]@{
                ID=$b.ID; Period=$b.Period; EndDate=$b.EndDate; Respiratory=$b.Respiratory; Melanoma=$b.Melanoma
                AdditionalOncology=$b.AdditionalOncology; OtherRevenue=$b.OtherRevenue; Revenue=$b.Revenue
                GrossMargin=$b.GrossMargin; CostOfSales=$b.CostOfSales; GrossProfit=$b.GrossProfit
                RAndD=$b.RAndD; SGAndA=$b.SGAndA; SBC=$b.SBC; EBIT=$b.Revenue*$year5EBITRatio
                TaxRate=$year5.TaxRate; DA=$b.Revenue*$year5DARatio; Capex=$b.Revenue*$year5CapexRatio
                WCInvestment=$b.Revenue*$year5WCRatio; OtherReinvestment=[decimal]0
                OperatingMargin=$year5EBITRatio
            }
        }
    }
    # Force a simple Gordon terminal for this sensitivity.
    $holdOutcome = $Outcome.PSObject.Copy()
    $holdOutcome.FadeExcessReturns = $false
    return Evaluate-Schedule -BaseSchedule $synthetic -Outcome $holdOutcome -Rate $Rate -BorrowingShare $BorrowingShare
}

$results = @{}
foreach ($outcome in $outcomes) {
    $base = Get-BaseOperatingSchedule -Outcome $outcome
    $evaluation = Evaluate-Schedule -BaseSchedule $base -Outcome $outcome -Rate $r -BorrowingShare $L
    $zeroBorrowing = Evaluate-Schedule -BaseSchedule $base -Outcome $outcome -Rate $r -BorrowingShare ([decimal]0)
    $lowerRate = Evaluate-Schedule -BaseSchedule $base -Outcome $outcome -Rate ($r-[decimal]0.01) -BorrowingShare $L
    $higherRate = Evaluate-Schedule -BaseSchedule $base -Outcome $outcome -Rate ($r+[decimal]0.01) -BorrowingShare $L
    $preFadeHold = Evaluate-PreFadeHold -BaseSchedule $base -Outcome $outcome -Rate $r -BorrowingShare $L
    $results[$outcome.ID] = [pscustomobject]@{
        Input=$outcome; BaseOperating=$base; Evaluation=$evaluation; ZeroBorrowing=$zeroBorrowing
        LowerRate=$lowerRate; HigherRate=$higherRate; PreFadeHold=$preFadeHold
    }
}

# O5 is a restructuring mechanism: pre-event owner flows plus zero common recovery.
$o5Probability = [decimal]0.02
$o5Flows = @(
    [pscustomobject]@{ Period=1; EndDate='2027-11-15'; Revenue=[decimal]2000; NetIncome=[decimal]-2700; DA=[decimal]250; Capex=[decimal]100; WCInvestment=[decimal]-50; OwnerCashBeforeBorrowing=[decimal]-2500; NetBorrowing=[decimal]900 },
    [pscustomobject]@{ Period=2; EndDate='2028-11-15'; Revenue=[decimal]1700; NetIncome=[decimal]-2550; DA=[decimal]220; Capex=[decimal]70; WCInvestment=[decimal]-100; OwnerCashBeforeBorrowing=[decimal]-2300; NetBorrowing=[decimal]0 },
    [pscustomobject]@{ Period=3; EndDate='2029-11-15'; Revenue=[decimal]1200; NetIncome=[decimal]-1950; DA=[decimal]180; Capex=[decimal]40; WCInvestment=[decimal]-10; OwnerCashBeforeBorrowing=[decimal]-1800; NetBorrowing=[decimal]0 }
)
$o5PV = [decimal]0
$o5ZeroBorrowPV = [decimal]0
foreach ($flow in $o5Flows) {
    $factor = Get-DiscountFactor -Rate $r -Period $flow.Period
    $flow | Add-Member -NotePropertyName FCFE -NotePropertyValue ($flow.OwnerCashBeforeBorrowing+$flow.NetBorrowing)
    $flow | Add-Member -NotePropertyName PV -NotePropertyValue ($flow.FCFE/$factor)
    $o5PV += $flow.PV
    $o5ZeroBorrowPV += $flow.OwnerCashBeforeBorrowing/$factor
}
$o5Recovery = [decimal]0
$o5EquityValue = $excessAssets + $o5PV + $o5Recovery
$o5ZeroBorrowEquityValue = $excessAssets + $o5ZeroBorrowPV + $o5Recovery
$o5UnflooredPerShare = $o5EquityValue/$shares
$o5PerShare = if ($o5UnflooredPerShare -lt 0) { [decimal]0 } else { $o5UnflooredPerShare }
$o5ZeroBorrowPerShare = if (($o5ZeroBorrowEquityValue/$shares) -lt 0) { [decimal]0 } else { $o5ZeroBorrowEquityValue/$shares }
function Get-O5AtRate {
    param([decimal]$Rate)
    $pv = [decimal]0
    foreach ($flow in $o5Flows) {
        $pv += $flow.FCFE / (Get-DiscountFactor -Rate $Rate -Period $flow.Period)
    }
    $equity = $excessAssets + $pv + $o5Recovery
    $unfloored = $equity / $shares
    return [pscustomobject]@{Equity=$equity;Unfloored=$unfloored;Floored=if($unfloored -lt 0){[decimal]0}else{$unfloored}}
}
$o5LowerRate = Get-O5AtRate -Rate ($r-[decimal]0.01)
$o5HigherRate = Get-O5AtRate -Rate ($r+[decimal]0.01)

Write-Output "`nPeriod 1 comparison inputs:"
$q3RevenueAnnualized = [decimal]1313 * [decimal]4
$q3NormalizedNetMargin = ([decimal]162 + [decimal]6) / [decimal]1313
$q3CapexAnnualized = ([decimal]146 - [decimal]99) * [decimal]4
$q3DAAnnualized = ([decimal]190 - [decimal]122) * [decimal]4
$q3TaxAnnualized = [decimal]9 * [decimal]4
$guidanceMidRevenue = [decimal]1944 * ([decimal]1 + ([decimal]0.15+[decimal]0.25)/[decimal]2)
[pscustomobject]@{
    GuidanceMidRevenue=$guidanceMidRevenue; Q3RevenueAnnualized=$q3RevenueAnnualized
    Q3NormalizedNetMarginPct=$q3NormalizedNetMargin*100; Q3CapexAnnualized=$q3CapexAnnualized
    Q3DAAnnualized=$q3DAAnnualized; Q3TaxAnnualized=$q3TaxAnnualized
} | Format-List | Out-String | Write-Output

# Period 1 is November 16, 2026-November 15, 2027. Allocate the outcome total
# using the current guided season: half of guided Q4 2026 remains after the
# valuation date; 2027 uses the 2026 H1/Q3/Q4 seasonality only as a timing key.
$q4GuidanceMidRevenue = $guidanceMidRevenue - [decimal]1847
$remainingQ42026 = $q4GuidanceMidRevenue * ([decimal]46/[decimal]92)
$h1SeasonWeight = ([decimal]1847-[decimal]1313) / $guidanceMidRevenue
$q3SeasonWeight = [decimal]1313 / $guidanceMidRevenue
$earlyQ4SeasonWeight = ($q4GuidanceMidRevenue * ([decimal]46/[decimal]92)) / $guidanceMidRevenue
$covered2027Weight = $h1SeasonWeight + $q3SeasonWeight + $earlyQ4SeasonWeight
Write-Output "`nPeriod 1 revenue construction:"
foreach ($outcome in $outcomes) {
    $period1Revenue = $results[$outcome.ID].Evaluation.Rows[0].Revenue
    $impliedFY2027Revenue = ($period1Revenue - $remainingQ42026) / $covered2027Weight
    [pscustomobject]@{
        ID=$outcome.ID
        RemainingQ42026=$remainingQ42026
        H12027=$impliedFY2027Revenue*$h1SeasonWeight
        Q32027=$impliedFY2027Revenue*$q3SeasonWeight
        Oct1ToNov15_2027=$impliedFY2027Revenue*$earlyQ4SeasonWeight
        Period1Revenue=$period1Revenue
        ImpliedFY2027Revenue=$impliedFY2027Revenue
    } | Format-Table -AutoSize | Out-String | Write-Output
}

foreach ($outcome in $outcomes) {
    $result = $results[$outcome.ID]
    Write-Output "`n========== $($outcome.ID) $($outcome.Name) =========="
    Write-Output "Revenue by driver:"
    $result.Evaluation.Rows | Select-Object Period,EndDate,Respiratory,Melanoma,AdditionalOncology,OtherRevenue,Revenue |
        Format-Table -AutoSize | Out-String | Write-Output
    Write-Output "Income statement:"
    $result.Evaluation.Rows | Select-Object Period,Revenue,CostOfSales,GrossProfit,RAndD,SGAndA,SBC,EBIT,Interest,Tax,NetIncome |
        Format-Table -AutoSize | Out-String | Write-Output
    Write-Output "Owner cash bridge and discounting:"
    $result.Evaluation.Rows | Select-Object Period,NetIncome,DA,Capex,WCInvestment,OtherReinvestment,OwnerCashBeforeBorrowing,NetBorrowing,FCFE,DiscountFactor,PV |
        Format-Table -AutoSize | Out-String | Write-Output
    Write-Output "Operating balance sheet:"
    $result.Evaluation.Rows | Select-Object Period,ClosingOperatingCash,ClosingNWC,ClosingNetPPE,ClosingOtherCapital,ClosingInvestedCapital,ClosingDebt,OwnerDistributionOrFunding |
        Format-Table -AutoSize | Out-String | Write-Output
    Write-Output "Terminal and valuation:"
    [pscustomobject]@{
        PVExplicit=$result.Evaluation.PVExplicit; TerminalPV=$result.Evaluation.TerminalPV
        ExcessAssets=$excessAssets; EquityValue=$result.Evaluation.EquityValue
        PerShareUnfloored=$result.Evaluation.PerShareUnfloored; PerShare=$result.Evaluation.PerShare
        PerShareNoNetBorrowing=$result.ZeroBorrowing.PerShare
        PerShareAtRateMinus100bp=$result.LowerRate.PerShare
        PerShareAtRatePlus100bp=$result.HigherRate.PerShare
        PerShareYear5RatiosHeld=$result.PreFadeHold.PerShare
        PerShareUnfadedYear10TerminalRatios=$result.Evaluation.UnfadedPerShare
        NOPAT10=$result.Evaluation.Terminal.NOPAT10
        NetInvestment10=$result.Evaluation.Terminal.ActualNetInvestment10
        ReinvestmentRatePct=if ($null -eq $result.Evaluation.Terminal.ReinvestmentRate) {$null} else {$result.Evaluation.Terminal.ReinvestmentRate*100}
        ImpliedRONICPct=if ($null -eq $result.Evaluation.Terminal.ImpliedRONIC) {$null} else {$result.Evaluation.Terminal.ImpliedRONIC*100}
        BalanceSheetRONICPct=if ($null -eq $result.Evaluation.Terminal.BalanceSheetRONIC) {$null} else {$result.Evaluation.Terminal.BalanceSheetRONIC*100}
        StableNetInvestmentRatioPct=$result.Evaluation.Terminal.StableNetInvestmentRatio*100
        RunoffYears=$result.Evaluation.Terminal.RunoffYears
    } | Format-List | Out-String | Write-Output
}

Write-Output "`n========== O5 Capital Restructuring =========="
$o5Flows | Format-Table -AutoSize | Out-String | Write-Output
[pscustomobject]@{
    ExcessAssets=$excessAssets; PVPreEventOwnerFlows=$o5PV; CommonRecovery=$o5Recovery
    EquityValueUnfloored=$o5EquityValue; PerShareUnfloored=$o5UnflooredPerShare
    PerShareFloored=$o5PerShare; PerShareNoNetBorrowing=$o5ZeroBorrowPerShare
    PerShareAtRateMinus100bp=$o5LowerRate.Floored; UnflooredAtRateMinus100bp=$o5LowerRate.Unfloored
    PerShareAtRatePlus100bp=$o5HigherRate.Floored; UnflooredAtRatePlus100bp=$o5HigherRate.Unfloored
} | Format-List | Out-String | Write-Output

Write-Output "`nOutcome values and weighted value:"
$weightedValue = [decimal]0
foreach ($outcome in $outcomes) {
    $value = $results[$outcome.ID].Evaluation.PerShare
    $weighted = $outcome.Probability * $value
    $weightedValue += $weighted
    [pscustomobject]@{ID=$outcome.ID;Name=$outcome.Name;Probability=$outcome.Probability;PerShare=$value;WeightedPerShare=$weighted} |
        Format-Table -AutoSize | Out-String | Write-Output
}
$o5Weighted = $o5Probability * $o5PerShare
$weightedValue += $o5Weighted
[pscustomobject]@{ID='O5';Name='Capital Restructuring';Probability=$o5Probability;PerShare=$o5PerShare;WeightedPerShare=$o5Weighted} |
    Format-Table -AutoSize | Out-String | Write-Output
[pscustomobject]@{ProbabilitySum=$probabilitySum+$o5Probability;ScenarioWeightedPerShare=$weightedValue} |
    Format-List | Out-String | Write-Output
