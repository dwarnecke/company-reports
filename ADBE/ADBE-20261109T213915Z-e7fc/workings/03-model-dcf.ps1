# Adobe Inc. (ADBE) model-stage calculations
# Units are USD millions except per-share values, shares (millions), rates, and percentages.
# Inputs and source locators are stated in the model-stage report.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Assert-DecimalEqual([string]$Label, [decimal]$Actual, [decimal]$Expected) {
    if ($Actual -ne $Expected) { throw "$Label failed: actual=$Actual expected=$Expected" }
}

function D([string]$Value) { return [decimal]$Value }

function Pct([decimal]$Numerator, [decimal]$Denominator) {
    if ($Denominator -eq 0) { return [decimal]0 }
    return [math]::Round(([decimal]100 * $Numerator / $Denominator), 4)
}

function Round2([decimal]$Value) { return [math]::Round($Value, 2) }

function Discount-Factors([decimal]$Rate, [int]$Periods) {
    $factors = @()
    [decimal]$accumulator = 1
    foreach ($period in 1..$Periods) {
        $accumulator *= (1 + $Rate)
        $factors += (1 / $accumulator)
    }
    return ,$factors
}

# Required arithmetic sanity check before the substantive calculations.
$known = [decimal]100 + [decimal]25 - [decimal]10
Assert-DecimalEqual 'Known arithmetic test' $known ([decimal]115)
Write-Output "Known arithmetic test: 100 + 25 - 10 = $known (PASS)"

# Common equity hurdle: the sum of the two required terms, with no intermediate rounding.
$treasury10Year = D '0.0486'
$impliedErp = D '0.0441'
$r = $treasury10Year + $impliedErp
Assert-DecimalEqual 'Equity hurdle' $r (D '0.0927')
Write-Output ("Common equity hurdle: {0:P4} + {1:P4} = {2:P4}" -f $treasury10Year,$impliedErp,$r)

# Research baseline and valuation-date adjustments.
$valuationDate = [datetime]'2026-11-09'
$shares = D '389.7'
$reportedExcessAssets = D '2639'
$postBalanceSheetTopazCash = D '340'
$excessAssets = $reportedExcessAssets - $postBalanceSheetTopazCash
$openingDebt = D '6363'
$openingBookEquity = D '11764'
$openingInvestedCapital = $openingBookEquity + $openingDebt - $reportedExcessAssets
$leverage = $openingDebt / $openingInvestedCapital
Assert-DecimalEqual 'Opening invested capital' $openingInvestedCapital (D '15488')
Assert-DecimalEqual 'Adjusted excess assets' $excessAssets (D '2299')
Write-Output ("Opening IC={0:N2}; debt={1:N2}; L={2:P6}; excess assets={3:N2}" -f $openingInvestedCapital,$openingDebt,$leverage,$excessAssets)

# TTM subscription-customer-group revenue plus the residual product/services line.
$openingCreativeMarketing = D '17822'
$openingBusinessConsumer = D '7258'
$openingOtherRevenue = D '890'
$openingRevenue = $openingCreativeMarketing + $openingBusinessConsumer + $openingOtherRevenue
Assert-DecimalEqual 'Opening revenue' $openingRevenue (D '25970')

$interestRates = @((D '0.042'),(D '0.045'),(D '0.048'),(D '0.050'),(D '0.050'),(D '0.050'),(D '0.050'),(D '0.050'),(D '0.050'),(D '0.050'))
$taxRates = @((D '0.225'),(D '0.226'),(D '0.227'),(D '0.228'),(D '0.229'),(D '0.230'),(D '0.230'),(D '0.230'),(D '0.230'),(D '0.230'))

# Each path contains annual changes/ratios for P1..P10. Operating margin includes SBC.
$paths = [ordered]@{
    A = [ordered]@{
        Name='AI Platform'; Probability=(D '0.270')
        CreativeGrowth=@('0.120','0.130','0.130','0.120','0.100','0.090','0.080','0.070','0.060','0.050')
        DocumentGrowth=@('0.150','0.140','0.130','0.120','0.100','0.090','0.080','0.070','0.060','0.050')
        OtherGrowth=@('0.000','0.000','-0.010','-0.010','-0.010','-0.010','-0.010','-0.010','-0.010','-0.010')
        OperatingMargin=@('0.355','0.370','0.382','0.390','0.398','0.402','0.404','0.402','0.400','0.398')
        DandAPct=@('0.030','0.029','0.028','0.027','0.026','0.026','0.025','0.025','0.025','0.025')
        CapexPct=@('0.012','0.013','0.014','0.015','0.015','0.015','0.014','0.014','0.013','0.013')
        SbcPct=@('0.080','0.079','0.078','0.077','0.076','0.075','0.074','0.073','0.072','0.070')
        OtherReinvestmentPct=@('0.006','0.008','0.010','0.012','0.012','0.011','0.010','0.009','0.008','0.007')
        AiShare=@('0.050','0.080','0.110','0.140','0.170','0.200','0.230','0.250','0.270','0.280')
        TerminalGrowth=(D '0.030'); TerminalRonic=$r
    }
    B = [ordered]@{
        Name='Workflow Franchise'; Probability=(D '0.460')
        CreativeGrowth=@('0.090','0.090','0.080','0.080','0.070','0.060','0.055','0.050','0.045','0.040')
        DocumentGrowth=@('0.110','0.100','0.090','0.080','0.070','0.060','0.055','0.050','0.045','0.040')
        OtherGrowth=@('-0.020','-0.020','-0.020','-0.020','-0.020','-0.020','-0.020','-0.020','-0.020','-0.020')
        OperatingMargin=@('0.352','0.360','0.367','0.372','0.375','0.375','0.372','0.369','0.366','0.363')
        DandAPct=@('0.030','0.029','0.028','0.027','0.027','0.027','0.027','0.027','0.027','0.027')
        CapexPct=@('0.010','0.011','0.012','0.012','0.012','0.012','0.012','0.012','0.012','0.012')
        SbcPct=@('0.081','0.080','0.079','0.078','0.077','0.076','0.075','0.075','0.075','0.075')
        OtherReinvestmentPct=@('0.004','0.005','0.006','0.007','0.007','0.007','0.006','0.006','0.005','0.005')
        AiShare=@('0.040','0.050','0.060','0.070','0.080','0.090','0.100','0.100','0.110','0.110')
        TerminalGrowth=(D '0.030'); TerminalRonic=$r
    }
    C = [ordered]@{
        Name='Professional Erosion'; Probability=(D '0.150')
        CreativeGrowth=@('0.030','0.000','-0.040','-0.050','-0.040','-0.020','0.000','0.010','0.020','0.030')
        DocumentGrowth=@('0.120','0.100','0.090','0.080','0.070','0.060','0.050','0.050','0.040','0.040')
        OtherGrowth=@('-0.030','-0.030','-0.030','-0.030','-0.030','-0.030','-0.030','-0.030','-0.030','-0.030')
        OperatingMargin=@('0.330','0.315','0.295','0.275','0.270','0.270','0.275','0.280','0.285','0.290')
        DandAPct=@('0.030','0.030','0.031','0.032','0.032','0.032','0.031','0.031','0.030','0.030')
        CapexPct=@('0.010','0.010','0.011','0.011','0.011','0.011','0.011','0.011','0.011','0.011')
        SbcPct=@('0.083','0.085','0.087','0.090','0.090','0.090','0.089','0.088','0.087','0.086')
        OtherReinvestmentPct=@('0.003','0.003','0.003','0.003','0.003','0.003','0.003','0.003','0.003','0.003')
        AiShare=@('0.040','0.050','0.050','0.050','0.050','0.050','0.050','0.050','0.050','0.050')
        TerminalGrowth=(D '0.025'); TerminalRonic=$r
    }
    D = [ordered]@{
        Name='Document Displacement'; Probability=(D '0.055')
        CreativeGrowth=@('0.060','0.055','0.050','0.045','0.040','0.040','0.040','0.040','0.035','0.035')
        DocumentGrowth=@('0.030','0.000','-0.050','-0.060','-0.050','-0.020','0.000','0.010','0.020','0.030')
        OtherGrowth=@('-0.030','-0.030','-0.030','-0.030','-0.030','-0.030','-0.030','-0.030','-0.030','-0.030')
        OperatingMargin=@('0.340','0.325','0.310','0.295','0.290','0.292','0.296','0.300','0.305','0.310')
        DandAPct=@('0.030','0.030','0.030','0.031','0.031','0.031','0.030','0.030','0.030','0.030')
        CapexPct=@('0.010','0.010','0.010','0.011','0.011','0.011','0.011','0.011','0.011','0.011')
        SbcPct=@('0.082','0.083','0.084','0.085','0.086','0.086','0.085','0.084','0.083','0.082')
        OtherReinvestmentPct=@('0.003','0.003','0.003','0.003','0.003','0.003','0.003','0.003','0.003','0.003')
        AiShare=@('0.040','0.050','0.060','0.060','0.070','0.070','0.080','0.080','0.080','0.080')
        TerminalGrowth=(D '0.025'); TerminalRonic=$r
    }
    E = [ordered]@{
        Name='Dual Displacement'; Probability=(D '0.060')
        CreativeGrowth=@('0.000','-0.040','-0.060','-0.060','-0.040','-0.020','-0.010','0.000','0.010','0.010')
        DocumentGrowth=@('0.000','-0.050','-0.080','-0.070','-0.050','-0.030','-0.010','0.000','0.010','0.010')
        OtherGrowth=@('-0.050','-0.050','-0.050','-0.050','-0.050','-0.050','-0.050','-0.050','-0.050','-0.050')
        OperatingMargin=@('0.280','0.240','0.200','0.170','0.150','0.150','0.155','0.160','0.170','0.180')
        DandAPct=@('0.032','0.034','0.036','0.038','0.040','0.040','0.040','0.039','0.038','0.037')
        CapexPct=@('0.009','0.008','0.008','0.008','0.008','0.008','0.008','0.008','0.008','0.008')
        SbcPct=@('0.085','0.090','0.095','0.100','0.105','0.105','0.104','0.102','0.100','0.098')
        OtherReinvestmentPct=@('0.002','0.002','0.002','0.002','0.002','0.002','0.002','0.002','0.002','0.002')
        AiShare=@('0.030','0.030','0.030','0.030','0.030','0.030','0.030','0.030','0.030','0.030')
        TerminalGrowth=(D '0.010'); TerminalRonic=(D '0.070')
    }
}

function Get-PathDecimal($Path, [string]$Field, [int]$Index, [bool]$HoldPreFade) {
    if ($HoldPreFade -and $Index -ge 5) { return [decimal]$Path[$Field][4] }
    return [decimal]$Path[$Field][$Index]
}

function Run-Outcome([string]$Id, [decimal]$DiscountRate, [bool]$ZeroBorrowing=$false, [bool]$HoldPreFade=$false) {
    $path = $paths[$Id]
    $discountFactors = Discount-Factors $DiscountRate 10
    $rows = @()
    [decimal]$creative = $openingCreativeMarketing
    [decimal]$document = $openingBusinessConsumer
    [decimal]$other = $openingOtherRevenue
    [decimal]$priorRevenue = $openingRevenue
    [decimal]$debt = $openingDebt
    [decimal]$investedCapital = $openingInvestedCapital
    [decimal]$pvCash = 0
    [decimal]$creativePeak = $openingCreativeMarketing
    [decimal]$documentPeak = $openingBusinessConsumer
    [int]$creativeDeclineStreak = 0
    [int]$documentDeclineStreak = 0
    [int]$creativeTriggered = 0
    [int]$documentTriggered = 0

    foreach ($i in 0..9) {
        [decimal]$creativeGrowth = Get-PathDecimal $path 'CreativeGrowth' $i $HoldPreFade
        [decimal]$documentGrowth = Get-PathDecimal $path 'DocumentGrowth' $i $HoldPreFade
        [decimal]$otherGrowth = Get-PathDecimal $path 'OtherGrowth' $i $HoldPreFade
        [decimal]$operatingMargin = Get-PathDecimal $path 'OperatingMargin' $i $HoldPreFade
        [decimal]$daPct = Get-PathDecimal $path 'DandAPct' $i $HoldPreFade
        [decimal]$capexPct = Get-PathDecimal $path 'CapexPct' $i $HoldPreFade
        [decimal]$sbcPct = Get-PathDecimal $path 'SbcPct' $i $HoldPreFade
        [decimal]$otherReinvestmentPct = Get-PathDecimal $path 'OtherReinvestmentPct' $i $HoldPreFade
        [decimal]$aiShare = [decimal]$path.AiShare[$i]

        $creative *= (1 + $creativeGrowth)
        $document *= (1 + $documentGrowth)
        $other *= (1 + $otherGrowth)
        [decimal]$revenue = $creative + $document + $other
        [decimal]$revenueGrowth = ($revenue / $priorRevenue) - 1
        [decimal]$operatingIncome = $revenue * $operatingMargin
        [decimal]$sbc = $revenue * $sbcPct
        [decimal]$interest = $debt * $interestRates[$i]
        [decimal]$pretax = $operatingIncome - $interest
        [decimal]$tax = if ($pretax -gt 0) { $pretax * $taxRates[$i] } else { 0 }
        [decimal]$netIncome = $pretax - $tax
        [decimal]$da = $revenue * $daPct
        [decimal]$capex = $revenue * $capexPct
        [decimal]$workingCapitalInvestment = (D '-0.10') * ($revenue - $priorRevenue)
        [decimal]$otherReinvestment = $revenue * $otherReinvestmentPct
        [decimal]$netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment
        [decimal]$netBorrowing = if ($ZeroBorrowing) { 0 } else { $leverage * $netInvestment }
        [decimal]$ownerCash = $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing
        $investedCapital += $netInvestment
        $debt += $netBorrowing
        [decimal]$operatingEquity = $investedCapital - $debt
        [decimal]$pv = $ownerCash * $discountFactors[$i]
        $pvCash += $pv

        if ($creativeGrowth -lt 0) { $creativeDeclineStreak++ } else { $creativeDeclineStreak = 0 }
        if ($documentGrowth -lt 0) { $documentDeclineStreak++ } else { $documentDeclineStreak = 0 }
        if ($creative -gt $creativePeak) { $creativePeak = $creative }
        if ($document -gt $documentPeak) { $documentPeak = $document }
        [int]$creativeCausal = if (($Id -eq 'C' -or $Id -eq 'E') -and $i -ge 2) { 1 } else { 0 }
        [int]$documentCausal = if (($Id -eq 'D' -or $Id -eq 'E') -and $i -ge 2) { 1 } else { 0 }
        if ($creativeDeclineStreak -ge 2 -and $creativeCausal -eq 1) { $creativeTriggered = 1 }
        if ($documentDeclineStreak -ge 2 -and $documentCausal -eq 1) { $documentTriggered = 1 }
        [int]$creativeTest = if ($creativeTriggered -eq 1 -and $creative -lt $creativePeak) { 1 } else { 0 }
        [int]$documentTest = if ($documentTriggered -eq 1 -and $document -lt $documentPeak) { 1 } else { 0 }
        [int]$aiTest = if ($Id -eq 'A' -and $i -ge 4 -and $aiShare -ge (D '0.15') -and ($ownerCash/$revenue) -ge (D '0.30')) { 1 } else { 0 }

        $rows += [pscustomobject]@{
            Period=$i+1; EndDate=$valuationDate.AddYears($i+1).ToString('yyyy-MM-dd')
            Creative=$creative; CreativeGrowth=$creativeGrowth; CreativePeak=$creativePeak; CreativeDeclineStreak=$creativeDeclineStreak; CreativeCausal=$creativeCausal; CreativeTest=$creativeTest
            Document=$document; DocumentGrowth=$documentGrowth; DocumentPeak=$documentPeak; DocumentDeclineStreak=$documentDeclineStreak; DocumentCausal=$documentCausal; DocumentTest=$documentTest
            Other=$other; Revenue=$revenue; RevenueGrowth=$revenueGrowth
            OperatingMargin=$operatingMargin; OperatingIncome=$operatingIncome; SBC=$sbc
            InterestRate=$interestRates[$i]; Interest=$interest; TaxRate=$taxRates[$i]; Tax=$tax; NetIncome=$netIncome
            DandA=$da; Capex=$capex; WCInvestment=$workingCapitalInvestment; OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing
            OwnerCash=$ownerCash; OwnerCashMargin=$ownerCash/$revenue
            InvestedCapital=$investedCapital; Debt=$debt; OperatingEquity=$operatingEquity
            AiShare=$aiShare; AiTest=$aiTest; SolvencyTest=0
            DiscountFactor=$discountFactors[$i]; PVCash=$pv
        }
        $priorRevenue = $revenue
    }

    $last = $rows[-1]
    [decimal]$g = $path.TerminalGrowth
    [decimal]$ronic = $path.TerminalRonic
    [decimal]$terminalRevenue = $last.Revenue * (1 + $g)
    [decimal]$terminalOperatingMargin = $last.OperatingMargin
    [decimal]$terminalOperatingIncome = $terminalRevenue * $terminalOperatingMargin
    [decimal]$terminalNopatBase = $last.OperatingIncome * (1 - $last.TaxRate)
    [decimal]$terminalReinvestmentRate = $g / $ronic
    [decimal]$terminalNetInvestment = $terminalNopatBase * $terminalReinvestmentRate
    [decimal]$terminalDa = $terminalRevenue * ($last.DandA / $last.Revenue)
    [decimal]$terminalCapex = $terminalRevenue * ($last.Capex / $last.Revenue)
    [decimal]$terminalWc = (D '-0.10') * ($terminalRevenue - $last.Revenue)
    [decimal]$terminalOtherReinvestment = $terminalNetInvestment - ($terminalCapex - $terminalDa + $terminalWc)
    [decimal]$terminalInterest = $last.Debt * (D '0.050')
    [decimal]$terminalPretax = $terminalOperatingIncome - $terminalInterest
    [decimal]$terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * $last.TaxRate } else { 0 }
    [decimal]$terminalNetIncome = $terminalPretax - $terminalTax
    [decimal]$terminalNetBorrowing = if ($ZeroBorrowing) { 0 } else { $leverage * $terminalNetInvestment }
    [decimal]$terminalOwnerCash = $terminalNetIncome + $terminalDa - $terminalCapex - $terminalWc - $terminalOtherReinvestment + $terminalNetBorrowing
    [decimal]$terminalValue = $terminalOwnerCash / ($DiscountRate - $g)
    [decimal]$pvTerminal = $terminalValue * $discountFactors[9]
    [decimal]$equityValue = $pvCash + $pvTerminal + $excessAssets
    [decimal]$perShare = $equityValue / $shares
    [decimal]$bsRonic = (($terminalOperatingIncome * (1-$last.TaxRate)) - ($last.OperatingIncome * (1-$last.TaxRate))) / $terminalNetInvestment

    return [pscustomobject]@{
        ID=$Id; Name=$path.Name; Probability=$path.Probability; Rows=$rows
        PVCash=$pvCash; TerminalRevenue=$terminalRevenue; TerminalOperatingMargin=$terminalOperatingMargin
        TerminalDandA=$terminalDa; TerminalCapex=$terminalCapex; TerminalWC=$terminalWc; TerminalOtherReinvestment=$terminalOtherReinvestment
        TerminalNetInvestment=$terminalNetInvestment; TerminalNetBorrowing=$terminalNetBorrowing; TerminalOwnerCash=$terminalOwnerCash
        TerminalGrowth=$g; TerminalReinvestmentRate=$terminalReinvestmentRate; TerminalRonic=$ronic; BalanceSheetRonic=$bsRonic
        TerminalValue=$terminalValue; PVTerminal=$pvTerminal; EquityValue=$equityValue; PerShare=$perShare
    }
}

$results = [ordered]@{}
foreach ($id in $paths.Keys) {
    $base = Run-Outcome $id $r $false $false
    $noBorrow = Run-Outcome $id $r $true $false
    $lowRate = Run-Outcome $id ($r-(D '0.0100')) $false $false
    $highRate = Run-Outcome $id ($r+(D '0.0100')) $false $false
    $preFade = Run-Outcome $id $r $false $true
    $results[$id] = [pscustomobject]@{ Base=$base; NoBorrow=$noBorrow; LowRate=$lowRate; HighRate=$highRate; PreFade=$preFade }
}

# Outcome F is valued on a restructuring mechanism rather than continuing statements.
$fProbability = D '0.005'
$fIndicatorRevenueP1 = D '18000'
$fIndicatorOperatingMarginP1 = D '-0.10'
$fIndicatorCapexP1 = D '180'
$fIndicatorDandAP1 = D '800'
$fIndicatorTaxRateP1 = D '0'
$fOwnerContributionP1 = D '-2000'
$fOwnerContributionP2 = D '-1000'
$fDiscountFactors = Discount-Factors $r 2
$fUnflooredEquity = $fOwnerContributionP1*$fDiscountFactors[0] + $fOwnerContributionP2*$fDiscountFactors[1]
$fUnflooredPerShare = $fUnflooredEquity/$shares
$fPerShare = [decimal]0
$fLowRateFactors = Discount-Factors ($r-(D '0.0100')) 2
$fHighRateFactors = Discount-Factors ($r+(D '0.0100')) 2
$fLowRateUnfloored = ($fOwnerContributionP1*$fLowRateFactors[0] + $fOwnerContributionP2*$fLowRateFactors[1])/$shares
$fHighRateUnfloored = ($fOwnerContributionP1*$fHighRateFactors[0] + $fOwnerContributionP2*$fHighRateFactors[1])/$shares

[decimal]$probabilitySum = $fProbability
[decimal]$weightedPerShare = $fProbability*$fPerShare
foreach ($id in $paths.Keys) {
    $probabilitySum += $paths[$id].Probability
    $weightedPerShare += $paths[$id].Probability*$results[$id].Base.PerShare
}
Assert-DecimalEqual 'Probability sum' $probabilitySum (D '1.000')

Write-Output "`nOutcome summary:"
foreach ($id in $paths.Keys) {
    $x = $results[$id]
    $p5 = $x.Base.Rows[4]
    $p10 = $x.Base.Rows[9]
    Write-Output ("{0} {1}: value/share={2:N2}; no-borrow={3:N2}; r-100bp={4:N2}; r+100bp={5:N2}; pre-fade={6:N2}; P5 OCF margin={7:P2}; P10={8:P2}" -f $id,$x.Base.Name,$x.Base.PerShare,$x.NoBorrow.PerShare,$x.LowRate.PerShare,$x.HighRate.PerShare,$x.PreFade.PerShare,$p5.OwnerCashMargin,$p10.OwnerCashMargin)
    Write-Output ("  TV PV={0:N2}; explicit PV={1:N2}; term g={2:P2}; RR={3:P2}; g/RR={4:P2}; BS RONIC={5:P2}" -f $x.Base.PVTerminal,$x.Base.PVCash,$x.Base.TerminalGrowth,$x.Base.TerminalReinvestmentRate,$x.Base.TerminalRonic,$x.Base.BalanceSheetRonic)
}
Write-Output ("F Solvency Failure: unfloored equity={0:N2}; unfloored/share={1:N2}; floored/share={2:N2}" -f $fUnflooredEquity,$fUnflooredPerShare,$fPerShare)
Write-Output ("  F indicators P1: revenue={0:N2}; operating margin={1:P2}; capex={2:N2}; D&A={3:N2}; tax={4:P2}; unfloored r-100bp={5:N2}; r+100bp={6:N2}; both floored=0" -f $fIndicatorRevenueP1,$fIndicatorOperatingMarginP1,$fIndicatorCapexP1,$fIndicatorDandAP1,$fIndicatorTaxRateP1,$fLowRateUnfloored,$fHighRateUnfloored)
Write-Output ("Probability sum={0:N9}; weighted scenario value/share={1:N2}" -f $probabilitySum,$weightedPerShare)

Write-Output "`nPeriod-one diagnostics:"
$q4GuidanceMid = D '6825'
$stubDays = D '18'
$quarterDays = D '91'
$stubRevenue = $q4GuidanceMid*$stubDays/$quarterDays
foreach ($id in $paths.Keys) {
    $row = $results[$id].Base.Rows[0]
    $next347 = $row.Revenue-$stubRevenue
    Write-Output ("{0}: revenue={1:N2}; current-quarter 18-day stub={2:N2}; following 347 days={3:N2}; op margin={4:P2}; capex={5:N2}; D&A={6:N2}; tax={7:P2}" -f $id,$row.Revenue,$stubRevenue,$next347,$row.OperatingMargin,$row.Capex,$row.DandA,$row.TaxRate)
}

Write-Output "`nDetailed schedules:"
foreach ($id in $paths.Keys) {
    Write-Output "`nOUTCOME $id $($results[$id].Base.Name)"
    foreach ($row in $results[$id].Base.Rows) {
        Write-Output ("P{0} {1} CM={2:N2} BP={3:N2} Other={4:N2} Rev={5:N2} Growth={6:P2} OM={7:P2} OI={8:N2} SBC={9:N2} Int={10:N2} Tax={11:N2} NI={12:N2} DA={13:N2} Capex={14:N2} WC={15:N2} OtherReinv={16:N2} NetInv={17:N2} NetBorrow={18:N2} OCF={19:N2} IC={20:N2} Debt={21:N2} Equity={22:N2} DF={23:N6} PV={24:N2} AIshare={25:P2} Ptest={26} Dtest={27} AItest={28}" -f $row.Period,$row.EndDate,$row.Creative,$row.Document,$row.Other,$row.Revenue,$row.RevenueGrowth,$row.OperatingMargin,$row.OperatingIncome,$row.SBC,$row.Interest,$row.Tax,$row.NetIncome,$row.DandA,$row.Capex,$row.WCInvestment,$row.OtherReinvestment,$row.NetInvestment,$row.NetBorrowing,$row.OwnerCash,$row.InvestedCapital,$row.Debt,$row.OperatingEquity,$row.DiscountFactor,$row.PVCash,$row.AiShare,$row.CreativeTest,$row.DocumentTest,$row.AiTest)
    }
}
