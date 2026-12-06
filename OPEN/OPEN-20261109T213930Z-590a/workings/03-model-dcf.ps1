$ErrorActionPreference = 'Stop'

# Opendoor Technologies Inc. (OPEN) model-stage DCF
# All currency figures are USD millions unless stated otherwise.
# Counts are individual transactions; per-transaction prices/fees are USD thousands.

function D([string]$x) { return [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }
function Pct([decimal]$x) { return ('{0:N2}%' -f ($x * (D '100'))) }
function M([decimal]$x) { return ('{0:N1}' -f $x) }

$known = (D '2') + (D '3')
if ($known -ne (D '5')) { throw 'Decimal arithmetic self-test failed.' }

# Common constants: newest values published by the valuation date.
$valuationDate = Get-Date '2026-11-09'
$treasury10y = D '0.0488'       # U.S. Treasury, 2026-11-09 daily nominal 10-year par yield
$impliedErp = D '0.0441'        # Damodaran, 2026-11-01 TTM adjusted-payout implied ERP
$r = $treasury10y + $impliedErp
$shares = D '961.776919'        # diluted shares, millions
$excessAssets = D '458'         # excess cash 410 + Mainstay carrying value 48
$taxRate = D '0.24'             # 21% federal + 3% blended state judgment
$openingNol = D '3000'          # 2025 federal NOL carryforward; 2026 additions omitted conservatively

# 2026-09-30 operating balance-sheet classification.
$operatingCash = D '500'
$grossInventory0 = D '2568'
$restrictedCash0 = D '98'
$warehouseFunding0 = D '2364'
$nonInventoryNwc0 = D '-42'
$fixedOperatingAssets0 = D '72'
$parentDebt0 = D '698'          # convertible notes only; carrying amount
$netInventoryCapital0 = $grossInventory0 + $restrictedCash0 - $warehouseFunding0
$investedCapital0 = $operatingCash + $netInventoryCapital0 + $nonInventoryNwc0 + $fixedOperatingAssets0
$operatingEquity0 = $investedCapital0 - $parentDebt0
$L = $parentDebt0 / $investedCapital0
$warehouseFundedPct = $warehouseFunding0 / $grossInventory0
$restrictedCashPct = $restrictedCash0 / $grossInventory0
$ownerInventoryPct = (D '1') + $restrictedCashPct - $warehouseFundedPct
$warehouseRate = (D '15899.84') / (D '2367') / (D '100')

# Period 1 component check: 52 of 92 days remain in guided Q4 after the valuation date,
# followed by 313 of 365 days in calendar 2027.
$q4RevenueFloor = (D '736') * (D '1.40')
$q4RemainingFraction = (D '52') / (D '92')
$cy2027Fraction = (D '313') / (D '365')
$guidedRemainingQ4Revenue = $q4RevenueFloor * $q4RemainingFraction

$periodEnds = @()
1..10 | ForEach-Object { $periodEnds += $valuationDate.AddYears($_).ToString('yyyy-MM-dd') }

$homePriceK = @('380','388','397','406','416','426','437','448','459','471') | ForEach-Object { D $_ }

function New-OutcomeConfig {
    param(
        [string]$Id, [string]$Name, [decimal]$Probability,
        [string[]]$OwnedHomes, [string[]]$AssetLightTx, [string[]]$FeeK,
        [string[]]$GrossMargin, [string[]]$CashOperatingMargin,
        [string[]]$DaRatio, [string[]]$CapexRatio, [string[]]$InventoryRatio,
        [string[]]$NwcRatio, [string[]]$FeeContributionMargin,
        [string[]]$SbcAmountFirst3, [decimal]$RecurringSbcRatio,
        [decimal]$RefiRate, [decimal]$TerminalGrowth, [decimal]$TerminalRoic
    )
    return @{
        Id=$Id; Name=$Name; Probability=$Probability
        OwnedHomes=@($OwnedHomes | ForEach-Object { D $_ })
        AssetLightTx=@($AssetLightTx | ForEach-Object { D $_ })
        FeeK=@($FeeK | ForEach-Object { D $_ })
        GrossMargin=@($GrossMargin | ForEach-Object { D $_ })
        CashOperatingMargin=@($CashOperatingMargin | ForEach-Object { D $_ })
        DaRatio=@($DaRatio | ForEach-Object { D $_ })
        CapexRatio=@($CapexRatio | ForEach-Object { D $_ })
        InventoryRatio=@($InventoryRatio | ForEach-Object { D $_ })
        NwcRatio=@($NwcRatio | ForEach-Object { D $_ })
        FeeContributionMargin=@($FeeContributionMargin | ForEach-Object { D $_ })
        SbcAmountFirst3=@($SbcAmountFirst3 | ForEach-Object { D $_ })
        RecurringSbcRatio=$RecurringSbcRatio
        RefiRate=$RefiRate; TerminalGrowth=$TerminalGrowth; TerminalRoic=$TerminalRoic
    }
}

$outcomes = @(
    (New-OutcomeConfig -Id 'O1' -Name 'Transaction Platform' -Probability (D '0.16') `
        -OwnedHomes @('13000','12500','12000','11500','11000','10500','10000','9500','9000','8500') `
        -AssetLightTx @('5000','10000','20000','35000','50000','65000','80000','95000','110000','125000') `
        -FeeK @('8.0','8.4','8.8','9.2','9.6','10.0','10.4','10.8','11.2','11.6') `
        -GrossMargin @('0.070','0.090','0.120','0.150','0.180','0.200','0.210','0.200','0.180','0.150') `
        -CashOperatingMargin @('-0.005','0.020','0.050','0.080','0.105','0.120','0.130','0.110','0.075','0.045') `
        -DaRatio @('0.007','0.007','0.0065','0.006','0.0055','0.005','0.005','0.005','0.005','0.005') `
        -CapexRatio @('0.004','0.0045','0.005','0.0055','0.006','0.006','0.006','0.006','0.006','0.006') `
        -InventoryRatio @('0.48','0.42','0.35','0.30','0.25','0.22','0.20','0.18','0.17','0.16') `
        -NwcRatio @('-0.012','-0.011','-0.010','-0.009','-0.008','-0.007','-0.006','-0.005','-0.005','-0.005') `
        -FeeContributionMargin @('-0.10','0.00','0.10','0.20','0.30','0.35','0.40','0.40','0.35','0.30') `
        -SbcAmountFirst3 @('330','250','150') -RecurringSbcRatio (D '0.012') `
        -RefiRate (D '0.07') -TerminalGrowth (D '0.025') -TerminalRoic (D '0.09')),
    (New-OutcomeConfig -Id 'O2' -Name 'Scaled Hybrid' -Probability (D '0.22') `
        -OwnedHomes @('14500','18000','22000','25000','27000','28500','29500','30000','30300','30500') `
        -AssetLightTx @('3000','5000','7000','9000','11000','12500','13500','14000','14500','15000') `
        -FeeK @('8.0','8.4','8.8','9.2','9.6','10.0','10.4','10.8','11.2','11.6') `
        -GrossMargin @('0.070','0.085','0.095','0.105','0.110','0.110','0.110','0.105','0.090','0.075') `
        -CashOperatingMargin @('0.000','0.025','0.045','0.060','0.070','0.075','0.075','0.060','0.045','0.035') `
        -DaRatio @('0.007','0.007','0.0065','0.006','0.0055','0.005','0.005','0.005','0.005','0.005') `
        -CapexRatio @('0.004','0.0045','0.005','0.0055','0.006','0.006','0.006','0.006','0.006','0.006') `
        -InventoryRatio @('0.48','0.43','0.38','0.34','0.31','0.29','0.28','0.275','0.27','0.27') `
        -NwcRatio @('-0.012','-0.011','-0.010','-0.010','-0.010','-0.010','-0.010','-0.010','-0.010','-0.010') `
        -FeeContributionMargin @('-0.05','0.05','0.10','0.15','0.20','0.25','0.25','0.25','0.20','0.15') `
        -SbcAmountFirst3 @('330','250','150') -RecurringSbcRatio (D '0.012') `
        -RefiRate (D '0.07') -TerminalGrowth (D '0.025') -TerminalRoic (D '0.09')),
    (New-OutcomeConfig -Id 'O3' -Name 'Disciplined Niche' -Probability (D '0.29') `
        -OwnedHomes @('10800','9500','8500','7800','7400','7200','7100','7050','7000','7000') `
        -AssetLightTx @('3000','3500','4000','4500','5000','5200','5400','5500','5600','5700') `
        -FeeK @('8.0','8.4','8.8','9.2','9.6','10.0','10.4','10.8','11.2','11.6') `
        -GrossMargin @('0.065','0.075','0.080','0.085','0.085','0.085','0.085','0.080','0.075','0.070') `
        -CashOperatingMargin @('-0.010','0.010','0.025','0.035','0.040','0.040','0.040','0.0375','0.036','0.035') `
        -DaRatio @('0.007','0.007','0.0065','0.006','0.006','0.006','0.006','0.006','0.006','0.006') `
        -CapexRatio @('0.004','0.004','0.0045','0.005','0.0055','0.006','0.006','0.006','0.006','0.006') `
        -InventoryRatio @('0.42','0.36','0.31','0.27','0.24','0.22','0.21','0.20','0.20','0.20') `
        -NwcRatio @('-0.012','-0.011','-0.010','-0.009','-0.008','-0.007','-0.006','-0.005','-0.005','-0.005') `
        -FeeContributionMargin @('-0.05','0.00','0.05','0.10','0.15','0.15','0.15','0.15','0.10','0.10') `
        -SbcAmountFirst3 @('330','250','150') -RecurringSbcRatio (D '0.015') `
        -RefiRate (D '0.07') -TerminalGrowth (D '0.020') -TerminalRoic (D '0.065')),
    (New-OutcomeConfig -Id 'O4' -Name 'Dilutive Churn' -Probability (D '0.21') `
        -OwnedHomes @('13800','15000','16000','17000','18000','18500','19000','19200','19400','19500') `
        -AssetLightTx @('4000','5000','6500','8000','9500','11000','12500','14000','15000','16000') `
        -FeeK @('8.0','8.4','8.8','9.2','9.6','10.0','10.4','10.8','11.2','11.6') `
        -GrossMargin @('0.050','0.055','0.060','0.060','0.060','0.060','0.055','0.050','0.045','0.040') `
        -CashOperatingMargin @('-0.030','-0.025','-0.020','-0.015','-0.015','-0.015','-0.020','-0.025','-0.030','-0.035') `
        -DaRatio @('0.007','0.007','0.0065','0.006','0.006','0.006','0.006','0.006','0.006','0.006') `
        -CapexRatio @('0.005','0.005','0.0055','0.006','0.006','0.0065','0.0065','0.007','0.007','0.007') `
        -InventoryRatio @('0.52','0.52','0.50','0.50','0.50','0.50','0.50','0.50','0.50','0.50') `
        -NwcRatio @('-0.012','-0.011','-0.010','-0.010','-0.010','-0.010','-0.010','-0.010','-0.010','-0.010') `
        -FeeContributionMargin @('-0.10','-0.10','-0.05','0.00','0.00','0.00','-0.05','-0.05','-0.10','-0.10') `
        -SbcAmountFirst3 @('330','280','220') -RecurringSbcRatio (D '0.020') `
        -RefiRate (D '0.125') -TerminalGrowth (D '0.015') -TerminalRoic (D '0'))
)

function Get-ParentRate([hashtable]$cfg, [int]$period) {
    if ($period -le 3) { return D '0.0125' }
    return $cfg.RefiRate
}

function Build-Outcome {
    param([hashtable]$cfg, [bool]$NoFade = $false)

    $rows = @()
    $openingInventory = $grossInventory0
    $openingWarehouse = $warehouseFunding0
    $openingNwc = $nonInventoryNwc0
    $openingNetInventoryCapital = $netInventoryCapital0
    $openingFixed = $fixedOperatingAssets0
    $openingDebt = $parentDebt0
    $nol = $openingNol

    for ($i=0; $i -lt 10; $i++) {
        $j = $i
        if ($NoFade -and $i -ge 7) { $j = 6 }

        $ownedRevenue = $cfg.OwnedHomes[$i] * $homePriceK[$i] / (D '1000')
        $feeRevenue = $cfg.AssetLightTx[$i] * $cfg.FeeK[$i] / (D '1000')
        $revenue = $ownedRevenue + $feeRevenue
        $grossMargin = $cfg.GrossMargin[$j]
        $cashOperatingMargin = $cfg.CashOperatingMargin[$j]
        $daRatio = $cfg.DaRatio[$j]
        $capexRatio = $cfg.CapexRatio[$j]
        $inventoryRatio = $cfg.InventoryRatio[$j]
        $nwcRatio = $cfg.NwcRatio[$j]
        $feeContributionMargin = $cfg.FeeContributionMargin[$j]

        $grossProfit = $revenue * $grossMargin
        $cashOperatingIncome = $revenue * $cashOperatingMargin
        $grossInventory = $ownedRevenue * $inventoryRatio
        $restrictedCash = $grossInventory * $restrictedCashPct
        $warehouseFunding = $grossInventory * $warehouseFundedPct
        $averageWarehouse = ($openingWarehouse + $warehouseFunding) / (D '2')
        $warehouseInterest = $averageWarehouse * $warehouseRate
        $otherCashOperatingExpense = $grossProfit - $warehouseInterest - $cashOperatingIncome

        if ($i -lt 3) { $sbc = $cfg.SbcAmountFirst3[$i] }
        else { $sbc = $revenue * $cfg.RecurringSbcRatio }
        if ($NoFade -and $i -ge 7) { $sbc = $revenue * $cfg.RecurringSbcRatio }
        $da = $revenue * $daRatio
        $capex = $revenue * $capexRatio
        $ebit = $cashOperatingIncome - $sbc - $da
        $parentRate = Get-ParentRate $cfg ($i + 1)
        $parentInterest = $openingDebt * $parentRate
        $pretax = $ebit - $parentInterest

        if ($pretax -gt 0) {
            $maxNolUse = $pretax * (D '0.80')
            if ($nol -lt $maxNolUse) { $nolUse = $nol } else { $nolUse = $maxNolUse }
            $taxableIncome = $pretax - $nolUse
            $tax = $taxableIncome * $taxRate
            $nol = $nol - $nolUse
        } else {
            $tax = D '0'
            $nol = $nol - $pretax
        }
        $netIncome = $pretax - $tax

        $nonInventoryNwc = $revenue * $nwcRatio
        $workingCapitalInvestment = $nonInventoryNwc - $openingNwc
        $netInventoryCapital = $grossInventory + $restrictedCash - $warehouseFunding
        $otherReinvestment = $netInventoryCapital - $openingNetInventoryCapital
        $fixedOperatingAssets = $openingFixed + $capex - $da
        $netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment
        $netBorrowing = $L * $netInvestment
        $endingDebt = $openingDebt + $netBorrowing
        $investedCapital = $operatingCash + $netInventoryCapital + $nonInventoryNwc + $fixedOperatingAssets
        $operatingEquity = $investedCapital - $endingDebt
        $balanceCheck = $investedCapital - ($investedCapital0 + (($rows | Measure-Object NetInvestment -Sum).Sum) + $netInvestment)

        $ownerCashPreFinancing = $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment
        $ownerCash = $ownerCashPreFinancing + $netBorrowing
        $totalTransactions = $cfg.OwnedHomes[$i] + $cfg.AssetLightTx[$i]
        $assetLightShare = $cfg.AssetLightTx[$i] / $totalTransactions
        $ownedRiskShare = $cfg.OwnedHomes[$i] / $totalTransactions
        $feeContribution = $feeRevenue * $feeContributionMargin

        $rows += [pscustomobject]@{
            Period=$i+1; EndDate=$periodEnds[$i]
            OwnedHomes=$cfg.OwnedHomes[$i]; AssetLightTx=$cfg.AssetLightTx[$i]
            TotalTransactions=$totalTransactions; AssetLightShare=$assetLightShare; OwnedRiskShare=$ownedRiskShare
            HomePriceK=$homePriceK[$i]; FeeK=$cfg.FeeK[$i]
            OwnedRevenue=$ownedRevenue; FeeRevenue=$feeRevenue; Revenue=$revenue
            GrossMargin=$grossMargin; GrossProfit=$grossProfit
            WarehouseInterest=$warehouseInterest; OtherCashOperatingExpense=$otherCashOperatingExpense
            CashOperatingMargin=$cashOperatingMargin; CashOperatingIncome=$cashOperatingIncome
            SBC=$sbc; DA=$da; EBIT=$ebit; ParentInterest=$parentInterest
            Pretax=$pretax; Tax=$tax; NetIncome=$netIncome; NOL=$nol
            Capex=$capex; NonInventoryNWC=$nonInventoryNwc; WorkingCapitalInvestment=$workingCapitalInvestment
            GrossInventory=$grossInventory; RestrictedCash=$restrictedCash; WarehouseFunding=$warehouseFunding
            NetInventoryCapital=$netInventoryCapital; OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing
            OwnerCashPreFinancing=$ownerCashPreFinancing; OwnerCash=$ownerCash; OwnerCashMargin=$ownerCash/$revenue
            OperatingCash=$operatingCash; FixedOperatingAssets=$fixedOperatingAssets
            InvestedCapital=$investedCapital; ParentDebt=$endingDebt; OperatingEquity=$operatingEquity
            FeeContribution=$feeContribution; FeeContributionMargin=$feeContributionMargin
            BalanceCheck=$balanceCheck
        }

        $openingInventory = $grossInventory
        $openingWarehouse = $warehouseFunding
        $openingNwc = $nonInventoryNwc
        $openingNetInventoryCapital = $netInventoryCapital
        $openingFixed = $fixedOperatingAssets
        $openingDebt = $endingDebt
    }

    $last = $rows[9]
    $g = $cfg.TerminalGrowth
    $terminalRevenue = $last.Revenue * ((D '1') + $g)
    $terminalOwnedRevenue = $last.OwnedRevenue * ((D '1') + $g)
    $terminalFeeRevenue = $last.FeeRevenue * ((D '1') + $g)
    if ($NoFade) { $j = 6 } else { $j = 9 }
    $terminalDa = $terminalRevenue * $cfg.DaRatio[$j]
    $terminalCapex = $terminalRevenue * $cfg.CapexRatio[$j]
    $terminalSbc = $terminalRevenue * $cfg.RecurringSbcRatio
    $terminalGrossInventory = $terminalOwnedRevenue * $cfg.InventoryRatio[$j]
    $terminalRestricted = $terminalGrossInventory * $restrictedCashPct
    $terminalWarehouse = $terminalGrossInventory * $warehouseFundedPct
    $terminalNetInventory = $terminalGrossInventory + $terminalRestricted - $terminalWarehouse
    $terminalNwc = $terminalRevenue * $cfg.NwcRatio[$j]
    $terminalWcInvestment = $terminalNwc - $last.NonInventoryNWC
    $terminalInventoryReinvestment = $terminalNetInventory - $last.NetInventoryCapital
    $terminalFixedPreCompetitive = $last.FixedOperatingAssets + $terminalCapex - $terminalDa
    $baseTerminalNetInvestment = $terminalCapex - $terminalDa + $terminalWcInvestment + $terminalInventoryReinvestment

    if (-not $NoFade -and $cfg.Id -ne 'O4') {
        $targetNopat = $cfg.TerminalRoic * $last.InvestedCapital
        $terminalEbit = $targetNopat / ((D '1') - $taxRate)
        $terminalCashOperatingIncome = $terminalEbit + $terminalSbc + $terminalDa
        $terminalCashOperatingMargin = $terminalCashOperatingIncome / $terminalRevenue
        $requiredTerminalNetInvestment = $g * $last.InvestedCapital
        $competitiveCapacityReinvestment = $requiredTerminalNetInvestment - $baseTerminalNetInvestment
        if ($competitiveCapacityReinvestment -lt 0) {
            $competitiveCapacityReinvestment = D '0'
            $requiredTerminalNetInvestment = $baseTerminalNetInvestment
        }
        $terminalNopat = $targetNopat
    } else {
        $terminalCashOperatingMargin = $cfg.CashOperatingMargin[$j]
        $terminalCashOperatingIncome = $terminalRevenue * $terminalCashOperatingMargin
        $terminalEbit = $terminalCashOperatingIncome - $terminalSbc - $terminalDa
        $terminalNopat = $terminalEbit * ((D '1') - $taxRate)
        $competitiveCapacityReinvestment = D '0'
        $requiredTerminalNetInvestment = $baseTerminalNetInvestment
    }
    $terminalParentRate = Get-ParentRate $cfg 11
    $terminalParentInterest = $last.ParentDebt * $terminalParentRate
    $terminalPretax = $terminalEbit - $terminalParentInterest
    if ($terminalPretax -gt 0) { $terminalTax = $terminalPretax * $taxRate } else { $terminalTax = D '0' }
    $terminalNetIncome = $terminalPretax - $terminalTax
    $terminalOtherReinvestment = $terminalInventoryReinvestment + $competitiveCapacityReinvestment
    $terminalNetBorrowing = $L * $requiredTerminalNetInvestment
    $terminalOwnerCashPre = $terminalNetIncome + $terminalDa - $terminalCapex - $terminalWcInvestment - $terminalOtherReinvestment
    $terminalOwnerCash = $terminalOwnerCashPre + $terminalNetBorrowing
    if ($terminalNopat -ne 0) { $terminalReinvestmentRate = $requiredTerminalNetInvestment / $terminalNopat } else { $terminalReinvestmentRate = D '0' }
    if ($terminalReinvestmentRate -ne 0) { $impliedRonic = $g / $terminalReinvestmentRate } else { $impliedRonic = D '0' }
    if ($last.InvestedCapital -ne 0) { $balanceSheetRonic = $terminalNopat / $last.InvestedCapital } else { $balanceSheetRonic = D '0' }

    $terminal = [pscustomobject]@{
        Revenue=$terminalRevenue; Growth=$g; GrossMargin=$cfg.GrossMargin[$j]
        CashOperatingMargin=$terminalCashOperatingMargin; CashOperatingIncome=$terminalCashOperatingIncome
        SBC=$terminalSbc; DA=$terminalDa; EBIT=$terminalEbit; ParentInterest=$terminalParentInterest
        Pretax=$terminalPretax; Tax=$terminalTax; NetIncome=$terminalNetIncome
        Capex=$terminalCapex; WorkingCapitalInvestment=$terminalWcInvestment
        InventoryReinvestment=$terminalInventoryReinvestment
        CompetitiveCapacityReinvestment=$competitiveCapacityReinvestment
        OtherReinvestment=$terminalOtherReinvestment; NetInvestment=$requiredTerminalNetInvestment
        NetBorrowing=$terminalNetBorrowing; OwnerCashPreFinancing=$terminalOwnerCashPre; OwnerCash=$terminalOwnerCash
        NOPAT=$terminalNopat; ReinvestmentRate=$terminalReinvestmentRate
        ImpliedRONIC=$impliedRonic; BalanceSheetRONIC=$balanceSheetRonic
        GrossInventory=$terminalGrossInventory; WarehouseFunding=$terminalWarehouse
        NonInventoryNWC=$terminalNwc; FixedOperatingAssets=$terminalFixedPreCompetitive+$competitiveCapacityReinvestment
        InvestedCapital=$last.InvestedCapital+$requiredTerminalNetInvestment
    }
    return [pscustomobject]@{ Config=$cfg; Rows=$rows; Terminal=$terminal; NoFade=$NoFade }
}

function Get-Valuation {
    param($model, [decimal]$Rate, [bool]$ZeroBorrowing = $false)
    $factor = D '1'
    $pvInterim = D '0'
    foreach ($row in $model.Rows) {
        $factor = $factor * ((D '1') + $Rate)
        if ($ZeroBorrowing) { $flow = $row.OwnerCashPreFinancing } else { $flow = $row.OwnerCash }
        $pvInterim = $pvInterim + ($flow / $factor)
    }
    if ($ZeroBorrowing) { $terminalFlow = $model.Terminal.OwnerCashPreFinancing } else { $terminalFlow = $model.Terminal.OwnerCash }
    $terminalValueAt10 = $terminalFlow / ($Rate - $model.Terminal.Growth)
    $pvTerminal = $terminalValueAt10 / $factor
    $unflooredEquity = $excessAssets + $pvInterim + $pvTerminal
    if ($unflooredEquity -lt 0) { $equity = D '0' } else { $equity = $unflooredEquity }
    return [pscustomobject]@{
        PVInterim=$pvInterim; TerminalValueAt10=$terminalValueAt10; PVTerminal=$pvTerminal
        ExcessAssets=$excessAssets; UnflooredEquity=$unflooredEquity; Equity=$equity
        UnflooredPerShare=$unflooredEquity/$shares; PerShare=$equity/$shares
    }
}

$models = @{}
foreach ($cfg in $outcomes) {
    $main = Build-Outcome $cfg $false
    $noFade = Build-Outcome $cfg $true
    $models[$cfg.Id] = [pscustomobject]@{
        Main=$main; NoFade=$noFade
        Value=(Get-Valuation $main $r $false)
        ValueNoBorrow=(Get-Valuation $main $r $true)
        ValueLowRate=(Get-Valuation $main ($r-(D '0.01')) $false)
        ValueHighRate=(Get-Valuation $main ($r+(D '0.01')) $false)
        ValueNoFade=(Get-Valuation $noFade $r $false)
    }
}

# O5 representative restructuring mechanism: event at P3, no common recovery.
$o5P1Revenue = D '4500'
$o5P1CashOperatingMargin = D '-0.05'
$o5P1Capex = $o5P1Revenue * (D '0.005')
$o5P1Da = $o5P1Revenue * (D '0.007')
$o5P1Tax = D '0'
$o5ImpliedCy2027 = ($o5P1Revenue-$guidedRemainingQ4Revenue)/$cy2027Fraction
$o5Funding = @((D '-450'),(D '-300'),(D '-100'))
$o5Factor = D '1'; $o5PvFunding = D '0'
foreach ($flow in $o5Funding) { $o5Factor *= ((D '1')+$r); $o5PvFunding += $flow/$o5Factor }
$o5Recovery = D '0'
$o5Unfloored = $excessAssets + $o5PvFunding + $o5Recovery
$o5Equity = if ($o5Unfloored -gt 0) { $o5Unfloored } else { D '0' }
$o5PerShare = $o5Equity / $shares

$probabilitySum = ($outcomes | ForEach-Object { $_.Probability } | Measure-Object -Sum).Sum + (D '0.12')
if ([math]::Abs([double]($probabilitySum-(D '1'))) -gt 1e-9) { throw 'Probabilities do not sum to one.' }

# Rechecks and concise machine-readable output used in the report.
"DECIMAL_TEST=$known"
"VALUATION_DATE=$($valuationDate.ToString('yyyy-MM-dd'))"
"R=$r TREASURY=$treasury10y ERP=$impliedErp"
"SHARES=$shares EXCESS_ASSETS=$excessAssets"
"START_NET_INV_CAP=$netInventoryCapital0 START_IC=$investedCapital0 START_EQUITY=$operatingEquity0 L=$L"
"WAREHOUSE_FUNDED_PCT=$warehouseFundedPct RESTRICTED_PCT=$restrictedCashPct OWNER_INVENTORY_PCT=$ownerInventoryPct WEIGHTED_RATE=$warehouseRate"
"P1_GUIDED_Q4_REVENUE_FLOOR=$q4RevenueFloor REMAINING_Q4=$guidedRemainingQ4Revenue CY2027_FRACTION=$cy2027Fraction"
"PROBABILITY_SUM=$probabilitySum"

foreach ($cfg in $outcomes) {
    $bundle = $models[$cfg.Id]
    $m = $bundle.Main
    "OUTCOME=$($cfg.Id)|$($cfg.Name)|P=$($cfg.Probability)"
    "PERIOD|END|OWNED_HOMES|ASSET_TX|ASSET_SHARE|OWNED_REV|FEE_REV|REV|GROSS_M|CASH_OP_M|SBC|DA|EBIT|PARENT_INT|TAX|NI|CAPEX|WC_INV|OTHER_REINV|NET_BORROW|OCF_PRE|OCF|OCF_M|INVENTORY|WAREHOUSE|IC|PARENT_DEBT|EQUITY|BAL_CHECK"
    foreach ($x in $m.Rows) {
        "$($x.Period)|$($x.EndDate)|$(M $x.OwnedHomes)|$(M $x.AssetLightTx)|$(Pct $x.AssetLightShare)|$(M $x.OwnedRevenue)|$(M $x.FeeRevenue)|$(M $x.Revenue)|$(Pct $x.GrossMargin)|$(Pct $x.CashOperatingMargin)|$(M $x.SBC)|$(M $x.DA)|$(M $x.EBIT)|$(M $x.ParentInterest)|$(M $x.Tax)|$(M $x.NetIncome)|$(M $x.Capex)|$(M $x.WorkingCapitalInvestment)|$(M $x.OtherReinvestment)|$(M $x.NetBorrowing)|$(M $x.OwnerCashPreFinancing)|$(M $x.OwnerCash)|$(Pct $x.OwnerCashMargin)|$(M $x.GrossInventory)|$(M $x.WarehouseFunding)|$(M $x.InvestedCapital)|$(M $x.ParentDebt)|$(M $x.OperatingEquity)|$($x.BalanceCheck)"
    }
    $t=$m.Terminal
    "TERMINAL|REV=$(M $t.Revenue)|G=$(Pct $t.Growth)|CASH_OP_M=$(Pct $t.CashOperatingMargin)|NI=$(M $t.NetIncome)|DA=$(M $t.DA)|CAPEX=$(M $t.Capex)|WC_INV=$(M $t.WorkingCapitalInvestment)|INV_REINV=$(M $t.InventoryReinvestment)|COMP_REINV=$(M $t.CompetitiveCapacityReinvestment)|NET_INV=$(M $t.NetInvestment)|NET_BORROW=$(M $t.NetBorrowing)|OCF=$(M $t.OwnerCash)|REINV_RATE=$(Pct $t.ReinvestmentRate)|RONIC=$(Pct $t.ImpliedRONIC)|BS_RONIC=$(Pct $t.BalanceSheetRONIC)"
    "VALUE|PV_INTERIM=$(M $bundle.Value.PVInterim)|TV10=$(M $bundle.Value.TerminalValueAt10)|PV_TV=$(M $bundle.Value.PVTerminal)|UNFLOORED=$(M $bundle.Value.UnflooredEquity)|PS=$('{0:N3}' -f $bundle.Value.PerShare)|ZERO_BORROW_PS=$('{0:N3}' -f $bundle.ValueNoBorrow.PerShare)|R_MINUS_100_PS=$('{0:N3}' -f $bundle.ValueLowRate.PerShare)|R_PLUS_100_PS=$('{0:N3}' -f $bundle.ValueHighRate.PerShare)|NO_FADE_PS=$('{0:N3}' -f $bundle.ValueNoFade.PerShare)"
    $p1=$m.Rows[0]
    $impliedCy2027 = ($p1.Revenue-$guidedRemainingQ4Revenue)/$cy2027Fraction
    "P1_COMPONENT|REMAINING_GUIDED_Q4=$(M $guidedRemainingQ4Revenue)|IMPLIED_CY2027=$(M $impliedCy2027)|TOTAL=$(M $p1.Revenue)"
    $aggPre = ($m.Rows[7..9] | Measure-Object OwnerCashPreFinancing -Sum).Sum
    $aggPolicy = ($m.Rows[7..9] | Measure-Object OwnerCash -Sum).Sum
    "PARTITION|P10_ASSET_SHARE=$(Pct $m.Rows[9].AssetLightShare)|P10_OWNED_SHARE=$(Pct $m.Rows[9].OwnedRiskShare)|P10_TX=$(M $m.Rows[9].TotalTransactions)|P1_TX=$(M $m.Rows[0].TotalTransactions)|P8_10_PRE=$(M $aggPre)|P8_10_POLICY=$(M $aggPolicy)|P10_OCF=$(M $m.Rows[9].OwnerCash)|P10_FEE_CONTR=$(M $m.Rows[9].FeeContribution)"
}

"OUTCOME=O5|Formal Restructuring|P=0.12"
"O5_P1|REV=$o5P1Revenue|CASH_OP_M=$o5P1CashOperatingMargin|CAPEX=$o5P1Capex|DA=$o5P1Da|TAX=$o5P1Tax|IMPLIED_CY2027=$o5ImpliedCy2027"
"O5_FUNDING=P1:$($o5Funding[0])|P2:$($o5Funding[1])|P3:$($o5Funding[2])|RECOVERY=$o5Recovery|PV_FUNDING=$o5PvFunding|UNFLOORED=$o5Unfloored|PS=$o5PerShare"

$weighted = D '0'
foreach ($cfg in $outcomes) { $weighted += $cfg.Probability * $models[$cfg.Id].Value.PerShare }
$weighted += (D '0.12') * $o5PerShare
"WEIGHTED_PER_SHARE=$weighted"
