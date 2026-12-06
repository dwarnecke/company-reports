# Berkshire Hathaway model-stage DCF calculations
# Units are USD millions except per-share amounts, ratios and share counts.
# Valuation date: 2026-11-14.
# Rate sources:
# - U.S. Treasury, Daily Treasury Par Yield Curve Rates, 2026-11-13: 10-year = 5.15%.
# - Aswath Damodaran, Implied ERP on 2026-11-01, trailing 12-month adjusted payout = 4.41%.

$ErrorActionPreference = 'Stop'

# Required decimal-arithmetic sanity check and hurdle-rate calculation.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic sanity check failed.' }
$treasury10y = [decimal]5.15 / [decimal]100
$impliedErp = [decimal]4.41 / [decimal]100
$r = $treasury10y + $impliedErp

"Known decimal test: 2 + 3 = $known"
"Treasury 10-year decimal: $treasury10y"
"Implied ERP decimal: $impliedErp"
"Common equity hurdle r: $r"

function Fade-Value {
    param(
        [decimal]$Year1,
        [decimal]$Year5,
        [decimal]$Year10,
        [int]$Year,
        [bool]$NoFade
    )
    if ($Year -le 5) {
        return $Year1 + ($Year5 - $Year1) * [decimal]($Year - 1) / [decimal]4
    }
    if ($NoFade) { return $Year5 }
    return $Year5 + ($Year10 - $Year5) * [decimal]($Year - 5) / [decimal]5
}

function New-GrowthPath {
    param([decimal]$Year2, [decimal]$Year10)
    $values = @([decimal]0)
    foreach ($year in 2..10) {
        $values += $Year2 + ($Year10 - $Year2) * [decimal]($year - 2) / [decimal]8
    }
    return ,$values
}

function New-Margins {
    param(
        [decimal[]]$Insurance,
        [decimal[]]$BNSF,
        [decimal[]]$BHE,
        [decimal[]]$Manufacturing,
        [decimal[]]$Service,
        [decimal[]]$McLane,
        [decimal[]]$Pilot
    )
    return [ordered]@{
        Insurance=$Insurance; BNSF=$BNSF; BHE=$BHE; Manufacturing=$Manufacturing
        Service=$Service; McLane=$McLane; Pilot=$Pilot
    }
}

$segments = @('Insurance','BNSF','BHE','Manufacturing','Service','McLane','Pilot')

# Latest-quarter annualized reportable-segment revenue, excluding the income of
# the separately valued investment portfolio. Q3 2026 Form 10-Q, Note 24.
$runRateRevenue = [ordered]@{
    Insurance=[decimal]89740
    BNSF=[decimal]27668
    BHE=[decimal]31080
    Manufacturing=[decimal]96004
    Service=[decimal]47916
    McLane=[decimal]49308
    Pilot=[decimal]64580
}
$runRateTotalRevenue = [decimal]406296
$runRateEBIT = [decimal]45964 # Adds back Pilot's $116m Q3 disposition loss, annualized.
$runRateCapex = [decimal]22024
$runRateDA = [decimal]14308
$runRateTax = [decimal]6146 # Approximate 22% tax effect on the disposition-loss addback.

# September 30, 2026 opening operating balance sheet.
# Common equity = $763,628 total equity - $2,260 NCI = $761,368.
# Financing debt excludes $18,181 of BHFC asset-linked funding.
$commonEquity = [decimal]761368
$reportedDebt = [decimal]130783
$bhfcOperatingFunding0 = [decimal]18181
$financingDebt0 = $reportedDebt - $bhfcOperatingFunding0
$excessAssets = [decimal]695527
$investedCapital0 = $commonEquity + $financingDebt0 - $excessAssets
$L = $financingDebt0 / $investedCapital0
$fixedAssets0 = [decimal]39534 + [decimal]187746 + [decimal]19063
$manufacturedLoans0 = [decimal]30700
$otherOperatingCapital0 = $investedCapital0 - $fixedAssets0 - $manufacturedLoans0 + $bhfcOperatingFunding0
$sharesBEquivalent = [decimal]2124519594
$nciRate = [decimal]0.004
$ordinaryTaxRate = [decimal]0.22
$startNopatProxy = $runRateEBIT * ([decimal]1 - $ordinaryTaxRate) + [decimal]2500
$startOperatingReturnProxy = $startNopatProxy / $investedCapital0

# Financing-rate path: opening embedded cost rises toward the rates on recent
# BNSF/BHE issues as maturities refinance. Interest is charged on opening debt.
$interestRates = @(
    [decimal]0.042,[decimal]0.044,[decimal]0.046,[decimal]0.048,[decimal]0.050,
    [decimal]0.050,[decimal]0.050,[decimal]0.050,[decimal]0.050,[decimal]0.050
)

$outcomes = @(
    [pscustomobject]@{
        ID='W1'; Name='Deployment engine'; Probability=[decimal]0.25; TerminalG=[decimal]0.035
        P1Revenue=[ordered]@{Insurance=[decimal]92500;BNSF=[decimal]28500;BHE=[decimal]32000;Manufacturing=[decimal]101000;Service=[decimal]49500;McLane=[decimal]50000;Pilot=[decimal]63000}
        Growth=[ordered]@{
            Insurance=(New-GrowthPath .045 .035); BNSF=(New-GrowthPath .045 .035); BHE=(New-GrowthPath .060 .035)
            Manufacturing=(New-GrowthPath .070 .035); Service=(New-GrowthPath .060 .035); McLane=(New-GrowthPath .025 .035); Pilot=(New-GrowthPath .030 .035)
        }
        Margins=(New-Margins @(.090,.085,.080) @(.365,.365,.360) @(.225,.220,.205) @(.180,.185,.180) @(.100,.105,.100) @(.014,.015,.015) @(.012,.013,.012))
        Capex=@([decimal]0.060,[decimal]0.063,[decimal]0.060); DA=@([decimal]0.0365,[decimal]0.036,[decimal]0.036)
        WC=@([decimal]-0.05,[decimal]-0.05,[decimal]-0.05); LoanGrowth=@([decimal]0.060,[decimal]0.050,[decimal]0.035)
        TaxCredit=@([decimal]2500,[decimal]1500,[decimal]0)
        Special=@([decimal]-1900,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
        TerminalSpecial=[decimal]0
    },
    [pscustomobject]@{
        ID='W2'; Name='Disciplined continuity'; Probability=[decimal]0.50; TerminalG=[decimal]0.030
        P1Revenue=[ordered]@{Insurance=[decimal]91000;BNSF=[decimal]28000;BHE=[decimal]31800;Manufacturing=[decimal]99000;Service=[decimal]48800;McLane=[decimal]49300;Pilot=[decimal]61000}
        Growth=[ordered]@{
            Insurance=(New-GrowthPath .030 .030); BNSF=(New-GrowthPath .038 .030); BHE=(New-GrowthPath .045 .030)
            Manufacturing=(New-GrowthPath .042 .030); Service=(New-GrowthPath .040 .030); McLane=(New-GrowthPath .020 .030); Pilot=(New-GrowthPath .025 .030)
        }
        Margins=(New-Margins @(.075,.070,.065) @(.355,.350,.345) @(.215,.205,.190) @(.170,.170,.165) @(.095,.095,.090) @(.013,.013,.013) @(.010,.010,.010))
        Capex=@([decimal]0.0575,[decimal]0.060,[decimal]0.058); DA=@([decimal]0.0365,[decimal]0.0355,[decimal]0.035)
        WC=@([decimal]0,[decimal]0,[decimal]0); LoanGrowth=@([decimal]0.040,[decimal]0.035,[decimal]0.030)
        TaxCredit=@([decimal]2500,[decimal]1200,[decimal]0)
        Special=@([decimal]-1900,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
        TerminalSpecial=[decimal]0
    },
    [pscustomobject]@{
        ID='W3'; Name='Capital drag'; Probability=[decimal]0.18; TerminalG=[decimal]0.020
        P1Revenue=[ordered]@{Insurance=[decimal]89000;BNSF=[decimal]27000;BHE=[decimal]31300;Manufacturing=[decimal]95000;Service=[decimal]47500;McLane=[decimal]48000;Pilot=[decimal]60000}
        Growth=[ordered]@{
            Insurance=(New-GrowthPath .015 .020); BNSF=(New-GrowthPath .025 .020); BHE=(New-GrowthPath .030 .020)
            Manufacturing=(New-GrowthPath .015 .020); Service=(New-GrowthPath .020 .020); McLane=(New-GrowthPath .010 .020); Pilot=(New-GrowthPath .015 .020)
        }
        Margins=(New-Margins @(.040,.030,.030) @(.330,.320,.310) @(.180,.160,.150) @(.140,.140,.140) @(.085,.080,.080) @(.012,.011,.011) @(.007,.006,.006))
        Capex=@([decimal]0.053,[decimal]0.052,[decimal]0.050); DA=@([decimal]0.037,[decimal]0.034,[decimal]0.033)
        WC=@([decimal]0.05,[decimal]0.05,[decimal]0.05); LoanGrowth=@([decimal]0.010,[decimal]0.010,[decimal]0.020)
        TaxCredit=@([decimal]2000,[decimal]800,[decimal]0)
        Special=@([decimal]-1900,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
        TerminalSpecial=[decimal]0
    },
    [pscustomobject]@{
        ID='W4'; Name='Liability fracture'; Probability=[decimal]0.07; TerminalG=[decimal]0.015
        P1Revenue=[ordered]@{Insurance=[decimal]87000;BNSF=[decimal]27000;BHE=[decimal]30000;Manufacturing=[decimal]94000;Service=[decimal]47000;McLane=[decimal]48000;Pilot=[decimal]60000}
        Growth=[ordered]@{
            Insurance=@([decimal]0,[decimal]-0.02,[decimal]0,[decimal]0.01,[decimal]0.02,[decimal]0.02,[decimal]0.018,[decimal]0.016,[decimal]0.015,[decimal]0.015)
            BNSF=(New-GrowthPath .010 .015); BHE=@([decimal]0,[decimal]-0.02,[decimal]0,[decimal]0.01,[decimal]0.02,[decimal]0.02,[decimal]0.018,[decimal]0.016,[decimal]0.015,[decimal]0.015)
            Manufacturing=(New-GrowthPath .005 .015); Service=(New-GrowthPath .010 .015); McLane=(New-GrowthPath .005 .015); Pilot=(New-GrowthPath .005 .015)
        }
        Margins=(New-Margins @(-.100,-.020,.010) @(.320,.300,.300) @(.080,.100,.120) @(.130,.120,.130) @(.080,.075,.075) @(.010,.009,.010) @(.005,.004,.005))
        Capex=@([decimal]0.060,[decimal]0.055,[decimal]0.050); DA=@([decimal]0.038,[decimal]0.035,[decimal]0.034)
        WC=@([decimal]0.15,[decimal]0.10,[decimal]0.05); LoanGrowth=@([decimal]-0.020,[decimal]0,[decimal]0.015)
        TaxCredit=@([decimal]1000,[decimal]300,[decimal]0)
        Special=@([decimal]7215,[decimal]7000,[decimal]5000,[decimal]3000,[decimal]1500,[decimal]500,[decimal]500,[decimal]500,[decimal]500,[decimal]500)
        TerminalSpecial=[decimal]500
    }
)

function Get-ScheduleValue {
    param($Schedule, [decimal]$Rate)
    $factor = [decimal]1
    $pvExplicit = [decimal]0
    foreach ($row in $Schedule.Rows) {
        $factor = $factor * ([decimal]1 + $Rate)
        $pvExplicit += $row.OwnerCash / $factor
    }
    $terminalValue = $Schedule.Terminal.OwnerCash / ($Rate - $Schedule.Terminal.Growth)
    $pvTerminal = $terminalValue / $factor
    $unfloored = $pvExplicit + $pvTerminal + $excessAssets
    $floored = if ($unfloored -lt [decimal]0) { [decimal]0 } else { $unfloored }
    return [pscustomobject]@{
        PVExplicit=$pvExplicit; TerminalValue=$terminalValue; PVTerminal=$pvTerminal
        Unfloored=$unfloored; EquityValue=$floored; PerShare=($floored * [decimal]1000000 / $sharesBEquivalent)
    }
}

function Build-OutcomeSchedule {
    param($Config, [bool]$UseBorrowing, [bool]$NoFade)

    $revenues = [ordered]@{}
    foreach ($segment in $segments) { $revenues[$segment] = [decimal]0 }
    $priorTotalRevenue = ($runRateRevenue.Values | Measure-Object -Sum).Sum
    $openingDebt = $financingDebt0
    $investedCapital = $investedCapital0
    $fixedAssets = $fixedAssets0
    $loans = $manufacturedLoans0
    $bhfcFunding = $bhfcOperatingFunding0
    $otherOperatingCapital = $otherOperatingCapital0
    $rows = @()

    foreach ($year in 1..10) {
        foreach ($segment in $segments) {
            if ($year -eq 1) {
                $revenues[$segment] = [decimal]$Config.P1Revenue[$segment]
            } else {
                $growth = if ($NoFade -and $year -gt 5) { [decimal]$Config.Growth[$segment][4] } else { [decimal]$Config.Growth[$segment][$year - 1] }
                $revenues[$segment] = $revenues[$segment] * ([decimal]1 + $growth)
            }
        }

        $totalRevenue = [decimal]0
        $ebit = [decimal]0
        $segmentRevenueSnapshot = [ordered]@{}
        $segmentEbitSnapshot = [ordered]@{}
        foreach ($segment in $segments) {
            $m = $Config.Margins[$segment]
            $margin = Fade-Value -Year1 ([decimal]$m[0]) -Year5 ([decimal]$m[1]) -Year10 ([decimal]$m[2]) -Year $year -NoFade $NoFade
            $segmentRevenueSnapshot[$segment] = $revenues[$segment]
            $segmentEbitSnapshot[$segment] = $revenues[$segment] * $margin
            $totalRevenue += $revenues[$segment]
            $ebit += $segmentEbitSnapshot[$segment]
        }

        $capexRatio = Fade-Value -Year1 ([decimal]$Config.Capex[0]) -Year5 ([decimal]$Config.Capex[1]) -Year10 ([decimal]$Config.Capex[2]) -Year $year -NoFade $NoFade
        $daRatio = Fade-Value -Year1 ([decimal]$Config.DA[0]) -Year5 ([decimal]$Config.DA[1]) -Year10 ([decimal]$Config.DA[2]) -Year $year -NoFade $NoFade
        $wcCoefficient = Fade-Value -Year1 ([decimal]$Config.WC[0]) -Year5 ([decimal]$Config.WC[1]) -Year10 ([decimal]$Config.WC[2]) -Year $year -NoFade $NoFade
        $loanGrowth = Fade-Value -Year1 ([decimal]$Config.LoanGrowth[0]) -Year5 ([decimal]$Config.LoanGrowth[1]) -Year10 ([decimal]$Config.LoanGrowth[2]) -Year $year -NoFade $NoFade
        $taxCredit = Fade-Value -Year1 ([decimal]$Config.TaxCredit[0]) -Year5 ([decimal]$Config.TaxCredit[1]) -Year10 ([decimal]$Config.TaxCredit[2]) -Year $year -NoFade $NoFade

        $interest = $openingDebt * $interestRates[$year - 1]
        $pretax = $ebit - $interest
        $tax = $pretax * $ordinaryTaxRate - $taxCredit
        if ($tax -lt [decimal]0) { $tax = [decimal]0 }
        $preNciIncome = $pretax - $tax
        $nci = if ($preNciIncome -gt [decimal]0) { $preNciIncome * $nciRate } else { [decimal]0 }
        $netIncome = $preNciIncome - $nci

        $da = $totalRevenue * $daRatio
        $capex = $totalRevenue * $capexRatio
        $wcInvestment = ($totalRevenue - $priorTotalRevenue) * $wcCoefficient
        $endingLoans = $loans * ([decimal]1 + $loanGrowth)
        $endingBhfcFunding = $bhfcFunding * ([decimal]1 + $loanGrowth)
        $assetFundingReinvestment = ($endingLoans - $loans) - ($endingBhfcFunding - $bhfcFunding)
        $specialReinvestment = [decimal]$Config.Special[$year - 1]
        $otherReinvestment = $assetFundingReinvestment + $specialReinvestment
        $netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        $netBorrowing = if ($UseBorrowing) { $L * $netInvestment } else { [decimal]0 }
        $ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing

        $fixedAssets += $capex - $da
        $otherOperatingCapital += $wcInvestment + $specialReinvestment
        $loans = $endingLoans
        $bhfcFunding = $endingBhfcFunding
        $investedCapital += $netInvestment
        $endingDebt = $openingDebt + $netBorrowing
        $operatingCommonEquity = $investedCapital - $endingDebt
        $nopat = $ebit * ([decimal]1 - $ordinaryTaxRate) + $taxCredit

        $rows += [pscustomobject]@{
            Year=$year; EndDate=(Get-Date '2026-11-14').AddYears($year).ToString('yyyy-MM-dd')
            SegmentRevenue=$segmentRevenueSnapshot; SegmentEBIT=$segmentEbitSnapshot
            Revenue=$totalRevenue; EBIT=$ebit; EBITMargin=($ebit/$totalRevenue)
            Interest=$interest; Pretax=$pretax; Tax=$tax; EffectiveTaxRate=($(if ($pretax -ne 0) {$tax/$pretax} else {0}))
            NCI=$nci; NetIncome=$netIncome; NOPAT=$nopat
            DA=$da; Capex=$capex; WCInvestment=$wcInvestment; AssetFundingReinvestment=$assetFundingReinvestment
            SpecialReinvestment=$specialReinvestment; OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment
            NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            FixedAssets=$fixedAssets; Loans=$loans; BHFCFunding=$bhfcFunding; OtherOperatingCapital=$otherOperatingCapital
            InvestedCapital=$investedCapital; Debt=$endingDebt; OperatingCommonEquity=$operatingCommonEquity
        }

        $priorTotalRevenue = $totalRevenue
        $openingDebt = $endingDebt
    }

    # Terminal year is the twelve months immediately after period 10. Base
    # cases use the stated perpetual growth; the pre-fade sensitivity holds
    # each segment's year-5 growth and all other year-5 ratios.
    $terminalRevenue = [decimal]0
    $terminalEbit = [decimal]0
    foreach ($segment in $segments) {
        $terminalSegmentGrowth = if ($NoFade) { [decimal]$Config.Growth[$segment][4] } else { [decimal]$Config.TerminalG }
        $terminalSegmentRevenue = [decimal]$revenues[$segment] * ([decimal]1 + $terminalSegmentGrowth)
        $m = $Config.Margins[$segment]
        $terminalMargin = if ($NoFade) { [decimal]$m[1] } else { [decimal]$m[2] }
        $terminalRevenue += $terminalSegmentRevenue
        $terminalEbit += $terminalSegmentRevenue * $terminalMargin
    }
    $terminalGrowth = $terminalRevenue / $rows[-1].Revenue - [decimal]1
    $terminalCapexRatio = if ($NoFade) { [decimal]$Config.Capex[1] } else { [decimal]$Config.Capex[2] }
    $terminalDaRatio = if ($NoFade) { [decimal]$Config.DA[1] } else { [decimal]$Config.DA[2] }
    $terminalWcCoefficient = if ($NoFade) { [decimal]$Config.WC[1] } else { [decimal]$Config.WC[2] }
    $terminalLoanGrowth = if ($NoFade) { [decimal]$Config.LoanGrowth[1] } else { [decimal]$Config.TerminalG }
    $terminalTaxCredit = [decimal]0
    $terminalInterest = $openingDebt * $interestRates[-1]
    $terminalPretax = $terminalEbit - $terminalInterest
    $terminalTax = $terminalPretax * $ordinaryTaxRate - $terminalTaxCredit
    if ($terminalTax -lt [decimal]0) { $terminalTax = [decimal]0 }
    $terminalPreNci = $terminalPretax - $terminalTax
    $terminalNci = if ($terminalPreNci -gt 0) { $terminalPreNci * $nciRate } else { [decimal]0 }
    $terminalNetIncome = $terminalPreNci - $terminalNci
    $terminalDA = $terminalRevenue * $terminalDaRatio
    $terminalCapex = $terminalRevenue * $terminalCapexRatio
    $terminalWC = ($terminalRevenue - $rows[-1].Revenue) * $terminalWcCoefficient
    $terminalEndingLoans = $loans * ([decimal]1 + $terminalLoanGrowth)
    $terminalEndingFunding = $bhfcFunding * ([decimal]1 + $terminalLoanGrowth)
    $terminalAssetFundingReinvestment = ($terminalEndingLoans - $loans) - ($terminalEndingFunding - $bhfcFunding)
    $terminalSpecial = [decimal]$Config.TerminalSpecial
    $terminalOther = $terminalAssetFundingReinvestment + $terminalSpecial
    $terminalNetInvestment = $terminalCapex - $terminalDA + $terminalWC + $terminalOther
    $terminalNetBorrowing = if ($UseBorrowing) { $L * $terminalNetInvestment } else { [decimal]0 }
    $terminalOwnerCash = $terminalNetIncome + $terminalDA - $terminalCapex - $terminalWC - $terminalOther + $terminalNetBorrowing
    $terminalNopat = $terminalEbit * ([decimal]1 - $ordinaryTaxRate) + $terminalTaxCredit
    $terminalInvestedCapital = $investedCapital + $terminalNetInvestment
    $terminalReinvestmentRate = $terminalNetInvestment / $terminalNopat
    $terminalImpliedRonc = $terminalGrowth / $terminalReinvestmentRate
    $balanceSheetRonc = ($terminalNopat - $rows[-1].NOPAT) / ($terminalInvestedCapital - $rows[-1].InvestedCapital)

    return [pscustomobject]@{
        Config=$Config; Rows=$rows
        Terminal=[pscustomobject]@{
            Revenue=$terminalRevenue; Growth=$terminalGrowth; EBIT=$terminalEbit; EBITMargin=($terminalEbit/$terminalRevenue)
            Interest=$terminalInterest; Tax=$terminalTax; NetIncome=$terminalNetIncome; DA=$terminalDA; Capex=$terminalCapex
            WCInvestment=$terminalWC; OtherReinvestment=$terminalOther; NetInvestment=$terminalNetInvestment
            NetBorrowing=$terminalNetBorrowing; OwnerCash=$terminalOwnerCash; NOPAT=$terminalNopat
            ReinvestmentRate=$terminalReinvestmentRate; ImpliedRONC=$terminalImpliedRonc; BalanceSheetRONC=$balanceSheetRonc
            InvestedCapital=$terminalInvestedCapital
        }
        UseBorrowing=$UseBorrowing; NoFade=$NoFade
    }
}

"`nConstants and opening operating balance sheet"
[pscustomobject]@{
    ValuationDate='2026-11-14'; Treasury10Y=$treasury10y; ImpliedERP=$impliedErp; HurdleRate=$r
    SharesBEquivalent=$sharesBEquivalent; ExcessAssets=$excessAssets; ReportedDebt=$reportedDebt
    BHFCOperatingFunding=$bhfcOperatingFunding0; FinancingDebt=$financingDebt0; CommonEquity=$commonEquity
    InvestedCapital=$investedCapital0; L=$L; FixedAssets=$fixedAssets0; ManufacturedLoans=$manufacturedLoans0
    OtherOperatingCapital=$otherOperatingCapital0; StartNOPATProxy=$startNopatProxy
    StartOperatingReturnProxy=$startOperatingReturnProxy
} | Format-List

$results = @()
foreach ($outcome in $outcomes) {
    $schedule = Build-OutcomeSchedule $outcome $true $false
    $noBorrowSchedule = Build-OutcomeSchedule $outcome $false $false
    $noFadeSchedule = Build-OutcomeSchedule $outcome $true $true
    $value = Get-ScheduleValue $schedule $r
    $noBorrowValue = Get-ScheduleValue $noBorrowSchedule $r
    $noFadeValue = Get-ScheduleValue $noFadeSchedule $r
    $minus100 = Get-ScheduleValue $schedule ($r - [decimal]0.01)
    $plus100 = Get-ScheduleValue $schedule ($r + [decimal]0.01)
    $results += [pscustomobject]@{
        Outcome=$outcome; Schedule=$schedule; NoBorrowSchedule=$noBorrowSchedule; NoFadeSchedule=$noFadeSchedule
        Value=$value; NoBorrowValue=$noBorrowValue; NoFadeValue=$noFadeValue; Minus100=$minus100; Plus100=$plus100
    }

    "`n$($outcome.ID) $($outcome.Name) -- segment revenue schedule"
    $schedule.Rows | ForEach-Object {
        [pscustomobject]@{
            Period=$_.Year; EndDate=$_.EndDate; Insurance=$_.SegmentRevenue.Insurance; BNSF=$_.SegmentRevenue.BNSF
            BHE=$_.SegmentRevenue.BHE; Manufacturing=$_.SegmentRevenue.Manufacturing; Service=$_.SegmentRevenue.Service
            McLane=$_.SegmentRevenue.McLane; Pilot=$_.SegmentRevenue.Pilot; Total=$_.Revenue
        }
    } | Format-Table -AutoSize

    "$($outcome.ID) $($outcome.Name) -- income and owner-cash schedule"
    $schedule.Rows | Select-Object Year,EndDate,Revenue,EBIT,EBITMargin,Interest,Pretax,Tax,EffectiveTaxRate,NCI,NetIncome,DA,Capex,WCInvestment,OtherReinvestment,NetBorrowing,OwnerCash | Format-Table -AutoSize

    "$($outcome.ID) $($outcome.Name) -- operating balance-sheet roll-forward"
    $schedule.Rows | Select-Object Year,EndDate,FixedAssets,Loans,BHFCFunding,OtherOperatingCapital,InvestedCapital,Debt,OperatingCommonEquity | Format-Table -AutoSize

    "$($outcome.ID) $($outcome.Name) -- terminal and valuation"
    $schedule.Terminal | Format-List
    [pscustomobject]@{
        PerShare=$value.PerShare; UnflooredEquityValue=$value.Unfloored; EquityValue=$value.EquityValue
        PVExplicit=$value.PVExplicit; PVTerminal=$value.PVTerminal; TerminalValueAtP10=$value.TerminalValue
        NoBorrowingPerShare=$noBorrowValue.PerShare; NoFadePerShare=$noFadeValue.PerShare
        RateMinus100bpPerShare=$minus100.PerShare; RatePlus100bpPerShare=$plus100.PerShare
    } | Format-List
}

$weightedValue = [decimal]0
$weightedNoBorrowing = [decimal]0
$weightedNoFade = [decimal]0
$weightedMinus100 = [decimal]0
$weightedPlus100 = [decimal]0
foreach ($result in $results) {
    $weightedValue += $result.Outcome.Probability * $result.Value.PerShare
    $weightedNoBorrowing += $result.Outcome.Probability * $result.NoBorrowValue.PerShare
    $weightedNoFade += $result.Outcome.Probability * $result.NoFadeValue.PerShare
    $weightedMinus100 += $result.Outcome.Probability * $result.Minus100.PerShare
    $weightedPlus100 += $result.Outcome.Probability * $result.Plus100.PerShare
}
"`nOutcome valuation summary"
$results | ForEach-Object {
    [pscustomobject]@{
        ID=$_.Outcome.ID; Name=$_.Outcome.Name; Probability=$_.Outcome.Probability; PerShare=$_.Value.PerShare
        WeightedContribution=$_.Outcome.Probability*$_.Value.PerShare; NoBorrowingPerShare=$_.NoBorrowValue.PerShare
        NoFadePerShare=$_.NoFadeValue.PerShare; Minus100bp=$_.Minus100.PerShare; Plus100bp=$_.Plus100.PerShare
    }
} | Format-Table -AutoSize
"Probability-weighted per-share value: $weightedValue"
"Probability-weighted no-borrowing per-share value: $weightedNoBorrowing"
"Probability-weighted pre-fade-ratios per-share value: $weightedNoFade"
"Probability-weighted r-minus-100bp per-share value: $weightedMinus100"
"Probability-weighted r-plus-100bp per-share value: $weightedPlus100"

# Compact, untruncated records used to reproduce the report tables. Display
# rounding occurs only here; all calculations above retain decimal precision.
"`nCompact report records (USD millions; percentages shown as percent)"
foreach ($result in $results) {
    $p1 = $result.Schedule.Rows[0]
    $restOf2026Days = [decimal]47
    $janToSep2027Days = [decimal]273
    $octToNov2027Days = [decimal]45
    $future2027Days = $janToSep2027Days + $octToNov2027Days
    foreach ($line in @(
        [pscustomobject]@{Name='Revenue'; RunRate=$runRateTotalRevenue; P1=$p1.Revenue},
        [pscustomobject]@{Name='EBIT'; RunRate=$runRateEBIT; P1=$p1.EBIT},
        [pscustomobject]@{Name='Capex'; RunRate=$runRateCapex; P1=$p1.Capex},
        [pscustomobject]@{Name='D&A'; RunRate=$runRateDA; P1=$p1.DA},
        [pscustomobject]@{Name='Tax'; RunRate=$runRateTax; P1=$p1.Tax}
    )) {
        $restOf2026 = $line.RunRate * $restOf2026Days / [decimal]365
        $forwardAnnualRate = ($line.P1 - $restOf2026) * [decimal]365 / $future2027Days
        $janToSep2027 = $forwardAnnualRate * $janToSep2027Days / [decimal]365
        $octToNov2027 = $forwardAnnualRate * $octToNov2027Days / [decimal]365
        @(
            'P1COMP',$result.Outcome.ID,$line.Name,[math]::Round($line.RunRate,0),
            [math]::Round($restOf2026,0),[math]::Round($janToSep2027,0),
            [math]::Round($octToNov2027,0),[math]::Round($line.P1,0),
            [math]::Round($forwardAnnualRate,0)
        ) -join '|'
    }
    foreach ($row in $result.Schedule.Rows) {
        $sr = $row.SegmentRevenue
        @(
            'SEG',$result.Outcome.ID,$row.Year,$row.EndDate,
            [math]::Round($sr.Insurance,0),[math]::Round($sr.BNSF,0),[math]::Round($sr.BHE,0),
            [math]::Round($sr.Manufacturing,0),[math]::Round($sr.Service,0),[math]::Round($sr.McLane,0),
            [math]::Round($sr.Pilot,0),[math]::Round($row.Revenue,0)
        ) -join '|'
        @(
            'CF',$result.Outcome.ID,$row.Year,$row.EndDate,[math]::Round($row.EBIT,0),
            [math]::Round($row.EBITMargin*100,2),[math]::Round($row.Interest,0),[math]::Round($row.Tax,0),
            [math]::Round($row.NetIncome,0),[math]::Round($row.DA,0),[math]::Round($row.Capex,0),
            [math]::Round($row.WCInvestment,0),[math]::Round($row.OtherReinvestment,0),
            [math]::Round($row.NetBorrowing,0),[math]::Round($row.OwnerCash,0)
        ) -join '|'
        @(
            'BS',$result.Outcome.ID,$row.Year,$row.EndDate,[math]::Round($row.FixedAssets,0),
            [math]::Round($row.Loans,0),[math]::Round($row.BHFCFunding,0),
            [math]::Round($row.OtherOperatingCapital,0),[math]::Round($row.InvestedCapital,0),
            [math]::Round($row.Debt,0),[math]::Round($row.OperatingCommonEquity,0)
        ) -join '|'
    }
    $terminal = $result.Schedule.Terminal
    @(
        'TERM',$result.Outcome.ID,[math]::Round($terminal.Revenue,0),[math]::Round($terminal.Growth*100,2),
        [math]::Round($terminal.EBITMargin*100,2),[math]::Round($terminal.NetIncome,0),
        [math]::Round($terminal.DA,0),[math]::Round($terminal.Capex,0),[math]::Round($terminal.WCInvestment,0),
        [math]::Round($terminal.OtherReinvestment,0),[math]::Round($terminal.NetInvestment,0),
        [math]::Round($terminal.NetBorrowing,0),[math]::Round($terminal.OwnerCash,0),
        [math]::Round($terminal.ReinvestmentRate*100,2),[math]::Round($terminal.ImpliedRONC*100,2),
        [math]::Round($terminal.BalanceSheetRONC*100,2),[math]::Round($result.Value.PerShare,2),
        [math]::Round($result.NoBorrowValue.PerShare,2),[math]::Round($result.NoFadeValue.PerShare,2),
        [math]::Round($result.Minus100.PerShare,2),[math]::Round($result.Plus100.PerShare,2)
    ) -join '|'
}

if ([math]::Abs([double](($outcomes | ForEach-Object Probability | Measure-Object -Sum).Sum - [decimal]1)) -gt 0.000000001) {
    throw 'Outcome probabilities do not sum to one.'
}
if ($investedCapital0 -ne [decimal]178443) { throw 'Opening invested-capital cross-check failed.' }
if (($runRateRevenue.Values | Measure-Object -Sum).Sum -ne [decimal]406296) { throw 'Run-rate revenue cross-check failed.' }
"All model cross-checks passed."
