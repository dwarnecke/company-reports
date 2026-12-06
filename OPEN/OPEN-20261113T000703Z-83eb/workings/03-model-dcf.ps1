[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# All monetary amounts are USD millions unless stated otherwise.
# Required common inputs
[decimal]$Treasury10Y = 0.0510
[decimal]$ImpliedErp = 0.0441
[decimal]$R = $Treasury10Y + $ImpliedErp
[decimal]$G = 0.0200
[decimal]$Shares = 961.834753
[decimal]$ExcessCash = 310
[decimal]$Mainstay = 48
[decimal]$ExcessAssets = $ExcessCash + $Mainstay

# Opening 9/30/26 operating balance sheet. Asset-backed warehouse funding is an
# operating liability because it exists only against inventory; corporate debt is
# the two convertible issues. The four operating-asset lines reconcile to invested
# capital = corporate debt + equity - separately valued assets.
[decimal]$OpeningInventory = 2568
[decimal]$OpeningWarehouseLiability = 2364
[decimal]$OpeningCorporateDebt = 698
[decimal]$OpeningEquity = 592
[decimal]$MinimumCash = 600
[decimal]$OpeningNetInventory = $OpeningInventory - $OpeningWarehouseLiability
# Non-inventory NWC = escrow 14 + other current assets 30 - operating
# liabilities 86. Productive/other operating assets = restricted cash 98 plus
# non-current assets 120 less the separately valued Mainstay interest 48.
[decimal]$OpeningOtherNwc = -42
[decimal]$OpeningProductiveAssets = 170
[decimal]$OpeningInvestedCapital = $MinimumCash + $OpeningNetInventory + $OpeningOtherNwc + $OpeningProductiveAssets
[decimal]$L = $OpeningCorporateDebt / $OpeningInvestedCapital

# Tax: 2025 federal NOL was $3.0bn. Post-2017 NOLs offset only 80% of taxable
# income, leaving a 4.2% federal cash tax (21% * 20%) while an NOL remains.
[decimal]$OpeningFederalNol = 3000
[decimal]$CashTaxRateWithNol = 0.042
[decimal]$NormalizedTaxRate = 0.25

# Existing 2026 market/ordinary award amortization estimated after 11/12/26.
$ExistingSbc = @([decimal]260,[decimal]190,[decimal]74,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)

# Current convertible effective rate: $59m 2030-A at 9.48% and $639m 2030-B at 0.45%.
[decimal]$CurrentCorporateRate = (([decimal]59 * [decimal]0.0948) + ([decimal]639 * [decimal]0.0045)) / [decimal]698

function D([string]$s) { return [decimal]::Parse($s, [Globalization.CultureInfo]::InvariantCulture) }
function DA([string[]]$items) { return @($items | ForEach-Object { D $_ }) }
function MinD([decimal]$a,[decimal]$b) { if ($a -lt $b) { return $a }; return $b }
function MaxD([decimal]$a,[decimal]$b) { if ($a -gt $b) { return $a }; return $b }
function ClampD([decimal]$x,[decimal]$lo,[decimal]$hi) { return (MinD (MaxD $x $lo) $hi) }
function AbsD([decimal]$x) { if ($x -lt 0) { return -$x }; return $x }

function Discount-Factor([decimal]$rate,[int]$period) {
    [decimal]$f = 1
    1..$period | ForEach-Object { $f = $f * (1 + $rate) }
    return $f
}

function Value-CashFlows {
    param(
        [object[]]$Rows,
        [decimal]$TerminalCashFlow,
        [decimal]$Rate,
        [decimal]$Growth,
        [decimal]$AddedAssets
    )
    [decimal]$pv = 0
    foreach ($row in $Rows) {
        $pv += [decimal]$row.OwnerCashFlow / (Discount-Factor $Rate ([int]$row.Period))
    }
    [decimal]$terminalValue = $TerminalCashFlow / ($Rate - $Growth)
    [decimal]$pvTerminal = $terminalValue / (Discount-Factor $Rate 10)
    [decimal]$unfloored = $pv + $pvTerminal + $AddedAssets
    [decimal]$floored = MaxD $unfloored 0
    return [pscustomobject]@{
        PvExplicit = $pv
        TerminalValueAtT10 = $terminalValue
        PvTerminal = $pvTerminal
        AddedAssets = $AddedAssets
        UnflooredEquity = $unfloored
        FlooredEquity = $floored
        PerShare = $floored / $Shares
        UnflooredPerShare = $unfloored / $Shares
    }
}

function New-Scenario {
    param(
        [string]$Id,
        [string]$Name,
        [decimal]$Probability,
        [decimal[]]$HomeUnitsK,
        [decimal[]]$HomePriceK,
        [decimal[]]$ServiceTransactionsK,
        [decimal[]]$ServiceRevenuePerTransactionK,
        [decimal[]]$HomeContributionMargin,
        [decimal[]]$ServiceContributionMargin,
        [decimal[]]$HomeExtraCostPct,
        [decimal[]]$ServiceExtraCostPct,
        [decimal[]]$FixedCashOpex,
        [decimal[]]$Inventory,
        [decimal[]]$WarehouseFundedShare,
        [decimal[]]$WarehouseRate,
        [decimal[]]$RecurringSbcPct,
        [decimal[]]$Depreciation,
        [decimal[]]$Capex,
        [decimal[]]$CorporateRate,
        [decimal[]]$ExistingAwardExpense = $ExistingSbc
    )
    $arrays = @($HomeUnitsK,$HomePriceK,$ServiceTransactionsK,$ServiceRevenuePerTransactionK,
        $HomeContributionMargin,$ServiceContributionMargin,$HomeExtraCostPct,$ServiceExtraCostPct,
        $FixedCashOpex,$Inventory,$WarehouseFundedShare,$WarehouseRate,$RecurringSbcPct,
        $Depreciation,$Capex,$CorporateRate,$ExistingAwardExpense)
    foreach ($a in $arrays) { if ($a.Count -ne 10) { throw "$Id requires ten annual inputs" } }

    [decimal]$openingWarehouse = $OpeningWarehouseLiability
    [decimal]$openingNetInventory = $OpeningNetInventory
    [decimal]$openingOtherNwc = $OpeningOtherNwc
    [decimal]$productiveAssets = $OpeningProductiveAssets
    [decimal]$corporateDebt = $OpeningCorporateDebt
    [decimal]$federalNol = $OpeningFederalNol
    $rows = @()

    for ($i=0; $i -lt 10; $i++) {
        [int]$period = $i + 1
        [decimal]$homeRevenue = $HomeUnitsK[$i] * $HomePriceK[$i]
        [decimal]$serviceRevenue = $ServiceTransactionsK[$i] * $ServiceRevenuePerTransactionK[$i]
        [decimal]$revenue = $homeRevenue + $serviceRevenue
        [decimal]$homeContribution = $homeRevenue * $HomeContributionMargin[$i]
        [decimal]$serviceContribution = $serviceRevenue * $ServiceContributionMargin[$i]
        [decimal]$warehouseLiability = $Inventory[$i] * $WarehouseFundedShare[$i]
        [decimal]$warehouseCost = (($openingWarehouse + $warehouseLiability) / 2) * $WarehouseRate[$i]
        [decimal]$homeExtraCost = $homeRevenue * $HomeExtraCostPct[$i]
        [decimal]$serviceExtraCost = $serviceRevenue * $ServiceExtraCostPct[$i]
        [decimal]$sbc = $ExistingAwardExpense[$i] + ($revenue * $RecurringSbcPct[$i])
        [decimal]$ebit = $homeContribution + $serviceContribution - $warehouseCost - $homeExtraCost - $serviceExtraCost - $FixedCashOpex[$i] - $sbc - $Depreciation[$i]
        [decimal]$openingDebtForInterest = $corporateDebt
        [decimal]$corporateInterest = $openingDebtForInterest * $CorporateRate[$i]
        [decimal]$ebt = $ebit - $corporateInterest
        [decimal]$tax = 0
        if ($ebt -gt 0) {
            if ($federalNol -gt 0) {
                $tax = $ebt * $CashTaxRateWithNol
                [decimal]$nolUsed = MinD $federalNol ($ebt * [decimal]0.80)
                $federalNol -= $nolUsed
            } else {
                $tax = $ebt * $NormalizedTaxRate
            }
        }
        [decimal]$netIncome = $ebt - $tax

        [decimal]$netInventory = $Inventory[$i] - $warehouseLiability
        [decimal]$otherNwc = -($revenue * [decimal]0.0100)
        [decimal]$wcInvestment = ($netInventory + $otherNwc) - ($openingNetInventory + $openingOtherNwc)
        [decimal]$otherReinvestment = 0
        [decimal]$netInvestment = $Capex[$i] - $Depreciation[$i] + $wcInvestment + $otherReinvestment
        [decimal]$netBorrowing = $L * $netInvestment
        if (($corporateDebt + $netBorrowing) -lt 0) { $netBorrowing = -$corporateDebt }
        [decimal]$ownerCashFlow = $netIncome + $Depreciation[$i] - $Capex[$i] - $wcInvestment - $otherReinvestment + $netBorrowing
        $corporateDebt += $netBorrowing
        $productiveAssets = MaxD 0 ($productiveAssets + $Capex[$i] - $Depreciation[$i] + $otherReinvestment)
        [decimal]$investedCapital = $MinimumCash + $netInventory + $otherNwc + $productiveAssets
        [decimal]$nopatNormalized = $ebit * (1 - $NormalizedTaxRate)

        $endDate = (Get-Date '2026-11-12').AddYears($period).ToString('yyyy-MM-dd')
        $rows += [pscustomobject]@{
            ID=$Id; Name=$Name; Probability=$Probability; Period=$period; EndDate=$endDate
            HomeUnitsK=$HomeUnitsK[$i]; HomePriceK=$HomePriceK[$i]; HomeRevenue=$homeRevenue
            ServiceTransactionsK=$ServiceTransactionsK[$i]; ServiceRevenuePerTransactionK=$ServiceRevenuePerTransactionK[$i]; ServiceRevenue=$serviceRevenue
            Revenue=$revenue; HomeContributionMargin=$HomeContributionMargin[$i]; ServiceContributionMargin=$ServiceContributionMargin[$i]
            HomeContribution=$homeContribution; ServiceContribution=$serviceContribution
            WarehouseLiability=$warehouseLiability; WarehouseCost=$warehouseCost; FixedCashOpex=$FixedCashOpex[$i]
            HomeExtraCost=$homeExtraCost; ServiceExtraCost=$serviceExtraCost; SBC=$sbc; DA=$Depreciation[$i]
            EBIT=$ebit; CorporateInterest=$corporateInterest; EBT=$ebt; Tax=$tax; NetIncome=$netIncome
            Capex=$Capex[$i]; NetInventory=$netInventory; OtherNWC=$otherNwc; WCInvestment=$wcInvestment
            OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCashFlow=$ownerCashFlow
            MinimumCash=$MinimumCash; ProductiveAssets=$productiveAssets; CorporateDebt=$corporateDebt; InvestedCapital=$investedCapital
            NopatNormalized=$nopatNormalized; FederalNolRemaining=$federalNol
        }
        $openingWarehouse = $warehouseLiability
        $openingNetInventory = $netInventory
        $openingOtherNwc = $otherNwc
    }

    $last = $rows[-1]
    [decimal]$terminalRevenue = [decimal]$last.Revenue * (1 + $G)
    [decimal]$terminalEbitMargin = [decimal]$last.EBIT / [decimal]$last.Revenue
    [decimal]$terminalEbit = $terminalRevenue * $terminalEbitMargin
    [decimal]$terminalNopat = $terminalEbit * (1 - $NormalizedTaxRate)
    [decimal]$terminalInvestment = [decimal]$last.InvestedCapital * $G
    [decimal]$terminalDa = [decimal]$last.DA * (1 + $G)
    [decimal]$terminalCapex = $terminalDa + ($terminalInvestment * [decimal]0.60)
    [decimal]$terminalWcInvestment = $terminalInvestment * [decimal]0.40
    [decimal]$terminalNetBorrowing = $L * $terminalInvestment
    [decimal]$terminalInterest = [decimal]$last.CorporateDebt * $CorporateRate[-1]
    [decimal]$terminalEbt = $terminalEbit - $terminalInterest
    [decimal]$terminalTax = 0
    if ($terminalEbt -gt 0) {
        if ([decimal]$last.FederalNolRemaining -gt 0) { $terminalTax = $terminalEbt * $CashTaxRateWithNol }
        else { $terminalTax = $terminalEbt * $NormalizedTaxRate }
    }
    [decimal]$terminalNetIncome = $terminalEbt - $terminalTax
    [decimal]$terminalOwnerCash = $terminalNetIncome + $terminalDa - $terminalCapex - $terminalWcInvestment + $terminalNetBorrowing
    [decimal]$terminalReinvestmentRate = if ($terminalNopat -ne 0) { $terminalInvestment / $terminalNopat } else { 0 }
    [decimal]$impliedReturnNewCapital = if ($terminalReinvestmentRate -ne 0) { $G / $terminalReinvestmentRate } else { 0 }
    [decimal]$balanceSheetReturn = if ([decimal]$last.InvestedCapital -ne 0) { $terminalNopat / [decimal]$last.InvestedCapital } else { 0 }

    $valuation = Value-CashFlows -Rows $rows -TerminalCashFlow $terminalOwnerCash -Rate $R -Growth $G -AddedAssets $ExcessAssets

    # Mechanical financing sensitivity: remove the net-borrowing line from each
    # owner-cash flow and from the terminal flow, holding the operating path and
    # interest schedule unchanged.
    $zeroBorrowRows = @()
    foreach ($row in $rows) {
        $copy = $row | Select-Object *
        $copy.OwnerCashFlow = [decimal]$row.OwnerCashFlow - [decimal]$row.NetBorrowing
        $zeroBorrowRows += $copy
    }
    $zeroBorrow = Value-CashFlows -Rows $zeroBorrowRows -TerminalCashFlow ($terminalOwnerCash-$terminalNetBorrowing) -Rate $R -Growth $G -AddedAssets $ExcessAssets

    # Detailed pre-fade sensitivity: periods 7-10 retain period-6 contribution
    # margins; variable-cost, fixed-cost, SBC, D&A and capex ratios; inventory/
    # revenue; warehouse funding share/rate; and corporate refinancing rate.
    $preFadeRows = @($rows[0..5] | ForEach-Object { $_ | Select-Object * })
    $pf = $rows[5]
    [decimal]$pfHomeCm = [decimal]$pf.HomeContributionMargin
    [decimal]$pfServiceCm = [decimal]$pf.ServiceContributionMargin
    [decimal]$pfHomeExtraPct = $HomeExtraCostPct[5]
    [decimal]$pfServiceExtraPct = $ServiceExtraCostPct[5]
    [decimal]$pfFixedPct = [decimal]$pf.FixedCashOpex / [decimal]$pf.Revenue
    [decimal]$pfSbcPct = [decimal]$pf.SBC / [decimal]$pf.Revenue
    [decimal]$pfDaPct = [decimal]$pf.DA / [decimal]$pf.Revenue
    [decimal]$pfCapexPct = [decimal]$pf.Capex / [decimal]$pf.Revenue
    [decimal]$pfInventoryPct = ([decimal]$pf.NetInventory + [decimal]$pf.WarehouseLiability) / [decimal]$pf.Revenue
    [decimal]$pfWarehouseShare = [decimal]$pf.WarehouseLiability / ([decimal]$pf.NetInventory + [decimal]$pf.WarehouseLiability)
    [decimal]$pfWarehouseRate = $WarehouseRate[5]
    [decimal]$pfCorporateRate = $CorporateRate[5]
    [decimal]$pfOpeningWarehouse = [decimal]$pf.WarehouseLiability
    [decimal]$pfOpeningNetInventory = [decimal]$pf.NetInventory
    [decimal]$pfOpeningOtherNwc = [decimal]$pf.OtherNWC
    [decimal]$pfProductiveAssets = [decimal]$pf.ProductiveAssets
    [decimal]$pfCorporateDebt = [decimal]$pf.CorporateDebt
    [decimal]$pfFederalNol = [decimal]$pf.FederalNolRemaining
    for ($i=6; $i -lt 10; $i++) {
        $base = $rows[$i]
        [decimal]$pfRevenue = [decimal]$base.Revenue
        [decimal]$pfInventory = $pfRevenue * $pfInventoryPct
        [decimal]$pfWarehouse = $pfInventory * $pfWarehouseShare
        [decimal]$pfWarehouseCost = (($pfOpeningWarehouse + $pfWarehouse) / 2) * $pfWarehouseRate
        [decimal]$pfSbc = $pfRevenue * $pfSbcPct
        [decimal]$pfDa = $pfRevenue * $pfDaPct
        [decimal]$pfCapex = $pfRevenue * $pfCapexPct
        [decimal]$pfEbit = ([decimal]$base.HomeRevenue*$pfHomeCm)+([decimal]$base.ServiceRevenue*$pfServiceCm)-$pfWarehouseCost-([decimal]$base.HomeRevenue*$pfHomeExtraPct)-([decimal]$base.ServiceRevenue*$pfServiceExtraPct)-($pfRevenue*$pfFixedPct)-$pfSbc-$pfDa
        [decimal]$pfInterest = $pfCorporateDebt * $pfCorporateRate
        [decimal]$pfEbt = $pfEbit - $pfInterest
        [decimal]$pfTax = 0
        if ($pfEbt -gt 0) {
            if ($pfFederalNol -gt 0) {
                $pfTax = $pfEbt * $CashTaxRateWithNol
                [decimal]$pfNolUsed = MinD $pfFederalNol ($pfEbt*[decimal]0.80)
                $pfFederalNol -= $pfNolUsed
            } else { $pfTax = $pfEbt * $NormalizedTaxRate }
        }
        [decimal]$pfNi = $pfEbt-$pfTax
        [decimal]$pfNetInventory = $pfInventory-$pfWarehouse
        [decimal]$pfOtherNwc = -($pfRevenue*[decimal]0.0100)
        [decimal]$pfWcInvestment = ($pfNetInventory+$pfOtherNwc)-($pfOpeningNetInventory+$pfOpeningOtherNwc)
        [decimal]$pfNetInvestment = $pfCapex-$pfDa+$pfWcInvestment
        [decimal]$pfNetBorrowing = $L*$pfNetInvestment
        [decimal]$pfOcf = $pfNi+$pfDa-$pfCapex-$pfWcInvestment+$pfNetBorrowing
        $pfCorporateDebt += $pfNetBorrowing
        $pfProductiveAssets = MaxD 0 ($pfProductiveAssets+$pfCapex-$pfDa)
        [decimal]$pfIc = $MinimumCash+$pfNetInventory+$pfOtherNwc+$pfProductiveAssets
        $preFadeRows += [pscustomobject]@{Period=$i+1; Revenue=$pfRevenue; OwnerCashFlow=$pfOcf; EBIT=$pfEbit; CorporateDebt=$pfCorporateDebt; InvestedCapital=$pfIc; FederalNolRemaining=$pfFederalNol}
        $pfOpeningWarehouse=$pfWarehouse; $pfOpeningNetInventory=$pfNetInventory; $pfOpeningOtherNwc=$pfOtherNwc
    }
    $pfLast=$preFadeRows[-1]
    [decimal]$preFadeTerminalRevenue=[decimal]$pfLast.Revenue*(1+$G)
    [decimal]$preFadeTerminalEbit=$preFadeTerminalRevenue*([decimal]$pfLast.EBIT/[decimal]$pfLast.Revenue)
    [decimal]$preFadeTerminalInterest=[decimal]$pfLast.CorporateDebt*$pfCorporateRate
    [decimal]$preFadeTerminalEbt=$preFadeTerminalEbit-$preFadeTerminalInterest
    [decimal]$preFadeTerminalTax=if($preFadeTerminalEbt -gt 0){if([decimal]$pfLast.FederalNolRemaining -gt 0){$preFadeTerminalEbt*$CashTaxRateWithNol}else{$preFadeTerminalEbt*$NormalizedTaxRate}}else{0}
    [decimal]$preFadeTerminalNi=$preFadeTerminalEbt-$preFadeTerminalTax
    [decimal]$preFadeTerminalInvestment=[decimal]$pfLast.InvestedCapital*$G
    [decimal]$preFadeTerminalBorrowing=$L*$preFadeTerminalInvestment
    [decimal]$preFadeTerminalCash=$preFadeTerminalNi-$preFadeTerminalInvestment+$preFadeTerminalBorrowing
    $preFade = Value-CashFlows -Rows $preFadeRows -TerminalCashFlow $preFadeTerminalCash -Rate $R -Growth $G -AddedAssets $ExcessAssets

    $rateDown = Value-CashFlows -Rows $rows -TerminalCashFlow $terminalOwnerCash -Rate ($R-[decimal]0.01) -Growth $G -AddedAssets $ExcessAssets
    $rateUp = Value-CashFlows -Rows $rows -TerminalCashFlow $terminalOwnerCash -Rate ($R+[decimal]0.01) -Growth $G -AddedAssets $ExcessAssets

    return [pscustomobject]@{
        ID=$Id; Name=$Name; Probability=$Probability; Rows=$rows
        Terminal=[pscustomobject]@{
            Revenue=$terminalRevenue; EBITMargin=$terminalEbitMargin; EBIT=$terminalEbit; NOPAT=$terminalNopat
            DA=$terminalDa; Capex=$terminalCapex; WCInvestment=$terminalWcInvestment; OtherReinvestment=0
            NetInvestment=$terminalInvestment; NetBorrowing=$terminalNetBorrowing; NetIncome=$terminalNetIncome
            OwnerCashFlow=$terminalOwnerCash; ReinvestmentRate=$terminalReinvestmentRate
            ImpliedReturnNewCapital=$impliedReturnNewCapital; BalanceSheetReturn=$balanceSheetReturn
        }
        Valuation=$valuation; ZeroBorrow=$zeroBorrow; PreFade=$preFade; RateDown=$rateDown; RateUp=$rateUp
        PreFadePeriod=6
    }
}

$rateCurrent4Then951 = DA @("$CurrentCorporateRate","$CurrentCorporateRate","$CurrentCorporateRate","$CurrentCorporateRate",'0.0951','0.0951','0.0951','0.0951','0.0951','0.0951')
$rateCurrent4Then11 = DA @("$CurrentCorporateRate","$CurrentCorporateRate","$CurrentCorporateRate","$CurrentCorporateRate",'0.11','0.11','0.11','0.11','0.11','0.11')
$rateCurrent4Then13 = DA @("$CurrentCorporateRate","$CurrentCorporateRate","$CurrentCorporateRate","$CurrentCorporateRate",'0.13','0.13','0.13','0.13','0.13','0.13')

$scenarios = @()
$scenarios += New-Scenario -Id 'O1' -Name 'Integrated platform' -Probability (D '0.15') `
    -HomeUnitsK (DA @('13','13.2','12.8','12','11','10','9.2','8.5','7.8','7.2')) `
    -HomePriceK (DA @('385','393','401','409','417','425','434','443','452','461')) `
    -ServiceTransactionsK (DA @('30','45','65','90','120','150','180','210','240','270')) `
    -ServiceRevenuePerTransactionK (DA @('6','6.1','6.25','6.4','6.55','6.7','6.85','7','7.15','7.3')) `
    -HomeContributionMargin (DA @('0.035','0.045','0.052','0.058','0.060','0.060','0.057','0.052','0.047','0.043')) `
    -ServiceContributionMargin (DA @('0.35','0.42','0.50','0.55','0.58','0.58','0.54','0.49','0.43','0.39')) `
    -HomeExtraCostPct (DA @('0.018','0.017','0.015','0.013','0.012','0.011','0.010','0.010','0.010','0.010')) `
    -ServiceExtraCostPct (DA @('0.15','0.13','0.11','0.10','0.10','0.10','0.12','0.16','0.20','0.195')) `
    -FixedCashOpex (DA @('170','175','180','185','195','200','210','225','240','250')) `
    -Inventory (DA @('2700','2500','2200','1800','1400','1100','900','750','650','600')) `
    -WarehouseFundedShare (DA @('0.92','0.90','0.90','0.90','0.90','0.90','0.90','0.90','0.90','0.90')) `
    -WarehouseRate (DA @('0.055','0.055','0.054','0.053','0.052','0.051','0.050','0.050','0.050','0.050')) `
    -RecurringSbcPct (DA @('0.012','0.012','0.012','0.012','0.012','0.012','0.012','0.012','0.012','0.012')) `
    -Depreciation (DA @('30','32','35','38','42','45','48','50','52','54')) `
    -Capex (DA @('25','30','35','42','48','52','55','58','60','62')) `
    -CorporateRate $rateCurrent4Then951

$scenarios += New-Scenario -Id 'O2' -Name 'Profitable market-maker' -Probability (D '0.20') `
    -HomeUnitsK (DA @('13.5','15','17','19','21','22.5','23.5','24','24.3','24.5')) `
    -HomePriceK (DA @('380','388','396','404','412','420','429','438','447','456')) `
    -ServiceTransactionsK (DA @('15','20','25','30','35','40','45','50','55','60')) `
    -ServiceRevenuePerTransactionK (DA @('6','6.1','6.25','6.4','6.55','6.7','6.85','7','7.15','7.3')) `
    -HomeContributionMargin (DA @('0.040','0.055','0.065','0.070','0.070','0.068','0.066','0.064','0.062','0.060')) `
    -ServiceContributionMargin (DA @('0.30','0.32','0.34','0.36','0.38','0.40','0.40','0.40','0.40','0.40')) `
    -HomeExtraCostPct (DA @('0.012','0.008','0.006','0.005','0.004','0.004','0.004','0.004','0.004','0.004')) `
    -ServiceExtraCostPct (DA @('0.15','0.15','0.15','0.15','0.15','0.15','0.15','0.15','0.15','0.15')) `
    -FixedCashOpex (DA @('155','150','155','160','165','170','175','180','185','190')) `
    -Inventory (DA @('2900','3200','3400','3650','3900','4100','4300','4450','4550','4650')) `
    -WarehouseFundedShare (DA @('0.92','0.92','0.92','0.92','0.92','0.92','0.92','0.92','0.92','0.92')) `
    -WarehouseRate (DA @('0.055','0.055','0.055','0.055','0.055','0.055','0.055','0.055','0.055','0.055')) `
    -RecurringSbcPct (DA @('0.010','0.010','0.010','0.010','0.010','0.010','0.010','0.010','0.010','0.010')) `
    -Depreciation (DA @('30','32','36','40','45','50','55','60','65','70')) `
    -Capex (DA @('25','30','38','45','52','60','68','76','84','90')) `
    -CorporateRate $rateCurrent4Then951

$o3ExistingSbc = DA @('200','120','30','0','0','0','0','0','0','0')
$scenarios += New-Scenario -Id 'O3' -Name 'Orderly pivot' -Probability (D '0.22') `
    -HomeUnitsK (DA @('6.8','3','1','0.25','0.1','0','0','0','0','0')) `
    -HomePriceK (DA @('370','377','385','393','401','409','417','425','434','443')) `
    -ServiceTransactionsK (DA @('16.6666666667','25','35','45','55','70','80','84','85','85')) `
    -ServiceRevenuePerTransactionK (DA @('6','6.1','6.2','6.3','6.4','6.5','6.6','6.73','6.86','7')) `
    -HomeContributionMargin (DA @('0.025','0.020','0.020','0.020','0.020','0','0','0','0','0')) `
    -ServiceContributionMargin (DA @('0.25','0.30','0.35','0.40','0.43','0.45','0.44','0.43','0.42','0.41')) `
    -HomeExtraCostPct (DA @('0.018','0.018','0.018','0.018','0.018','0','0','0','0','0')) `
    -ServiceExtraCostPct (DA @('0.20','0.18','0.16','0.15','0.14','0.14','0.15','0.16','0.17','0.17')) `
    -FixedCashOpex (DA @('160','130','100','80','70','68','66','65','65','65')) `
    -Inventory (DA @('1800','800','250','80','30','10','0','0','0','0')) `
    -WarehouseFundedShare (DA @('0.92','0.92','0.92','0.92','0.92','0.92','0.92','0.92','0.92','0.92')) `
    -WarehouseRate (DA @('0.055','0.055','0.055','0.055','0.055','0.055','0.055','0.055','0.055','0.055')) `
    -RecurringSbcPct (DA @('0.015','0.015','0.015','0.015','0.015','0.015','0.015','0.015','0.015','0.015')) `
    -Depreciation (DA @('25','20','15','10','8','7','6','6','6','6')) `
    -Capex (DA @('10','8','6','5','5','5','5','6','6','6')) `
    -CorporateRate $rateCurrent4Then11 -ExistingAwardExpense $o3ExistingSbc

$scenarios += New-Scenario -Id 'O4' -Name 'Inventory treadmill' -Probability (D '0.35') `
    -HomeUnitsK (DA @('11','11.5','12','12','11.5','11','10.8','10.7','10.7','10.7')) `
    -HomePriceK (DA @('370','377','385','393','401','409','417','425','434','443')) `
    -ServiceTransactionsK (DA @('8.3333333333','10','12','14','16','18','20','22','24','26')) `
    -ServiceRevenuePerTransactionK (DA @('6','6.1','6.2','6.3','6.4','6.5','6.6','6.73','6.86','7.3')) `
    -HomeContributionMargin (DA @('0.020','0.015','0.020','0.025','0.025','0.028','0.030','0.030','0.030','0.030')) `
    -ServiceContributionMargin (DA @('0.20','0.22','0.24','0.26','0.28','0.30','0.30','0.30','0.30','0.30')) `
    -HomeExtraCostPct (DA @('0.020','0.020','0.019','0.018','0.017','0.016','0.015','0.015','0.015','0.015')) `
    -ServiceExtraCostPct (DA @('0.20','0.20','0.20','0.20','0.20','0.20','0.20','0.20','0.20','0.20')) `
    -FixedCashOpex (DA @('180','185','190','195','200','200','200','200','200','200')) `
    -Inventory (DA @('2900','3300','3600','3700','3600','3400','3200','3000','2900','2850')) `
    -WarehouseFundedShare (DA @('0.90','0.88','0.86','0.85','0.85','0.85','0.85','0.85','0.85','0.85')) `
    -WarehouseRate (DA @('0.060','0.062','0.065','0.068','0.070','0.070','0.070','0.070','0.070','0.070')) `
    -RecurringSbcPct (DA @('0.015','0.015','0.015','0.015','0.015','0.015','0.015','0.015','0.015','0.015')) `
    -Depreciation (DA @('30','32','34','36','38','40','42','43','44','45')) `
    -Capex (DA @('20','25','30','34','36','38','40','42','44','45')) `
    -CorporateRate $rateCurrent4Then13

# O5 recovery at period 1: asset-specific creditors first; the warehouse shortfall
# is non-recourse. Parent recovery includes all excess assets, so none are added again.
[decimal]$O5InventoryRecoveryPct = 0.85
[decimal]$O5VieInventoryRecovery = [decimal]2552 * $O5InventoryRecoveryPct
[decimal]$O5VieRestrictedCashRecovery = 93
[decimal]$O5VieOtherCurrentRecovery = ([decimal]14 + [decimal]7) * [decimal]0.75
[decimal]$O5VieRecovery = $O5VieInventoryRecovery + $O5VieRestrictedCashRecovery + $O5VieOtherCurrentRecovery
[decimal]$O5VieDebtClaim = 2412
[decimal]$O5VieSurplusToParent = MaxD 0 ($O5VieRecovery - $O5VieDebtClaim)
[decimal]$O5ParentCash = 910
[decimal]$O5ParentRestrictedCashRecovery = 5
[decimal]$O5ParentInventoryRecovery = [decimal]16 * $O5InventoryRecoveryPct
[decimal]$O5MainstayRecovery = $Mainstay
[decimal]$O5EscrowAndCurrentRecovery = [decimal]23 * [decimal]0.75
[decimal]$O5OtherAssetRecovery = ([decimal]120 - $Mainstay) * [decimal]0.20
[decimal]$O5ParentRecoveries = $O5ParentCash + $O5ParentRestrictedCashRecovery + $O5ParentInventoryRecovery + $O5MainstayRecovery + $O5EscrowAndCurrentRecovery + $O5OtherAssetRecovery + $O5VieSurplusToParent
[decimal]$O5CorporateDebtClaim = $OpeningCorporateDebt
[decimal]$O5OtherLiabilities = 38
[decimal]$O5WindDownCost = 250
[decimal]$O5CommonRecoveryUnfloored = $O5ParentRecoveries - $O5CorporateDebtClaim - $O5OtherLiabilities - $O5WindDownCost
[decimal]$O5PvUnfloored = $O5CommonRecoveryUnfloored / (1 + $R)
[decimal]$O5Equity = MaxD $O5PvUnfloored 0
$o5 = [pscustomobject]@{
    ID='O5'; Name='Restructured runoff'; Probability=(D '0.08')
    InventoryRecoveryPct=$O5InventoryRecoveryPct; InventoryRecovery=$O5VieInventoryRecovery
    RestrictedCashRecovery=$O5VieRestrictedCashRecovery; VieOtherCurrentRecovery=$O5VieOtherCurrentRecovery; VieRecovery=$O5VieRecovery; VieDebtClaim=$O5VieDebtClaim
    VieSurplusToParent=$O5VieSurplusToParent; ParentCash=$O5ParentCash; ParentRestrictedCashRecovery=$O5ParentRestrictedCashRecovery; ParentInventoryRecovery=$O5ParentInventoryRecovery; MainstayRecovery=$O5MainstayRecovery
    EscrowAndCurrentRecovery=$O5EscrowAndCurrentRecovery; OtherAssetRecovery=$O5OtherAssetRecovery
    ParentRecoveries=$O5ParentRecoveries; CorporateDebtClaim=$O5CorporateDebtClaim
    OtherLiabilities=$O5OtherLiabilities; WindDownCost=$O5WindDownCost
    CommonRecoveryUnfloored=$O5CommonRecoveryUnfloored; PvUnfloored=$O5PvUnfloored
    Equity=$O5Equity; PerShare=($O5Equity/$Shares); UnflooredPerShare=($O5PvUnfloored/$Shares)
}

# Period-1 revenue construction: 49/92 of guided Q4 2026 plus Q1-Q3 2027 and
# 43/92 of Q4 2027. The full modeled Q4 2026 is $1,050m versus >=$1,030.4m guidance.
[decimal]$Q4_2026_Model = 1050
[decimal]$RemainderQ4_2026 = $Q4_2026_Model * [decimal]49 / [decimal]92
$period1Components = @(
    [pscustomobject]@{ID='O1'; RemainderQ4_2026=$RemainderQ4_2026; Q1_2027=1120; Q2_2027=1250; Q3_2027=1450; First43DaysQ4_2027=(($scenarios[0].Rows[0].Revenue-$RemainderQ4_2026-1120-1250-1450)); FullQ4_2027RunRate=((($scenarios[0].Rows[0].Revenue-$RemainderQ4_2026-1120-1250-1450))*92/43)}
    [pscustomobject]@{ID='O2'; RemainderQ4_2026=$RemainderQ4_2026; Q1_2027=1200; Q2_2027=1300; Q3_2027=1400; First43DaysQ4_2027=(($scenarios[1].Rows[0].Revenue-$RemainderQ4_2026-1200-1300-1400)); FullQ4_2027RunRate=((($scenarios[1].Rows[0].Revenue-$RemainderQ4_2026-1200-1300-1400))*92/43)}
    [pscustomobject]@{ID='O3'; RemainderQ4_2026=$RemainderQ4_2026; Q1_2027=800; Q2_2027=600; Q3_2027=450; First43DaysQ4_2027=(($scenarios[2].Rows[0].Revenue-$RemainderQ4_2026-800-600-450)); FullQ4_2027RunRate=((($scenarios[2].Rows[0].Revenue-$RemainderQ4_2026-800-600-450))*92/43)}
    [pscustomobject]@{ID='O4'; RemainderQ4_2026=$RemainderQ4_2026; Q1_2027=1000; Q2_2027=1050; Q3_2027=1050; First43DaysQ4_2027=(($scenarios[3].Rows[0].Revenue-$RemainderQ4_2026-1000-1050-1050)); FullQ4_2027RunRate=((($scenarios[3].Rows[0].Revenue-$RemainderQ4_2026-1000-1050-1050))*92/43)}
)

# Checks required for reproducibility.
[decimal]$probabilitySum = ($scenarios | ForEach-Object { $_.Probability } | Measure-Object -Sum).Sum + $o5.Probability
if ((AbsD ($probabilitySum - 1)) -gt [decimal]0.000000001) { throw "Probability sum is $probabilitySum" }
if ((AbsD ($OpeningInvestedCapital - ($OpeningCorporateDebt + $OpeningEquity - $ExcessAssets))) -gt [decimal]0.000001) { throw 'Opening invested-capital reconciliation failed' }

# CSV output is a calculation artifact for audit/reuse.
$allRows = @($scenarios | ForEach-Object { $_.Rows })
$allRows | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '03-model-schedules.csv')

"Decimal test: 1.1 x 1.1 = $(([decimal]1.1)*([decimal]1.1))"
"r=$R g=$G invested_capital=$OpeningInvestedCapital L=$L probability_sum=$probabilitySum"
foreach ($s in $scenarios) {
    $last = $s.Rows[-1]
    "{0} value/share={1:N4} unfloored/share={2:N4} zero-borrow/share={3:N4} rate-100bp={4:N4} rate+100bp={5:N4} prefade={6:N4} terminal_OCF={7:N2} terminal_ROIC={8:P4} terminal_reinv={9:P4}" -f `
        $s.ID,$s.Valuation.PerShare,$s.Valuation.UnflooredPerShare,$s.ZeroBorrow.PerShare,$s.RateDown.PerShare,$s.RateUp.PerShare,$s.PreFade.PerShare,$s.Terminal.OwnerCashFlow,$s.Terminal.BalanceSheetReturn,$s.Terminal.ReinvestmentRate
    $s.Rows | Select-Object Period,EndDate,Revenue,EBIT,NetIncome,DA,Capex,WCInvestment,NetBorrowing,OwnerCashFlow,InvestedCapital,CorporateDebt | Format-Table -AutoSize | Out-String -Width 240
}
"O5 value/share={0:N4} unfloored/share={1:N4} common_recovery={2:N2}" -f $o5.PerShare,$o5.UnflooredPerShare,$o5.CommonRecoveryUnfloored
"Weighted value/share={0:N4}" -f ((($scenarios | ForEach-Object { $_.Probability * $_.Valuation.PerShare } | Measure-Object -Sum).Sum) + ($o5.Probability*$o5.PerShare))
$period1Components | Format-Table -AutoSize | Out-String -Width 240
