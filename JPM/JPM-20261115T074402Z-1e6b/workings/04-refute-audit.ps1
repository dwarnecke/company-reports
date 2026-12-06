$ErrorActionPreference = 'Stop'

# JPMorgan Chase & Co. - Refute-stage independent audit
# Units: USD millions except per-share values; rates are decimals.
# The stated outcome drivers are imported from 03-model-dcf.ps1, but every
# schedule, discount factor, terminal value and audit comparison is recomputed
# below with independent formulas.

$test = [decimal]1.25 + [decimal]2.75
if ($test -ne [decimal]4.00) { throw 'Decimal arithmetic test failed.' }

function D([string]$x) { return [decimal]$x }
function DF([decimal]$rate) {
    $result = @(); $factor = D '1'
    foreach ($period in 1..10) {
        $factor = $factor * ((D '1') + $rate)
        $result += ((D '1') / $factor)
    }
    return ,$result
}

# Inputs re-read from the primary filings rather than accepted from the model.
$raw = [ordered]@{
    RevenueFY25 = D '182447'; Revenue9M26 = D '157355'; Revenue9M25 = D '136649'
    NetIncomeFY25 = D '57048'; NetIncome9M26 = D '52954'; NetIncome9M25 = D '44023'
    CommonEquityNIFY25 = D '55949'; CommonEquityNI9M26 = D '52065'; CommonEquityNI9M25 = D '43204'
    CommonStockholderNIFY25 = D '55681'; CommonStockholderNI9M26 = D '51837'; CommonStockholderNI9M25 = D '42991'
    DAFY25 = D '8821'; DA9M26 = D '7584'; DA9M25 = D '6509'
    SBCFY25 = D '3614'; SBC9M26 = D '3446'; SBC9M25 = D '2922'
}
$ttmRevenue = $raw.RevenueFY25 + $raw.Revenue9M26 - $raw.Revenue9M25
$ttmNetIncome = $raw.NetIncomeFY25 + $raw.NetIncome9M26 - $raw.NetIncome9M25
$ttmCommonEquityNI = $raw.CommonEquityNIFY25 + $raw.CommonEquityNI9M26 - $raw.CommonEquityNI9M25
$ttmCommonStockholderNI = $raw.CommonStockholderNIFY25 + $raw.CommonStockholderNI9M26 - $raw.CommonStockholderNI9M25
$ttmDA = $raw.DAFY25 + $raw.DA9M26 - $raw.DA9M25
$ttmSBC = $raw.SBCFY25 + $raw.SBC9M26 - $raw.SBC9M25
$stockholderShare = $ttmCommonStockholderNI / $ttmCommonEquityNI

# Load only the registered constants and outcome-driver arrays. Suppress the
# prior model's printed schedules; they are not used as audit results.
. .\03-model-dcf.ps1 | Out-Null

# Current-quarter component used for the 46 days of period 1 that fall in 4Q26.
# Formal 4Q NII guidance plus the latest quarter's normalized noninterest revenue.
$q4AnnualizedNormalizedRevenue = ((D '28000') + (D '23136') + (D '658')) * (D '4')
$q4AnnualizedExpense = (D '27500') * (D '4')
$q4AnnualizedProvision = (D '2743') * (D '4')
$q4AnnualizedDA = (D '7584') / (D '9') * (D '12')
$q4TaxRate = D '0.24'
$q4AnnualizedPreferred = (D '369') * (D '4')
$q4ICGrowth = D '0.04'
$q4Weight = (D '46') / (D '365')
$nextYearWeight = (D '319') / (D '365')

# Asset-linked/client-driven funding that the policy requires inside operations.
$operatingStructuredNotes = (D '154004') + (D '14995') # LT debt + ST borrowings
$reportedFHLBAdvances = D '15102'
# FHLB advances remain valuation debt: collateralization alone does not establish
# that they exist and grow one-for-one with a specific operating asset.
$reclassifiedOperatingFunding = $operatingStructuredNotes
$correctedValuationDebt0930 = $debt0930 - $reclassifiedOperatingFunding
$correctedInvestedCapital0930 = $correctedValuationDebt0930 + $equity0930
$correctedL = $correctedValuationDebt0930 / $correctedInvestedCapital0930
$correctedOpeningIC = $correctedInvestedCapital0930 * ((D '1') + $openingGrowth)
$correctedOpeningDebt = $correctedOpeningIC * $correctedL
# Category-level TTM interest is not disclosed. Scale the filed total valuation-
# debt interest by the surviving valuation-debt share; this is an explicit estimate.
$correctedEmbeddedDebtInterestRatio = $embeddedDebtInterestRatio * ($correctedValuationDebt0930 / $debt0930)

function Audit-Outcome {
    param(
        $Outcome,
        [decimal]$DiscountRate,
        [bool]$AllocateParticipatingAwards,
        [bool]$ComponentPeriodOne,
        [bool]$CorrectFundingClassification,
        [bool]$ZeroBorrowing = $false,
        [bool]$HoldPeriodFiveRatios = $false
    )

    $discount = DF $DiscountRate
    $rows = @()
    $ccb = $baseCCB; $cib = $baseCIB; $awm = $baseAWM; $corp = $baseCorporate
    $auditL = if ($CorrectFundingClassification) { $correctedL } else { $L }
    $auditEmbeddedRatio = if ($CorrectFundingClassification) { $correctedEmbeddedDebtInterestRatio } else { $embeddedDebtInterestRatio }
    $openIC = if ($CorrectFundingClassification) { $correctedOpeningIC } else { $openingIC }
    $openDebt = if ($CorrectFundingClassification) { $correctedOpeningDebt } else { $openingDebt }
    $assets = $openingAssets
    $pvExplicit = D '0'

    foreach ($i in 0..9) {
        $ratioIndex = if ($HoldPeriodFiveRatios -and $i -gt 4) { 4 } else { $i }

        $nextCCB = $ccb * ((D '1') + $Outcome.CCB[$ratioIndex])
        $nextCIB = $cib * ((D '1') + $Outcome.CIB[$ratioIndex])
        $nextAWM = $awm * ((D '1') + $Outcome.AWM[$ratioIndex])
        $nextCorp = $corp * ((D '1') + $Outcome.Corporate[$ratioIndex])

        $fullYearRevenue = D '0'
        if ($ComponentPeriodOne -and $i -eq 0) {
            $fullYearManaged = $nextCCB + $nextCIB + $nextAWM + $nextCorp
            $fullYearRevenue = $fullYearManaged * $gaapFactor
            $componentRevenue = $q4AnnualizedNormalizedRevenue * $q4Weight + $fullYearRevenue * $nextYearWeight
            $scale = $componentRevenue / $fullYearRevenue
            $nextCCB *= $scale; $nextCIB *= $scale; $nextAWM *= $scale; $nextCorp *= $scale
        }

        $ccb = $nextCCB; $cib = $nextCIB; $awm = $nextAWM; $corp = $nextCorp
        $managed = $ccb + $cib + $awm + $corp
        $revenue = $managed * $gaapFactor
        $addback = $revenue * $auditEmbeddedRatio
        $interest = $openDebt * $debtRates[$ratioIndex]
        if ($ComponentPeriodOne -and $i -eq 0) {
            $expense = $q4AnnualizedExpense * $q4Weight + ($fullYearRevenue * $Outcome.Expense[0]) * $nextYearWeight
            $provision = $q4AnnualizedProvision * $q4Weight + ($fullYearRevenue * $Outcome.Provision[0]) * $nextYearWeight
            $otherLoss = ($fullYearRevenue * $Outcome.OtherLoss[0]) * $nextYearWeight
        } else {
            $expense = $revenue * $Outcome.Expense[$ratioIndex]
            $provision = $revenue * $Outcome.Provision[$ratioIndex]
            $otherLoss = $revenue * $Outcome.OtherLoss[$ratioIndex]
        }
        $preTax = $revenue + $addback - $expense - $provision - $otherLoss - $interest
        if ($ComponentPeriodOne -and $i -eq 0) {
            $q4Pretax = $q4AnnualizedNormalizedRevenue * ((D '1') + $auditEmbeddedRatio) - $q4AnnualizedExpense - $q4AnnualizedProvision - $interest
            $futurePretax = $fullYearRevenue * ((D '1') + $auditEmbeddedRatio - $Outcome.Expense[0] - $Outcome.Provision[0] - $Outcome.OtherLoss[0]) - $interest
            $tax = ($q4Pretax * $q4TaxRate) * $q4Weight + ($futurePretax * $Outcome.Tax[0]) * $nextYearWeight
            $preferred = $q4AnnualizedPreferred * $q4Weight + (D '1169') * $nextYearWeight
        } else {
            $tax = $preTax * $Outcome.Tax[$ratioIndex]
            $preferred = D '1169'
        }
        $commonEquityNI = $preTax - $tax - $preferred
        $commonStockholderNI = if ($AllocateParticipatingAwards) { $commonEquityNI * $stockholderShare } else { $commonEquityNI }
        $da = if ($ComponentPeriodOne -and $i -eq 0) {
            $q4AnnualizedDA * $q4Weight + ($fullYearRevenue * $Outcome.DA[0]) * $nextYearWeight
        } else {
            $revenue * $Outcome.DA[$ratioIndex]
        }
        $capex = $da
        $icGrowth = if ($ComponentPeriodOne -and $i -eq 0) {
            $q4ICGrowth * $q4Weight + $Outcome.ICGrowth[0] * $nextYearWeight
        } else {
            $Outcome.ICGrowth[$ratioIndex]
        }
        $endIC = $openIC * ((D '1') + $icGrowth)
        $otherInvestment = $endIC - $openIC

        if (($Outcome.Id -eq 'O6') -and ($i -lt 2) -and ($commonStockholderNI -gt 0)) {
            $otherInvestment = $commonStockholderNI / ((D '1') - $auditL)
            $endIC = $openIC + $otherInvestment
        }

        $borrowing = if ($ZeroBorrowing) { D '0' } else { $otherInvestment * $auditL }
        $ownerCash = $commonStockholderNI + $da - $capex - $otherInvestment + $borrowing
        $pv = $ownerCash * $discount[$i]
        $pvExplicit += $pv

        $growth = if ($i -eq 0) { $revenue / $normalizedRevenue - (D '1') } else { $revenue / $rows[$i-1].Revenue - (D '1') }
        $assets *= ((D '1') + $growth)
        $debt = $endIC * $auditL
        $equity = $endIC - $debt
        $operatingLiabilities = $assets - $endIC
        $preInterestProfit = $revenue + $addback - $expense - $provision - $otherLoss
        $nopat = $preInterestProfit * ((D '1') - $Outcome.Tax[$ratioIndex])

        $rows += [pscustomobject]@{
            Period = $i + 1; Revenue = $revenue; CommonEquityNI = $commonEquityNI
            CommonNI = $commonStockholderNI; Pretax = $preTax; Tax = $tax; Preferred = $preferred
            Expense = $expense; Provision = $provision; OtherLoss = $otherLoss; DA = $da; Capex = $capex
            OtherInvestment = $otherInvestment; Borrowing = $borrowing; OwnerCash = $ownerCash
            Assets = $assets; OperatingLiabilities = $operatingLiabilities
            Debt = $debt; Equity = $equity; IC = $endIC; NOPAT = $nopat
            PV = $pv; DiscountFactor = $discount[$i]
        }
        $openIC = $endIC; $openDebt = $debt
    }

    $last = $rows[9]
    $terminalIndex = if ($HoldPeriodFiveRatios) { 4 } else { 9 }
    $revenue11 = $last.Revenue * ((D '1') + $Outcome.G)
    $addback11 = $revenue11 * $auditEmbeddedRatio
    $expense11 = $revenue11 * $Outcome.Expense[$terminalIndex]
    $provision11 = $revenue11 * $Outcome.Provision[$terminalIndex]
    $otherLoss11 = $revenue11 * $Outcome.OtherLoss[$terminalIndex]
    $interest11 = $last.Debt * $debtRates[$terminalIndex]
    $preTax11 = $revenue11 + $addback11 - $expense11 - $provision11 - $otherLoss11 - $interest11
    $tax11 = $preTax11 * $Outcome.Tax[$terminalIndex]
    $commonEquityNI11 = $preTax11 - $tax11 - (D '1169')
    $commonNI11 = if ($AllocateParticipatingAwards) { $commonEquityNI11 * $stockholderShare } else { $commonEquityNI11 }
    $endIC11 = $last.IC * ((D '1') + $Outcome.G)
    $investment11 = $endIC11 - $last.IC
    $borrowing11 = if ($ZeroBorrowing) { D '0' } else { $investment11 * $auditL }
    $ownerCash11 = $commonNI11 - $investment11 + $borrowing11
    $terminalValue = $ownerCash11 / ($DiscountRate - $Outcome.G)
    $pvTerminal = $terminalValue * $discount[9]
    $equityValue = $pvExplicit + $pvTerminal + $excessAssets

    $preInterestProfit11 = $revenue11 + $addback11 - $expense11 - $provision11 - $otherLoss11
    $nopat11 = $preInterestProfit11 * ((D '1') - $Outcome.Tax[$terminalIndex])
    $totalReinvestmentRate = $investment11 / $nopat11
    $roncFromGrowth = $Outcome.G / $totalReinvestmentRate
    $roncFromBalance = $nopat11 / $last.IC
    $incrementalNOPATReturn = ($nopat11 - $last.NOPAT) / $investment11

    [pscustomobject]@{
        Rows = $rows; PVExplicit = $pvExplicit; PVTerminal = $pvTerminal
        EquityValue = $equityValue; PerShare = $equityValue / $shares
        Revenue11 = $revenue11; CommonNI11 = $commonNI11; NOPAT11 = $nopat11
        Investment11 = $investment11; Borrowing11 = $borrowing11; OwnerCash11 = $ownerCash11
        TotalReinvestmentRate = $totalReinvestmentRate; RONC = $roncFromGrowth
        RONCFromBalance = $roncFromBalance; IncrementalNOPATReturn = $incrementalNOPATReturn
        BalanceCheck = $last.Assets - $last.OperatingLiabilities - $last.Debt - $last.Equity
    }
}

Write-Output ('Decimal test|{0:N2}' -f $test)
Write-Output ('TTM revenue|{0}|{1}|{2}|{3}' -f $raw.RevenueFY25,$raw.Revenue9M26,$raw.Revenue9M25,$ttmRevenue)
Write-Output ('TTM net income|{0}|{1}|{2}|{3}' -f $raw.NetIncomeFY25,$raw.NetIncome9M26,$raw.NetIncome9M25,$ttmNetIncome)
Write-Output ('TTM common equity NI|{0}|{1}|{2}|{3}' -f $raw.CommonEquityNIFY25,$raw.CommonEquityNI9M26,$raw.CommonEquityNI9M25,$ttmCommonEquityNI)
Write-Output ('TTM common stockholder NI|{0}|{1}|{2}|{3}' -f $raw.CommonStockholderNIFY25,$raw.CommonStockholderNI9M26,$raw.CommonStockholderNI9M25,$ttmCommonStockholderNI)
Write-Output ('TTM D&A|{0}|{1}|{2}|{3}' -f $raw.DAFY25,$raw.DA9M26,$raw.DA9M25,$ttmDA)
Write-Output ('TTM SBC|{0}|{1}|{2}|{3}' -f $raw.SBCFY25,$raw.SBC9M26,$raw.SBC9M25,$ttmSBC)
Write-Output ('Stockholder share of common-equity income|{0:P8}' -f $stockholderShare)
Write-Output ('P1 4Q normalized annualized component|{0:N3}|weight {1:P8}' -f $q4AnnualizedNormalizedRevenue,$q4Weight)
Write-Output ('Rate|Treasury {0:P4}|ERP {1:P4}|r {2:P4}' -f $treasury10Y,$impliedERP,$r)
Write-Output ('Funding reclassification|structured notes {0:N3}|FHLB retained as debt {1:N3}|debt {2:N3}|IC {3:N3}|L {4:P8}|embedded interest ratio {5:P8}' -f `
    $operatingStructuredNotes,$reportedFHLBAdvances,$correctedValuationDebt0930,$correctedInvestedCapital0930,$correctedL,$correctedEmbeddedDebtInterestRatio)

$audit = [ordered]@{}
foreach ($o in $outcomes) {
    $modeled = Audit-Outcome $o $r $false $false $false $false $false
    $allocationOnly = Audit-Outcome $o $r $true $false $false $false $false
    $timingCorrected = Audit-Outcome $o $r $true $true $false $false $false
    $corrected = Audit-Outcome $o $r $true $true $true $false $false
    $noBorrow = Audit-Outcome $o $r $true $true $true $true $false
    $fullPreFade = Audit-Outcome $o $r $true $true $true $false $true
    $lowRate = Audit-Outcome $o ($r - (D '0.01')) $true $true $true $false $false
    $highRate = Audit-Outcome $o ($r + (D '0.01')) $true $true $true $false $false
    $audit[$o.Id] = [pscustomobject]@{
        Outcome=$o; Modeled=$modeled; AllocationOnly=$allocationOnly; TimingCorrected=$timingCorrected
        Corrected=$corrected; NoBorrow=$noBorrow; FullPreFade=$fullPreFade; LowRate=$lowRate; HighRate=$highRate
    }
    Write-Output ('AUDIT|{0}|modeled {1:N6}|allocation {2:N6}|timing {3:N6}|corrected {4:N6}|R1 {5:N6}|R2 {6:N6}|R3 {7:N6}|noBorrow {8:N6}|preFade {9:N6}|balance {10:N6}' -f `
        $o.Id,$modeled.PerShare,$allocationOnly.PerShare,$timingCorrected.PerShare,$corrected.PerShare,($allocationOnly.PerShare-$modeled.PerShare),($timingCorrected.PerShare-$allocationOnly.PerShare),($corrected.PerShare-$timingCorrected.PerShare),$noBorrow.PerShare,$fullPreFade.PerShare,$corrected.BalanceCheck)
    Write-Output ('P1|{0}|revenue {1:N3}|commonNI {2:N3}|ownerCash {3:N3}|DA {4:N3}|capex {5:N3}' -f `
        $o.Id,$corrected.Rows[0].Revenue,$corrected.Rows[0].CommonNI,$corrected.Rows[0].OwnerCash,$corrected.Rows[0].DA,$corrected.Rows[0].Capex)
    Write-Output ('TERMINAL|{0}|revenue {1:N3}|NOPAT {2:N3}|investment {3:N3}|reinv {4:P6}|RONC-g {5:P6}|RONC-bs {6:P6}|incremental {7:P6}' -f `
        $o.Id,$corrected.Revenue11,$corrected.NOPAT11,$corrected.Investment11,$corrected.TotalReinvestmentRate,$corrected.RONC,$corrected.RONCFromBalance,$corrected.IncrementalNOPATReturn)
    Write-Output ('SENSITIVITY|{0}|r-100 {1:N6}|r+100 {2:N6}' -f $o.Id,$lowRate.PerShare,$highRate.PerShare)
}

$weightedModeled = D '0'; $weightedAllocation = D '0'; $weightedTiming = D '0'; $weightedCorrected = D '0'; $weightedNoBorrow = D '0'; $weightedPreFade = D '0'
foreach ($o in $outcomes) {
    $weightedModeled += $o.Probability * $audit[$o.Id].Modeled.PerShare
    $weightedAllocation += $o.Probability * $audit[$o.Id].AllocationOnly.PerShare
    $weightedTiming += $o.Probability * $audit[$o.Id].TimingCorrected.PerShare
    $weightedCorrected += $o.Probability * $audit[$o.Id].Corrected.PerShare
    $weightedNoBorrow += $o.Probability * $audit[$o.Id].NoBorrow.PerShare
    $weightedPreFade += $o.Probability * $audit[$o.Id].FullPreFade.PerShare
}
Write-Output ('WEIGHTED|modeled {0:N6}|allocation {1:N6}|timing {2:N6}|corrected {3:N6}|R1 {4:N6}|R2 {5:N6}|R3 {6:N6}|noBorrow {7:N6}|preFade {8:N6}' -f `
    $weightedModeled,$weightedAllocation,$weightedTiming,$weightedCorrected,($weightedAllocation-$weightedModeled),($weightedTiming-$weightedAllocation),($weightedCorrected-$weightedTiming),$weightedNoBorrow,$weightedPreFade)
Write-Output ('Probability sum|{0:N12}' -f (($outcomes | ForEach-Object {$_.Probability} | Measure-Object -Sum).Sum + (D '0.005')))
