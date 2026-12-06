# ADNT model-stage forward DCF
# Valuation date: 2026-11-10
# Units: USD millions except per-share amounts, ratios, and percentages.
#
# Primary source inputs:
#   U.S. Treasury, Daily Treasury Par Yield Curve Rates, 2026-11-10
#   Aswath Damodaran, Implied ERP (TTM adjusted payout), 2026-11-01
#   Adient FY2025 Form 10-K, filed 2025-11-18
#   Adient Q3 FY2026 Form 10-Q, filed 2026-08-05
#   Adient preliminary FY2026 results, furnished 2026-11-04
#   Adient Q4 FY2026 earnings presentation, 2026-11-04

$ErrorActionPreference = 'Stop'

# Required arithmetic sanity check.
$sanity = [decimal]2 + [decimal]3
if ($sanity -ne [decimal]5) { throw 'Decimal arithmetic sanity check failed.' }

function D([string]$value) { return [decimal]$value }
function Pct([decimal]$n, [decimal]$d) {
    if ($d -eq 0) { return [decimal]0 }
    return [decimal]100 * $n / $d
}

# Common constants: exact decimal addition, with no intermediate rounding.
$valuationDate = [datetime]'2026-11-10'
$treasury10y = D '0.0498'
$impliedErp = D '0.0441'
$r = $treasury10y + $impliedErp
$shares = D '76.1'
$excessCash = D '286'
$minimumOperatingCash = D '600'

# Preliminary FY2026 balance sheet.
$cash = D '886'
$debt = D '2352'
$adientEquity = D '1634'
$noncontrollingInterest = D '293'
$redeemableNci = D '88'
$accountsReceivable = D '1975'
$inventory = D '690'
$accountsPayableAccrued = D '3058'
$ppe = D '1401'
$intangibles = D '290'
$nonDebtCurrentLiabilities = D '656'
$otherNoncurrentLiabilities = D '737'
$totalAssets = D '8818'

# Invested capital is operating assets less non-debt operating liabilities and excess cash.
$initialInvestedCapital = $totalAssets - $excessCash - $accountsPayableAccrued -
    $nonDebtCurrentLiabilities - $otherNoncurrentLiabilities
$initialTradeNwc = $accountsReceivable + $inventory - $accountsPayableAccrued
$initialDepreciableAssets = $ppe + $intangibles
$initialOtherOperatingCapital = $initialInvestedCapital - $minimumOperatingCash -
    $initialTradeNwc - $initialDepreciableAssets
$L = $debt / $initialInvestedCapital
$tradeNwcRatio = $initialTradeNwc / (D '15168')

# FY2026 starting segment revenue.
$startingAmericasRevenue = D '7369'
$startingEmeaRevenue = D '4742'
$startingAsiaRevenue = D '3148'

# Probabilities fixed in the Weigh stage.
$probabilities = [ordered]@{
    W1 = D '0.23'
    W2 = D '0.45'
    W3 = D '0.21'
    W4 = D '0.08'
    W5 = D '0.03'
}
$probabilitySum = [decimal]0
foreach ($p in $probabilities.Values) { $probabilitySum += $p }
if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt 0.000000001) {
    throw "Probabilities sum to $probabilitySum."
}

function New-Scenario(
    [string]$Id,
    [string]$Name,
    [object[]]$AmericasGrowth,
    [object[]]$EmeaGrowth,
    [object[]]$AsiaGrowth,
    [object[]]$AmericasMargin,
    [object[]]$EmeaMargin,
    [object[]]$AsiaMargin,
    [object[]]$DandARatio,
    [object[]]$CapexRatio,
    [object[]]$TaxRate,
    [object[]]$Restructuring,
    [object[]]$OtherReinvestmentRatio,
    [object[]]$LeverageShare,
    [object[]]$InterestRate,
    [object[]]$NciClaimRatio,
    [decimal]$TerminalGrowth,
    [object[]]$LaunchFlag,
    [object[]]$ShrinkFlag,
    [object[]]$TransactionFlag,
    [object[]]$CreditEventFlag
) {
    $arrays = @($AmericasGrowth,$EmeaGrowth,$AsiaGrowth,$AmericasMargin,$EmeaMargin,
        $AsiaMargin,$DandARatio,$CapexRatio,$TaxRate,$Restructuring,
        $OtherReinvestmentRatio,$LeverageShare,$InterestRate,$LaunchFlag,$ShrinkFlag,
        $TransactionFlag,$CreditEventFlag,$NciClaimRatio)
    foreach ($a in $arrays) {
        if ($a.Count -ne 10) { throw "$Id contains an array with $($a.Count) periods, not 10." }
    }
    return [pscustomobject]@{
        Id=$Id; Name=$Name; AmericasGrowth=$AmericasGrowth; EmeaGrowth=$EmeaGrowth;
        AsiaGrowth=$AsiaGrowth; AmericasMargin=$AmericasMargin; EmeaMargin=$EmeaMargin;
        AsiaMargin=$AsiaMargin; DandARatio=$DandARatio; CapexRatio=$CapexRatio;
        TaxRate=$TaxRate; Restructuring=$Restructuring;
        OtherReinvestmentRatio=$OtherReinvestmentRatio; LeverageShare=$LeverageShare;
        InterestRate=$InterestRate; NciClaimRatio=$NciClaimRatio;
        TerminalGrowth=$TerminalGrowth; LaunchFlag=$LaunchFlag;
        ShrinkFlag=$ShrinkFlag; TransactionFlag=$TransactionFlag; CreditEventFlag=$CreditEventFlag
    }
}

$tenL = 1..10 | ForEach-Object { $L }
$tenZero = 1..10 | ForEach-Object { D '0' }
$interestPath = @((D '.0776'),(D '.0776'),(D '.0776'),(D '.0776'),(D '.0800'),(D '.0800'),(D '.0800'),(D '.0800'),(D '.0800'),(D '.0800'))
$nciCurrent = 1..10 | ForEach-Object { D '.1822' }
$noEvent = @(0,0,0,0,0,0,0,0,0,0)

# Segment margins are adjusted EBITDA margins. Consolidated adjusted EBITDA also includes
# corporate expense of 0.60% of consolidated revenue. SBC and recurring restructuring are
# then charged explicitly in deriving net income attributable to common.
$W1 = New-Scenario 'W1' 'Localized Renewal' `
    @((D '-.020'),(D '.030'),(D '.030'),(D '.030'),(D '.030'),(D '.025'),(D '.023'),(D '.022'),(D '.021'),(D '.020')) `
    @((D '-.040'),(D '0'),(D '.010'),(D '.010'),(D '.015'),(D '.018'),(D '.020'),(D '.020'),(D '.020'),(D '.020')) `
    @((D '.040'),(D '.050'),(D '.050'),(D '.045'),(D '.040'),(D '.035'),(D '.030'),(D '.025'),(D '.022'),(D '.020')) `
    @((D '.057'),(D '.061'),(D '.065'),(D '.066'),(D '.067'),(D '.068'),(D '.0685'),(D '.069'),(D '.069'),(D '.069')) `
    @((D '.031'),(D '.035'),(D '.040'),(D '.041'),(D '.043'),(D '.045'),(D '.046'),(D '.046'),(D '.046'),(D '.046')) `
    @((D '.140'),(D '.138'),(D '.136'),(D '.132'),(D '.128'),(D '.125'),(D '.122'),(D '.120'),(D '.118'),(D '.117')) `
    @((D '.0220'),(D '.0218'),(D '.0215'),(D '.0212'),(D '.0209'),(D '.0206'),(D '.0203'),(D '.0200'),(D '.0198'),(D '.0196')) `
    @((D '.0210'),(D '.0208'),(D '.0205'),(D '.0203'),(D '.0202'),(D '.0202'),(D '.0203'),(D '.0215'),(D '.0230'),(D '.0240')) `
    @((D '.340'),(D '.330'),(D '.320'),(D '.310'),(D '.300'),(D '.295'),(D '.290'),(D '.290'),(D '.290'),(D '.290')) `
    @((D '105'),(D '80'),(D '60'),(D '40'),(D '30'),(D '20'),(D '15'),(D '15'),(D '12'),(D '10')) `
    @((D '.0025'),(D '.0025'),(D '.0025'),(D '.0025'),(D '.0025'),(D '.0025'),(D '.0025'),(D '.0025'),(D '.0025'),(D '.0025')) `
    $tenL $interestPath @((D '.1822'),(D '.170'),(D '.155'),(D '.140'),(D '.125'),(D '.110'),(D '.100'),(D '.090'),(D '.080'),(D '.080')) (D '.020') `
    @(0,1,1,1,1,1,1,1,1,1) @(0,0,0,0,0,0,0,0,0,0) $noEvent $noEvent

$W2 = New-Scenario 'W2' 'Incumbent Balance' `
    @((D '-.020'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.015'),(D '.016'),(D '.017'),(D '.016'),(D '.015')) `
    @((D '-.045'),(D '-.010'),(D '-.005'),(D '0'),(D '.005'),(D '.010'),(D '.012'),(D '.013'),(D '.014'),(D '.015')) `
    @((D '.030'),(D '.025'),(D '.020'),(D '.020'),(D '.018'),(D '.017'),(D '.016'),(D '.015'),(D '.015'),(D '.015')) `
    @((D '.056'),(D '.057'),(D '.058'),(D '.059'),(D '.059'),(D '.059'),(D '.059'),(D '.059'),(D '.059'),(D '.059')) `
    @((D '.028'),(D '.029'),(D '.030'),(D '.031'),(D '.031'),(D '.031'),(D '.031'),(D '.031'),(D '.031'),(D '.031')) `
    @((D '.135'),(D '.132'),(D '.129'),(D '.126'),(D '.124'),(D '.122'),(D '.120'),(D '.118'),(D '.116'),(D '.115')) `
    @((D '.0220'),(D '.0219'),(D '.0218'),(D '.0216'),(D '.0214'),(D '.0212'),(D '.0210'),(D '.0208'),(D '.0205'),(D '.0202')) `
    @((D '.0210'),(D '.0208'),(D '.0206'),(D '.0205'),(D '.0205'),(D '.0206'),(D '.0208'),(D '.0210'),(D '.0215'),(D '.0221')) `
    @((D '.360'),(D '.350'),(D '.340'),(D '.335'),(D '.330'),(D '.325'),(D '.320'),(D '.320'),(D '.320'),(D '.320')) `
    @((D '105'),(D '100'),(D '80'),(D '60'),(D '50'),(D '40'),(D '35'),(D '30'),(D '30'),(D '30')) `
    @((D '.0025'),(D '.0025'),(D '.0025'),(D '.0025'),(D '.0025'),(D '.0025'),(D '.0025'),(D '.0025'),(D '.0025'),(D '.0025')) `
    $tenL $interestPath $nciCurrent (D '.015') `
    @(0,1,1,1,1,1,1,1,1,1) @(0,0,0,0,0,0,0,0,0,0) $noEvent $noEvent

$W3 = New-Scenario 'W3' 'Footprint Erosion' `
    @((D '-.026'),(D '-.030'),(D '-.020'),(D '-.010'),(D '0'),(D '-.010'),(D '-.010'),(D '-.010'),(D '-.010'),(D '-.010')) `
    @((D '-.080'),(D '-.080'),(D '-.060'),(D '-.040'),(D '-.020'),(D '-.020'),(D '-.020'),(D '-.020'),(D '-.020'),(D '-.020')) `
    @((D '0'),(D '-.030'),(D '-.020'),(D '-.010'),(D '0'),(D '-.010'),(D '-.010'),(D '-.010'),(D '-.010'),(D '-.010')) `
    @((D '.056'),(D '.051'),(D '.052'),(D '.052'),(D '.053'),(D '.053'),(D '.053'),(D '.0535'),(D '.054'),(D '.054')) `
    @((D '.020'),(D '.010'),(D '.010'),(D '.010'),(D '.013'),(D '.018'),(D '.023'),(D '.028'),(D '.030'),(D '.030')) `
    @((D '.125'),(D '.110'),(D '.095'),(D '.085'),(D '.080'),(D '.080'),(D '.080'),(D '.080'),(D '.080'),(D '.080')) `
    @((D '.0220'),(D '.0215'),(D '.0210'),(D '.0205'),(D '.0200'),(D '.0195'),(D '.0190'),(D '.0187'),(D '.0184'),(D '.0180')) `
    @((D '.0190'),(D '.0170'),(D '.0150'),(D '.0140'),(D '.0140'),(D '.0145'),(D '.0150'),(D '.0155'),(D '.0160'),(D '.0170')) `
    @((D '.400'),(D '.400'),(D '.400'),(D '.400'),(D '.390'),(D '.380'),(D '.370'),(D '.360'),(D '.350'),(D '.340')) `
    @((D '130'),(D '150'),(D '150'),(D '140'),(D '120'),(D '100'),(D '90'),(D '80'),(D '70'),(D '60')) `
    @((D '.0015'),(D '.0015'),(D '.0015'),(D '.0015'),(D '.0013'),(D '.0012'),(D '.0011'),(D '.0010'),(D '.0010'),(D '.0010')) `
    $tenL $interestPath $nciCurrent (D '0') `
    $noEvent @(1,1,1,1,1,1,1,1,1,1) $noEvent $noEvent

# W5 is forecast as a severe operating path through P4 followed by a zero common recovery
# at the end of P5. Its arrays are ten periods only to make all tests mechanically visible.
$w5Leverage = @($L,$L,(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'))
$W5Operating = New-Scenario 'W5' 'Creditor Reset' `
    @((D '-.050'),(D '-.080'),(D '-.100'),(D '-.100'),(D '-.050'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
    @((D '-.100'),(D '-.120'),(D '-.120'),(D '-.100'),(D '-.050'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
    @((D '-.020'),(D '-.080'),(D '-.100'),(D '-.080'),(D '-.050'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
    @((D '.048'),(D '.038'),(D '.025'),(D '.015'),(D '.010'),(D '.010'),(D '.010'),(D '.010'),(D '.010'),(D '.010')) `
    @((D '.010'),(D '-.010'),(D '-.020'),(D '-.020'),(D '-.020'),(D '-.020'),(D '-.020'),(D '-.020'),(D '-.020'),(D '-.020')) `
    @((D '.110'),(D '.080'),(D '.050'),(D '.030'),(D '.020'),(D '.020'),(D '.020'),(D '.020'),(D '.020'),(D '.020')) `
    @((D '.0220'),(D '.0210'),(D '.0200'),(D '.0190'),(D '.0180'),(D '.0180'),(D '.0180'),(D '.0180'),(D '.0180'),(D '.0180')) `
    @((D '.0180'),(D '.0150'),(D '.0120'),(D '.0100'),(D '.0080'),(D '.0080'),(D '.0080'),(D '.0080'),(D '.0080'),(D '.0080')) `
    @((D '.400'),(D '.400'),(D '.400'),(D '.400'),(D '.400'),(D '.400'),(D '.400'),(D '.400'),(D '.400'),(D '.400')) `
    @((D '130'),(D '180'),(D '220'),(D '250'),(D '250'),(D '250'),(D '250'),(D '250'),(D '250'),(D '250')) `
    @((D '.0015'),(D '.0010'),(D '.0005'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
    $w5Leverage $interestPath $nciCurrent (D '0') `
    $noEvent @(1,1,1,1,1,1,1,1,1,1) $noEvent @(0,0,0,0,1,1,1,1,1,1)

function Invoke-OperatingModel(
    [pscustomobject]$Scenario,
    [decimal]$DiscountRate,
    [switch]$ZeroNetBorrowing,
    [switch]$PreFade
) {
    $americasRevenue = $startingAmericasRevenue
    $emeaRevenue = $startingEmeaRevenue
    $asiaRevenue = $startingAsiaRevenue
    $openingDebt = $debt
    $nwc = $initialTradeNwc
    $depreciableAssets = $initialDepreciableAssets
    $otherOperatingCapital = $initialOtherOperatingCapital
    $discountFactor = [decimal]1
    $pvExplicit = [decimal]0
    $rows = @()

    for ($i=0; $i -lt 10; $i++) {
        $use = if ($PreFade -and $i -ge 5) { 4 } else { $i }
        $americasRevenue = $americasRevenue * ([decimal]1 + [decimal]$Scenario.AmericasGrowth[$i])
        $emeaRevenue = $emeaRevenue * ([decimal]1 + [decimal]$Scenario.EmeaGrowth[$i])
        $asiaRevenue = $asiaRevenue * ([decimal]1 + [decimal]$Scenario.AsiaGrowth[$i])
        $grossSegmentRevenue = $americasRevenue + $emeaRevenue + $asiaRevenue
        $eliminations = -(D '.006') * $grossSegmentRevenue
        $revenue = $grossSegmentRevenue + $eliminations

        $americasEbitda = $americasRevenue * [decimal]$Scenario.AmericasMargin[$use]
        $emeaEbitda = $emeaRevenue * [decimal]$Scenario.EmeaMargin[$use]
        $asiaEbitda = $asiaRevenue * [decimal]$Scenario.AsiaMargin[$use]
        $corporate = -(D '.006') * $revenue
        $ebitda = $americasEbitda + $emeaEbitda + $asiaEbitda + $corporate
        $danda = $revenue * [decimal]$Scenario.DandARatio[$use]
        $capex = $revenue * [decimal]$Scenario.CapexRatio[$use]
        $sbc = $revenue * (D '.0023')
        $restructuring = [decimal]$Scenario.Restructuring[$i]
        $interest = $openingDebt * [decimal]$Scenario.InterestRate[$i]
        $ebit = $ebitda - $danda - $sbc - $restructuring
        $pretax = $ebit - $interest
        $tax = if ($pretax -gt 0) { $pretax * [decimal]$Scenario.TaxRate[$use] } else { [decimal]0 }
        $netIncomeBeforeNci = $pretax - $tax
        $nciClaim = [math]::Max([decimal]0, $asiaEbitda * [decimal]$Scenario.NciClaimRatio[$use])
        $netIncomeAttributable = $netIncomeBeforeNci - $nciClaim

        $newNwc = $revenue * $tradeNwcRatio
        $wcInvestment = $newNwc - $nwc
        $otherReinvestment = $revenue * [decimal]$Scenario.OtherReinvestmentRatio[$use]
        $netInvestment = $capex - $danda + $wcInvestment + $otherReinvestment
        $leverageShare = if ($ZeroNetBorrowing) { [decimal]0 } else { [decimal]$Scenario.LeverageShare[$i] }
        $netBorrowing = $leverageShare * $netInvestment
        $ownerCash = $netIncomeAttributable + $danda - $capex - $wcInvestment -
            $otherReinvestment + $netBorrowing

        $depreciableAssets = $depreciableAssets + $capex - $danda
        $otherOperatingCapital = $otherOperatingCapital + $otherReinvestment
        $nwc = $newNwc
        $investedCapital = $minimumOperatingCash + $nwc + $depreciableAssets + $otherOperatingCapital
        $closingDebt = $openingDebt + $netBorrowing
        $ownerCapital = $investedCapital - $closingDebt
        $nopat = if ($ebit -gt 0) { $ebit * ([decimal]1 - [decimal]$Scenario.TaxRate[$use]) } else { $ebit }

        $discountFactor = $discountFactor * ([decimal]1 + $DiscountRate)
        $pv = $ownerCash / $discountFactor
        $pvExplicit += $pv
        $ebitdaMargin = $ebitda / $revenue
        $ownerCashMargin = $ownerCash / $revenue
        $renewalPrimitive = if ($Scenario.LaunchFlag[$i] -eq 1 -and $ebitdaMargin -ge (D '.065') -and
            $ownerCashMargin -ge (D '.020') -and $Scenario.EmeaMargin[$use] -ge (D '.040')) { 1 } else { 0 }
        $erosionPrimitive = if ($Scenario.ShrinkFlag[$i] -eq 1 -and $ebitdaMargin -le (D '.052') -and
            $ownerCashMargin -le (D '.005') -and $restructuring -ge (D '60')) { 1 } else { 0 }

        $rows += [pscustomobject]@{
            Period=$i+1; EndDate=$valuationDate.AddYears($i+1).ToString('yyyy-MM-dd');
            AmericasRevenue=$americasRevenue; EmeaRevenue=$emeaRevenue; AsiaRevenue=$asiaRevenue;
            Eliminations=$eliminations; Revenue=$revenue; AmericasEbitda=$americasEbitda;
            EmeaEbitda=$emeaEbitda; AsiaEbitda=$asiaEbitda; Corporate=$corporate;
            Ebitda=$ebitda; EbitdaMargin=$ebitdaMargin; DandA=$danda; Capex=$capex; SBC=$sbc;
            Restructuring=$restructuring; EBIT=$ebit; OpeningDebt=$openingDebt; Interest=$interest;
            Pretax=$pretax; Tax=$tax; NciClaim=$nciClaim; NetIncomeAttributable=$netIncomeAttributable;
            TradeNwc=$newNwc; WcInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment;
            NetInvestment=$netInvestment; LeverageShare=$leverageShare; NetBorrowing=$netBorrowing;
            OwnerCash=$ownerCash; OwnerCashMargin=$ownerCashMargin; DepreciableAssets=$depreciableAssets;
            OtherOperatingCapital=$otherOperatingCapital; InvestedCapital=$investedCapital;
            ClosingDebt=$closingDebt; OwnerCapital=$ownerCapital; NOPAT=$nopat;
            DiscountFactor=$discountFactor; PV=$pv; LaunchFlag=$Scenario.LaunchFlag[$i];
            ShrinkFlag=$Scenario.ShrinkFlag[$i]; TransactionFlag=$Scenario.TransactionFlag[$i];
            CreditEventFlag=$Scenario.CreditEventFlag[$i]; RenewalPrimitive=$renewalPrimitive;
            ErosionPrimitive=$erosionPrimitive
        }
        $openingDebt = $closingDebt
    }

    $last = $rows[-1]
    $g = [decimal]$Scenario.TerminalGrowth
    $terminalRevenue = $last.Revenue * ([decimal]1 + $g)
    $terminalEbitda = $terminalRevenue * $last.EbitdaMargin
    $terminalDanda = $terminalRevenue * [decimal]$Scenario.DandARatio[9]
    $terminalCapex = $terminalRevenue * [decimal]$Scenario.CapexRatio[9]
    $terminalSbc = $terminalRevenue * (D '.0023')
    $terminalRestructuring = [decimal]$Scenario.Restructuring[9] * ([decimal]1 + $g)
    $terminalEbit = $terminalEbitda - $terminalDanda - $terminalSbc - $terminalRestructuring
    $terminalInterest = $last.ClosingDebt * [decimal]$Scenario.InterestRate[9]
    $terminalPretax = $terminalEbit - $terminalInterest
    $terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * [decimal]$Scenario.TaxRate[9] } else { [decimal]0 }
    $terminalAsiaEbitda = $last.AsiaEbitda * ([decimal]1 + $g)
    $terminalNci = [math]::Max([decimal]0, $terminalAsiaEbitda * [decimal]$Scenario.NciClaimRatio[9])
    $terminalNetIncomeAttributable = $terminalPretax - $terminalTax - $terminalNci
    $terminalNwc = $terminalRevenue * $tradeNwcRatio
    $terminalWcInvestment = $terminalNwc - $last.TradeNwc
    $terminalOtherReinvestment = $terminalRevenue * [decimal]$Scenario.OtherReinvestmentRatio[9]
    $terminalNetInvestment = $terminalCapex - $terminalDanda + $terminalWcInvestment + $terminalOtherReinvestment
    $terminalLeverage = if ($ZeroNetBorrowing) { [decimal]0 } else { [decimal]$Scenario.LeverageShare[9] }
    $terminalNetBorrowing = $terminalLeverage * $terminalNetInvestment
    $terminalOwnerCash = $terminalNetIncomeAttributable + $terminalDanda - $terminalCapex -
        $terminalWcInvestment - $terminalOtherReinvestment + $terminalNetBorrowing
    $terminalValue = $terminalOwnerCash / ($DiscountRate - $g)
    $pvTerminal = $terminalValue / $last.DiscountFactor
    $equityValue = $pvExplicit + $pvTerminal + $excessCash
    $perShareUnfloored = $equityValue / $shares
    $perShare = [math]::Max([decimal]0, $perShareUnfloored)
    $terminalNopat = if ($terminalEbit -gt 0) {
        $terminalEbit * ([decimal]1 - [decimal]$Scenario.TaxRate[9])
    } else { $terminalEbit }
    $terminalReinvestmentRate = if ($terminalNopat -ne 0) { $terminalNetInvestment / $terminalNopat } else { [decimal]0 }
    $impliedReturnNewCapital = if ($terminalReinvestmentRate -ne 0) { $g / $terminalReinvestmentRate } else { [decimal]0 }
    $terminalInvestedCapital = $last.InvestedCapital + $terminalNetInvestment
    $balanceSheetReturn = if ($terminalInvestedCapital -ne 0) { $terminalNopat / $terminalInvestedCapital } else { [decimal]0 }

    return [pscustomobject]@{
        Scenario=$Scenario; Rows=$rows; PVExplicit=$pvExplicit; TerminalRevenue=$terminalRevenue;
        TerminalEbitda=$terminalEbitda; TerminalDandA=$terminalDanda; TerminalCapex=$terminalCapex;
        TerminalWcInvestment=$terminalWcInvestment; TerminalOtherReinvestment=$terminalOtherReinvestment;
        TerminalNetInvestment=$terminalNetInvestment; TerminalNetBorrowing=$terminalNetBorrowing;
        TerminalNetIncomeAttributable=$terminalNetIncomeAttributable; TerminalOwnerCash=$terminalOwnerCash;
        TerminalValue=$terminalValue; PVTerminal=$pvTerminal; EquityValue=$equityValue;
        PerShareUnfloored=$perShareUnfloored; PerShare=$perShare; TerminalNOPAT=$terminalNopat;
        TerminalReinvestmentRate=$terminalReinvestmentRate;
        ImpliedReturnNewCapital=$impliedReturnNewCapital; TerminalInvestedCapital=$terminalInvestedCapital;
        BalanceSheetReturn=$balanceSheetReturn
    }
}

function Invoke-DistressModel([decimal]$DiscountRate, [switch]$ZeroNetBorrowing) {
    $full = Invoke-OperatingModel $W5Operating $DiscountRate -ZeroNetBorrowing:$ZeroNetBorrowing
    $pvPreEvent = [decimal]0
    foreach ($row in $full.Rows | Where-Object { $_.Period -le 4 }) { $pvPreEvent += $row.PV }
    $recoveryAtP5 = [decimal]0
    $df5 = [decimal]1
    1..5 | ForEach-Object { $df5 = $df5 * ([decimal]1 + $DiscountRate) }
    $pvRecovery = $recoveryAtP5 / $df5
    $equityValue = $pvPreEvent + $pvRecovery + $excessCash
    $unfloored = $equityValue / $shares
    return [pscustomobject]@{
        Scenario=$W5Operating; Rows=$full.Rows; PVExplicit=$pvPreEvent; RecoveryAtP5=$recoveryAtP5;
        PVRecovery=$pvRecovery; EquityValue=$equityValue; PerShareUnfloored=$unfloored;
        PerShare=[math]::Max([decimal]0,$unfloored)
    }
}

$models = [ordered]@{
    W1 = Invoke-OperatingModel $W1 $r
    W2 = Invoke-OperatingModel $W2 $r
    W3 = Invoke-OperatingModel $W3 $r
}
$modelsNoBorrowing = [ordered]@{
    W1 = Invoke-OperatingModel $W1 $r -ZeroNetBorrowing
    W2 = Invoke-OperatingModel $W2 $r -ZeroNetBorrowing
    W3 = Invoke-OperatingModel $W3 $r -ZeroNetBorrowing
}
$modelsLowRate = [ordered]@{
    W1 = Invoke-OperatingModel $W1 ($r-(D '.01'))
    W2 = Invoke-OperatingModel $W2 ($r-(D '.01'))
    W3 = Invoke-OperatingModel $W3 ($r-(D '.01'))
}
$modelsHighRate = [ordered]@{
    W1 = Invoke-OperatingModel $W1 ($r+(D '.01'))
    W2 = Invoke-OperatingModel $W2 ($r+(D '.01'))
    W3 = Invoke-OperatingModel $W3 ($r+(D '.01'))
}
$modelsPreFade = [ordered]@{
    W1 = Invoke-OperatingModel $W1 $r -PreFade
    W2 = Invoke-OperatingModel $W2 $r -PreFade
    W3 = Invoke-OperatingModel $W3 $r -PreFade
}
$w1NciPathSaved = $W1.NciClaimRatio
$W1.NciClaimRatio = $nciCurrent
$w1NoNciFade = Invoke-OperatingModel $W1 $r
$W1.NciClaimRatio = $w1NciPathSaved
$distress = Invoke-DistressModel $r
$distressNoBorrowing = Invoke-DistressModel $r -ZeroNetBorrowing
$distressLowRate = Invoke-DistressModel ($r-(D '.01'))
$distressHighRate = Invoke-DistressModel ($r+(D '.01'))

# W4 representative path: W2 operations through P4 followed by a solvent whole-company
# transaction at the intrinsic W2 continuation value. No control premium is invented.
$w2Rows = $models.W2.Rows
$w4PvPreEvent = [decimal]0
foreach ($row in $w2Rows | Where-Object { $_.Period -le 4 }) { $w4PvPreEvent += $row.PV }
$df4 = $w2Rows[3].DiscountFactor
$w4ConsiderationAtP4 = [decimal]0
foreach ($row in $w2Rows | Where-Object { $_.Period -ge 5 }) {
    $w4ConsiderationAtP4 += $row.OwnerCash / ($row.DiscountFactor / $df4)
}
$w4ConsiderationAtP4 += $models.W2.TerminalValue / ($w2Rows[-1].DiscountFactor / $df4)
$w4PvConsideration = $w4ConsiderationAtP4 / $df4
$w4EquityValue = $w4PvPreEvent + $w4PvConsideration + $excessCash
$w4PerShare = $w4EquityValue / $shares
$w4PerShareNoBorrowing = $modelsNoBorrowing.W2.PerShare
$w4PerShareLowRate = $modelsLowRate.W2.PerShare
$w4PerShareHighRate = $modelsHighRate.W2.PerShare
$w4PerSharePreFade = $modelsPreFade.W2.PerShare

$values = [ordered]@{
    W1=$models.W1.PerShare; W2=$models.W2.PerShare; W3=$models.W3.PerShare;
    W4=$w4PerShare; W5=$distress.PerShare
}
$weighted = [decimal]0
foreach ($id in $values.Keys) { $weighted += $probabilities[$id] * $values[$id] }

# Reconciliation and partition audits.
foreach ($id in @('W1','W2','W3')) {
    $priorIc = $initialInvestedCapital
    $priorDebt = $debt
    foreach ($x in $models[$id].Rows) {
        $bridge = $x.NetIncomeAttributable + $x.DandA - $x.Capex - $x.WcInvestment -
            $x.OtherReinvestment + $x.NetBorrowing
        if ([math]::Abs([double]($bridge - $x.OwnerCash)) -gt 0.000001) {
            throw "$id P$($x.Period) owner-cash bridge does not reconcile."
        }
        if ([math]::Abs([double](($priorIc + $x.NetInvestment) - $x.InvestedCapital)) -gt 0.000001) {
            throw "$id P$($x.Period) invested-capital roll-forward does not reconcile."
        }
        if ([math]::Abs([double](($priorDebt + $x.NetBorrowing) - $x.ClosingDebt)) -gt 0.000001) {
            throw "$id P$($x.Period) debt roll-forward does not reconcile."
        }
        $priorIc = $x.InvestedCapital
        $priorDebt = $x.ClosingDebt
    }
}
if ($models.W1.Rows[8].RenewalPrimitive -ne 1 -or $models.W1.Rows[9].RenewalPrimitive -ne 1) {
    throw 'W1 does not pass its P9-P10 partition test.'
}
if ($models.W3.Rows[8].ErosionPrimitive -ne 1 -or $models.W3.Rows[9].ErosionPrimitive -ne 1) {
    throw 'W3 does not pass its P9-P10 partition test.'
}
if ($models.W2.Rows[8].RenewalPrimitive -eq 1 -or $models.W2.Rows[9].RenewalPrimitive -eq 1 -or
    $models.W2.Rows[8].ErosionPrimitive -eq 1 -or $models.W2.Rows[9].ErosionPrimitive -eq 1) {
    throw 'W2 is not the partition residual in P9-P10.'
}
if ([math]::Abs([double]($w4PerShare - $models.W2.PerShare)) -gt 0.000001) {
    throw 'W4 intrinsic-continuation transaction value does not reconcile to W2.'
}

Write-Output "Sanity check: 2 + 3 = $sanity"
Write-Output ("r: {0:N4}% = Treasury {1:N4}% + ERP {2:N4}%" -f (Pct $r 1),(Pct $treasury10y 1),(Pct $impliedErp 1))
Write-Output ("Invested capital: {0:N3}; L: {1:N9}; trade NWC: {2:N3}; other operating capital: {3:N3}" -f $initialInvestedCapital,$L,$initialTradeNwc,$initialOtherOperatingCapital)
Write-Output ("Probability sum: {0:N9}" -f $probabilitySum)

# Period 1 calendar splice: 51 future days in Q1 FY2027, 273 days in Q2-Q4
# FY2027, and 41 days in Q1 FY2028. The last component is solved so the three
# pieces equal each scenario's segment-built P1 revenue. The 41 elapsed days from
# 2026-10-01 through the valuation date are excluded.
$p1ComponentInputs = [ordered]@{
    W1 = [pscustomobject]@{ RestQ1Rate=D '14920'; RemainingFy27Rate=D '14900'; Target=$models.W1.Rows[0].Revenue }
    W2 = [pscustomobject]@{ RestQ1Rate=D '14920'; RemainingFy27Rate=D '14900'; Target=$models.W2.Rows[0].Revenue }
    W3 = [pscustomobject]@{ RestQ1Rate=D '14500'; RemainingFy27Rate=D '14600'; Target=$models.W3.Rows[0].Revenue }
    W4 = [pscustomobject]@{ RestQ1Rate=D '14920'; RemainingFy27Rate=D '14900'; Target=$models.W2.Rows[0].Revenue }
    W5 = [pscustomobject]@{ RestQ1Rate=D '14000'; RemainingFy27Rate=D '14300'; Target=$distress.Rows[0].Revenue }
}
Write-Output 'P1 revenue calendar components'
Write-Output 'ID|RestQ1-51days|Q2-Q4-273days|FirstFY28-41days|Total'
foreach ($id in $p1ComponentInputs.Keys) {
    $c = $p1ComponentInputs[$id]
    $rest = $c.RestQ1Rate * (D '51') / (D '365')
    $remaining = $c.RemainingFy27Rate * (D '273') / (D '365')
    $nextAnnualRate = ($c.Target - $rest - $remaining) * (D '365') / (D '41')
    $next = $nextAnnualRate * (D '41') / (D '365')
    Write-Output ('{0}|{1:N1}|{2:N1}|{3:N1} (annual rate {4:N1})|{5:N1}' -f
        $id,$rest,$remaining,$next,$nextAnnualRate,($rest+$remaining+$next))
}

foreach ($id in @('W1','W2','W3')) {
    $m = $models[$id]
    Write-Output ''
    Write-Output ("$id $($m.Scenario.Name)")
    Write-Output ('P|End|AmerRev|EmeaRev|AsiaRev|Revenue|EBITDA|EBITDA%|D&A|Capex|SBC|Restruct|EBIT|Interest|Pretax|Tax|NCI|NIAttr|WCInv|OtherReinv|NetInv|NetBorrow|OwnerCash|OwnerCash%|IC|Debt|OwnerCapital|PV')
    foreach ($x in $m.Rows) {
        Write-Output ('{0}|{1}|{2:N1}|{3:N1}|{4:N1}|{5:N1}|{6:N1}|{7:N3}%|{8:N1}|{9:N1}|{10:N1}|{11:N1}|{12:N1}|{13:N1}|{14:N1}|{15:N1}|{16:N1}|{17:N1}|{18:N1}|{19:N1}|{20:N1}|{21:N1}|{22:N1}|{23:N3}%|{24:N1}|{25:N1}|{26:N1}|{27:N1}' -f
            $x.Period,$x.EndDate,$x.AmericasRevenue,$x.EmeaRevenue,$x.AsiaRevenue,$x.Revenue,
            $x.Ebitda,(Pct $x.EbitdaMargin 1),$x.DandA,$x.Capex,$x.SBC,$x.Restructuring,
            $x.EBIT,$x.Interest,$x.Pretax,$x.Tax,$x.NciClaim,$x.NetIncomeAttributable,
            $x.WcInvestment,$x.OtherReinvestment,$x.NetInvestment,$x.NetBorrowing,
            $x.OwnerCash,(Pct $x.OwnerCashMargin 1),$x.InvestedCapital,$x.ClosingDebt,
            $x.OwnerCapital,$x.PV)
    }
    Write-Output ('Terminal|Revenue {0:N1}|EBITDA {1:N1}|D&A {2:N1}|Capex {3:N1}|WCInv {4:N1}|OtherReinv {5:N1}|NetInv {6:N1}|NetBorrow {7:N1}|NIAttr {8:N1}|OwnerCash {9:N1}|TV {10:N1}|PVTV {11:N1}' -f
        $m.TerminalRevenue,$m.TerminalEbitda,$m.TerminalDandA,$m.TerminalCapex,
        $m.TerminalWcInvestment,$m.TerminalOtherReinvestment,$m.TerminalNetInvestment,
        $m.TerminalNetBorrowing,$m.TerminalNetIncomeAttributable,$m.TerminalOwnerCash,
        $m.TerminalValue,$m.PVTerminal)
    Write-Output ('Terminal returns|ReinvestmentRate {0:N3}%|ImpliedRONIC {1:N3}%|BalanceSheetROIC {2:N3}%' -f
        (Pct $m.TerminalReinvestmentRate 1),(Pct $m.ImpliedReturnNewCapital 1),(Pct $m.BalanceSheetReturn 1))
    Write-Output ('Value|PVExplicit {0:N1}|PVTerminal {1:N1}|ExcessCash {2:N1}|Equity {3:N1}|PerShare {4:N2}|NoBorrow {5:N2}|r-100bp {6:N2}|r+100bp {7:N2}|PreFade {8:N2}' -f
        $m.PVExplicit,$m.PVTerminal,$excessCash,$m.EquityValue,$m.PerShare,
        $modelsNoBorrowing[$id].PerShare,$modelsLowRate[$id].PerShare,
        $modelsHighRate[$id].PerShare,$modelsPreFade[$id].PerShare)
    if ($id -eq 'W1') {
        Write-Output ('W1 NCI sensitivity|Constant FY2026 claim ratio value {0:N2}|P9 owner cash margin {1:N3}%|P10 owner cash margin {2:N3}%|P9 pass {3}|P10 pass {4}' -f
            $w1NoNciFade.PerShare,(Pct $w1NoNciFade.Rows[8].OwnerCashMargin 1),
            (Pct $w1NoNciFade.Rows[9].OwnerCashMargin 1),$w1NoNciFade.Rows[8].RenewalPrimitive,
            $w1NoNciFade.Rows[9].RenewalPrimitive)
    }
    Write-Output ('Tests|P|Launch|EBITDA%|OwnerCash%|EMEA%|RenewalPass|Shrink|Restruct|ErosionPass|Transaction|Credit')
    foreach ($x in $m.Rows) {
        Write-Output ('Tests|{0}|{1}|{2:N3}%|{3:N3}%|{4:N3}%|{5}|{6}|{7:N1}|{8}|{9}|{10}' -f
            $x.Period,$x.LaunchFlag,(Pct $x.EbitdaMargin 1),(Pct $x.OwnerCashMargin 1),
            (Pct $m.Scenario.EmeaMargin[$x.Period-1] 1),$x.RenewalPrimitive,$x.ShrinkFlag,
            $x.Restructuring,$x.ErosionPrimitive,$x.TransactionFlag,$x.CreditEventFlag)
    }
}

Write-Output ''
Write-Output 'W4 Strategic Combination'
Write-Output ('Transaction at P4|ConsiderationAtP4 {0:N1}|PVConsideration {1:N1}|Equity {2:N1}|PerShare {3:N2}|NoBorrow {4:N2}|r-100bp {5:N2}|r+100bp {6:N2}|PreFade {7:N2}' -f
    $w4ConsiderationAtP4,$w4PvConsideration,$w4EquityValue,$w4PerShare,
    $w4PerShareNoBorrowing,$w4PerShareLowRate,$w4PerShareHighRate,$w4PerSharePreFade)

Write-Output ''
Write-Output 'W5 Creditor Reset'
Write-Output ('P|End|Revenue|EBITDA|EBITDA%|NIAttr|NetBorrow|OwnerCash|PV|CreditEvent')
foreach ($x in $distress.Rows | Where-Object { $_.Period -le 5 }) {
    Write-Output ('{0}|{1}|{2:N1}|{3:N1}|{4:N3}%|{5:N1}|{6:N1}|{7:N1}|{8:N1}|{9}' -f
        $x.Period,$x.EndDate,$x.Revenue,$x.Ebitda,(Pct $x.EbitdaMargin 1),
        $x.NetIncomeAttributable,$x.NetBorrowing,$x.OwnerCash,$x.PV,$x.CreditEventFlag)
}
Write-Output ('Recovery|P5 common recovery {0:N1}|PV pre-event {1:N1}|Excess cash {2:N1}|Equity unfloored {3:N1}|PerShare unfloored {4:N2}|PerShare floored {5:N2}|NoBorrow {6:N2}|r-100bp {7:N2}|r+100bp {8:N2}' -f
    $distress.RecoveryAtP5,$distress.PVExplicit,$excessCash,$distress.EquityValue,
    $distress.PerShareUnfloored,$distress.PerShare,$distressNoBorrowing.PerShare,
    $distressLowRate.PerShare,$distressHighRate.PerShare)

Write-Output ''
Write-Output 'Outcome values'
Write-Output 'ID|Probability|PerShare|WeightedContribution'
foreach ($id in $values.Keys) {
    Write-Output ('{0}|{1:N4}|{2:N2}|{3:N2}' -f $id,$probabilities[$id],$values[$id],($probabilities[$id]*$values[$id]))
}
Write-Output ('Total|{0:N4}|ScenarioValue {1:N2}' -f $probabilitySum,$weighted)
