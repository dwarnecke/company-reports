$ErrorActionPreference = 'Stop'

# Molina Healthcare (MOH) model-stage DCF.
# Valuation date: 2026-11-15. Units: USD millions except per-share data,
# percentages and member counts. Percentages used in calculations are decimals.
# Sources are listed in the stage document; principal filed inputs are the
# September 2026 Form 10-Q, 2025 Form 10-K, Q3 2026 release, and May 2026
# Investor Day presentation.

# Required decimal arithmetic smoke test.
$smoke = [decimal]7 / [decimal]4
if ($smoke -ne [decimal]1.75) { throw 'Decimal arithmetic smoke test failed.' }

function D([string]$value) { return [decimal]$value }
function Fmt([decimal]$value, [int]$places = 1) { return $value.ToString("N$places") }

# Common valuation constants.
$valuationDate = [datetime]'2026-11-15'
$treasury10y = (D '0.0515')       # Treasury, 2026-11-13
$impliedErp = (D '0.0441')        # Damodaran, 2026-11-01, TTM adjusted payout
$r = $treasury10y + $impliedErp
$terminalGrowth = (D '0.0300')
$shares = (D '52.5')
$excessAssets = (D '208')

# September 30, 2026 opening balance-sheet inputs.
$openingDebtFiled = (D '3771')
$openingEquityFiled = (D '4155')
$openingInvestedCapital = $openingDebtFiled + $openingEquityFiled - $excessAssets
$L = $openingDebtFiled / $openingInvestedCapital

# Operating balance-sheet reconciliation at September 30, 2026.
$openingWorkingCapital = ((D '4479') + (D '4100') - $excessAssets + (D '3359') + (D '576')) - (D '7394')
$openingFixedAndIntangible = (D '324') + (D '2073')
$openingOtherNetOperating = (D '345') + (D '267') + (D '129') - (D '179') - (D '153')
$openingOperatingCheck = $openingWorkingCapital + $openingFixedAndIntangible + $openingOtherNetOperating

# Baseline income and operating-asset inputs.
$ttmRevenue = (D '44127')
$ttmPremium = (D '41588')
$capitalIntensity = $openingInvestedCapital / $ttmRevenue
$workingCapitalIntensity = $openingWorkingCapital / $ttmRevenue
$operatingFinancialAssetsOpening = (D '4479') + (D '4100') + (D '345') - $excessAssets
$operatingFinancialAssetRatio = $operatingFinancialAssetsOpening / $ttmPremium

# Q4 2026 residual premium implied by $42.0bn FY guidance less filed 9M results.
$q4AnnualizedMedicaid = (D '8.947') * (D '4') * (D '1000')
$q4AnnualizedMedicare = (D '1.550') * (D '4') * (D '1000')
$q4AnnualizedMarketplace = (D '0.624') * (D '4') * (D '1000')
$q4AnnualizedOtherPremium = (D '0.006') * (D '4') * (D '1000')

# Period 1 is 46 days of the current quarter plus 319 days of the following
# calendar year. This is a timing blend, not a forecast receipt before the
# valuation date.
$currentQuarterFutureWeight = (D '46') / (D '365')
$nextCalendarYearWeight = (D '319') / (D '365')

$premiumTaxRatio = (D '0.048')
$otherRevenueRatio = (D '0.002')
$serviceCostRatio = (D '0.90')
$otherOperatingExpenseRatio = (D '0.0010')
$sbcRatio = (D '0.0020') # memo line only; included in G&A and never added back.

function Arr([string]$values) {
    return @($values.Split(',') | ForEach-Object { (D ($_.Trim())) })
}

# Each growth array is a price/rate driver and a membership/volume driver.
# Index 0 is unused for growth because period 1 is built from the timing blend.
$scenarios = [ordered]@{}

$scenarios.O1 = [ordered]@{
    ID='O1'; Name='Rate repair'; Probability=(D '0.44'); L=$L
    Annual2027=Arr '36500,6200,2300,0'
    MedRate=Arr '0,0.050,0.050,0.045,0.045,0.043,0.040,0.038,0.035,0.030'
    MedVol=Arr  '0,-0.010,0.000,0.000,0.000,0.000,0.000,0.000,0.000,0.000'
    McRate=Arr  '0,0.060,0.060,0.055,0.055,0.050,0.045,0.040,0.035,0.030'
    McVol=Arr   '0,0.020,0.020,0.020,0.015,0.010,0.005,0.000,0.000,0.000'
    MktRate=Arr '0,0.060,0.050,0.045,0.040,0.038,0.035,0.033,0.030,0.030'
    MktVol=Arr  '0,-0.050,-0.020,0.000,0.000,0.000,0.000,0.000,0.000,0.000'
    MedMcr=Arr  '0.922,0.918,0.920,0.921,0.921,0.921,0.922,0.923,0.924,0.925'
    McMcr=Arr   '0.910,0.908,0.905,0.905,0.905,0.908,0.910,0.914,0.918,0.920'
    MktMcr=Arr  '0.880,0.870,0.860,0.855,0.855,0.860,0.870,0.880,0.890,0.900'
    Ga=Arr      '0.060,0.059,0.058,0.057,0.057,0.058,0.059,0.060,0.0605,0.061'
    Da=Arr      '0.0036,0.0035,0.0034,0.0033,0.0032,0.0032,0.0032,0.0032,0.0032,0.0032'
    Capex=Arr   '0.0028,0.0027,0.0026,0.0026,0.0027,0.0028,0.0029,0.0030,0.0031,0.0032'
    Tax=Arr     '0.255,0.255,0.255,0.255,0.255,0.255,0.255,0.255,0.255,0.255'
    InvestYield=Arr '0.046,0.047,0.047,0.047,0.046,0.046,0.0455,0.0455,0.045,0.045'
    InterestRate=Arr '0.051,0.055,0.057,0.063,0.070,0.074,0.077,0.0775,0.0775,0.0775'
    StressCapital=Arr '0,0,0,0,0,0,0,0,0,0'
}

$scenarios.O2 = [ordered]@{
    ID='O2'; Name='Backlog compounding'; Probability=(D '0.20'); L=$L
    Annual2027=Arr '37300,6400,2300,0'
    MedRate=Arr '0,0.050,0.050,0.047,0.045,0.043,0.040,0.038,0.035,0.030'
    MedVol=Arr  '0,0.080,0.100,0.025,0.020,0.010,0.005,0.000,0.000,0.000'
    McRate=Arr  '0,0.060,0.060,0.055,0.055,0.050,0.045,0.040,0.035,0.030'
    McVol=Arr   '0,0.080,0.050,0.050,0.030,0.020,0.010,0.005,0.000,0.000'
    MktRate=Arr '0,0.050,0.045,0.040,0.038,0.035,0.033,0.030,0.030,0.030'
    MktVol=Arr  '0,-0.030,0.000,0.000,0.000,0.000,0.000,0.000,0.000,0.000'
    MedMcr=Arr  '0.922,0.918,0.917,0.916,0.916,0.918,0.919,0.922,0.924,0.925'
    McMcr=Arr   '0.908,0.900,0.895,0.895,0.895,0.902,0.908,0.914,0.918,0.920'
    MktMcr=Arr  '0.880,0.865,0.845,0.840,0.840,0.850,0.865,0.880,0.890,0.900'
    Ga=Arr      '0.060,0.058,0.056,0.055,0.055,0.056,0.0575,0.059,0.060,0.061'
    Da=Arr      '0.0036,0.0035,0.0034,0.0033,0.0032,0.0032,0.0032,0.0032,0.0032,0.0032'
    Capex=Arr   '0.0030,0.0030,0.0029,0.0028,0.0028,0.0029,0.0030,0.0030,0.0031,0.0032'
    Tax=Arr     '0.255,0.255,0.255,0.255,0.255,0.255,0.255,0.255,0.255,0.255'
    InvestYield=Arr '0.046,0.047,0.047,0.047,0.046,0.046,0.0455,0.0455,0.045,0.045'
    InterestRate=Arr '0.051,0.054,0.056,0.061,0.067,0.070,0.0725,0.0725,0.0725,0.0725'
    StressCapital=Arr '0.0015,0.0010,0.0005,0,0,0,0,0,0,0'
}

$scenarios.O3 = [ordered]@{
    ID='O3'; Name='Policy downsizing'; Probability=(D '0.22'); L=$L
    Annual2027=Arr '34300,6000,2200,0'
    MedRate=Arr '0,0.050,0.050,0.048,0.045,0.043,0.040,0.038,0.035,0.030'
    MedVol=Arr  '0,-0.080,-0.080,-0.040,-0.020,-0.010,0.000,0.000,0.000,0.000'
    McRate=Arr  '0,0.060,0.060,0.055,0.050,0.047,0.043,0.038,0.033,0.030'
    McVol=Arr   '0,-0.030,-0.030,-0.020,-0.010,0.000,0.000,0.000,0.000,0.000'
    MktRate=Arr '0,0.050,0.050,0.045,0.040,0.038,0.035,0.033,0.030,0.030'
    MktVol=Arr  '0,-0.150,-0.150,-0.050,0.000,0.000,0.000,0.000,0.000,0.000'
    MedMcr=Arr  '0.923,0.921,0.920,0.920,0.920,0.921,0.922,0.923,0.924,0.925'
    McMcr=Arr   '0.910,0.908,0.905,0.905,0.905,0.908,0.912,0.915,0.918,0.920'
    MktMcr=Arr  '0.890,0.890,0.885,0.885,0.885,0.890,0.892,0.895,0.898,0.900'
    Ga=Arr      '0.062,0.062,0.0615,0.061,0.0605,0.0605,0.0605,0.0605,0.0607,0.061'
    Da=Arr      '0.0036,0.0035,0.0034,0.0033,0.0032,0.0032,0.0032,0.0032,0.0032,0.0032'
    Capex=Arr   '0.0026,0.0025,0.0025,0.0025,0.0026,0.0027,0.0028,0.0029,0.0030,0.0032'
    Tax=Arr     '0.255,0.255,0.255,0.255,0.255,0.255,0.255,0.255,0.255,0.255'
    InvestYield=Arr '0.046,0.047,0.047,0.047,0.046,0.046,0.0455,0.0455,0.045,0.045'
    InterestRate=Arr '0.051,0.056,0.059,0.066,0.073,0.077,0.080,0.080,0.080,0.080'
    StressCapital=Arr '0,0,0,0,0,0,0,0,0,0'
}

$scenarios.O4 = [ordered]@{
    ID='O4'; Name='Cost squeeze'; Probability=(D '0.12'); L=(D '0')
    Annual2027=Arr '33500,5900,2100,0'
    MedRate=Arr '0,0.045,0.045,0.045,0.043,0.040,0.038,0.035,0.033,0.030'
    MedVol=Arr  '0,-0.070,-0.070,-0.030,-0.010,0.000,0.000,0.000,0.000,0.000'
    McRate=Arr  '0,0.050,0.050,0.050,0.047,0.043,0.040,0.035,0.033,0.030'
    McVol=Arr   '0,-0.050,-0.050,-0.020,0.000,0.000,0.000,0.000,0.000,0.000'
    MktRate=Arr '0,0.050,0.050,0.045,0.040,0.038,0.035,0.033,0.030,0.030'
    MktVol=Arr  '0,-0.150,-0.150,-0.050,0.000,0.000,0.000,0.000,0.000,0.000'
    MedMcr=Arr  '0.933,0.935,0.932,0.930,0.928,0.927,0.926,0.925,0.925,0.925'
    McMcr=Arr   '0.935,0.932,0.930,0.928,0.925,0.924,0.923,0.922,0.921,0.920'
    MktMcr=Arr  '0.940,0.935,0.930,0.925,0.920,0.915,0.910,0.905,0.902,0.900'
    Ga=Arr      '0.065,0.066,0.066,0.065,0.064,0.063,0.0625,0.062,0.0615,0.061'
    Da=Arr      '0.0036,0.0035,0.0034,0.0033,0.0032,0.0032,0.0032,0.0032,0.0032,0.0032'
    Capex=Arr   '0.0024,0.0023,0.0023,0.0024,0.0025,0.0026,0.0028,0.0029,0.0030,0.0032'
    Tax=Arr     '0.255,0.255,0.255,0.255,0.255,0.255,0.255,0.255,0.255,0.255'
    InvestYield=Arr '0.046,0.047,0.047,0.047,0.046,0.046,0.0455,0.0455,0.045,0.045'
    InterestRate=Arr '0.051,0.065,0.075,0.0825,0.0875,0.090,0.090,0.090,0.090,0.090'
    StressCapital=Arr '0.0040,0.0040,0.0030,0.0020,0.0010,0,0,0,0,0'
}

function Copy-Scenario($scenario) {
    $copy = [ordered]@{}
    foreach ($key in $scenario.Keys) {
        if ($scenario[$key] -is [array]) { $copy[$key] = @($scenario[$key]) }
        else { $copy[$key] = $scenario[$key] }
    }
    return $copy
}

function Build-Model($scenario, [decimal]$financingShare, [bool]$preFadeSensitivity = $false) {
    $s = Copy-Scenario $scenario
    if ($preFadeSensitivity) {
        # Period 5 is the last pre-fade year. Hold its ratios and driver rates in
        # periods 6-10; the perpetuity still uses the common 3% growth rate.
        foreach ($key in @('MedRate','MedVol','McRate','McVol','MktRate','MktVol','MedMcr','McMcr','MktMcr','Ga','Da','Capex','Tax','InvestYield','InterestRate')) {
            for ($j = 5; $j -lt 10; $j++) { $s[$key][$j] = $s[$key][4] }
        }
    }

    $rows = @()
    [decimal]$openingDebt = $openingDebtFiled
    [decimal]$openingIC = $openingInvestedCapital
    [decimal]$workingCapitalBalance = $openingWorkingCapital
    [decimal]$fixedAndIntangibleBalance = $openingFixedAndIntangible
    [decimal]$otherNetOperatingBalance = $openingOtherNetOperating
    [decimal]$previousRevenue = $ttmRevenue
    [decimal]$previousPremium = $ttmPremium
    [decimal]$medicaid = $currentQuarterFutureWeight * $q4AnnualizedMedicaid + $nextCalendarYearWeight * $s.Annual2027[0]
    [decimal]$medicare = $currentQuarterFutureWeight * $q4AnnualizedMedicare + $nextCalendarYearWeight * $s.Annual2027[1]
    [decimal]$marketplace = $currentQuarterFutureWeight * $q4AnnualizedMarketplace + $nextCalendarYearWeight * $s.Annual2027[2]
    [decimal]$otherPremium = $currentQuarterFutureWeight * $q4AnnualizedOtherPremium + $nextCalendarYearWeight * $s.Annual2027[3]

    for ($i = 0; $i -lt 10; $i++) {
        if ($i -gt 0) {
            $medicaid = $medicaid * ((D '1') + $s.MedRate[$i]) * ((D '1') + $s.MedVol[$i])
            $medicare = $medicare * ((D '1') + $s.McRate[$i]) * ((D '1') + $s.McVol[$i])
            $marketplace = $marketplace * ((D '1') + $s.MktRate[$i]) * ((D '1') + $s.MktVol[$i])
        }
        $premium = $medicaid + $medicare + $marketplace + $otherPremium
        $endingOperatingFinancialAssets = $premium * $operatingFinancialAssetRatio
        $openingOperatingFinancialAssets = $previousPremium * $operatingFinancialAssetRatio
        $investmentIncome = (($openingOperatingFinancialAssets + $endingOperatingFinancialAssets) / (D '2')) * $s.InvestYield[$i]
        $premiumTaxRevenue = $premium * $premiumTaxRatio
        $otherRevenue = $premium * $otherRevenueRatio
        $revenue = $premium + $premiumTaxRevenue + $investmentIncome + $otherRevenue

        $medicalCost = $medicaid * $s.MedMcr[$i] + $medicare * $s.McMcr[$i] + $marketplace * $s.MktMcr[$i]
        $premiumTaxExpense = $premiumTaxRevenue
        $serviceCost = $otherRevenue * $serviceCostRatio
        $ga = $revenue * $s.Ga[$i]
        $da = $revenue * $s.Da[$i]
        $otherOperatingExpense = $revenue * $otherOperatingExpenseRatio
        $operatingIncome = $revenue - $medicalCost - $premiumTaxExpense - $serviceCost - $ga - $da - $otherOperatingExpense
        $interest = $openingDebt * $s.InterestRate[$i]
        $pretax = $operatingIncome - $interest
        $taxExpense = $pretax * $s.Tax[$i]
        $netIncome = $pretax - $taxExpense

        $capex = $revenue * $s.Capex[$i]
        $stressCapitalBalance = $revenue * $s.StressCapital[$i]
        $desiredEndingIC = $capitalIntensity * $revenue + $stressCapitalBalance
        $netInvestment = $desiredEndingIC - $openingIC
        $workingCapitalInvestment = $workingCapitalIntensity * ($revenue - $previousRevenue)
        $otherReinvestment = $netInvestment - ($capex - $da) - $workingCapitalInvestment
        $netBorrowing = $financingShare * $netInvestment
        $ownerCash = $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing
        $endingDebt = $openingDebt + $netBorrowing
        $endingEquityCapital = $desiredEndingIC - $endingDebt
        $endingWorkingCapital = $workingCapitalBalance + $workingCapitalInvestment
        $endingFixedAndIntangible = $fixedAndIntangibleBalance + $capex - $da
        $endingOtherNetOperating = $otherNetOperatingBalance + $otherReinvestment
        $componentCheck = $endingWorkingCapital + $endingFixedAndIntangible + $endingOtherNetOperating
        if ([decimal]::Round($componentCheck,6) -ne [decimal]::Round($desiredEndingIC,6)) { throw "Operating balance sheet component rollforward failed in $($s.ID) period $($i+1)." }
        $sbc = $revenue * $sbcRatio

        $rows += [pscustomobject]@{
            Period=$i+1; EndDate=$valuationDate.AddYears($i+1).ToString('yyyy-MM-dd')
            Medicaid=$medicaid; Medicare=$medicare; Marketplace=$marketplace; Premium=$premium
            Revenue=$revenue; MedicalCost=$medicalCost; Ga=$ga; SBC=$sbc; DA=$da
            OperatingIncome=$operatingIncome; Interest=$interest; Pretax=$pretax
            Tax=$taxExpense; NetIncome=$netIncome; Capex=$capex
            WorkingCapitalInvestment=$workingCapitalInvestment; OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            OpeningInvestedCapital=$openingIC; EndingInvestedCapital=$desiredEndingIC
            OpeningDebt=$openingDebt; EndingDebt=$endingDebt; EndingEquityCapital=$endingEquityCapital
            EndingWorkingCapital=$endingWorkingCapital; EndingFixedAndIntangible=$endingFixedAndIntangible
            EndingOtherNetOperating=$endingOtherNetOperating
            MedMcr=$s.MedMcr[$i]; McMcr=$s.McMcr[$i]; MktMcr=$s.MktMcr[$i]
            GaRatio=$s.Ga[$i]; DaRatio=$s.Da[$i]; CapexRatio=$s.Capex[$i]; TaxRate=$s.Tax[$i]
            PretaxMargin=$pretax/$revenue; RevenueGrowth=($revenue/$previousRevenue)-(D '1')
        }
        $openingDebt = $endingDebt
        $openingIC = $desiredEndingIC
        $workingCapitalBalance = $endingWorkingCapital
        $fixedAndIntangibleBalance = $endingFixedAndIntangible
        $otherNetOperatingBalance = $endingOtherNetOperating
        $previousRevenue = $revenue
        $previousPremium = $premium
    }

    # Terminal year (period 11) uses common g and period-10 ratios.
    $last = $rows[-1]
    $medicaid11 = $last.Medicaid * ((D '1') + $terminalGrowth)
    $medicare11 = $last.Medicare * ((D '1') + $terminalGrowth)
    $marketplace11 = $last.Marketplace * ((D '1') + $terminalGrowth)
    $premium11 = ($last.Premium) * ((D '1') + $terminalGrowth)
    $ofa10 = $last.Premium * $operatingFinancialAssetRatio
    $ofa11 = $premium11 * $operatingFinancialAssetRatio
    $investmentIncome11 = (($ofa10 + $ofa11) / (D '2')) * $s.InvestYield[9]
    $premiumTaxRevenue11 = $premium11 * $premiumTaxRatio
    $otherRevenue11 = $premium11 * $otherRevenueRatio
    $revenue11 = $premium11 + $premiumTaxRevenue11 + $investmentIncome11 + $otherRevenue11
    $medicalCost11 = $medicaid11*$s.MedMcr[9] + $medicare11*$s.McMcr[9] + $marketplace11*$s.MktMcr[9]
    $ga11 = $revenue11*$s.Ga[9]
    $da11 = $revenue11*$s.Da[9]
    $capex11 = $revenue11*$s.Capex[9]
    $opIncome11 = $revenue11 - $medicalCost11 - $premiumTaxRevenue11 - ($otherRevenue11*$serviceCostRatio) - $ga11 - $da11 - ($revenue11*$otherOperatingExpenseRatio)
    $interest11 = $last.EndingDebt*$s.InterestRate[9]
    $pretax11 = $opIncome11-$interest11
    $tax11=$pretax11*$s.Tax[9]
    $netIncome11=$pretax11-$tax11
    $ic11=$capitalIntensity*$revenue11
    $netInvestment11=$ic11-$last.EndingInvestedCapital
    $wcInvestment11=$workingCapitalIntensity*($revenue11-$last.Revenue)
    $otherReinvestment11=$netInvestment11-($capex11-$da11)-$wcInvestment11
    $netBorrowing11=$financingShare*$netInvestment11
    $ownerCash11=$netIncome11+$da11-$capex11-$wcInvestment11-$otherReinvestment11+$netBorrowing11
    $nopat11=$opIncome11*((D '1')-$s.Tax[9])
    $reinvestmentRate11=$netInvestment11/$nopat11
    $impliedReturnNewCapital=$terminalGrowth/$reinvestmentRate11
    $balanceSheetReturn=$nopat11/$last.EndingInvestedCapital

    return [pscustomobject]@{
        Rows=$rows
        Terminal=[pscustomobject]@{
            Revenue=$revenue11; Premium=$premium11; Pretax=$pretax11; PretaxMargin=$pretax11/$revenue11
            DA=$da11; Capex=$capex11; WorkingCapitalInvestment=$wcInvestment11
            OtherReinvestment=$otherReinvestment11; NetInvestment=$netInvestment11
            NetBorrowing=$netBorrowing11; OwnerCash=$ownerCash11; NOPAT=$nopat11
            InvestedCapital=$ic11; ReinvestmentRate=$reinvestmentRate11
            ImpliedReturn=$impliedReturnNewCapital; BalanceSheetReturn=$balanceSheetReturn
        }
    }
}

function Value-Model($model, [decimal]$discountRate) {
    [decimal]$factor = (D '1')
    [decimal]$pvCash = (D '0')
    foreach ($row in $model.Rows) {
        $factor = $factor * ((D '1') + $discountRate)
        $pvCash += $row.OwnerCash / $factor
    }
    $terminalValue = $model.Terminal.OwnerCash / ($discountRate - $terminalGrowth)
    $pvTerminal = $terminalValue / $factor
    $unflooredEquity = $pvCash + $pvTerminal + $excessAssets
    $perShareUnfloored = $unflooredEquity/$shares
    $perShare = if ($perShareUnfloored -lt (D '0')) { (D '0') } else { $perShareUnfloored }
    return [pscustomobject]@{
        PvCash=$pvCash; TerminalValue=$terminalValue; PvTerminal=$pvTerminal
        UnflooredEquity=$unflooredEquity; PerShareUnfloored=$perShareUnfloored; PerShare=$perShare
    }
}

# Capital break: limited-liability equity receives no pre-event distributions
# and no recovery. Required capital support before the assumed June 2028 event
# is valued as a negative owner flow; the common value is then floored at zero.
function Build-CapitalBreak([decimal]$discountRate) {
    $p1Revenue=(D '43200'); $p1PretaxMargin=(D '-0.030'); $p1Pretax=$p1Revenue*$p1PretaxMargin
    $p1Tax=$p1Pretax*((D '0.255')); $p1Net=$p1Pretax-$p1Tax
    $p1DA=(D '160'); $p1Capex=(D '130'); $p1WC=(D '300'); $p1Other=(D '500'); $p1Borrow=(D '0')
    $p1Owner=$p1Net+$p1DA-$p1Capex-$p1WC-$p1Other+$p1Borrow
    $p2Revenue=(D '20000'); $p2PretaxMargin=(D '-0.050'); $p2Pretax=$p2Revenue*$p2PretaxMargin
    $p2Tax=$p2Pretax*((D '0.255')); $p2Net=$p2Pretax-$p2Tax
    $p2DA=(D '70'); $p2Capex=(D '50'); $p2WC=(D '-200'); $p2Other=(D '400'); $p2Borrow=(D '0')
    $p2Owner=$p2Net+$p2DA-$p2Capex-$p2WC-$p2Other+$p2Borrow
    $f1=(D '1')+$discountRate; $f2=$f1*((D '1')+$discountRate)
    $unfloored=$p1Owner/$f1+$p2Owner/$f2+$excessAssets
    $unflooredPerShare=$unfloored/$shares
    return [pscustomobject]@{
        P1=[pscustomobject]@{Revenue=$p1Revenue;PretaxMargin=$p1PretaxMargin;Pretax=$p1Pretax;Tax=$p1Tax;NetIncome=$p1Net;DA=$p1DA;Capex=$p1Capex;WC=$p1WC;Other=$p1Other;NetBorrowing=$p1Borrow;OwnerCash=$p1Owner}
        P2=[pscustomobject]@{Revenue=$p2Revenue;PretaxMargin=$p2PretaxMargin;Pretax=$p2Pretax;Tax=$p2Tax;NetIncome=$p2Net;DA=$p2DA;Capex=$p2Capex;WC=$p2WC;Other=$p2Other;NetBorrowing=$p2Borrow;OwnerCash=$p2Owner}
        UnflooredEquity=$unfloored; PerShareUnfloored=$unflooredPerShare; PerShare=(D '0')
    }
}

Write-Output "Decimal smoke test (7 / 4): $smoke"
Write-Output "Constants"
Write-Output ('Treasury: {0:P2}; ERP: {1:P2}; r: {2:P2}; g: {3:P2}' -f [double]$treasury10y,[double]$impliedErp,[double]$r,[double]$terminalGrowth)
Write-Output ('Opening invested capital: {0:N1}; operating check: {1:N1}; L: {2:P8}; capital intensity: {3:P4}' -f [double]$openingInvestedCapital,[double]$openingOperatingCheck,[double]$L,[double]$capitalIntensity)

$results=[ordered]@{}
foreach ($id in @('O1','O2','O3','O4')) {
    $scenario=$scenarios[$id]
    $model=Build-Model $scenario $scenario.L $false
    $value=Value-Model $model $r
    $zeroModel=Build-Model $scenario (D '0') $false
    $zeroValue=Value-Model $zeroModel $r
    $preFadeModel=Build-Model $scenario $scenario.L $true
    $preFadeValue=Value-Model $preFadeModel $r
    $lowRate=Value-Model $model ($r-(D '0.01'))
    $highRate=Value-Model $model ($r+(D '0.01'))
    $results[$id]=[pscustomobject]@{Scenario=$scenario;Model=$model;Value=$value;ZeroValue=$zeroValue;PreFadeValue=$preFadeValue;LowRate=$lowRate;HighRate=$highRate}

    Write-Output "`n$id $($scenario.Name)"
    Write-Output 'Period End         Medicaid Medicare Market Premium Revenue Pretax% NetIncome D&A Capex WCInv OtherReinv NetBorrow OwnerCash EndIC EndDebt'
    foreach($row in $model.Rows) {
        Write-Output ('{0,2} {1} {2,8:N0} {3,8:N0} {4,7:N0} {5,7:N0} {6,7:N0} {7,7:P2} {8,9:N0} {9,5:N0} {10,5:N0} {11,6:N0} {12,10:N0} {13,9:N0} {14,9:N0} {15,7:N0} {16,7:N0}' -f
            $row.Period,$row.EndDate,[double]$row.Medicaid,[double]$row.Medicare,[double]$row.Marketplace,[double]$row.Premium,[double]$row.Revenue,[double]$row.PretaxMargin,[double]$row.NetIncome,[double]$row.DA,[double]$row.Capex,[double]$row.WorkingCapitalInvestment,[double]$row.OtherReinvestment,[double]$row.NetBorrowing,[double]$row.OwnerCash,[double]$row.EndingInvestedCapital,[double]$row.EndingDebt)
    }
    $t=$model.Terminal
    Write-Output ('Terminal: revenue {0:N0}; pretax margin {1:P2}; D&A {2:N0}; capex {3:N0}; WC {4:N0}; other reinvest {5:N0}; net invest {6:N0}; net borrowing {7:N0}; owner cash {8:N0}; reinvestment {9:P2}; implied ROC {10:P2}; BS ROC {11:P2}' -f
        [double]$t.Revenue,[double]$t.PretaxMargin,[double]$t.DA,[double]$t.Capex,[double]$t.WorkingCapitalInvestment,[double]$t.OtherReinvestment,[double]$t.NetInvestment,[double]$t.NetBorrowing,[double]$t.OwnerCash,[double]$t.ReinvestmentRate,[double]$t.ImpliedReturn,[double]$t.BalanceSheetReturn)
    Write-Output ('Value/share {0:N2}; zero borrowing {1:N2}; pre-fade ratios {2:N2}; r-100bp {3:N2}; r+100bp {4:N2}; unfloored {5:N2}' -f
        [double]$value.PerShare,[double]$zeroValue.PerShare,[double]$preFadeValue.PerShare,[double]$lowRate.PerShare,[double]$highRate.PerShare,[double]$value.PerShareUnfloored)
}

$capitalBreak=Build-CapitalBreak $r
$capitalBreakLow=Build-CapitalBreak ($r-(D '0.01'))
$capitalBreakHigh=Build-CapitalBreak ($r+(D '0.01'))
Write-Output "`nO5 Capital break"
Write-Output ('P1 revenue {0:N0}; pretax margin {1:P2}; owner cash {2:N0}' -f [double]$capitalBreak.P1.Revenue,[double]$capitalBreak.P1.PretaxMargin,[double]$capitalBreak.P1.OwnerCash)
Write-Output ('P2 pre-event revenue {0:N0}; pretax margin {1:P2}; owner cash {2:N0}; recovery 0' -f [double]$capitalBreak.P2.Revenue,[double]$capitalBreak.P2.PretaxMargin,[double]$capitalBreak.P2.OwnerCash)
Write-Output ('Unfloored/share {0:N2}; floored/share {1:N2}; r-100bp {2:N2}; r+100bp {3:N2}' -f [double]$capitalBreak.PerShareUnfloored,[double]$capitalBreak.PerShare,[double]$capitalBreakLow.PerShare,[double]$capitalBreakHigh.PerShare)

[decimal]$weighted=(D '0')
foreach($id in @('O1','O2','O3','O4')) { $weighted += $scenarios[$id].Probability*$results[$id].Value.PerShare }
$weighted += (D '0.02')*$capitalBreak.PerShare
Write-Output ("`nProbability-weighted scenario value/share: {0:N2}" -f [double]$weighted)

# Assertions.
if ($r -ne (D '0.0956')) { throw 'Hurdle-rate calculation failed.' }
if ([decimal]::Round($openingOperatingCheck,9) -ne [decimal]::Round($openingInvestedCapital,9)) { throw 'Operating balance sheet does not reconcile.' }
[decimal]$probabilityCheck=(D '0')
foreach($id in @('O1','O2','O3','O4')) { $probabilityCheck += $scenarios[$id].Probability }
$probabilityCheck += (D '0.02')
if ($probabilityCheck -ne (D '1')) { throw 'Probabilities do not sum to one.' }
foreach($id in @('O1','O2','O3','O4')) {
    if ($results[$id].Model.Terminal.ImpliedReturn -gt $r) { throw "$id terminal return exceeds r without a structural moat." }
}
Write-Output 'All model assertions passed.'

