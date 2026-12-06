param([ValidateSet('All','Summary','Income','Cash')][string]$View = 'All')
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '03-model-inputs.ps1')

function Get-Total([decimal[]]$values) {
    [decimal]$result = 0
    foreach ($value in $values) { $result += $value }
    return $result
}
function Get-DiscountDivisor([decimal]$rate, [int]$years) {
    [decimal]$divisor = 1
    for ($year = 1; $year -le $years; $year++) { $divisor *= 1 + $rate }
    return $divisor
}
function Get-FiscalEnd([int]$year) {
    $end = [datetime]::new($year,12,31)
    return $end.AddDays(-(([int]$end.DayOfWeek + 1) % 7))
}
function Get-FadeRatio([decimal[]]$knots, [int]$period) {
    if ($period -le 3) { return $knots[0] + ($knots[1]-$knots[0]) * ($period-1) / 2 }
    if ($period -le 5) { return $knots[1] + ($knots[2]-$knots[1]) * ($period-3) / 2 }
    return $knots[2] + ($knots[3]-$knots[2]) * ($period-5) / 5
}
function Get-Interest([decimal]$debtOpening, [int]$year, [decimal]$refinanceRate) {
    [decimal]$originalPrincipal = 0
    [decimal]$originalCoupons = 0
    foreach ($note in $originalDebt) {
        if ($note.Maturity -ge $year) {
            $originalPrincipal += $note.Amount
            $originalCoupons += $note.Amount * $note.Rate
        }
    }
    [decimal]$retainedFraction = [decimal]1
    if ($originalPrincipal -gt $debtOpening) { $retainedFraction = $debtOpening / $originalPrincipal }
    return $originalCoupons*$retainedFraction + ($debtOpening-$originalPrincipal*$retainedFraction)*$refinanceRate
}
function Get-CapitalTax([decimal]$taxable, [decimal]$rate, [decimal]$credit) {
    return [math]::Max([decimal]0, $taxable*$rate-$credit)
}
function Format-Billions([decimal[]]$values) {
    return (($values | ForEach-Object { '{0:F2}' -f ($_ / [decimal]1000) }) -join ' | ')
}
if ((Get-DiscountDivisor 0.10 2) -ne [decimal]1.21 -or
    ((Get-DiscountDivisor 0.10 2) * 100) -ne [decimal]121 -or
    (Get-FadeRatio @(0.20,0.24,0.25,0.30) 2) -ne [decimal]0.22) {
    throw 'Known discount and interpolation calculations failed.'
}

[decimal]$r = $treasury + $erp
[decimal]$borrowedPrincipal = Get-Total ($originalDebt | ForEach-Object { $_.Amount })
[decimal]$quarterEndLiquid = $balance.Cash + $balance.ShortInvestments
[decimal]$liquidAtCostNew = $investment.MetaCash + $investment.AnthropicCash
[decimal]$stakesOnBooks = $balance.MarketableEquity+$balance.PrivateEquity+$balance.EquityMethod+$balance.RelatedLoan
[decimal]$coreWCSeptember = Get-Total @($balance.Receivables,$balance.Inventory,$balance.Prepaids,-$balance.Payables,-$balance.Accrued,-$balance.OtherCurrentLiabilities,-$balance.RelatedLoan)
[decimal]$otherOperatingSeptember = Get-Total @($balance.OtherAssets,-$balance.MarketableEquity,-$balance.PrivateEquity,-$balance.EquityMethod,-$balance.LongLease,-$balance.OtherLongLiabilities,$balance.WarrantsInOtherLiabilities,$balance.LegacyTaxReserve)
[decimal]$investedLatest = Get-Total @($coreWCSeptember,$balance.MinimumCash,$balance.PPE,$balance.Goodwill,$balance.AcquiredIntangibles,$otherOperatingSeptember)
[decimal]$fundingCrossCheck = $balance.BookEquity+$balance.BookDebt-$quarterEndLiquid+$balance.MinimumCash-$stakesOnBooks-($balance.DeferredTaxAsset-$balance.DeferredTaxLiability)+$balance.WarrantsInOtherLiabilities+$balance.LegacyTaxReserve
if ($investedLatest -ne $fundingCrossCheck) { throw 'September asset and financing definitions differ.' }
[decimal]$L = $borrowedPrincipal / $investedLatest

[decimal]$q4Days = ($thisFiscalEnd-$lastBalanceDate).Days
[decimal]$elapsed = ($valuationDate-$lastBalanceDate).Days / $q4Days
[decimal]$remaining = 1 - $elapsed
[decimal]$nextFraction = (($valuationDate.AddYears(1)-$thisFiscalEnd).Days) / [decimal]($nextFiscalEnd-$thisFiscalEnd).Days
[decimal[]]$q4Sales = @($fourthQuarter.CPU,$fourthQuarter.Accelerator,$fourthQuarter.Client,$fourthQuarter.Gaming,$fourthQuarter.Embedded)
[decimal]$q4Revenue = Get-Total $q4Sales
[decimal]$q4ExSbcGross = $q4Revenue*$fourthQuarter.GrossMargin
[decimal]$q4Ebit = $q4ExSbcGross-$fourthQuarter.ExSbcResearch-$fourthQuarter.ExSbcOverhead-$fourthQuarter.SBC-$fourthQuarter.ExistingAmort
[decimal]$q4Interest = (Get-Interest $borrowedPrincipal 2026 0) * $q4Days / 365
[decimal]$q4Tax = Get-CapitalTax ($q4Ebit-$q4Interest+$fourthQuarter.ExistingAmort*$nondeductibleAmort) $taxRate[0] 0
[decimal]$q4PreDateOrdinaryCash = $elapsed*($q4Ebit-$q4Interest-$q4Tax+$fourthQuarter.Depreciation+$fourthQuarter.ExistingAmort+$fourthQuarter.SBC-$fourthQuarter.Capex-$fourthQuarter.CoreWorkingInvestment-$fourthQuarter.OperatingOtherInvestment-$fourthQuarter.TaxWithholdingCash)
[decimal]$liquidAtCutoff = $quarterEndLiquid + $q4PreDateOrdinaryCash - $liquidAtCostNew - $investment.TaalasCash
[decimal]$realizableStakes = ($balance.MarketableEquity-$balance.SaleRestrictedEquity) + $balance.SaleRestrictedEquity*$investment.RestrictedRealization + $balance.PrivateEquity*$investment.PrivateRealization + $balance.EquityMethod*$investment.EquityMethodRealization + $balance.RelatedLoan*$investment.RelatedLoanRealization + $investment.MetaCash*$investment.MetaRealization + $investment.AnthropicCash*$investment.AnthropicRealization
[decimal]$excess = $liquidAtCutoff-$balance.MinimumCash-$balance.TrappedCash+$realizableStakes-$balance.LegacyTaxReserve
[decimal]$goodwill = $balance.Goodwill+$investment.WorldLabs+$investment.TaalasUpfront-$investment.NewFiniteIntangibles

$opening = @{
    WC = $coreWCSeptember + $balance.MinimumCash + $elapsed*$fourthQuarter.CoreWorkingInvestment
    PPE = $balance.PPE + $elapsed*($fourthQuarter.Capex-$fourthQuarter.Depreciation)
    Goodwill = $goodwill
    Intangibles = $balance.AcquiredIntangibles + $investment.NewFiniteIntangibles - $elapsed*$fourthQuarter.ExistingAmort
    Other = $otherOperatingSeptember + $elapsed*$fourthQuarter.OperatingOtherInvestment
    Debt = $borrowedPrincipal
}
$opening.Invested = Get-Total @($opening.WC,$opening.PPE,$opening.Goodwill,$opening.Intangibles,$opening.Other)
$opening.Equity = $opening.Invested - $opening.Debt

function Get-Forecast($case, [decimal]$rate, [bool]$noNewBorrowing, [bool]$freeze) {
    [decimal[]]$fiscalPrevious = $q4Sales.Clone()
    [decimal[]]$fiscalCurrent = $case.FirstFiscal.Clone()
    $growthPaths = @($case.CPU,$case.AI,$case.Client,$case.Gaming,$case.Embedded)
    $grossPaths = @($case.CPUGross,$case.AIGross,$case.ClientGross,$case.GamingGross,$case.EmbeddedGross)
    [decimal]$wcOpen = $opening.WC
    [decimal]$ppeOpen = $opening.PPE
    [decimal]$intangOpen = $opening.Intangibles
    [decimal]$otherOpen = $opening.Other
    [decimal]$equityOpen = $opening.Equity
    [decimal]$debtOpen = $opening.Debt
    [decimal]$pvOwner = 0
    [decimal]$prevRevenue = 0
    $rows = @()
    for ($period = 1; $period -le 10; $period++) {
        $end = $valuationDate.AddYears($period)
        $start = $valuationDate.AddYears($period-1)
        $fiscalBoundary = Get-FiscalEnd ($end.Year-1)
        [decimal]$previousDays = ($fiscalBoundary-(Get-FiscalEnd ($end.Year-2))).Days
        if ($period -eq 1) { $previousDays = $q4Days }
        [decimal]$earlierWeight = ($fiscalBoundary-$start).Days / $previousDays
        [decimal]$laterWeight = ($end-$fiscalBoundary).Days / [decimal]((Get-FiscalEnd $end.Year)-$fiscalBoundary).Days
        [decimal[]]$sales = @(0,0,0,0,0)
        [decimal]$grossBeforeSbcAmort = 0
        for ($index = 0; $index -lt $sales.Count; $index++) {
            $sales[$index] = $fiscalPrevious[$index]*$earlierWeight + $fiscalCurrent[$index]*$laterWeight
            if ($period -eq 1) {
                $grossBeforeSbcAmort += $fiscalCurrent[$index]*$laterWeight*(Get-FadeRatio $grossPaths[$index] $period)
            } else {
                $grossBeforeSbcAmort += $sales[$index]*(Get-FadeRatio $grossPaths[$index] $period)
            }
        }
        [decimal]$grossSales = Get-Total $sales
        [decimal]$warrantCost = $case.Warrant[$period-1]
        [decimal]$idleCost = $case.Idle[$period-1]
        $sales[1] -= $warrantCost
        [decimal]$rev = Get-Total $sales

        [decimal]$research = $grossSales*(Get-FadeRatio $case.Research $period)
        [decimal]$overhead = $grossSales*(Get-FadeRatio $case.Overhead $period)
        [decimal]$sbc = $grossSales*(Get-FadeRatio $case.SBC $period)
        [decimal]$capex = $grossSales*(Get-FadeRatio $case.Capex $period)
        [decimal]$depreciation = $grossSales*(Get-FadeRatio $case.Dep $period)
        [decimal]$amort = $legacyAcquiredAmortFY27to36[$period-1]
        [decimal]$routineOther = $grossSales*(Get-FadeRatio $case.Other $period)
        if ($period -eq 1) {
            $grossBeforeSbcAmort += $q4ExSbcGross*$earlierWeight
            [decimal]$fromNextFY = (Get-Total $fiscalCurrent)*$laterWeight
            $research = $fourthQuarter.ExSbcResearch*$earlierWeight + $fromNextFY*$case.Research[0]
            $overhead = $fourthQuarter.ExSbcOverhead*$earlierWeight + $fromNextFY*$case.Overhead[0]
            $sbc = $fourthQuarter.SBC*$earlierWeight + $fromNextFY*$case.SBC[0]
            $capex = $fourthQuarter.Capex*$earlierWeight + $fromNextFY*$case.Capex[0]
            $depreciation = $fourthQuarter.Depreciation*$earlierWeight + $fromNextFY*$case.Dep[0]
            $amort = $fourthQuarter.ExistingAmort*$earlierWeight + $amort*$laterWeight
            $routineOther = $fourthQuarter.OperatingOtherInvestment*$earlierWeight + $fromNextFY*$case.Other[0]
        }
        if ($period -le $investment.NewAmortYears) { $amort += $investment.NewFiniteIntangibles / [decimal]$investment.NewAmortYears }
        [decimal]$cashRequired = [math]::Max([decimal]$balance.MinimumCash,$rev*$cashReserveRatio)
        [decimal]$wcClose = $grossSales*(Get-FadeRatio $case.WC $period)+$cashRequired
        [decimal]$grossProfit = $grossBeforeSbcAmort-$warrantCost-$idleCost
        [decimal]$ebit = $grossProfit - $research - $overhead - $sbc - $amort
        if ($freeze -and $period -gt $case.PreFade) {
            $anchor = $rows[$case.PreFade-1]
            $capex = $rev*$anchor.Capex/$anchor.Revenue
            $depreciation = $rev*$anchor.DA/$anchor.Revenue - $amort
            $wcClose = $rev*$anchor.WC/$anchor.Revenue
            $ebit = $rev*$anchor.EBIT/$anchor.Revenue
        } else {
            $depreciation = [math]::Min($depreciation,($ppeOpen+$capex/2)*$maximumDepreciationOfAvailablePPE)
        }
        [decimal]$da = $depreciation+$amort
        [decimal]$otherInvestment = $routineOther+$case.Support[$period-1]
        [decimal]$wcInvestment = $wcClose-$wcOpen
        [decimal]$netInvestment = $capex-$da+$wcInvestment+$otherInvestment
        [decimal]$netBorrowing = [math]::Max(-$debtOpen,$L*$netInvestment)
        if ($noNewBorrowing) { $netBorrowing = [math]::Min([decimal]0,$netBorrowing) }
        [decimal]$interest = Get-Interest $debtOpen $end.Year $case.DebtRate
        [decimal]$taxes = Get-CapitalTax ($ebit-$interest+$amort*$nondeductibleAmort) $taxRate[$period-1] $legacyCredits[$period-1]
        [decimal]$ni = $ebit-$interest-$taxes
        [decimal]$owner = $ni-$netInvestment+$netBorrowing
        [decimal]$pv = $owner / (Get-DiscountDivisor $rate $period)
        $pvOwner += $pv

        [decimal]$debtClose = $debtOpen+$netBorrowing
        [decimal]$ppeClose = $ppeOpen+$capex-$depreciation
        [decimal]$intangClose = $intangOpen-$amort
        [decimal]$otherClose = $otherOpen+$otherInvestment
        [decimal]$icClose = $wcClose+$ppeClose+$intangClose+$opening.Goodwill+$otherClose
        [decimal]$equityClose = $equityOpen+$ni-$owner
        if ([math]::Abs($icClose-$debtClose-$equityClose) -gt [decimal]0.000001 -or $ppeClose -lt 0 -or $intangClose -lt 0 -or $debtClose -lt 0) {
            throw "Operating balance sheet check failed in $($case.Name) year $period."
        }
        [decimal]$growth = 0
        if ($period -gt 1) { $growth = $rev/$prevRevenue-1 }
        $row = [pscustomobject]@{
            P=$period; Sales=$sales; Revenue=$rev; Growth=$growth
            GM=$grossProfit/$rev; RD=$research; SGA=$overhead; SBC=$sbc; Amort=$amort
            EBIT=$ebit; Interest=$interest; Taxes=$taxes; NI=$ni
            Dep=$depreciation; DA=$da; Capex=$capex; WCInvestment=$wcInvestment; OtherInvestment=$otherInvestment
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; Owner=$owner; PV=$pv; WC=$wcClose
            PPE=$ppeClose; Intangibles=$intangClose; Other=$otherClose; Invested=$icClose; Debt=$debtClose; Equity=$equityClose
        }
        $rows += $row
        $prevRevenue = $rev
        $wcOpen = $wcClose
        $ppeOpen = $ppeClose
        $intangOpen = $intangClose
        $otherOpen = $otherClose
        $equityOpen = $equityClose
        $debtOpen = $debtClose
        if ($period -lt 10) {
            $fiscalPrevious = $fiscalCurrent.Clone()
            for ($index = 0; $index -lt $fiscalCurrent.Count; $index++) {
                $fiscalCurrent[$index] *= 1 + $growthPaths[$index][$period-1]
            }
        }
    }
    $last = $rows[9]
    [decimal]$R = $case.Return
    if ($R -eq 0) { $R = $rate }
    [decimal]$g = $case.Growth
    if ($g -ge $rate -or $g -ge $R -or [math]::Abs($last.Growth-$g) -gt [decimal]0.02) {
        throw "Terminal convergence check failed for $($case.Name)."
    }
    [decimal]$terminalRevenue = $last.Revenue*(1+$g)
    [decimal]$terminalEbit = $last.EBIT*(1+$g)
    [decimal]$terminalAmort = $last.Amort*(1+$g)
    [decimal]$terminalInterest = Get-Interest $last.Debt ($valuationDate.Year+11) $case.DebtRate
    [decimal]$terminalNopat = $terminalEbit-(Get-CapitalTax ($terminalEbit+$terminalAmort*$nondeductibleAmort) $taxRate[9] 0)
    [decimal]$terminalNI = $terminalEbit-$terminalInterest-(Get-CapitalTax ($terminalEbit-$terminalInterest+$terminalAmort*$nondeductibleAmort) $taxRate[9] 0)
    [decimal]$reinvest = $g / $R
    [decimal]$terminalNetInvestment = $terminalNopat*$reinvest
    [decimal]$terminalBorrowing = $L*$terminalNetInvestment
    if ($noNewBorrowing) { $terminalBorrowing = 0 }
    [decimal]$terminalOwner = $terminalNI-$terminalNetInvestment+$terminalBorrowing
    [decimal]$terminalValue = $terminalOwner/($rate-$g)
    [decimal]$pvTerminal = $terminalValue/(Get-DiscountDivisor $rate 10)
    [decimal]$rawEquity = $pvOwner+$pvTerminal+$excess
    return [pscustomobject]@{
        Rows=$rows; g=$g; R=$R; Reinvest=$reinvest; Year11Revenue=$terminalRevenue; Year11EBIT=$terminalEbit
        Year11Interest=$terminalInterest; Year11NOPAT=$terminalNopat; Year11NI=$terminalNI
        Year11Investment=$terminalNetInvestment; Year11Borrow=$terminalBorrowing; Year11Owner=$terminalOwner
        TV=$terminalValue; PVTerm=$pvTerminal; PVOwner=$pvOwner; RawEquity=$rawEquity
        RawPerShare=$rawEquity/$shares; PerShare=[math]::Max([decimal]0,$rawEquity)/$shares
    }
}

'CONSTANTS'
'r={0}; Treasury={1}; ERP={2}; shares(m)={3}; debt share={4}; net excess(m)={5:F6}' -f $r,$treasury,$erp,$shares,$L,$excess
'Latest IC={0}; latest WC ex cash={1}; other op net={2}; face debt={3}; Q4 days={4}; elapsed={5}; stub={6}; portion FY27={7}' -f $investedLatest,$coreWCSeptember,$otherOperatingSeptember,$borrowedPrincipal,$q4Days,$elapsed,$remaining,$nextFraction
'Q4 EBIT={0:F6}; interest={1:F6}; cash tax={2:F6}; pre-date ordinary cash={3:F6}; valuation dated liquid={4:F6}; stakes value={5:F6}' -f $q4Ebit,$q4Interest,$q4Tax,$q4PreDateOrdinaryCash,$liquidAtCutoff,$realizableStakes
'Open WC/PPE/Goodwill/Intangibles/Other/IC/Debt/Equity in billions: {0}' -f (Format-Billions @($opening.WC,$opening.PPE,$opening.Goodwill,$opening.Intangibles,$opening.Other,$opening.Invested,$opening.Debt,$opening.Equity))

'HISTORICAL RETURN'
foreach ($yr in $history) {
    [decimal]$capital = $yr.Equity+$yr.Debt-$yr.Liquid
    [decimal]$roic = $yr.EBIT*([decimal]1-$benchmarkOperatingTax)/$capital
    '{0}: normalized EBIT {1}, end capital {2}, ROIC {3:P2}' -f $yr.Name,$yr.EBIT,$capital,$roic
}
[decimal]$peerROIC = $peer.EBIT*4/3*([decimal]1-$peer.Tax)/($peer.Equity+$peer.Debt-$peer.Liquid)
'Broadcom annualized reported EBIT return on end capital at benchmark tax: {0:P2}' -f $peerROIC

[decimal]$weighted = 0
[decimal]$sumProbability = $distress.Probability
foreach ($id in $scenarios.Keys) {
    $case = $scenarios[$id]
    $base = Get-Forecast $case $r $false $false
    $weighted += $case.Probability*$base.PerShare
    $sumProbability += $case.Probability
    $last = $base.Rows[9]
    'SUMMARY {0} | {1} | p={2} | FY27 before warrants={3} | P10 revenue growth={4:P3} | P10 margin={5:P3} | g={6:P2} | R={7:P2} | reinvestment share={8:P3} | raw equity={9:F4} | raw/share={10:F4} | floored/share={11:F4}' -f $id,$case.Name,$case.Probability,(Get-Total $case.FirstFiscal),$last.Growth,($last.EBIT/$last.Revenue),$base.g,$base.R,$base.Reinvest,$base.RawEquity,$base.RawPerShare,$base.PerShare
    'TERMINAL {0} | revenue | EBIT | interest | NOPAT | NI | net inv | borrowing | owner CF | TV | PV(TV) | PV(10y)' -f $id
    'TERMINAL {0} | {1}' -f $id,(Format-Billions @($base.Year11Revenue,$base.Year11EBIT,$base.Year11Interest,$base.Year11NOPAT,$base.Year11NI,$base.Year11Investment,$base.Year11Borrow,$base.Year11Owner,$base.TV,$base.PVTerm,$base.PVOwner))
    $low = Get-Forecast $case ($r-[decimal]0.01) $false $false
    $high = Get-Forecast $case ($r+[decimal]0.01) $false $false
    $unlevered = Get-Forecast $case $r $true $false
    $preFade = Get-Forecast $case $r $false $true
    $anchor = $base.Rows[$case.PreFade-1]
    'SENS {0} | {1:F4} | {2:F4} | {3:F4} | {4:F4} | pre-fade EBIT/capex/DA/WC ratios {5:P3}/{6:P3}/{7:P3}/{8:P3}' -f $id,$low.PerShare,$high.PerShare,$unlevered.PerShare,$preFade.PerShare,($anchor.EBIT/$anchor.Revenue),($anchor.Capex/$anchor.Revenue),($anchor.DA/$anchor.Revenue),($anchor.WC/$anchor.Revenue)
    if ($View -in @('All','Income')) {
        'INCOME {0} | P | CPU | AI | Client | Gaming | Embedded | Revenue | GM% | RD | SG&A | SBC | Amort | EBIT | Interest | Tax | NI' -f $id
        foreach ($row in $base.Rows) {
            'INCOME {0} | {1} | {2} | {3:F2} | {4}' -f $id,$row.P,(Format-Billions ($row.Sales + @($row.Revenue))),($row.GM*100),(Format-Billions @($row.RD,$row.SGA,$row.SBC,$row.Amort,$row.EBIT,$row.Interest,$row.Taxes,$row.NI))
        }
    }
    if ($View -in @('All','Cash')) {
        'CASH {0} | P | D&A | Capex | Change WC | Other invest | Net borrowing | Owner CF | PV | WC | PPE | Intang | Other | Invested | Debt | Equity' -f $id
        foreach ($row in $base.Rows) {
            'CASH {0} | {1} | {2}' -f $id,$row.P,(Format-Billions @($row.DA,$row.Capex,$row.WCInvestment,$row.OtherInvestment,$row.NetBorrowing,$row.Owner,$row.PV,$row.WC,$row.PPE,$row.Intangibles,$row.Other,$row.Invested,$row.Debt,$row.Equity))
        }
    }
}
if ($sumProbability -ne 1) { throw 'Weigh probabilities do not sum to one.' }
[decimal]$distressAssets = Get-Total @($distress.Cash,$distress.WorkingAssetProceeds,$distress.PPEAndContracts,$distress.StrategicStakes,$distress.ProductLineSales)
[decimal]$distressClaims = Get-Total @($distress.FundedDebt,$distress.LeaseAndGuaranteeClaims,$distress.SupplierAndOtherClaims,$distress.TaxesFees)
[decimal]$rawDistress = ($distressAssets-$distressClaims) / (Get-DiscountDivisor $r $distress.Year)
[decimal]$distressPerShare = [math]::Max([decimal]0,$rawDistress)/$shares
$weighted += $distress.Probability*$distressPerShare
'F | p={0} | proceeds (m)={1} | claims (m)={2} | raw PV (m)={3:F4} | raw/share={4:F4} | floored/share={5:F4}' -f $distress.Probability,$distressAssets,$distressClaims,$rawDistress,($rawDistress/$shares),$distressPerShare
'Probability weighted fair value/share: {0:F6}' -f $weighted
