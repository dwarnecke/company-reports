# Adobe model-stage DCF calculations.
# All monetary values are USD millions except per-share values.
# Period t ends t years after the November 12, 2026 valuation date.
# The model is an equity DCF using the policy owner-cash definition.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$text) { return [decimal]::Parse($text, [Globalization.CultureInfo]::InvariantCulture) }
function F0([decimal]$value) { return $value.ToString('N0', [Globalization.CultureInfo]::InvariantCulture) }
function F1([decimal]$value) { return $value.ToString('N1', [Globalization.CultureInfo]::InvariantCulture) }
function F2([decimal]$value) { return $value.ToString('N2', [Globalization.CultureInfo]::InvariantCulture) }
function F4([decimal]$value) { return $value.ToString('N4', [Globalization.CultureInfo]::InvariantCulture) }
function FP([decimal]$value) { return ((D '100') * $value).ToString('N2', [Globalization.CultureInfo]::InvariantCulture) + '%' }

$known = (D '1.25') + (D '2.75')
if ($known -ne (D '4.00')) { throw 'Decimal arithmetic test failed.' }

# Hurdle rate fixed before the schedules.
$treasury10y = D '0.0510'  # U.S. Treasury, Daily Treasury Par Yield Curve, 2026-11-12.
$impliedErp = D '0.0441'   # Damodaran, 2026-11-01, TTM adjusted payout.
$r = $treasury10y + $impliedErp
$rDown = $r - (D '0.0100')
$rUp = $r + (D '0.0100')

# Common equity and operating-balance-sheet inputs.
$valuationDate = [datetime]'2026-11-12'
$shares = D '389.7'
$reportedCashInvestments = D '5639'
$topazApproxCash = D '340'
$operatingCash = D '2000'
$excessAssets = $reportedCashInvestments - $topazApproxCash - $operatingCash
$openingDebt = D '6363'
$openingBookEquity = D '11764'
$openingInvestedCapital = $openingDebt + $openingBookEquity - $excessAssets
$L = $openingDebt / $openingInvestedCapital

# Simplified operating balance sheet at the valuation date. NWC uses receivables
# and other current assets less trade payables, accrued liabilities, deferred
# revenue and current tax payable. Net long-term operating assets includes PP&E,
# ROU assets, goodwill/intangibles, deferred-tax/other assets, Topaz at approximate
# cost, less non-debt long-term operating liabilities. It is the balancing category.
$openingNwc = D '-6683'
$openingLongTermOperatingAssets = D '19511'
$openingBalanceCheck = $operatingCash + $openingNwc + $openingLongTermOperatingAssets
if ($openingBalanceCheck -ne $openingInvestedCapital) {
    throw "Opening operating balance sheet does not reconcile: $openingBalanceCheck vs $openingInvestedCapital"
}

# Latest-quarter annualized run rates used in the period-1 comparison.
$q3Revenue = D '6760'
$q3AnnualRevenue = $q3Revenue * (D '4')
$q3AdjustedOperatingIncome = (D '2354') + (D '18') # exclude acquisition-related expense.
$q3AdjustedOperatingMargin = $q3AdjustedOperatingIncome / $q3Revenue
$q3Da = (D '582') - (D '367')
$q3AnnualDa = $q3Da * (D '4')
$q3Capex = (D '180') - (D '95')
$q3AnnualCapex = $q3Capex * (D '4')
$q3WcInvestment = (D '274') - (D '145')
$q3AnnualWcInvestment = $q3WcInvestment * (D '4')
$q3TaxRate = (D '530') / (D '2357')
$q4GuidanceMidpoint = ((D '6800') + (D '6850')) / (D '2')
$q4CmpGuidanceMidpoint = ((D '4665') + (D '4695')) / (D '2')
$q4BpcGuidanceMidpoint = ((D '1930') + (D '1950')) / (D '2')
$q4OtherGuidanceMidpoint = $q4GuidanceMidpoint - $q4CmpGuidanceMidpoint - $q4BpcGuidanceMidpoint
$daysAfterValuationInQ4 = D '15' # 2026-11-12 to Adobe's 2026-11-27 fiscal year-end.
$daysInQ4 = D '91'
$daysOfFy27InPeriod1 = D '350'
$daysInYear = D '365'
$remainingGuidedQ4Revenue = $q4GuidanceMidpoint * $daysAfterValuationInQ4 / $daysInQ4
$remainingGuidedQ4Cmp = $q4CmpGuidanceMidpoint * $daysAfterValuationInQ4 / $daysInQ4
$remainingGuidedQ4Bpc = $q4BpcGuidanceMidpoint * $daysAfterValuationInQ4 / $daysInQ4
$remainingGuidedQ4Other = $q4OtherGuidanceMidpoint * $daysAfterValuationInQ4 / $daysInQ4

# Annualized Q3 customer-group revenue starting points.
$startCmp = (D '4650') * (D '4')
$startBpc = (D '1910') * (D '4')
$startOther = $q3AnnualRevenue - $startCmp - $startBpc

$interestRates = @(
    (D '0.0425'),(D '0.0450'),(D '0.0475'),(D '0.0500'),(D '0.0520'),
    (D '0.0530'),(D '0.0530'),(D '0.0530'),(D '0.0530'),(D '0.0530')
)
$taxRates = @(
    (D '0.2250'),(D '0.2275'),(D '0.2300'),(D '0.2300'),(D '0.2300'),
    (D '0.2300'),(D '0.2300'),(D '0.2300'),(D '0.2300'),(D '0.2300')
)

$outcomes = @(
    [ordered]@{
        ID='W1'; Name='Agent Platform'; Probability=D '0.28'; TerminalGrowth=D '0.0300'
        CmpGrowth=@((D '.120'),(D '.120'),(D '.115'),(D '.110'),(D '.100'),(D '.085'),(D '.070'),(D '.060'),(D '.050'),(D '.040'))
        BpcGrowth=@((D '.140'),(D '.130'),(D '.120'),(D '.110'),(D '.100'),(D '.085'),(D '.070'),(D '.060'),(D '.050'),(D '.040'))
        OtherGrowth=@((D '-.070'),(D '-.050'),(D '-.030'),(D '0'),(D '.010'),(D '.015'),(D '.020'),(D '.025'),(D '.030'),(D '.030'))
        OpMargin=@((D '.380'),(D '.390'),(D '.400'),(D '.405'),(D '.410'),(D '.410'),(D '.410'),(D '.408'),(D '.406'),(D '.405'))
        DaPct=@((D '.030'),(D '.0295'),(D '.029'),(D '.0285'),(D '.028'),(D '.027'),(D '.026'),(D '.025'),(D '.0235'),(D '.022'))
        CapexPct=@((D '.012'),(D '.012'),(D '.0125'),(D '.013'),(D '.0135'),(D '.014'),(D '.014'),(D '.014'),(D '.0145'),(D '.015'))
        WcPct=@((D '.005'),(D '.004'),(D '.003'),(D '.003'),(D '.003'),(D '.003'),(D '.003'),(D '.003'),(D '.003'),(D '.003'))
        OtherReinvestPct=@((D '.005'),(D '.008'),(D '.012'),(D '.015'),(D '.018'),(D '.020'),(D '.022'),(D '.024'),(D '.025'),(D '.025'))
    },
    [ordered]@{
        ID='W2'; Name='Core Compounding'; Probability=D '0.42'; TerminalGrowth=D '0.0250'
        CmpGrowth=@((D '.090'),(D '.090'),(D '.085'),(D '.080'),(D '.075'),(D '.060'),(D '.050'),(D '.045'),(D '.035'),(D '.030'))
        BpcGrowth=@((D '.100'),(D '.095'),(D '.090'),(D '.085'),(D '.080'),(D '.065'),(D '.055'),(D '.045'),(D '.035'),(D '.030'))
        OtherGrowth=@((D '-.050'),(D '-.030'),(D '-.020'),(D '0'),(D '.010'),(D '.015'),(D '.020'),(D '.025'),(D '.025'),(D '.025'))
        OpMargin=@((D '.370'),(D '.372'),(D '.374'),(D '.375'),(D '.375'),(D '.373'),(D '.370'),(D '.367'),(D '.364'),(D '.360'))
        DaPct=@((D '.030'),(D '.0295'),(D '.029'),(D '.0285'),(D '.028'),(D '.027'),(D '.026'),(D '.025'),(D '.0235'),(D '.022'))
        CapexPct=@((D '.012'),(D '.0115'),(D '.0115'),(D '.012'),(D '.012'),(D '.012'),(D '.0125'),(D '.0125'),(D '.013'),(D '.013'))
        WcPct=@((D '.004'),(D '.003'),(D '.002'),(D '.002'),(D '.002'),(D '.002'),(D '.002'),(D '.002'),(D '.002'),(D '.002'))
        OtherReinvestPct=@((D '.003'),(D '.005'),(D '.007'),(D '.010'),(D '.012'),(D '.015'),(D '.018'),(D '.021'),(D '.025'),(D '.030'))
    },
    [ordered]@{
        ID='W3'; Name='Enterprise Refuge'; Probability=D '0.20'; TerminalGrowth=D '0.0200'
        CmpGrowth=@((D '.050'),(D '.040'),(D '.030'),(D '.020'),(D '.010'),(D '0'),(D '.005'),(D '.010'),(D '.015'),(D '.020'))
        BpcGrowth=@((D '.100'),(D '.090'),(D '.080'),(D '.080'),(D '.070'),(D '.060'),(D '.050'),(D '.040'),(D '.030'),(D '.025'))
        OtherGrowth=@((D '-.080'),(D '-.060'),(D '-.040'),(D '-.020'),(D '0'),(D '.010'),(D '.015'),(D '.020'),(D '.020'),(D '.020'))
        OpMargin=@((D '.355'),(D '.350'),(D '.345'),(D '.340'),(D '.335'),(D '.330'),(D '.325'),(D '.320'),(D '.315'),(D '.310'))
        DaPct=@((D '.032'),(D '.032'),(D '.0315'),(D '.031'),(D '.0305'),(D '.030'),(D '.029'),(D '.028'),(D '.0265'),(D '.025'))
        CapexPct=@((D '.012'),(D '.012'),(D '.012'),(D '.0125'),(D '.013'),(D '.013'),(D '.0135'),(D '.014'),(D '.0145'),(D '.015'))
        WcPct=@((D '.003'),(D '.002'),(D '.001'),(D '.001'),(D '.001'),(D '.001'),(D '.001'),(D '.001'),(D '.001'),(D '.001'))
        OtherReinvestPct=@((D '.015'),(D '.015'),(D '.015'),(D '.016'),(D '.017'),(D '.018'),(D '.020'),(D '.022'),(D '.024'),(D '.025'))
    },
    [ordered]@{
        ID='W4'; Name='Interface Displacement'; Probability=D '0.10'; TerminalGrowth=D '0.0000'
        CmpGrowth=@((D '0'),(D '.010'),(D '0'),(D '-.010'),(D '-.020'),(D '-.030'),(D '-.030'),(D '-.020'),(D '-.010'),(D '0'))
        BpcGrowth=@((D '.040'),(D '.030'),(D '.020'),(D '.010'),(D '0'),(D '-.020'),(D '-.010'),(D '0'),(D '.010'),(D '.010'))
        OtherGrowth=@((D '-.120'),(D '-.100'),(D '-.080'),(D '-.060'),(D '-.040'),(D '-.030'),(D '-.020'),(D '-.010'),(D '0'),(D '.005'))
        OpMargin=@((D '.330'),(D '.300'),(D '.270'),(D '.240'),(D '.220'),(D '.210'),(D '.200'),(D '.190'),(D '.185'),(D '.180'))
        DaPct=@((D '.030'),(D '.029'),(D '.028'),(D '.027'),(D '.026'),(D '.025'),(D '.024'),(D '.023'),(D '.0215'),(D '.020'))
        CapexPct=@((D '.012'),(D '.011'),(D '.010'),(D '.009'),(D '.009'),(D '.010'),(D '.012'),(D '.014'),(D '.017'),(D '.020'))
        WcPct=@((D '.010'),(D '.008'),(D '.006'),(D '.004'),(D '.002'),(D '.001'),(D '0'),(D '0'),(D '0'),(D '0'))
        OtherReinvestPct=@((D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'))
    }
)

function Get-InputValue($config, [string]$name, [int]$index, [string]$mode) {
    if ($mode -eq 'PreFade' -and $index -ge 5) { return $config[$name][4] }
    return $config[$name][$index]
}

function Invoke-OutcomeModel($config, [decimal]$discountRate, [bool]$useBorrowing, [string]$mode) {
    [decimal]$cmp = $startCmp
    [decimal]$bpc = $startBpc
    [decimal]$otherRevenue = $startOther
    [decimal]$debt = $openingDebt
    [decimal]$nwc = $openingNwc
    [decimal]$longAssets = $openingLongTermOperatingAssets
    [decimal]$investedCapital = $openingInvestedCapital
    [decimal]$discountFactor = D '1'
    [decimal]$pvFlows = D '0'
    $rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        $cmpGrowth = Get-InputValue $config 'CmpGrowth' $i $mode
        $bpcGrowth = Get-InputValue $config 'BpcGrowth' $i $mode
        $otherGrowth = Get-InputValue $config 'OtherGrowth' $i $mode
        $margin = Get-InputValue $config 'OpMargin' $i $mode
        $daPct = Get-InputValue $config 'DaPct' $i $mode
        $capexPct = Get-InputValue $config 'CapexPct' $i $mode
        $wcPct = Get-InputValue $config 'WcPct' $i $mode
        $otherReinvestPct = Get-InputValue $config 'OtherReinvestPct' $i $mode

        if ($i -eq 0) {
            # Period 1 is a genuine date splice: the guided 15 days remaining in
            # FY2026 plus 350/365 of each outcome's FY2027 customer-group run rate.
            $cmpFy27 = $cmp * ((D '1') + $cmpGrowth)
            $bpcFy27 = $bpc * ((D '1') + $bpcGrowth)
            $otherFy27 = $otherRevenue * ((D '1') + $otherGrowth)
            $cmp = $remainingGuidedQ4Cmp + $cmpFy27 * $daysOfFy27InPeriod1 / $daysInYear
            $bpc = $remainingGuidedQ4Bpc + $bpcFy27 * $daysOfFy27InPeriod1 / $daysInYear
            $otherRevenue = $remainingGuidedQ4Other + $otherFy27 * $daysOfFy27InPeriod1 / $daysInYear
        } else {
            $cmp *= ((D '1') + $cmpGrowth)
            $bpc *= ((D '1') + $bpcGrowth)
            $otherRevenue *= ((D '1') + $otherGrowth)
        }
        $revenue = $cmp + $bpc + $otherRevenue
        $operatingIncome = $revenue * $margin
        $openingPeriodDebt = $debt
        $interestExpense = $openingPeriodDebt * $interestRates[$i]
        $pretaxIncome = $operatingIncome - $interestExpense
        $taxExpense = $pretaxIncome * $taxRates[$i]
        $netIncome = $pretaxIncome - $taxExpense
        $da = $revenue * $daPct
        $capex = $revenue * $capexPct
        $wcInvestment = $revenue * $wcPct
        $otherReinvestment = $revenue * $otherReinvestPct
        $netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        $netBorrowing = if ($useBorrowing) { $L * $netInvestment } else { D '0' }
        $ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing

        $debt += $netBorrowing
        $nwc += $wcInvestment
        $longAssets += $capex + $otherReinvestment - $da
        $investedCapital = $operatingCash + $nwc + $longAssets
        $expectedInvestedCapital = if ($i -eq 0) { $openingInvestedCapital + $netInvestment } else { $rows[$i-1].InvestedCapital + $netInvestment }
        if ([math]::Abs([double]($investedCapital - $expectedInvestedCapital)) -gt 0.000001) {
            throw "Operating balance sheet failed in $($config.ID), period $($i+1)."
        }

        $discountFactor = $discountFactor / ((D '1') + $discountRate)
        $pvOwnerCash = $ownerCash * $discountFactor
        $pvFlows += $pvOwnerCash
        $rows += [pscustomobject]@{
            Period=$i+1; EndDate=$valuationDate.AddYears($i+1).ToString('yyyy-MM-dd')
            CmpRevenue=$cmp; BpcRevenue=$bpc; OtherRevenue=$otherRevenue; Revenue=$revenue
            OperatingMargin=$margin; OperatingIncome=$operatingIncome; OpeningDebt=$openingPeriodDebt
            InterestRate=$interestRates[$i]; InterestExpense=$interestExpense; PretaxIncome=$pretaxIncome
            TaxRate=$taxRates[$i]; TaxExpense=$taxExpense; NetIncome=$netIncome
            Da=$da; Capex=$capex; WcInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            OwnerCashMargin=$ownerCash/$revenue; OperatingCash=$operatingCash; Nwc=$nwc
            LongAssets=$longAssets; InvestedCapital=$investedCapital; ClosingDebt=$debt
            EquityOperatingCapital=$investedCapital-$debt; DiscountFactor=$discountFactor; PvOwnerCash=$pvOwnerCash
        }
    }

    $last = $rows[9]
    $g = $config.TerminalGrowth
    $terminalRevenue = $last.Revenue * ((D '1') + $g)
    $terminalMargin = if ($mode -eq 'PreFade') { $config.OpMargin[4] } else { $config.OpMargin[9] }
    $terminalDaPct = if ($mode -eq 'PreFade') { $config.DaPct[4] } else { $config.DaPct[9] }
    $terminalCapexPct = if ($mode -eq 'PreFade') { $config.CapexPct[4] } else { $config.CapexPct[9] }
    $terminalWcPct = if ($mode -eq 'PreFade') { $config.WcPct[4] } else { $config.WcPct[9] }
    $terminalOtherPct = if ($mode -eq 'PreFade') { $config.OtherReinvestPct[4] } else { $config.OtherReinvestPct[9] }
    $terminalOperatingIncome = $terminalRevenue * $terminalMargin
    $terminalInterestExpense = $last.ClosingDebt * $interestRates[9]
    $terminalPretaxIncome = $terminalOperatingIncome - $terminalInterestExpense
    $terminalTax = $terminalPretaxIncome * $taxRates[9]
    $terminalNetIncome = $terminalPretaxIncome - $terminalTax
    $terminalDa = $terminalRevenue * $terminalDaPct
    $terminalCapex = $terminalRevenue * $terminalCapexPct
    $terminalWc = $terminalRevenue * $terminalWcPct
    $terminalOther = $terminalRevenue * $terminalOtherPct
    $terminalNetInvestment = $terminalCapex - $terminalDa + $terminalWc + $terminalOther
    $terminalNetBorrowing = if ($useBorrowing) { $L * $terminalNetInvestment } else { D '0' }
    $terminalOwnerCash = $terminalNetIncome + $terminalDa - $terminalCapex - $terminalWc - $terminalOther + $terminalNetBorrowing
    $terminalValue = $terminalOwnerCash / ($discountRate - $g)
    $pvTerminal = $terminalValue * $last.DiscountFactor
    $unflooredEquityValue = $pvFlows + $pvTerminal + $excessAssets
    $equityValue = if ($unflooredEquityValue -lt (D '0')) { D '0' } else { $unflooredEquityValue }
    $perShare = $equityValue / $shares

    $terminalEquityReinvestment = $terminalNetInvestment - $terminalNetBorrowing
    $terminalReinvestmentRate = if ($terminalNetIncome -eq (D '0')) { D '0' } else { $terminalEquityReinvestment / $terminalNetIncome }
    $impliedReturn = if ($terminalReinvestmentRate -eq (D '0')) { D '0' } else { $g / $terminalReinvestmentRate }
    $terminalInvestedCapital = $last.InvestedCapital + $terminalNetInvestment
    $terminalDebt = $last.ClosingDebt + $terminalNetBorrowing
    $terminalEquityCapital = $terminalInvestedCapital - $terminalDebt
    $changeEquityCapital = $terminalEquityCapital - $last.EquityOperatingCapital
    $balanceSheetMarginalReturn = if ($changeEquityCapital -eq (D '0')) { D '0' } else { ($terminalNetIncome - $last.NetIncome) / $changeEquityCapital }

    return [pscustomobject]@{
        ID=$config.ID; Name=$config.Name; Probability=$config.Probability; Rows=$rows
        TerminalGrowth=$g; TerminalRevenue=$terminalRevenue; TerminalMargin=$terminalMargin
        TerminalOperatingIncome=$terminalOperatingIncome; TerminalInterest=$terminalInterestExpense
        TerminalTax=$terminalTax; TerminalNetIncome=$terminalNetIncome; TerminalDa=$terminalDa
        TerminalCapex=$terminalCapex; TerminalWc=$terminalWc; TerminalOther=$terminalOther
        TerminalNetInvestment=$terminalNetInvestment; TerminalNetBorrowing=$terminalNetBorrowing
        TerminalOwnerCash=$terminalOwnerCash; TerminalValue=$terminalValue; PvFlows=$pvFlows
        PvTerminal=$pvTerminal; UnflooredEquityValue=$unflooredEquityValue; EquityValue=$equityValue
        PerShare=$perShare; TerminalReinvestmentRate=$terminalReinvestmentRate
        ImpliedReturn=$impliedReturn; BalanceSheetMarginalReturn=$balanceSheetMarginalReturn
        TerminalInvestedCapital=$terminalInvestedCapital; TerminalDebt=$terminalDebt
        TerminalEquityCapital=$terminalEquityCapital
    }
}

$results = @()
foreach ($outcome in $outcomes) {
    $main = Invoke-OutcomeModel $outcome $r $true 'Main'
    $zeroBorrow = Invoke-OutcomeModel $outcome $r $false 'Main'
    $lowRate = Invoke-OutcomeModel $outcome $rDown $true 'Main'
    $highRate = Invoke-OutcomeModel $outcome $rUp $true 'Main'
    $preFade = Invoke-OutcomeModel $outcome $r $true 'PreFade'
    $results += [pscustomobject]@{ Config=$outcome; Main=$main; ZeroBorrow=$zeroBorrow; LowRate=$lowRate; HighRate=$highRate; PreFade=$preFade }
}

[decimal]$probabilitySum = D '0'
[decimal]$weightedValue = D '0'
[decimal]$weightedZeroBorrow = D '0'
[decimal]$weightedLowRate = D '0'
[decimal]$weightedHighRate = D '0'
[decimal]$weightedPreFade = D '0'
foreach ($result in $results) {
    $probabilitySum += $result.Main.Probability
    $weightedValue += $result.Main.Probability * $result.Main.PerShare
    $weightedZeroBorrow += $result.Main.Probability * $result.ZeroBorrow.PerShare
    $weightedLowRate += $result.Main.Probability * $result.LowRate.PerShare
    $weightedHighRate += $result.Main.Probability * $result.HighRate.PerShare
    $weightedPreFade += $result.Main.Probability * $result.PreFade.PerShare
}
if ($probabilitySum -ne (D '1.00')) { throw "Probabilities sum to $probabilitySum, not 1.00." }

Write-Output "Decimal test: 1.25 + 2.75 = $(F2 $known) [PASS]"
Write-Output "r = $(F4 $treasury10y) + $(F4 $impliedErp) = $(F4 $r)"
Write-Output "Excess assets = $(F0 $reportedCashInvestments) - $(F0 $topazApproxCash) - $(F0 $operatingCash) = $(F0 $excessAssets)"
Write-Output "Invested capital = $(F0 $openingDebt) + $(F0 $openingBookEquity) - $(F0 $excessAssets) = $(F0 $openingInvestedCapital)"
Write-Output "L = $(F0 $openingDebt) / $(F0 $openingInvestedCapital) = $(FP $L)"
Write-Output "Probability sum = $(F4 $probabilitySum) [PASS]"
Write-Output ''
Write-Output 'Latest-quarter annualized run rates:'
Write-Output "Revenue $(F0 $q3AnnualRevenue); adjusted GAAP operating margin $(FP $q3AdjustedOperatingMargin); D&A $(F0 $q3AnnualDa) ($(FP ($q3AnnualDa/$q3AnnualRevenue))); capex $(F0 $q3AnnualCapex) ($(FP ($q3AnnualCapex/$q3AnnualRevenue))); WC investment $(F0 $q3AnnualWcInvestment) ($(FP ($q3AnnualWcInvestment/$q3AnnualRevenue))); tax $(FP $q3TaxRate)"
Write-Output "Q4 guidance midpoint $(F0 $q4GuidanceMidpoint); future guided portion after valuation date $(F1 $remainingGuidedQ4Revenue) ($(F0 $daysAfterValuationInQ4)/$(F0 $daysInQ4) days)"

foreach ($result in $results) {
    $m = $result.Main
    Write-Output ''
    Write-Output "===== $($m.ID) $($m.Name) ====="
    Write-Output 'Income and owner-cash schedule:'
    Write-Output 'T | End | CMP rev | BPC rev | Other rev | Revenue | Op margin | Op income | Interest | Pretax | Tax | Net income | D&A | Capex | WC inv | Other reinv | Net borrow | Owner cash | OCF margin | DF | PV OCF'
    foreach ($row in $m.Rows) {
        Write-Output ("{0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} | {10} | {11} | {12} | {13} | {14} | {15} | {16} | {17} | {18} | {19} | {20}" -f `
            $row.Period,$row.EndDate,(F0 $row.CmpRevenue),(F0 $row.BpcRevenue),(F0 $row.OtherRevenue),(F0 $row.Revenue),(FP $row.OperatingMargin),(F0 $row.OperatingIncome),(F0 $row.InterestExpense),(F0 $row.PretaxIncome),(F0 $row.TaxExpense),(F0 $row.NetIncome),(F0 $row.Da),(F0 $row.Capex),(F0 $row.WcInvestment),(F0 $row.OtherReinvestment),(F0 $row.NetBorrowing),(F0 $row.OwnerCash),(FP $row.OwnerCashMargin),(F4 $row.DiscountFactor),(F0 $row.PvOwnerCash))
    }
    Write-Output 'Operating balance-sheet schedule:'
    Write-Output 'T | Operating cash | NWC | Net long-term operating assets | Invested capital | Debt | Equity operating capital'
    foreach ($row in $m.Rows) {
        Write-Output ("{0} | {1} | {2} | {3} | {4} | {5} | {6}" -f $row.Period,(F0 $row.OperatingCash),(F0 $row.Nwc),(F0 $row.LongAssets),(F0 $row.InvestedCapital),(F0 $row.ClosingDebt),(F0 $row.EquityOperatingCapital))
    }
    Write-Output 'Terminal and valuation:'
    Write-Output ("Terminal revenue {0}; margin {1}; net income {2}; D&A {3}; capex {4}; WC {5}; other reinvestment {6}; net investment {7}; net borrowing {8}; owner cash {9}; g {10}" -f (F0 $m.TerminalRevenue),(FP $m.TerminalMargin),(F0 $m.TerminalNetIncome),(F0 $m.TerminalDa),(F0 $m.TerminalCapex),(F0 $m.TerminalWc),(F0 $m.TerminalOther),(F0 $m.TerminalNetInvestment),(F0 $m.TerminalNetBorrowing),(F0 $m.TerminalOwnerCash),(FP $m.TerminalGrowth))
    Write-Output ("PV explicit {0}; PV terminal {1}; excess assets {2}; equity value {3}; unfloored {4}; per share {5}" -f (F0 $m.PvFlows),(F0 $m.PvTerminal),(F0 $excessAssets),(F0 $m.EquityValue),(F0 $m.UnflooredEquityValue),(F2 $m.PerShare))
    Write-Output ("Per share: net borrowing zero {0}; r-100bp {1}; r+100bp {2}; pre-fade ratios held {3}" -f (F2 $result.ZeroBorrow.PerShare),(F2 $result.LowRate.PerShare),(F2 $result.HighRate.PerShare),(F2 $result.PreFade.PerShare))
    Write-Output ("Terminal equity reinvestment rate {0}; g/reinvestment {1}; balance-sheet marginal return {2}" -f (FP $m.TerminalReinvestmentRate),(FP $m.ImpliedReturn),(FP $m.BalanceSheetMarginalReturn))
}

Write-Output ''
Write-Output 'Outcome values:'
Write-Output 'ID | Probability | Per share | Weighted contribution'
foreach ($result in $results) {
    Write-Output ("{0} | {1} | {2} | {3}" -f $result.Main.ID,(F2 $result.Main.Probability),(F2 $result.Main.PerShare),(F2 ($result.Main.Probability*$result.Main.PerShare)))
}
Write-Output "Weighted scenario value per share: $(F2 $weightedValue)"
Write-Output "Weighted sensitivities: net borrowing zero $(F2 $weightedZeroBorrow); r-100bp $(F2 $weightedLowRate); r+100bp $(F2 $weightedHighRate); pre-fade ratios held $(F2 $weightedPreFade)"
