param([switch]$Detail)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '03-model-inputs.ps1')

$check = [decimal]1
1..2 | ForEach-Object { $check *= [decimal]1.10 }
if (([decimal]121 / $check) -ne [decimal]100) { throw 'Decimal check failed.' }

function Sum-Amounts($Amounts) {
    $sum = [decimal]0
    foreach ($amount in $Amounts) { $sum += [decimal]$amount }
    return $sum
}

function Display($Number, [int]$Places = 2) {
    return ([decimal]$Number).ToString("F$Places", [Globalization.CultureInfo]::InvariantCulture)
}

function Assert-Balance($Assets, $Liabilities, $Equity, $Label) {
    $difference = [decimal]$Assets - $Liabilities - $Equity
    if ([math]::Abs($difference) -gt [decimal]0.00000001) {
        throw "$Label does not balance by $difference."
    }
}

function Rate($Number) { return ([decimal]$Number / [decimal]100) }

$discountRate = $treasury + $premium
$septemberExcess = $startCash - $minimumCash - $trappedCash + $marketable
$septemberOperatingCapital = $bookDebt + $bookEquity - $septemberExcess
$debtShare = $bookDebt / $septemberOperatingCapital
$bookOtherOperatingAssets = $bookAssets - $startCash - $marketable - $bookTradeAssets -
    $bookPlant - $bookIntangibles - $bookDeferredTaxAsset
$bookOperatingLiabilities = $bookTradeLiabilities + $bookTaxPayable + $bookEarnouts + $bookOtherLiabilities
Assert-Balance $bookAssets ($bookDebt + $bookOperatingLiabilities) $bookEquity 'September filed balance'

$quarterRevenue = Sum-Amounts ($products.Values | ForEach-Object { $_[2] })
$nineMonthRevenue = Sum-Amounts ($products.Values | ForEach-Object { $_[0] })
$nineMonthAdjustments = Sum-Amounts ($products.Values | ForEach-Object { $_[1] })
$calendar26Revenue = $quarterRevenue + $nineMonthRevenue - $nineMonthAdjustments
$quarterMargin = $quarterGrossMargin - $quarterResearch - $quarterSelling
$quarterOperatingProfit = $quarterRevenue * $quarterMargin
$octNovFraction = [decimal]61 / [decimal]92
$octNovEBIT = $quarterOperatingProfit * $octNovFraction
$octNovInterest = $bookDebt * $quarterAnnualDebtCost * [decimal]61 / [decimal]365
$octNovIncome = ($octNovEBIT - $octNovInterest) * (1 - $quarterTax)
$octNovDA = $quarterDA * $octNovFraction
$octNovCapex = $quarterCapex * $octNovFraction
$dividendReserve = $dividendPerShare * $shares
$octNovAcquisitions = $octNovMeridaUpfront + $octNovExternalInvestment
$valuationCash = $startCash + $octNovIncome + $octNovDA - $octNovCapex - $octNovWcUse -
    $octNovAcquisitions - $octNovRepurchases - $dividendReserve
$excessAssets = $valuationCash - $minimumCash - $trappedCash + $marketable
$openingTradeAssets = $bookTradeAssets + $octNovWcUse
$openingPlant = $bookPlant + $octNovCapex - $plantAllocationOfDA * $octNovDA
$openingIntangibles = $bookIntangibles + $octNovAcquisitions - (1 - $plantAllocationOfDA) * $octNovDA
$openingOperatingAssets = $minimumCash + $trappedCash + $openingTradeAssets + $openingPlant +
    $openingIntangibles + $bookDeferredTaxAsset + $bookOtherOperatingAssets
$openingEquity = $bookEquity + $octNovIncome - $octNovRepurchases - $dividendReserve - $excessAssets
Assert-Balance $openingOperatingAssets ($bookOperatingLiabilities + $bookDebt) $openingEquity 'Valuation date operating balance'

$peerCapital24 = [decimal]$peerDebt[0] + $peerEquity[0] - $peerCash[0]
$peerCapital25 = [decimal]$peerDebt[1] + $peerEquity[1] - $peerCash[1]
$peerReturn = $peerOperatingIncome * (1 - $peerTaxes / $peerPretax) /
    (($peerCapital24 + $peerCapital25) / [decimal]2)

function Calendar-Sales($Case) {
    $previous = [ordered]@{}
    $q4 = [ordered]@{}
    foreach ($product in $products.Keys) {
        $filed, $oneOff, $forecast = $products[$product]
        $previous[$product] = [decimal]$filed - $oneOff + $forecast
        $q4[$product] = [decimal]$forecast
    }
    $calendar = @{}
    $calendar[2026] = $q4
    for ($index = 0; $index -lt 10; $index++) {
        $annual = [ordered]@{}
        $annual.TirzepatideUS = $previous.TirzepatideUS * (1 + (Rate $Case.USVolume[$index])) *
            (1 + (Rate $Case.USPrice[$index]))
        $annual.TirzepatideInternational = $previous.TirzepatideInternational *
            (1 + (Rate $Case.IntVolume[$index])) * (1 + (Rate $Case.IntPrice[$index]))
        $annual.Foundayo = $previous.Foundayo * (1 + (Rate $Case.PillVolume[$index])) *
            (1 + (Rate $Case.PillPrice[$index]))
        foreach ($product in $commonProductGrowth.Keys) {
            $annual[$product] = $previous[$product] * (1 + (Rate $commonProductGrowth[$product][$index]))
        }
        $annual.Successors = [decimal]$Case.Successors[$index]
        $calendar[2027 + $index] = $annual
        $previous = $annual
    }
    return $calendar
}

function Forecast-Case($Id, $Case, [decimal]$Discount, [bool]$NoBorrow, [bool]$Freeze) {
    $calendar = Calendar-Sales $Case
    $plant = $openingPlant
    $intangibles = $openingIntangibles
    $tradeWorkingCapital = $openingTradeAssets - $bookTradeLiabilities
    $deferredTaxAsset = $bookDeferredTaxAsset
    $taxPayable = $bookTaxPayable
    $earnouts = $bookEarnouts
    $debt = $bookDebt
    $equity = $openingEquity
    $discountFactor = [decimal]1
    $presentValue = [decimal]0
    $lastRevenue = $calendar26Revenue
    $rows = @(
        for ($index = 0; $index -lt 10; $index++) {
            $year = 2027 + $index
            $daysInYear = [decimal]365
            $daysPrecedingYear = [decimal]365
            if ([datetime]::IsLeapYear($year)) { $daysInYear += 1 }
            if ([datetime]::IsLeapYear($year - 1)) { $daysPrecedingYear += 1 }
            $decemberFraction = [decimal]31 / $daysPrecedingYear
            if ($index -eq 0) { $decemberFraction = [decimal]31 / [decimal]92 }
            $firstElevenMonths = ($daysInYear - 31) / $daysInYear
            $sales = [ordered]@{}
            foreach ($product in $products.Keys) {
                $sales[$product] = $calendar[$year - 1][$product] * $decemberFraction +
                    $calendar[$year][$product] * $firstElevenMonths
            }
            $revenue = Sum-Amounts $sales.Values
            $december26Sales = [decimal]0
            if ($index -eq 0) { $december26Sales = $quarterRevenue * $decemberFraction }
            $currentSales = $revenue - $december26Sales
            $curveIndex = $index
            if ($Freeze -and $index -ge $Case.PreFade) { $curveIndex = $Case.PreFade - 1 }
            $gross = $currentSales * (Rate $Case.Gross[$curveIndex]) + $december26Sales * $quarterGrossMargin
            $research = $currentSales * (Rate $Case.Research[$curveIndex]) + $december26Sales * $quarterResearch
            $selling = $currentSales * (Rate $Case.Selling[$curveIndex]) + $december26Sales * $quarterSelling
            $incident = [decimal]0
            if ($Case.ContainsKey('IncidentCost')) { $incident = [decimal]$Case.IncidentCost[$index] }
            $operatingProfit = $gross - $research - $selling - $incident
            $debtInterest = $debt * (Rate $Case.Interest[$index])
            $pretax = $operatingProfit - $debtInterest
            $tax = [math]::Max([decimal]0, $pretax) * (Rate $Case.Tax[$index])
            $netIncome = $pretax - $tax
            $capex = $currentSales * (Rate $Case.Capex[$curveIndex])
            $da = $currentSales * (Rate $Case.DA[$curveIndex])
            $external = $revenue * (Rate $Case.External[$index])
            if ($index -eq 0) {
                $capex += $quarterCapex * $decemberFraction
                $da += $quarterDA * $decemberFraction
            }
            $nextTradeWorkingCapital = $revenue * (Rate $Case.WC[$curveIndex])
            $taxPayment = [decimal]0
            if ($index -eq 0) { $taxPayment = $taxPayableSettlement }
            $creditUsed = [decimal]$cashTaxCreditUse[$index]
            $workingInvestment = $nextTradeWorkingCapital - $tradeWorkingCapital + $taxPayment - $creditUsed
            $settlement = [decimal]$earnoutSettlement[$index]
            $otherInvestment = $external + $settlement
            $netInvestment = $capex - $da + $workingInvestment + $otherInvestment
            $newDebt = $debtShare * $netInvestment
            if ($NoBorrow) { $newDebt = [math]::Min([decimal]0, $newDebt) }
            $ownerCash = $netIncome - $netInvestment + $newDebt
            $plant += $capex - $plantAllocationOfDA * $da
            $intangibles += $external - (1 - $plantAllocationOfDA) * $da
            $taxPayable -= $taxPayment
            $deferredTaxAsset -= $creditUsed
            $earnouts -= $settlement
            $tradeWorkingCapital = $nextTradeWorkingCapital
            $tradeAssets = $revenue * $tradeAssetRatio
            $tradeLiabilities = $tradeAssets - $tradeWorkingCapital
            $assets = $minimumCash + $trappedCash + $tradeAssets + $plant + $intangibles +
                $deferredTaxAsset + $bookOtherOperatingAssets
            $liabilities = $tradeLiabilities + $earnouts + $bookOtherLiabilities + $taxPayable
            $debt += $newDebt
            $equity += $netIncome - $ownerCash
            Assert-Balance $assets ($liabilities + $debt) $equity "Case $Id period $($index + 1)"
            $discountFactor *= 1 + $Discount
            $pv = $ownerCash / $discountFactor
            $presentValue += $pv
            $growth = $revenue / $lastRevenue - 1
            $lastRevenue = $revenue
            [pscustomobject]@{
                Period=($index + 1); Year=$year; Revenue=$revenue; Growth=$growth
                US=$sales.TirzepatideUS; Int=$sales.TirzepatideInternational; Pill=$sales.Foundayo
                Successors=$sales.Successors
                Legacy=($sales.Jardiance + $sales.Trulicity + $sales.OtherCardio)
                Jardiance=$sales.Jardiance; Trulicity=$sales.Trulicity; OtherCardio=$sales.OtherCardio
                Verzenio=$sales.Verzenio; OtherOncology=$sales.OtherOncology
                Oncology=($sales.Verzenio + $sales.OtherOncology)
                Immune=$sales.Immunology; Neuro=$sales.Neuroscience; Other=$sales.Other
                Gross=$gross; RD=$research; SalesExpense=$selling; SBC=($revenue * $sbcAsPercentSales)
                Incident=$incident; EBIT=$operatingProfit; Margin=($operatingProfit / $revenue)
                Interest=$debtInterest; Tax=$tax; NetIncome=$netIncome; DA=$da; Capex=$capex
                WC=$workingInvestment; External=$external; Earnouts=$settlement; OthInv=$otherInvestment
                NetInvestment=$netInvestment; Borrow=$newDebt; OCF=$ownerCash; PV=$pv
                OpeningDebt=($debt - $newDebt); Debt=$debt; Equity=$equity; Assets=$assets
                TradeAssets=$tradeAssets; TradeLiabilities=$tradeLiabilities; OpLiabs=$liabilities
                Plant=$plant; Intangibles=$intangibles; DeferredTaxAsset=$deferredTaxAsset
                TaxPayable=$taxPayable; EarnoutLiab=$earnouts; TradeWC=$tradeWorkingCapital
                Coverage=($operatingProfit / $debtInterest); DebtEBITDA=($debt / ($operatingProfit + $da))
                DiscountFactor=$discountFactor; TaxCredit=$creditUsed; PriorTaxPayment=$taxPayment
            }
        }
    )
    $terminalGrowth = Rate $Case.G
    if ($terminalGrowth -ge $Discount) { throw "Invalid terminal growth for $Id." }
    $returnOnInvestment = $Discount
    if ($Case.TerminalReturn -gt 0) { $returnOnInvestment = Rate $Case.TerminalReturn }
    $last = $rows[-1]
    $terminalRevenue = $last.Revenue * (1 + $terminalGrowth)
    $terminalOperatingIncome = $terminalRevenue * $last.Margin
    $terminalTaxRate = Rate $Case.Tax[9]
    $terminalInterest = $last.Debt * (Rate $Case.Interest[9])
    $terminalNet = ($terminalOperatingIncome - $terminalInterest) * (1 - $terminalTaxRate)
    $terminalNOPAT = $terminalOperatingIncome * (1 - $terminalTaxRate)
    $terminalInvest = $terminalGrowth / $returnOnInvestment * $terminalNOPAT
    $terminalCapex = $last.Capex * (1 + $terminalGrowth)
    $terminalDA = $last.DA * (1 + $terminalGrowth)
    $terminalWC = $last.TradeWC * $terminalGrowth
    $terminalExternal = $terminalInvest - ($terminalCapex - $terminalDA + $terminalWC)
    $terminalBorrow = $terminalInvest * $debtShare
    if ($NoBorrow) { $terminalBorrow = [decimal]0 }
    $terminalOwnerCash = $terminalNet - $terminalInvest + $terminalBorrow
    $terminalValue = $terminalOwnerCash / ($Discount - $terminalGrowth)
    $presentTerminal = $terminalValue / $discountFactor
    $raw = ($presentValue + $presentTerminal + $excessAssets) / $shares
    return [pscustomobject]@{
        Case=$Id; Rows=$rows; Raw=$raw; Value=[math]::Max([decimal]0, $raw)
        PVYears=$presentValue; PVTerminal=$presentTerminal; TV=$terminalValue
        TerminalEBIT=$terminalOperatingIncome; TerminalInterest=$terminalInterest; TerminalSales=$terminalRevenue
        TerminalNI=$terminalNet; NOPAT=$terminalNOPAT; Reinvestment=$terminalInvest
        TerminalBorrow=$terminalBorrow; TerminalOCF=$terminalOwnerCash
        TerminalCapex=$terminalCapex; TerminalDA=$terminalDA; TerminalWC=$terminalWC
        TerminalExternal=$terminalExternal
        R=$returnOnInvestment; ReinvestRate=($terminalGrowth / $returnOnInvestment)
    }
}

function Distress-Recovery([decimal]$Discount) {
    $assets = [decimal]0
    foreach ($account in $distressAssets.Keys) {
        $book, $recovery = $distressAssets[$account]
        $assets += [decimal]$book * $recovery
    }
    $operatingClaims = $bookOperatingLiabilities * $distressOperatingClaimsFraction
    $claims = $bookDebt + $operatingClaims + $distressNewClaims + $distressProcessCosts
    $factor = [decimal]1
    1..$distressPeriod | ForEach-Object { $factor *= 1 + $Discount }
    $raw = ($assets - $claims) / $factor / $shares
    return [pscustomobject]@{ Value=[math]::Max([decimal]0, $raw); Raw=$raw; Assets=$assets; Claims=$claims }
}

Write-Output "Known decimal check: 121 / $check = 100"
Write-Output "date=$($date.ToString('yyyy-MM-dd')); r=$discountRate; shares=$shares; excess=$excessAssets; L=$debtShare; Sep capital=$septemberOperatingCapital"
Write-Output "Quarter revenue=$quarterRevenue; FY2026 total=$($quarterRevenue + $nineMonthRevenue); recurring=$calendar26Revenue"
$fullYearPerformanceMargin = ([decimal]35.327 + $quarterOperatingProfit) / ($quarterRevenue + $nineMonthRevenue)
$quarterNI = ($quarterOperatingProfit - $bookDebt * $quarterAnnualDebtCost * [decimal]92 / [decimal]365) * (1 - $quarterTax)
Write-Output ("Quarter normalized EBIT={0}, NI={1}, implied FY2026 performance margin={2}%" -f
    (Display $quarterOperatingProfit), (Display $quarterNI), (Display (100 * $fullYearPerformanceMargin)))
Write-Output "Opening bridge: EBIT=$octNovEBIT interest=$octNovInterest NI=$octNovIncome DA=$octNovDA capex=$octNovCapex dividend=$dividendReserve cash=$valuationCash"
Write-Output "Opening BS: trade assets=$openingTradeAssets trade liabs=$bookTradeLiabilities plant=$openingPlant intangibles=$openingIntangibles other operating assets=$bookOtherOperatingAssets; gross operating assets=$openingOperatingAssets operating liabilities=$bookOperatingLiabilities debt=$bookDebt operating equity=$openingEquity"
Write-Output ("AbbVie FY2025 book ROIC: {0}% on capital {1} / {2}" -f (Display ($peerReturn * 100)), $peerCapital24, $peerCapital25)

$weighted = [decimal]0
$weightedPrior = [decimal]0
$probability = $distressProbability
foreach ($id in $cases.Keys) {
    $case = $cases[$id]
    $base = Forecast-Case $id $case $discountRate $false $false
    $lower = Forecast-Case $id $case ($discountRate - [decimal]0.01) $false $false
    $higher = Forecast-Case $id $case ($discountRate + [decimal]0.01) $false $false
    $noBorrow = Forecast-Case $id $case $discountRate $true $false
    $freeze = Forecast-Case $id $case $discountRate $false $true
    $prior = Forecast-Case $id $case ($treasury + $previousPremium) $false $false
    $probability += [decimal]$case.Probability
    $weighted += [decimal]$case.Probability * $base.Value
    $weightedPrior += [decimal]$case.Probability * $prior.Value
    Write-Output ("{0} {1} raw={2} value={3} PV10={4} PVTV={5} TV={6} -100={7} +100={8} noBorrow={9} frozen={10} prior={11}" -f $id, $case.Name,
        (Display $base.Raw), (Display $base.Value), (Display $base.PVYears), (Display $base.PVTerminal),
        (Display $base.TV), (Display $lower.Value), (Display $higher.Value), (Display $noBorrow.Value),
        (Display $freeze.Value), (Display $prior.Value))
    $terminalFields = @('TerminalSales','TerminalEBIT','TerminalInterest','TerminalNI','NOPAT','Reinvestment',
        'TerminalBorrow','TerminalOCF','R','ReinvestRate','TerminalCapex','TerminalDA','TerminalWC','TerminalExternal')
    Write-Output (($terminalFields | ForEach-Object { "$_=$(Display $base.$_ 4)" }) -join '  ')
    Write-Output ("Minimum EBIT / interest {0}x, peak debt / EBITDA {1}x" -f
        (Display (($base.Rows.Coverage | Measure-Object -Minimum).Minimum)),
        (Display (($base.Rows.DebtEBITDA | Measure-Object -Maximum).Maximum)))
    $displayFields = @('Year','US','Int','Pill','Successors','Legacy','Oncology','Immune','Neuro','Other','Revenue',
        'Growth','Margin','EBIT','Interest','Tax','NetIncome','DA','Capex','WC','OthInv','Borrow','OCF',
        'Assets','OpLiabs','Debt','Equity')
    if ($Detail) {
        $displayFields = $base.Rows[0].PSObject.Properties.Name
    }
    Write-Output ($displayFields -join '|')
    foreach ($row in $base.Rows) {
        $fields = foreach ($field in $displayFields) {
            if ($field -in @('Year','Period')) { $row.$field }
            elseif ($field -in @('Growth','Margin')) { Display ($row.$field * 100) 1 }
            else { Display $row.$field }
        }
        Write-Output ($fields -join '|')
    }
}
$distress = Distress-Recovery $discountRate
$distressLower = Distress-Recovery ($discountRate - [decimal]0.01)
$distressHigher = Distress-Recovery ($discountRate + [decimal]0.01)
$weighted += $distress.Value * $distressProbability
if ($probability -ne [decimal]1) { throw "Invalid aggregate probability: $probability" }
Write-Output ("G recovery assets={0} priority claims={1} raw={2} value={3} low={4} high={5}" -f
    (Display $distress.Assets), (Display $distress.Claims), (Display $distress.Raw), (Display $distress.Value),
    (Display $distressLower.Value), (Display $distressHigher.Value))
Write-Output ("Probability-weighted equity value per share = {0}; prior-month ERP cross-check = {1}" -f (Display $weighted), (Display $weightedPrior))
