[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Independent refute-stage reconstruction. All monetary values are USD millions.
# The scenario driver arrays below are copied from the assumptions printed in the
# model-stage document; no modeled cash-flow or valuation output is imported.

function D([string]$Value) {
    return [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture)
}

function A([string[]]$Values) {
    return @($Values | ForEach-Object { D $_ })
}

function MinD([decimal]$A, [decimal]$B) {
    if ($A -lt $B) { return $A }
    return $B
}

function MaxD([decimal]$A, [decimal]$B) {
    if ($A -gt $B) { return $A }
    return $B
}

function DiscountFactor([decimal]$Rate, [int]$Period) {
    [decimal]$Factor = 1
    1..$Period | ForEach-Object { $Factor *= (1 + $Rate) }
    return $Factor
}

[decimal]$Treasury10Y = D '0.0510'
[decimal]$Erp = D '0.0441'
[decimal]$R = $Treasury10Y + $Erp
[decimal]$G = D '0.0200'
[decimal]$Shares = D '961.834753'
[decimal]$ExcessAssets = D '358'
[decimal]$OpeningInventory = D '2568'
[decimal]$OpeningWarehouse = D '2364'
[decimal]$OpeningNetInventory = $OpeningInventory - $OpeningWarehouse
[decimal]$OpeningOtherNwc = D '-42'
[decimal]$OpeningProductiveAssets = D '170'
[decimal]$MinimumCash = D '600'
[decimal]$OpeningDebt = D '698'
[decimal]$OpeningInvestedCapital = $MinimumCash + $OpeningNetInventory + $OpeningOtherNwc + $OpeningProductiveAssets
[decimal]$L = $OpeningDebt / $OpeningInvestedCapital
[decimal]$CashTaxRate = D '0.042'
[decimal]$NormalizedTaxRate = D '0.25'
[decimal]$OpeningNol = D '3000'
[decimal]$CurrentCorporateRate = ((D '59') * (D '0.0948') + (D '639') * (D '0.0045')) / (D '698')

# Q3 interest income was $7. Q2 and Q3 cash plus restricted cash were $962
# and $1,008, so the quarter-average earning balance was $985. The operating
# balance kept in invested capital is $600 minimum cash + $98 restricted cash.
[decimal]$Q3InterestIncome = D '7'
[decimal]$Q2CashAndRestricted = D '962'
[decimal]$Q3CashAndRestricted = D '1008'
[decimal]$OperatingCashAndRestricted = D '698'
[decimal]$ObservedCashYield = ($Q3InterestIncome * (D '4')) / (($Q2CashAndRestricted + $Q3CashAndRestricted) / (D '2'))
[decimal]$OperatingInterestIncome = $ObservedCashYield * $OperatingCashAndRestricted

# Period 4 is 11/13/2029 through 11/12/2030. The 2030-A and 2030-B notes
# mature on 5/15/2030 and 8/15/2030. Inclusive day counts allocate the legacy
# rate until maturity and the outcome refinancing rate thereafter.
$P4Start = [datetime]'2029-11-13'
$P4End = [datetime]'2030-11-12'
[decimal]$P4Days = (($P4End - $P4Start).Days + 1)
[decimal]$DaysToA = (([datetime]'2030-05-15' - $P4Start).Days + 1)
[decimal]$DaysToB = (([datetime]'2030-08-15' - $P4Start).Days + 1)

function Period4Rate([decimal]$RefinanceRate) {
    [decimal]$WeightA = (D '59') / (D '698')
    [decimal]$WeightB = (D '639') / (D '698')
    [decimal]$RateA = (($DaysToA / $P4Days) * (D '0.0948')) + ((($P4Days - $DaysToA) / $P4Days) * $RefinanceRate)
    [decimal]$RateB = (($DaysToB / $P4Days) * (D '0.0045')) + ((($P4Days - $DaysToB) / $P4Days) * $RefinanceRate)
    return ($WeightA * $RateA) + ($WeightB * $RateB)
}

$ExistingSbc = A @('260','190','74','0','0','0','0','0','0','0')
$O3ExistingSbc = A @('200','120','30','0','0','0','0','0','0','0')

$Scenarios = @(
    [pscustomobject]@{
        ID='O1'; Name='Integrated platform'; Probability=(D '0.15'); RefinanceRate=(D '0.0951')
        HomeUnits=A @('13','13.2','12.8','12','11','10','9.2','8.5','7.8','7.2')
        HomePrice=A @('385','393','401','409','417','425','434','443','452','461')
        ServiceUnits=A @('30','45','65','90','120','150','180','210','240','270')
        ServicePrice=A @('6','6.1','6.25','6.4','6.55','6.7','6.85','7','7.15','7.3')
        HomeCm=A @('0.035','0.045','0.052','0.058','0.060','0.060','0.057','0.052','0.047','0.043')
        ServiceCm=A @('0.35','0.42','0.50','0.55','0.58','0.58','0.54','0.49','0.43','0.39')
        HomeExtra=A @('0.018','0.017','0.015','0.013','0.012','0.011','0.010','0.010','0.010','0.010')
        ServiceExtra=A @('0.15','0.13','0.11','0.10','0.10','0.10','0.12','0.16','0.20','0.195')
        Fixed=A @('170','175','180','185','195','200','210','225','240','250')
        Inventory=A @('2700','2500','2200','1800','1400','1100','900','750','650','600')
        WarehouseShare=A @('0.92','0.90','0.90','0.90','0.90','0.90','0.90','0.90','0.90','0.90')
        WarehouseRate=A @('0.055','0.055','0.054','0.053','0.052','0.051','0.050','0.050','0.050','0.050')
        SbcPct=A @('0.012','0.012','0.012','0.012','0.012','0.012','0.012','0.012','0.012','0.012')
        DA=A @('30','32','35','38','42','45','48','50','52','54')
        Capex=A @('25','30','35','42','48','52','55','58','60','62')
        ExistingSbc=$ExistingSbc
    },
    [pscustomobject]@{
        ID='O2'; Name='Profitable market-maker'; Probability=(D '0.20'); RefinanceRate=(D '0.0951')
        HomeUnits=A @('13.5','15','17','19','21','22.5','23.5','24','24.3','24.5')
        HomePrice=A @('380','388','396','404','412','420','429','438','447','456')
        ServiceUnits=A @('15','20','25','30','35','40','45','50','55','60')
        ServicePrice=A @('6','6.1','6.25','6.4','6.55','6.7','6.85','7','7.15','7.3')
        HomeCm=A @('0.040','0.055','0.065','0.070','0.070','0.068','0.066','0.064','0.062','0.060')
        ServiceCm=A @('0.30','0.32','0.34','0.36','0.38','0.40','0.40','0.40','0.40','0.40')
        HomeExtra=A @('0.012','0.008','0.006','0.005','0.004','0.004','0.004','0.004','0.004','0.004')
        ServiceExtra=A @('0.15','0.15','0.15','0.15','0.15','0.15','0.15','0.15','0.15','0.15')
        Fixed=A @('155','150','155','160','165','170','175','180','185','190')
        Inventory=A @('2900','3200','3400','3650','3900','4100','4300','4450','4550','4650')
        WarehouseShare=A @('0.92','0.92','0.92','0.92','0.92','0.92','0.92','0.92','0.92','0.92')
        WarehouseRate=A @('0.055','0.055','0.055','0.055','0.055','0.055','0.055','0.055','0.055','0.055')
        SbcPct=A @('0.010','0.010','0.010','0.010','0.010','0.010','0.010','0.010','0.010','0.010')
        DA=A @('30','32','36','40','45','50','55','60','65','70')
        Capex=A @('25','30','38','45','52','60','68','76','84','90')
        ExistingSbc=$ExistingSbc
    },
    [pscustomobject]@{
        ID='O3'; Name='Orderly pivot'; Probability=(D '0.22'); RefinanceRate=(D '0.11')
        HomeUnits=A @('6.8','3','1','0.25','0.1','0','0','0','0','0')
        HomePrice=A @('370','377','385','393','401','409','417','425','434','443')
        ServiceUnits=A @('16.6666666667','25','35','45','55','70','80','84','85','85')
        ServicePrice=A @('6','6.1','6.2','6.3','6.4','6.5','6.6','6.73','6.86','7')
        HomeCm=A @('0.025','0.020','0.020','0.020','0.020','0','0','0','0','0')
        ServiceCm=A @('0.25','0.30','0.35','0.40','0.43','0.45','0.44','0.43','0.42','0.41')
        HomeExtra=A @('0.018','0.018','0.018','0.018','0.018','0','0','0','0','0')
        ServiceExtra=A @('0.20','0.18','0.16','0.15','0.14','0.14','0.15','0.16','0.17','0.17')
        Fixed=A @('160','130','100','80','70','68','66','65','65','65')
        Inventory=A @('1800','800','250','80','30','10','0','0','0','0')
        WarehouseShare=A @('0.92','0.92','0.92','0.92','0.92','0.92','0.92','0.92','0.92','0.92')
        WarehouseRate=A @('0.055','0.055','0.055','0.055','0.055','0.055','0.055','0.055','0.055','0.055')
        SbcPct=A @('0.015','0.015','0.015','0.015','0.015','0.015','0.015','0.015','0.015','0.015')
        DA=A @('25','20','15','10','8','7','6','6','6','6')
        Capex=A @('10','8','6','5','5','5','5','6','6','6')
        ExistingSbc=$O3ExistingSbc
    },
    [pscustomobject]@{
        ID='O4'; Name='Inventory treadmill'; Probability=(D '0.35'); RefinanceRate=(D '0.13')
        HomeUnits=A @('11','11.5','12','12','11.5','11','10.8','10.7','10.7','10.7')
        HomePrice=A @('370','377','385','393','401','409','417','425','434','443')
        ServiceUnits=A @('8.3333333333','10','12','14','16','18','20','22','24','26')
        ServicePrice=A @('6','6.1','6.2','6.3','6.4','6.5','6.6','6.73','6.86','7.3')
        HomeCm=A @('0.020','0.015','0.020','0.025','0.025','0.028','0.030','0.030','0.030','0.030')
        ServiceCm=A @('0.20','0.22','0.24','0.26','0.28','0.30','0.30','0.30','0.30','0.30')
        HomeExtra=A @('0.020','0.020','0.019','0.018','0.017','0.016','0.015','0.015','0.015','0.015')
        ServiceExtra=A @('0.20','0.20','0.20','0.20','0.20','0.20','0.20','0.20','0.20','0.20')
        Fixed=A @('180','185','190','195','200','200','200','200','200','200')
        Inventory=A @('2900','3300','3600','3700','3600','3400','3200','3000','2900','2850')
        WarehouseShare=A @('0.90','0.88','0.86','0.85','0.85','0.85','0.85','0.85','0.85','0.85')
        WarehouseRate=A @('0.060','0.062','0.065','0.068','0.070','0.070','0.070','0.070','0.070','0.070')
        SbcPct=A @('0.015','0.015','0.015','0.015','0.015','0.015','0.015','0.015','0.015','0.015')
        DA=A @('30','32','34','36','38','40','42','43','44','45')
        Capex=A @('20','25','30','34','36','38','40','42','44','45')
        ExistingSbc=$ExistingSbc
    }
)

function ValueScenario {
    param(
        [Parameter(Mandatory)]$Scenario,
        [bool]$IncludeOperatingInterest,
        [bool]$CorrectMaturityTiming,
        [bool]$ZeroCashTax = $false
    )

    [decimal]$OpeningWarehouseLocal = $OpeningWarehouse
    [decimal]$OpeningNetInventoryLocal = $OpeningNetInventory
    [decimal]$OpeningOtherNwcLocal = $OpeningOtherNwc
    [decimal]$ProductiveAssets = $OpeningProductiveAssets
    [decimal]$Debt = $OpeningDebt
    [decimal]$LegacyA = D '59'
    [decimal]$LegacyB = D '639'
    [decimal]$NewDebt = 0
    [decimal]$Nol = $OpeningNol
    $Rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        [decimal]$HomeRevenue = $Scenario.HomeUnits[$i] * $Scenario.HomePrice[$i]
        [decimal]$ServiceRevenue = $Scenario.ServiceUnits[$i] * $Scenario.ServicePrice[$i]
        [decimal]$Revenue = $HomeRevenue + $ServiceRevenue
        [decimal]$Warehouse = $Scenario.Inventory[$i] * $Scenario.WarehouseShare[$i]
        [decimal]$WarehouseCost = (($OpeningWarehouseLocal + $Warehouse) / (D '2')) * $Scenario.WarehouseRate[$i]
        [decimal]$Contribution = ($HomeRevenue * $Scenario.HomeCm[$i]) + ($ServiceRevenue * $Scenario.ServiceCm[$i])
        [decimal]$OtherCashCosts = ($HomeRevenue * $Scenario.HomeExtra[$i]) + ($ServiceRevenue * $Scenario.ServiceExtra[$i]) + $Scenario.Fixed[$i]
        [decimal]$Sbc = $Scenario.ExistingSbc[$i] + ($Revenue * $Scenario.SbcPct[$i])
        [decimal]$Ebit = $Contribution - $WarehouseCost - $OtherCashCosts - $Sbc - $Scenario.DA[$i]

        [decimal]$CorporateInterest = 0
        if (-not $CorrectMaturityTiming) {
            [decimal]$CorporateRate = if ($i -le 3) { $CurrentCorporateRate } else { $Scenario.RefinanceRate }
            $CorporateInterest = $Debt * $CorporateRate
        } elseif ($i -le 2) {
            $CorporateInterest = ($LegacyA * (D '0.0948')) + ($LegacyB * (D '0.0045')) + ($NewDebt * $Scenario.RefinanceRate)
            [decimal]$CorporateRate = if ($Debt -ne 0) { $CorporateInterest / $Debt } else { 0 }
        } elseif ($i -eq 3) {
            [decimal]$RateA = (($DaysToA / $P4Days) * (D '0.0948')) + ((($P4Days - $DaysToA) / $P4Days) * $Scenario.RefinanceRate)
            [decimal]$RateB = (($DaysToB / $P4Days) * (D '0.0045')) + ((($P4Days - $DaysToB) / $P4Days) * $Scenario.RefinanceRate)
            $CorporateInterest = ($LegacyA * $RateA) + ($LegacyB * $RateB) + ($NewDebt * $Scenario.RefinanceRate)
            [decimal]$CorporateRate = if ($Debt -ne 0) { $CorporateInterest / $Debt } else { 0 }
        } else {
            [decimal]$CorporateRate = $Scenario.RefinanceRate
            $CorporateInterest = $Debt * $CorporateRate
        }
        [decimal]$OtherIncome = if ($IncludeOperatingInterest) { $OperatingInterestIncome } else { 0 }
        [decimal]$Ebt = $Ebit - $CorporateInterest + $OtherIncome
        [decimal]$Tax = 0
        if (($Ebt -gt 0) -and (-not $ZeroCashTax)) {
            if ($Nol -gt 0) {
                $Tax = $Ebt * $CashTaxRate
                [decimal]$NolUsed = MinD $Nol ($Ebt * (D '0.80'))
                $Nol -= $NolUsed
            } else {
                $Tax = $Ebt * $NormalizedTaxRate
            }
        }
        [decimal]$NetIncome = $Ebt - $Tax
        [decimal]$NetInventory = $Scenario.Inventory[$i] - $Warehouse
        [decimal]$OtherNwc = -($Revenue * (D '0.01'))
        [decimal]$WcInvestment = ($NetInventory + $OtherNwc) - ($OpeningNetInventoryLocal + $OpeningOtherNwcLocal)
        [decimal]$NetInvestment = $Scenario.Capex[$i] - $Scenario.DA[$i] + $WcInvestment
        [decimal]$NetBorrowing = $L * $NetInvestment
        [decimal]$OwnerCash = $NetIncome + $Scenario.DA[$i] - $Scenario.Capex[$i] - $WcInvestment + $NetBorrowing
        [decimal]$OpeningDebtBeforeBorrowing = $Debt
        $Debt += $NetBorrowing
        if ($CorrectMaturityTiming) {
            if ($NetBorrowing -ge 0) {
                $NewDebt += $NetBorrowing
            } elseif ($OpeningDebtBeforeBorrowing -gt 0) {
                # The aggregate L policy does not identify which security is
                # repaid. Pro-rata reduction preserves the opening debt mix.
                [decimal]$RemainingFactor = $Debt / $OpeningDebtBeforeBorrowing
                $LegacyA *= $RemainingFactor
                $LegacyB *= $RemainingFactor
                $NewDebt *= $RemainingFactor
            }
        }
        $ProductiveAssets = MaxD 0 ($ProductiveAssets + $Scenario.Capex[$i] - $Scenario.DA[$i])
        [decimal]$InvestedCapital = $MinimumCash + $NetInventory + $OtherNwc + $ProductiveAssets

        $Rows += [pscustomobject]@{
            Period=$i+1; Revenue=$Revenue; Contribution=$Contribution; WarehouseCost=$WarehouseCost
            OtherCashCosts=$OtherCashCosts; SBC=$Sbc; DA=$Scenario.DA[$i]; EBIT=$Ebit
            OtherIncome=$OtherIncome; CorporateRate=$CorporateRate; CorporateInterest=$CorporateInterest
            EBT=$Ebt; Tax=$Tax; NetIncome=$NetIncome; Capex=$Scenario.Capex[$i]
            WCInvestment=$WcInvestment; NetInvestment=$NetInvestment; NetBorrowing=$NetBorrowing
            OwnerCash=$OwnerCash; Inventory=$Scenario.Inventory[$i]; Warehouse=$Warehouse
            CorporateDebt=$Debt; InvestedCapital=$InvestedCapital; Nol=$Nol
        }
        $OpeningWarehouseLocal = $Warehouse
        $OpeningNetInventoryLocal = $NetInventory
        $OpeningOtherNwcLocal = $OtherNwc
    }

    $Last = $Rows[-1]
    [decimal]$TerminalRevenue = $Last.Revenue * (1 + $G)
    [decimal]$TerminalEbit = $TerminalRevenue * ($Last.EBIT / $Last.Revenue)
    [decimal]$TerminalInvestment = $Last.InvestedCapital * $G
    [decimal]$TerminalDa = $Last.DA * (1 + $G)
    [decimal]$TerminalCapex = $TerminalDa + ($TerminalInvestment * (D '0.60'))
    [decimal]$TerminalWc = $TerminalInvestment * (D '0.40')
    [decimal]$TerminalBorrowing = $L * $TerminalInvestment
    [decimal]$TerminalOtherIncome = if ($IncludeOperatingInterest) { $OperatingInterestIncome * (1 + $G) } else { 0 }
    [decimal]$TerminalEbt = $TerminalEbit - ($Last.CorporateDebt * $Scenario.RefinanceRate) + $TerminalOtherIncome
    [decimal]$TerminalTax = 0
    if (($TerminalEbt -gt 0) -and (-not $ZeroCashTax)) {
        $TerminalTax = if ($Last.Nol -gt 0) { $TerminalEbt * $CashTaxRate } else { $TerminalEbt * $NormalizedTaxRate }
    }
    [decimal]$TerminalNi = $TerminalEbt - $TerminalTax
    [decimal]$TerminalOwnerCash = $TerminalNi + $TerminalDa - $TerminalCapex - $TerminalWc + $TerminalBorrowing

    [decimal]$PvExplicit = 0
    foreach ($Row in $Rows) {
        $PvExplicit += $Row.OwnerCash / (DiscountFactor $R $Row.Period)
    }
    [decimal]$TerminalValue = $TerminalOwnerCash / ($R - $G)
    [decimal]$PvTerminal = $TerminalValue / (DiscountFactor $R 10)
    [decimal]$UnflooredEquity = $PvExplicit + $PvTerminal + $ExcessAssets
    [decimal]$FlooredEquity = MaxD 0 $UnflooredEquity

    return [pscustomobject]@{
        ID=$Scenario.ID; Rows=$Rows; TerminalOwnerCash=$TerminalOwnerCash
        PvExplicit=$PvExplicit; PvTerminal=$PvTerminal; UnflooredEquity=$UnflooredEquity
        FlooredEquity=$FlooredEquity; UnflooredPerShare=$UnflooredEquity/$Shares
        PerShare=$FlooredEquity/$Shares; P4Rate=$Rows[3].CorporateRate
        TerminalNopat=$TerminalEbit*(1-$NormalizedTaxRate)
        TerminalInvestedCapital=$Last.InvestedCapital
        TerminalRoic=($TerminalEbit*(1-$NormalizedTaxRate))/$Last.InvestedCapital
    }
}

function ValuePreFade {
    param(
        [Parameter(Mandatory)]$Scenario,
        [Parameter(Mandatory)]$FirstSixResult,
        [bool]$IncludeOperatingInterest
    )

    $Rows = @($FirstSixResult.Rows[0..5] | ForEach-Object { $_ })
    $P6 = $Rows[-1]
    [decimal]$HomeCm = $Scenario.HomeCm[5]
    [decimal]$ServiceCm = $Scenario.ServiceCm[5]
    [decimal]$HomeExtra = $Scenario.HomeExtra[5]
    [decimal]$ServiceExtra = $Scenario.ServiceExtra[5]
    [decimal]$FixedPct = $Scenario.Fixed[5] / $P6.Revenue
    [decimal]$SbcPct = $P6.SBC / $P6.Revenue
    [decimal]$DaPct = $P6.DA / $P6.Revenue
    [decimal]$CapexPct = $P6.Capex / $P6.Revenue
    [decimal]$InventoryPct = $Scenario.Inventory[5] / $P6.Revenue
    [decimal]$WarehouseShare = $Scenario.WarehouseShare[5]
    [decimal]$WarehouseRate = $Scenario.WarehouseRate[5]
    [decimal]$OpeningWarehouseLocal = $P6.Warehouse
    [decimal]$OpeningNetInventoryLocal = $Scenario.Inventory[5] - $P6.Warehouse
    [decimal]$OpeningOtherNwcLocal = -($P6.Revenue * (D '0.01'))
    [decimal]$ProductiveAssets = $P6.InvestedCapital - $MinimumCash - $OpeningNetInventoryLocal - $OpeningOtherNwcLocal
    [decimal]$Debt = $P6.CorporateDebt
    [decimal]$Nol = $P6.Nol

    for ($i = 6; $i -lt 10; $i++) {
        [decimal]$HomeRevenue = $Scenario.HomeUnits[$i] * $Scenario.HomePrice[$i]
        [decimal]$ServiceRevenue = $Scenario.ServiceUnits[$i] * $Scenario.ServicePrice[$i]
        [decimal]$Revenue = $HomeRevenue + $ServiceRevenue
        [decimal]$Inventory = $Revenue * $InventoryPct
        [decimal]$Warehouse = $Inventory * $WarehouseShare
        [decimal]$WarehouseCost = (($OpeningWarehouseLocal + $Warehouse) / (D '2')) * $WarehouseRate
        [decimal]$Contribution = ($HomeRevenue * $HomeCm) + ($ServiceRevenue * $ServiceCm)
        [decimal]$OtherCashCosts = ($HomeRevenue * $HomeExtra) + ($ServiceRevenue * $ServiceExtra) + ($Revenue * $FixedPct)
        [decimal]$Sbc = $Revenue * $SbcPct
        [decimal]$Da = $Revenue * $DaPct
        [decimal]$Capex = $Revenue * $CapexPct
        [decimal]$Ebit = $Contribution - $WarehouseCost - $OtherCashCosts - $Sbc - $Da
        [decimal]$OtherIncome = if ($IncludeOperatingInterest) { $OperatingInterestIncome } else { 0 }
        [decimal]$CorporateInterest = $Debt * $Scenario.RefinanceRate
        [decimal]$Ebt = $Ebit - $CorporateInterest + $OtherIncome
        [decimal]$Tax = 0
        if ($Ebt -gt 0) {
            $Tax = if ($Nol -gt 0) { $Ebt * $CashTaxRate } else { $Ebt * $NormalizedTaxRate }
            if ($Nol -gt 0) { $Nol -= (MinD $Nol ($Ebt * (D '0.80'))) }
        }
        [decimal]$NetIncome = $Ebt - $Tax
        [decimal]$NetInventory = $Inventory - $Warehouse
        [decimal]$OtherNwc = -($Revenue * (D '0.01'))
        [decimal]$WcInvestment = ($NetInventory + $OtherNwc) - ($OpeningNetInventoryLocal + $OpeningOtherNwcLocal)
        [decimal]$NetInvestment = $Capex - $Da + $WcInvestment
        [decimal]$NetBorrowing = $L * $NetInvestment
        [decimal]$OwnerCash = $NetIncome + $Da - $Capex - $WcInvestment + $NetBorrowing
        $Debt += $NetBorrowing
        $ProductiveAssets = MaxD 0 ($ProductiveAssets + $Capex - $Da)
        [decimal]$InvestedCapital = $MinimumCash + $NetInventory + $OtherNwc + $ProductiveAssets
        $Rows += [pscustomobject]@{
            Period=$i+1; Revenue=$Revenue; EBIT=$Ebit; OtherIncome=$OtherIncome; CorporateInterest=$CorporateInterest
            EBT=$Ebt; Tax=$Tax; NetIncome=$NetIncome; DA=$Da; Capex=$Capex; WCInvestment=$WcInvestment
            NetInvestment=$NetInvestment; NetBorrowing=$NetBorrowing; OwnerCash=$OwnerCash
            Warehouse=$Warehouse; CorporateDebt=$Debt; InvestedCapital=$InvestedCapital; Nol=$Nol
        }
        $OpeningWarehouseLocal = $Warehouse
        $OpeningNetInventoryLocal = $NetInventory
        $OpeningOtherNwcLocal = $OtherNwc
    }

    $Last = $Rows[-1]
    [decimal]$TerminalRevenue = $Last.Revenue * (1 + $G)
    [decimal]$TerminalEbit = $TerminalRevenue * ($Last.EBIT / $Last.Revenue)
    [decimal]$TerminalOtherIncome = if ($IncludeOperatingInterest) { $OperatingInterestIncome * (1 + $G) } else { 0 }
    [decimal]$TerminalEbt = $TerminalEbit - ($Last.CorporateDebt * $Scenario.RefinanceRate) + $TerminalOtherIncome
    [decimal]$TerminalTax = if ($TerminalEbt -gt 0) { if ($Last.Nol -gt 0) { $TerminalEbt*$CashTaxRate } else { $TerminalEbt*$NormalizedTaxRate } } else { 0 }
    [decimal]$TerminalNi = $TerminalEbt - $TerminalTax
    [decimal]$TerminalInvestment = $Last.InvestedCapital * $G
    [decimal]$TerminalBorrowing = $L * $TerminalInvestment
    [decimal]$TerminalOwnerCash = $TerminalNi - $TerminalInvestment + $TerminalBorrowing
    [decimal]$PvExplicit = 0
    foreach ($Row in $Rows) { $PvExplicit += $Row.OwnerCash / (DiscountFactor $R $Row.Period) }
    [decimal]$PvTerminal = ($TerminalOwnerCash / ($R-$G)) / (DiscountFactor $R 10)
    [decimal]$Equity = MaxD 0 ($PvExplicit + $PvTerminal + $ExcessAssets)
    return $Equity / $Shares
}

# Recompute the research baseline and complete the policy owner-cash bridge.
$Baseline = [ordered]@{
    Revenue=@((D '4371'),(D '2625'),(D '3635'))
    NetIncome=@((D '-1300'),(D '-553'),(D '-204'))
    DA=@((D '44'),(D '24'),(D '33'))
    Capex=@((D '12'),(D '13'),(D '9'))
    WorkingCapitalInvestment=@((D '-1156'),(D '1696'),(D '-1046'))
}

"Decimal test: 1.1 x 1.1 = $((D '1.1') * (D '1.1'))"
"r=$R L=$L operating_interest=$OperatingInterestIncome observed_cash_yield=$ObservedCashYield"
"P4 days=$P4Days days_to_A=$DaysToA days_to_B=$DaysToB"
foreach ($Line in $Baseline.Keys) {
    [decimal]$Ttm = $Baseline[$Line][0] + $Baseline[$Line][1] - $Baseline[$Line][2]
    "TTM $Line = $($Baseline[$Line][0]) + $($Baseline[$Line][1]) - $($Baseline[$Line][2]) = $Ttm"
}
[decimal]$TtmOtherReinvestment = (D '6') + ((D '5') + (D '10')) - (D '6')
[decimal]$Fy25NetBorrowing = (D '75') + (D '684') - (D '1176') - (D '1489')
[decimal]$Ytd26NetBorrowing = (D '650') + (D '1766') - (D '135') - (D '526')
[decimal]$Ytd25NetBorrowing = (D '75') + (D '684') - (D '1268')
[decimal]$TtmNetBorrowing = $Fy25NetBorrowing + $Ytd26NetBorrowing - $Ytd25NetBorrowing
[decimal]$TtmOwnerCash = (D '-1649') + (D '35') - (D '16') - (D '1586') - $TtmOtherReinvestment + $TtmNetBorrowing
"TTM other reinvestment=$TtmOtherReinvestment; net borrowing=$Fy25NetBorrowing + $Ytd26NetBorrowing - ($Ytd25NetBorrowing) = $TtmNetBorrowing; owner cash=$TtmOwnerCash"

$Results = @()
foreach ($Scenario in $Scenarios) {
    $Base = ValueScenario -Scenario $Scenario -IncludeOperatingInterest:$false -CorrectMaturityTiming:$false
    $IncomeOnly = ValueScenario -Scenario $Scenario -IncludeOperatingInterest:$true -CorrectMaturityTiming:$false
    $MaturityOnly = ValueScenario -Scenario $Scenario -IncludeOperatingInterest:$false -CorrectMaturityTiming:$true
    $Corrected = ValueScenario -Scenario $Scenario -IncludeOperatingInterest:$true -CorrectMaturityTiming:$true
    $ZeroTaxBound = ValueScenario -Scenario $Scenario -IncludeOperatingInterest:$true -CorrectMaturityTiming:$true -ZeroCashTax:$true
    [decimal]$PreFadeBase = ValuePreFade -Scenario $Scenario -FirstSixResult $Base -IncludeOperatingInterest:$false
    [decimal]$PreFadeCorrected = ValuePreFade -Scenario $Scenario -FirstSixResult $Corrected -IncludeOperatingInterest:$true
    $Results += [pscustomobject]@{
        ID=$Scenario.ID; Probability=$Scenario.Probability; Base=$Base; IncomeOnly=$IncomeOnly
        MaturityOnly=$MaturityOnly; Corrected=$Corrected; ZeroTaxBound=$ZeroTaxBound
        PreFadeBase=$PreFadeBase; PreFadeCorrected=$PreFadeCorrected
    }
    "{0} base={1:N9} base_unfloored={2:N9} income_only={3:N9} income_unfloored={4:N9} maturity_only={5:N9} maturity_unfloored={6:N9} corrected={7:N9} corrected_unfloored={8:N9} income_effect={9:N9} maturity_effect_after_income={10:N9} zero_tax_bound={11:N9} tax_effect_bound={12:N9} p4_base_rate={13:P6} p4_corrected_rate={14:P6} prefade_base={15:N9} prefade_corrected={16:N9} terminal_roic={17:P6}" -f `
        $Scenario.ID,$Base.PerShare,$Base.UnflooredPerShare,$IncomeOnly.PerShare,$IncomeOnly.UnflooredPerShare,$MaturityOnly.PerShare,$MaturityOnly.UnflooredPerShare,$Corrected.PerShare,$Corrected.UnflooredPerShare,($IncomeOnly.UnflooredPerShare-$Base.UnflooredPerShare),($Corrected.UnflooredPerShare-$IncomeOnly.UnflooredPerShare),$ZeroTaxBound.PerShare,($ZeroTaxBound.UnflooredPerShare-$Corrected.UnflooredPerShare),$Base.P4Rate,$Corrected.P4Rate,$PreFadeBase,$PreFadeCorrected,$Corrected.TerminalRoic
    "{0} corrected_pv_explicit={1:N6} corrected_pv_terminal={2:N6} excess_assets={3:N6} corrected_equity={4:N6} terminal_owner_cash={5:N6}" -f `
        $Scenario.ID,$Corrected.PvExplicit,$Corrected.PvTerminal,$ExcessAssets,$Corrected.UnflooredEquity,$Corrected.TerminalOwnerCash
}

[decimal]$O5PerShare = ((D '22.25') / (1 + $R)) / $Shares
[decimal]$O5ZeroWindDownCostPerShare = ((D '272.25') / (1 + $R)) / $Shares
[decimal]$O5WindDownUpside = $O5ZeroWindDownCostPerShare - $O5PerShare
[decimal]$O5WindDownDownside = -$O5PerShare
[decimal]$WeightedBase = (D '0.08') * $O5PerShare
[decimal]$WeightedIncomeOnly = (D '0.08') * $O5PerShare
[decimal]$WeightedCorrected = (D '0.08') * $O5PerShare
[decimal]$WeightedZeroTaxBound = (D '0.08') * $O5PerShare
foreach ($Result in $Results) {
    $WeightedBase += $Result.Probability * $Result.Base.PerShare
    $WeightedIncomeOnly += $Result.Probability * $Result.IncomeOnly.PerShare
    $WeightedCorrected += $Result.Probability * $Result.Corrected.PerShare
    $WeightedZeroTaxBound += $Result.Probability * $Result.ZeroTaxBound.PerShare
}
"O5=$O5PerShare zero_winddown_cost=$O5ZeroWindDownCostPerShare winddown_effect_range=[$O5WindDownDownside,$O5WindDownUpside] weighted_winddown_range=[$((D '0.08')*$O5WindDownDownside),$((D '0.08')*$O5WindDownUpside)]"
"weighted_base=$WeightedBase weighted_income_only=$WeightedIncomeOnly income_weighted_effect=$($WeightedIncomeOnly-$WeightedBase) debt_weighted_effect=$($WeightedCorrected-$WeightedIncomeOnly) weighted_corrected=$WeightedCorrected weighted_zero_tax_bound=$WeightedZeroTaxBound tax_weighted_effect_bound=$($WeightedZeroTaxBound-$WeightedCorrected)"

# Balance-sheet and add-up tests.
foreach ($Result in $Results) {
    foreach ($Row in $Result.Corrected.Rows) {
        [decimal]$DebtExpected = $L * $Row.InvestedCapital
        if ([math]::Abs([double]($Row.CorporateDebt - $DebtExpected)) -gt 0.000001) {
            throw "$($Result.ID) period $($Row.Period) debt/invested-capital reconciliation failed"
        }
    }
}
[decimal]$ProbabilitySum = ($Scenarios | ForEach-Object { $_.Probability } | Measure-Object -Sum).Sum + (D '0.08')
if ($ProbabilitySum -ne 1) { throw "Probability sum is $ProbabilitySum" }
"Checks: probability_sum=$ProbabilitySum; all corrected debt/invested-capital paths reconcile to L."
