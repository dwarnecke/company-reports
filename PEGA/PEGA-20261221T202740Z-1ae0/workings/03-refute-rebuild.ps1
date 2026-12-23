param(
    [switch]$WriteSchedules,
    [switch]$Diagnostics
)
. "$PSScriptRoot/03-refute-drivers.ps1"

# The legacy calculation selected Math.Max(Int32, Int32). This branch reproduces
# the original result for comparison. The default branch preserves USD millions.
function Nonnegative([double]$Amount, [bool]$Legacy) {
    if ($Legacy) { return [math]::Max(0, [int]$Amount) }
    return [math]::Max(0.0, $Amount)
}

function Total($Amounts) {
    return [double](($Amounts | Measure-Object -Sum).Sum)
}

$r = $riskFree + $premium
$l = $bridge.Debt / ($bridge.LatestEquity + $bridge.Debt - $bridge.MarketableAndCash)
$cashAvailable = $bridge.Domestic + $bridge.CfoBeforeAccruedSettlement * $bridge.DomesticShareOfOperatingCash -
    $bridge.AccruedSettlementPaid - $bridge.Capex - $bridge.Buybacks - $bridge.Dividend - $bridge.MinimumCash
$ventureValue = $bridge.Venture * $bridge.VentureRealization
$domesticExcess = Nonnegative $cashAvailable $false
$projectedFY26 = (Total $nineMonth) + (Total $q4)

function Build-SalesAndCosts($Case) {
    $cloudAcv, $supportAcv, $licenseAcv = $startingAcv
    $priorCalendar = $q4
    $priorClosingStub = $stub2026
    $consulting = $nineMonth[3] + $q4[3]
    for ($idx=0; $idx -lt $forecastYears; $idx++) {
        $legacyPricing = 1 + $Case.LicensePrice[$idx]
        $supportBeforeMove = $supportAcv * $Case.MaintBase[$idx] * $legacyPricing
        $licenseBeforeMove = $licenseAcv * $Case.LicenseBase[$idx] * $legacyPricing
        $move = ($supportBeforeMove + $licenseBeforeMove) * $Case.Migration[$idx]
        $supportClose = $supportBeforeMove * (1 - $Case.Migration[$idx])
        $licenseClose = $licenseBeforeMove * (1 - $Case.Migration[$idx])
        $cloudClose = $cloudAcv * (1 + $Case.Existing[$idx] + $Case.New[$idx]) * (1 + $Case.Price[$idx]) + $move
        $consulting *= 1 + $Case.ServiceGrowth[$idx]
        $calendar = @(
            ($cloudAcv + $cloudClose) * .5 * $Case.Delivery[$idx]
            ($supportAcv + $supportClose) * .5
            ($licenseAcv + $licenseClose) * .5 * $Case.Timing[$idx]
            $consulting
        )
        $grossRates = @($Case.CloudGM[$idx], $Case.MaintGM[$idx], .995, $Case.ServiceGM[$idx])
        $amounts = @()
        $gross = 0.0
        $stubSales = 0.0
        for ($stream=0; $stream -lt 4; $stream++) {
            $firstStub = $priorCalendar[$stream] * $priorClosingStub[$stream]
            $nextStub = $calendar[$stream] * (1 - $laterStub[$stream])
            $amounts += $firstStub + $nextStub
            $firstRate = $grossRates[$stream]
            if ($idx -eq 0) { $firstRate = $q4GrossMargins[$stream] }
            $gross += $firstStub * $firstRate + $nextStub * $grossRates[$stream]
            $stubSales += $firstStub
        }
        $sales = Total $amounts
        $salesMarketing = $sales * $Case.Sales[$idx]
        $rd = $sales * $Case.RD[$idx]
        $general = $sales * $Case.GA[$idx]
        $sbc = $sales * $Case.Sbc[$idx]
        if ($idx -eq 0) {
            $within2027 = $sales - $stubSales
            $salesMarketing = $within2027 * $Case.Sales[$idx] + $q4OperatingCosts.Sales * (10/92)
            $rd = $within2027 * $Case.RD[$idx] + $q4OperatingCosts.Research * (10/92)
            $general = $within2027 * $Case.GA[$idx] + $q4OperatingCosts.General * (10/92)
            $sbc = $within2027 * $Case.Sbc[$idx] + $q4OperatingCosts.Sbc * (10/92)
        }
        $ebit = $gross - $salesMarketing - $rd - $general
        [pscustomobject]@{
            Sales=$sales; Cloud=$amounts[0]; Support=$amounts[1]; License=$amounts[2]; Service=$amounts[3]
            Gross=$gross; SM=$salesMarketing; RD=$rd; GA=$general; SbcIncluded=$sbc; Ebit=$ebit
            Margin=$ebit/$sales; Calendar=(Total $calendar); Acv=$cloudClose+$supportClose+$licenseClose
        }
        $cloudAcv, $supportAcv, $licenseAcv = $cloudClose, $supportClose, $licenseClose
        $priorCalendar = $calendar
        $priorClosingStub = $laterStub
    }
}

function Discount-CashFlows($Case, $Annual, [double]$Rate, [bool]$Legacy, [bool]$NoBorrow, [bool]$HoldPeak, [bool]$AssumeR) {
    $reinvestmentReturn = $Case.R
    if ($AssumeR -or $null -eq $reinvestmentReturn) { $reinvestmentReturn = $Rate }
    $oldOperatingAssets = $opening.Cash + $opening.Billed + $opening.Unbilled + $opening.Contract +
        $opening.OtherAssets + $opening.LeaseAsset
    $oldOperatingLiabilities = $opening.Deferred + $opening.OtherLiabilities + $opening.LeaseLiability
    $oldNwc = $oldOperatingAssets - $oldOperatingLiabilities
    $commission = $opening.Commission
    $fixedAssets = $opening.Fixed
    $growthAssets = $opening.GrowthAssets
    $debt = $opening.Debt
    $legalPayable = $opening.Settlement
    $bookEquity = $oldNwc + $commission + $fixedAssets + $opening.Goodwill + $growthAssets - $debt - $legalPayable
    $peakPeriod = 0
    for ($idx=1; $idx -lt $Annual.Count; $idx++) {
        if ($Annual[$idx].Margin -gt $Annual[$peakPeriod].Margin) { $peakPeriod=$idx }
    }
    $annualCash = @(for ($idx=0; $idx -lt $Annual.Count; $idx++) {
        $current = $Annual[$idx]
        $ratiosFrom = $idx
        if ($HoldPeak -and $idx -gt $peakPeriod) { $ratiosFrom = $peakPeriod }
        $mixBase = $Annual[$ratiosFrom]
        $scale = $current.Sales / $mixBase.Sales
        $ebit = $mixBase.Ebit * $scale
        $workingAssets = (Total @($baseWc.Cash,$baseWc.Billed,$baseWc.Contract,$baseWc.OtherAssets,$baseWc.LeaseAsset)) * $current.Sales +
            $Case.Unbilled * $mixBase.License * $scale
        $workingLiabilities = ($baseWc.OtherLiabilities + $baseWc.LeaseLiability) * $current.Sales +
            $Case.Deferred[$ratiosFrom] * ($mixBase.Cloud + $mixBase.Support) * $scale
        $nwc = $workingAssets - $workingLiabilities
        $nextCommission = $baseWc.Commission * ($mixBase.Cloud + $mixBase.Support + $mixBase.License) * $scale
        $capex = $Case.Capex[$ratiosFrom] * $current.Sales
        $da = $Case.DA[$ratiosFrom] * $current.Sales
        $nopat = $ebit * (1 - $baseTax)
        $sameMixInvestment = $capex - $da + $g * ($nwc + $nextCommission)
        $growthInvestment = $growthSpendPhase[$idx] * (Nonnegative (($g / $reinvestmentReturn) * $nopat - $sameMixInvestment) $Legacy)
        $changePayable = 0.0
        if ($Case.ContainsKey('SettlementExpense')) { $changePayable = $Case.SettlementExpense[$idx] - $Case.SettlementPaid[$idx] }
        $movementNwc = $nwc - $oldNwc - $changePayable
        $other = $nextCommission - $commission + $growthInvestment
        $investment = $capex - $da + $movementNwc + $other
        $interest = $debt * $agreementInterest
        $tax = Nonnegative (($ebit - $interest) * $baseTax - $Case.Relief[$idx]) $Legacy
        $coreNi = $ebit - $interest - $tax
        $netIncome = $coreNi - $Case.Legal[$idx] - $changePayable
        $borrowing = 0.0
        if (!$NoBorrow) { $borrowing = $Case.Financing[$idx] + $l * $investment }
        $cashFlow = $netIncome - $investment + $borrowing
        $cashCheck = $coreNi - $Case.Legal[$idx] - ($nwc - $oldNwc + $other + $capex - $da) + $borrowing
        if ([math]::Abs($cashFlow - $cashCheck) -gt 0.0000001) { throw 'Legal payable was double-counted.' }
        $debt += $borrowing
        $fixedAssets += $capex - $da
        $growthAssets += $growthInvestment
        $legalPayable += $changePayable
        $commission = $nextCommission
        $oldNwc = $nwc
        $opAssets = $workingAssets + $commission + $growthAssets + $fixedAssets + $opening.Goodwill
        $opLiabilities = $workingLiabilities + $legalPayable
        $bookEquity += $netIncome - $cashFlow
        if ([math]::Abs($opAssets - $opLiabilities - $debt - $bookEquity) -gt 0.0000001) { throw 'Operating balance sheet failed.' }
        [pscustomobject]@{
            Period=$idx+1; Revenue=$current.Sales; EBIT=$ebit; Interest=$interest; Tax=$tax; CoreNI=$coreNi
            NI=$netIncome; Capex=$capex; DA=$da; WCInv=$movementNwc; GrowthInvestment=$growthInvestment
            OtherInv=$other; NetInv=$investment; NetDebt=$borrowing; Owner=$cashFlow
            OwnerPV=$cashFlow/[math]::Pow(1+$Rate,$idx+1); OAssets=$opAssets; OLiabilities=$opLiabilities; Debt=$debt; OpEquity=$bookEquity
        }
    })
    $finalYear = $annualCash[-1]
    $terminalEbit = $finalYear.EBIT * (1 + $g)
    $terminalNopat = $terminalEbit * (1 - $baseTax)
    $terminalNi = ($terminalEbit - $debt * $agreementInterest) * (1 - $baseTax)
    $terminalInv = $terminalNopat * $g / $reinvestmentReturn
    $terminalDebt = 0.0
    if (!$NoBorrow) { $terminalDebt = $l * $terminalInv }
    $terminalCash = $terminalNi - $terminalInv + $terminalDebt
    $terminalPV = $terminalCash / (($Rate-$g) * [math]::Pow(1+$Rate,$Annual.Count))
    $cashPV = Total $annualCash.OwnerPV
    $excessAssets = (Nonnegative $cashAvailable $Legacy) + $ventureValue
    [pscustomobject]@{
        Price=($cashPV+$terminalPV+$excessAssets)/$shares; ExplicitPV=$cashPV; TerminalPV=$terminalPV; TerminalCash=$terminalCash
        TerminalNI=$terminalNi; TerminalInv=$terminalInv; TerminalR=$reinvestmentReturn; Peak=$peakPeriod+1; Annual=$annualCash
        ExcessAssets=$excessAssets
    }
}

$modeledPrice = @{C=27.17; B=43.08; E=8.37; A=19.37; D=0.00}
$review = [ordered]@{}
foreach ($id in $config.Keys) {
    $case = $config[$id]
    $annual = @(Build-SalesAndCosts $case)
    $asPublished = Discount-CashFlows $case $annual $r $true $false $false $false
    $precise = Discount-CashFlows $case $annual $r $false $false $false $false
    if ([math]::Round($asPublished.Price,2) -ne $modeledPrice[$id]) { throw "Legacy price $id does not reconcile." }
    $review[$id] = [pscustomobject]@{
        Name=$case.Name; Probability=$case.Probability; Modeled=$modeledPrice[$id]; Legacy=$asPublished.Price; Rebuilt=$precise.Price
        LowR=(Discount-CashFlows $case $annual ($r-.01) $false $false $false $false).Price
        HighR=(Discount-CashFlows $case $annual ($r+.01) $false $false $false $false).Price
        NoBorrow=(Discount-CashFlows $case $annual $r $false $true $false $false).Price
        Peak=(Discount-CashFlows $case $annual $r $false $false $true $false).Price
        RStress=(Discount-CashFlows $case $annual $r $false $false $false $true).Price
        P5Gap=$annual[4].Sales/$case.Target5-1; P10Gap=$annual[9].Sales/$case.Target10-1
        SalesCosts=$annual; P=$precise
    }
}
$estateClaims = $defaultCase.Secured + $defaultCase.Administration + $defaultCase.OtherPriority + $defaultCase.Appian + $defaultCase.OtherUnsecured
$estate = $defaultCase.SaleMultiple * $defaultCase.Sales + $defaultCase.EstateCash + $defaultCase.VentureRecovery
$defaultUnfloored = ($estate - $estateClaims) / ([math]::Pow(1+$r,$defaultCase.SalePeriod)*$shares)
$defaultValue = Nonnegative $defaultUnfloored $false
$review.D = [pscustomobject]@{
    Name='Judgment Forces Restructuring'; Probability=.05; Modeled=0.0; Legacy=$defaultValue; Rebuilt=$defaultValue
    LowR=0.0; HighR=0.0; NoBorrow=0.0; Peak=0.0
}
$weight = 0.0
$weightOld = 0.0
$probabilities = 0.0
foreach ($item in $review.Values) {
    $weight += [math]::Round($item.Rebuilt,2) * $item.Probability
    $weightOld += $item.Modeled * $item.Probability
    $probabilities += $item.Probability
}
if ([math]::Abs($probabilities - 1) -gt 0.000001) { throw 'Probabilities must sum to 1.' }

if ($WriteSchedules) {
    foreach ($id in $config.Keys) {
        $p = $review[$id].P
        $p.Annual | Export-Csv (Join-Path $PSScriptRoot "03-refute-$id-schedule.csv") -NoTypeInformation
        $rows = @('| P | Tax | Net income to common | Other reinv. | Net inv. | Owner CF | PV owner CF | Operating assets | Operating equity |',
            '|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
        foreach ($yr in $p.Annual) {
            $rows += ('| {0} | {1:N3} | {2:N3} | {3:N3} | {4:N3} | {5:N3} | {6:N3} | {7:N3} | {8:N3} |' -f
                $yr.Period,$yr.Tax,$yr.NI,$yr.OtherInv,$yr.NetInv,$yr.Owner,$yr.OwnerPV,$yr.OAssets,$yr.OpEquity)
        }
        $rows | Set-Content (Join-Path $PSScriptRoot "03-refute-$id-schedule.md")
    }
}

if ($Diagnostics) {
    $researchSpend = @(236.986,260.630,294.349,295.512,298.074,312.681)
    $researchAdjusted = @(427.231,429.868,312.977,361.582)
    $reportedEbit = @(80.954,123.882,263.100)
    $researchAsset = @(for ($idx=2; $idx -lt $researchSpend.Count; $idx++) {
        $researchSpend[$idx] + (2*$researchSpend[$idx-1]+$researchSpend[$idx-2])/3
    })
    'FY2023 through FY2025 approximate research-capitalized ROIC'
    for ($idx=0; $idx -lt 3; $idx++) {
        $amort = ($researchSpend[$idx]+$researchSpend[$idx+1]+$researchSpend[$idx+2])/3
        $capital = ($researchAdjusted[$idx]+$researchAdjusted[$idx+1]+$researchAsset[$idx]+$researchAsset[$idx+1])/2
        ($reportedEbit[$idx]+$researchSpend[$idx+3]-$amort)*(1-$baseTax)/$capital
    }
    foreach ($id in $config.Keys) {
        $x = $review[$id]
        "Scenario $id, terminal, P1-P2, P5/P10 departures, stress if R falls to r"
        $x.P | Select-Object ExplicitPV,TerminalPV,TerminalCash,ExcessAssets
        $x.P.Annual | Select-Object -First 2 Period,Revenue,NI,CoreNI,EBIT,Owner
        $x | Select-Object P5Gap,P10Gap,RStress
    }
}
$review.GetEnumerator() | ForEach-Object {
    [pscustomobject]@{
        ID=$_.Key; Probability=$_.Value.Probability; Modeled=$_.Value.Modeled; Legacy=$_.Value.Legacy; Rebuilt=$_.Value.Rebuilt
        LowR=$_.Value.LowR; HighR=$_.Value.HighR; NoBorrow=$_.Value.NoBorrow; Peak=$_.Value.Peak
    }
} | Format-Table -AutoSize
"FY26 projected revenue: $projectedFY26. Domestic surplus $domesticExcess, ventures $ventureValue."
"Default unfloored: $defaultUnfloored."
"Weighted value using printed cents: $weightOld -> $weight; probability sum: $probabilities."
