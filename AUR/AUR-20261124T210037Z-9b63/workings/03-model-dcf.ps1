# Aurora Innovation, Inc. (AUR) outcome DCF
# Units: USD millions except per-share amounts, per-mile prices, and percentages.
# All financial arithmetic is [decimal]. Discount factors are built by repeated division.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# -----------------------------
# Inputs
# -----------------------------
[datetime]$ValuationDate = [datetime]'2026-11-24'
[decimal]$Treasury10Y = 0.0491d
[decimal]$EquityRiskPremium = 0.0441d
[decimal]$BaseDiscountRate = $Treasury10Y + $EquityRiskPremium
[decimal]$PerpetualGrowth = 0.035d
[decimal]$NormalizedTaxRate = 0.25d
[decimal]$NolOffsetLimit = 0.80d
[decimal]$OpeningFederalNol = 2688d
[decimal]$DilutedShares = 2211.447857d
[decimal]$DebtShare = 0d
[decimal]$MinimumOperatingCash = 150d

[decimal]$ReportedCashAndInvestments = 1034d
[decimal]$Q4CashUseGuidance = 250d
[decimal]$ElapsedQ4Days = 55d
[decimal]$Q4Days = 92d
[decimal]$EstimatedPostBalanceSheetCashUse = $Q4CashUseGuidance * $ElapsedQ4Days / $Q4Days
[decimal]$EstimatedValuationDateLiquidity = $ReportedCashAndInvestments - $EstimatedPostBalanceSheetCashUse
[decimal]$ExcessAssets = $EstimatedValuationDateLiquidity - $MinimumOperatingCash

# Opening operating balance sheet at 2026-09-30, adjusted only by separating excess liquidity.
[decimal]$OpeningOperatingCurrentAssets = 31d
[decimal]$OpeningOperatingCurrentLiabilities = 100d
[decimal]$OpeningNwc = $OpeningOperatingCurrentAssets - $OpeningOperatingCurrentLiabilities
[decimal]$OpeningFixedAssets = 189d + 617d
[decimal]$OpeningRouAsset = 81d
[decimal]$OpeningLeaseLiability = 80d
[decimal]$OpeningOtherOperatingAssets = 55d
[decimal]$OpeningOtherOperatingLiabilities = 8d
[decimal]$OpeningOperatingEquity = $MinimumOperatingCash + $OpeningOperatingCurrentAssets + $OpeningFixedAssets + $OpeningRouAsset + $OpeningOtherOperatingAssets - $OpeningOperatingCurrentLiabilities - $OpeningLeaseLiability - $OpeningOtherOperatingLiabilities

# The only terminal moat spread is in outcome A: R = r + 5.68%, or 15.00% at base r.
[decimal]$MoatReturnSpread = 0.0568d

# Rough historical ROIC benchmark: TTM NOPAT / average book invested capital,
# where invested capital is book equity plus funded debt less cash and investments.
[decimal]$TtmNopat = -1005d
[decimal]$InvestedCapital2025 = 2140d - 1459d
[decimal]$InvestedCapitalSep2026 = 1796d - 1034d
[decimal]$AverageInvestedCapital = ($InvestedCapital2025 + $InvestedCapitalSep2026) / 2d
[decimal]$TtmRoic = $TtmNopat / $AverageInvestedCapital

function D([string]$Value) { return [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture) }
function DA([string[]]$Values) { return @($Values | ForEach-Object { D $_ }) }

$Scenarios = @(
    [pscustomobject]@{
        Id='A'; Name='Scaled moat'; Probability=0.25d; HasMoat=$true
        TaaSTrucks=DA @('350','500','500','400','300','200','150','120','100','80')
        DaaSTrucks=DA @('350','1500','4000','8000','14000','21000','29000','36000','40000','41000')
        LicensePrograms=DA @('0','0','0','0','0','0','0','0','0','0')
        LicenseRevenuePerProgram=DA @('0','0','0','0','0','0','0','0','0','0')
        TaaSRevenuePerTruck0=0.400d; TaaSPriceGrowth=0.025d
        DaaSRevenuePerTruck0=0.2125d; DaaSPriceGrowth=0.025d
        OperatingMargin=DA @('-3.00','-0.70','0.00','0.12','0.20','0.24','0.27','0.29','0.295','0.30')
        Sbc=DA @('190','180','170','160','150','150','160','175','190','210')
        Da=DA @('45','55','65','80','100','125','160','200','240','280')
        Capex=DA @('200','180','160','150','160','180','220','260','300','340')
        NwcRatio=DA @('0.020','0.020','0.020','0.020','0.020','0.025','0.025','0.025','0.025','0.025')
    },
    [pscustomobject]@{
        Id='B'; Name='Open competition'; Probability=0.35d; HasMoat=$false
        TaaSTrucks=DA @('300','450','450','400','300','220','160','120','90','70')
        DaaSTrucks=DA @('250','900','2200','4000','6500','9000','11500','13500','14500','14800')
        LicensePrograms=DA @('0','0','0','0','0','0','0','0','0','0')
        LicenseRevenuePerProgram=DA @('0','0','0','0','0','0','0','0','0','0')
        TaaSRevenuePerTruck0=0.400d; TaaSPriceGrowth=0.015d
        DaaSRevenuePerTruck0=0.2125d; DaaSPriceGrowth=0.010d
        OperatingMargin=DA @('-4.00','-1.50','-0.40','-0.05','0.05','0.10','0.14','0.16','0.17','0.18')
        Sbc=DA @('190','180','160','145','130','120','115','110','105','100')
        Da=DA @('45','50','55','65','75','85','95','105','115','120')
        Capex=DA @('180','150','110','90','85','90','95','100','105','110')
        NwcRatio=DA @('0.020','0.020','0.020','0.020','0.020','0.020','0.020','0.020','0.020','0.020')
    },
    [pscustomobject]@{
        Id='C'; Name='Industrial reset'; Probability=0.20d; HasMoat=$false
        TaaSTrucks=DA @('160','180','150','100','60','30','20','15','10','5')
        DaaSTrucks=DA @('60','150','250','300','300','280','250','220','200','180')
        LicensePrograms=DA @('0','1','2','3','5','6','7','8','8','8')
        LicenseRevenuePerProgram=DA @('0','20','35','50','50','55','55','52.5','56.25','58.4')
        TaaSRevenuePerTruck0=0.400d; TaaSPriceGrowth=0.010d
        DaaSRevenuePerTruck0=0.2125d; DaaSPriceGrowth=0.010d
        OperatingMargin=DA @('-9.00','-4.00','-1.50','-0.50','-0.10','0.00','0.04','0.07','0.09','0.10')
        Sbc=DA @('180','140','90','60','45','35','30','25','20','18')
        Da=DA @('40','42','40','35','30','27','25','23','22','21')
        Capex=DA @('100','50','30','25','20','18','16','15','15','15')
        NwcRatio=DA @('0.030','0.030','0.030','0.030','0.030','0.030','0.030','0.030','0.030','0.030')
    },
    [pscustomobject]@{
        Id='D'; Name='Safety reversal'; Probability=0.10d; HasMoat=$false
        TaaSTrucks=DA @('100','30','40','60','80','80','70','60','50','40')
        DaaSTrucks=DA @('20','10','30','80','180','350','550','700','760','775')
        LicensePrograms=DA @('0','1','2','3','3','4','5','6','6','6')
        LicenseRevenuePerProgram=DA @('0','10','10','10','15','15','15','15','16','16.56')
        TaaSRevenuePerTruck0=0.380d; TaaSPriceGrowth=0.010d
        DaaSRevenuePerTruck0=0.180d; DaaSPriceGrowth=0.010d
        OperatingMargin=DA @('-18.00','-10.00','-5.00','-2.00','-0.80','-0.30','-0.05','0.02','0.04','0.05')
        Sbc=DA @('170','100','60','40','30','25','20','18','16','15')
        Da=DA @('35','32','28','24','22','20','19','18','18','18')
        Capex=DA @('60','25','15','12','10','10','10','10','10','10')
        NwcRatio=DA @('0.030','0.030','0.030','0.030','0.030','0.030','0.030','0.030','0.030','0.030')
    }
)

function Get-RevenueSchedule($Scenario) {
    $rows = @()
    [decimal]$taasPrice = $Scenario.TaaSRevenuePerTruck0
    [decimal]$daasPrice = $Scenario.DaaSRevenuePerTruck0
    for ($i=0; $i -lt 10; $i++) {
        if ($i -gt 0) {
            $taasPrice = $taasPrice * (1d + $Scenario.TaaSPriceGrowth)
            $daasPrice = $daasPrice * (1d + $Scenario.DaaSPriceGrowth)
        }
        [decimal]$taasRevenue = $Scenario.TaaSTrucks[$i] * $taasPrice
        [decimal]$daasRevenue = $Scenario.DaaSTrucks[$i] * $daasPrice
        [decimal]$licenseRevenue = $Scenario.LicensePrograms[$i] * $Scenario.LicenseRevenuePerProgram[$i]
        [decimal]$totalRevenue = $taasRevenue + $daasRevenue + $licenseRevenue
        [decimal]$growth = if ($i -eq 0) { 0d } else { $totalRevenue / $rows[$i-1].Revenue - 1d }
        $rows += [pscustomobject]@{
            Period=$i+1; EndDate=$ValuationDate.AddYears($i+1).ToString('yyyy-MM-dd')
            TaaSTrucks=$Scenario.TaaSTrucks[$i]; TaaSPrice=$taasPrice; TaaSRevenue=$taasRevenue
            DaaSTrucks=$Scenario.DaaSTrucks[$i]; DaaSPrice=$daasPrice; DaaSRevenue=$daasRevenue
            LicensePrograms=$Scenario.LicensePrograms[$i]; LicenseRevenue=$licenseRevenue
            Revenue=$totalRevenue; Growth=$growth
        }
    }
    return $rows
}

function Get-ReturnOnNewCapital([bool]$HasMoat, [decimal]$DiscountRate) {
    if ($HasMoat) { return $DiscountRate + $MoatReturnSpread }
    return $DiscountRate
}

function Invoke-ScenarioModel($Scenario, [decimal]$DiscountRate, [decimal]$L, [bool]$HoldPreFadeRatios) {
    $revenueRows = Get-RevenueSchedule $Scenario
    $rows = @()
    [decimal]$nol = $OpeningFederalNol
    [decimal]$priorNwc = $OpeningNwc
    [decimal]$fixedAssets = $OpeningFixedAssets
    [decimal]$priorEquity = $OpeningOperatingEquity
    [decimal]$discountFactor = 1d
    [decimal]$pvOwnerCashFlow = 0d

    [decimal]$p5Revenue = $revenueRows[4].Revenue
    [decimal]$p5Margin = $Scenario.OperatingMargin[4]
    [decimal]$p5CapexRatio = $Scenario.Capex[4] / $p5Revenue
    [decimal]$p5DaRatio = $Scenario.Da[4] / $p5Revenue
    [decimal]$p5NwcRatio = $Scenario.NwcRatio[4]

    for ($i=0; $i -lt 10; $i++) {
        [decimal]$revenue = $revenueRows[$i].Revenue
        [decimal]$margin = $Scenario.OperatingMargin[$i]
        [decimal]$capex = $Scenario.Capex[$i]
        [decimal]$da = $Scenario.Da[$i]
        [decimal]$nwcRatio = $Scenario.NwcRatio[$i]
        if ($HoldPreFadeRatios -and $i -ge 5) {
            $margin = $p5Margin
            $capex = $revenue * $p5CapexRatio
            $da = $revenue * $p5DaRatio
            $nwcRatio = $p5NwcRatio
        }

        [decimal]$operatingIncome = $revenue * $margin
        [decimal]$cashOperatingCostsExSbcDa = $revenue - $operatingIncome - $Scenario.Sbc[$i] - $da
        [decimal]$interestExpense = 0d
        [decimal]$preTaxIncome = $operatingIncome - $interestExpense
        [decimal]$cashTax = 0d
        [decimal]$nolUsed = 0d
        if ($preTaxIncome -le 0d) {
            $nol = $nol - $preTaxIncome
        } else {
            [decimal]$maximumOffset = $preTaxIncome * $NolOffsetLimit
            $nolUsed = if ($nol -lt $maximumOffset) { $nol } else { $maximumOffset }
            [decimal]$taxableIncome = $preTaxIncome - $nolUsed
            $cashTax = $taxableIncome * $NormalizedTaxRate
            $nol = $nol - $nolUsed
        }
        [decimal]$netIncome = $preTaxIncome - $cashTax
        [decimal]$nwc = $revenue * $nwcRatio
        [decimal]$workingCapitalInvestment = $nwc - $priorNwc
        [decimal]$otherReinvestment = 0d
        [decimal]$netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment
        [decimal]$netBorrowing = $L * $netInvestment
        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing

        $fixedAssets = $fixedAssets + $capex - $da
        [decimal]$operatingCurrentAssets = if (($revenue * 0.05d) -gt 31d) { $revenue * 0.05d } else { 31d }
        [decimal]$operatingCurrentLiabilities = $operatingCurrentAssets - $nwc
        [decimal]$totalAssets = $MinimumOperatingCash + $operatingCurrentAssets + $fixedAssets + $OpeningRouAsset + $OpeningOtherOperatingAssets
        [decimal]$totalLiabilities = $operatingCurrentLiabilities + $OpeningLeaseLiability + $OpeningOtherOperatingLiabilities + 0d
        [decimal]$operatingEquity = $totalAssets - $totalLiabilities
        [decimal]$expectedEquity = $priorEquity + $netIncome - $ownerCashFlow + $netBorrowing
        [decimal]$balanceCheck = $operatingEquity - $expectedEquity

        $discountFactor = $discountFactor / (1d + $DiscountRate)
        [decimal]$presentValue = $ownerCashFlow * $discountFactor
        $pvOwnerCashFlow += $presentValue

        $rows += [pscustomobject]@{
            Period=$i+1; EndDate=$revenueRows[$i].EndDate
            TaaSTrucks=$revenueRows[$i].TaaSTrucks; TaaSPrice=$revenueRows[$i].TaaSPrice; TaaSRevenue=$revenueRows[$i].TaaSRevenue
            DaaSTrucks=$revenueRows[$i].DaaSTrucks; DaaSPrice=$revenueRows[$i].DaaSPrice; DaaSRevenue=$revenueRows[$i].DaaSRevenue
            LicensePrograms=$revenueRows[$i].LicensePrograms; LicenseRevenue=$revenueRows[$i].LicenseRevenue
            Revenue=$revenue; Growth=$revenueRows[$i].Growth; OperatingMargin=$margin
            CashOperatingCostsExSbcDa=$cashOperatingCostsExSbcDa; Sbc=$Scenario.Sbc[$i]; Da=$da
            OperatingIncome=$operatingIncome; InterestExpense=$interestExpense; CashTax=$cashTax; NetIncome=$netIncome
            Capex=$capex; Nwc=$nwc; WorkingCapitalInvestment=$workingCapitalInvestment; OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCashFlow=$ownerCashFlow
            NolUsed=$nolUsed; EndingNol=$nol; DiscountFactor=$discountFactor; PresentValue=$presentValue
            OperatingCash=$MinimumOperatingCash; OperatingCurrentAssets=$operatingCurrentAssets
            FixedAssets=$fixedAssets; RouAsset=$OpeningRouAsset; OtherOperatingAssets=$OpeningOtherOperatingAssets
            OperatingCurrentLiabilities=$operatingCurrentLiabilities; LeaseLiability=$OpeningLeaseLiability
            OtherOperatingLiabilities=$OpeningOtherOperatingLiabilities; Debt=0d; OperatingEquity=$operatingEquity
            TotalAssets=$totalAssets; TotalLiabilitiesAndEquity=$totalLiabilities+$operatingEquity; BalanceCheck=$balanceCheck
        }
        $priorNwc = $nwc
        $priorEquity = $operatingEquity
    }

    [decimal]$returnOnNewCapital = Get-ReturnOnNewCapital $Scenario.HasMoat $DiscountRate
    [decimal]$p11Revenue = $rows[9].Revenue * (1d + $PerpetualGrowth)
    [decimal]$p11OperatingIncome = $p11Revenue * $rows[9].OperatingMargin
    # Terminal taxes use the normalized full rate: finite NOLs are not capitalized as a perpetual shield.
    [decimal]$p11Nopat = $p11OperatingIncome * (1d - $NormalizedTaxRate)
    [decimal]$p11NetInvestment = ($PerpetualGrowth / $returnOnNewCapital) * $p11Nopat
    [decimal]$p11OwnerCashFlow = $p11Nopat - $p11NetInvestment + $L * $p11NetInvestment
    [decimal]$terminalValue = $p11OwnerCashFlow / ($DiscountRate - $PerpetualGrowth)
    [decimal]$pvTerminalValue = $terminalValue * $rows[9].DiscountFactor
    [decimal]$unflooredEquityValue = $pvOwnerCashFlow + $pvTerminalValue + $ExcessAssets
    [decimal]$unflooredPerShare = $unflooredEquityValue / $DilutedShares
    [decimal]$flooredPerShare = if ($unflooredPerShare -lt 0d) { 0d } else { $unflooredPerShare }

    return [pscustomobject]@{
        Id=$Scenario.Id; Name=$Scenario.Name; Probability=$Scenario.Probability; Rows=$rows
        DiscountRate=$DiscountRate; L=$L; HoldPreFadeRatios=$HoldPreFadeRatios
        R=$returnOnNewCapital; TerminalReinvestmentShare=$PerpetualGrowth/$returnOnNewCapital
        P11Revenue=$p11Revenue; P11Nopat=$p11Nopat; P11NetInvestment=$p11NetInvestment
        P11OwnerCashFlow=$p11OwnerCashFlow; TerminalValue=$terminalValue
        PvOwnerCashFlow=$pvOwnerCashFlow; PvTerminalValue=$pvTerminalValue
        ExcessAssets=$ExcessAssets; UnflooredEquityValue=$unflooredEquityValue
        UnflooredPerShare=$unflooredPerShare; PerShare=$flooredPerShare
    }
}

# -----------------------------
# Calculation check
# -----------------------------
[decimal]$knownDf = 1d
$knownDf = $knownDf / 1.10d
$knownDf = $knownDf / 1.10d
[decimal]$knownPv = 100d * $knownDf
[decimal]$knownDifference = $knownPv - 82.64462809917355371900826446d
if ($knownDifference -lt 0d) { $knownDifference = -$knownDifference }
if ($knownDifference -gt 0.00000000000000000000000001d) {
    throw "Repeated-multiplication check failed: $knownPv"
}
Write-Output ("KNOWN_CHECK PV(100 in year 2 at 10%)={0:N12} PASS" -f $knownPv)
Write-Output ("CONSTANTS r={0:P4}; rf={1:P4}; erp={2:P4}; g={3:P4}; shares={4:N3}; valuation-liquidity={5:N3}; excess-assets={6:N3}; L={7:P2}" -f $BaseDiscountRate,$Treasury10Y,$EquityRiskPremium,$PerpetualGrowth,$DilutedShares,$EstimatedValuationDateLiquidity,$ExcessAssets,$DebtShare)
Write-Output ("ROIC TTM-NOPAT={0:N3}; IC-2025={1:N3}; IC-Sep2026={2:N3}; average-IC={3:N3}; TTM-ROIC={4:P4}" -f $TtmNopat,$InvestedCapital2025,$InvestedCapitalSep2026,$AverageInvestedCapital,$TtmRoic)

$Results = @()
foreach ($scenario in $Scenarios) {
    $base = Invoke-ScenarioModel $scenario $BaseDiscountRate $DebtShare $false
    $minus = Invoke-ScenarioModel $scenario ($BaseDiscountRate - 0.01d) $DebtShare $false
    $plus = Invoke-ScenarioModel $scenario ($BaseDiscountRate + 0.01d) $DebtShare $false
    $noBorrowing = Invoke-ScenarioModel $scenario $BaseDiscountRate 0d $false
    $preFade = Invoke-ScenarioModel $scenario $BaseDiscountRate $DebtShare $true
    $Results += [pscustomobject]@{Scenario=$scenario; Base=$base; Minus=$minus; Plus=$plus; NoBorrowing=$noBorrowing; PreFade=$preFade}

    Write-Output ""
    Write-Output ("OUTCOME {0} {1}" -f $base.Id,$base.Name)
    Write-Output 'DRIVERS P|End|TaaS trucks|TaaS USDm/truck|TaaS revenue|DaaS trucks|DaaS USDm/truck|DaaS revenue|License programs|License revenue'
    foreach ($row in $base.Rows) {
        Write-Output ("D|{0}|{1}|{2:N0}|{3:N6}|{4:N3}|{5:N0}|{6:N6}|{7:N3}|{8:N0}|{9:N3}" -f $row.Period,$row.EndDate,$row.TaaSTrucks,$row.TaaSPrice,$row.TaaSRevenue,$row.DaaSTrucks,$row.DaaSPrice,$row.DaaSRevenue,$row.LicensePrograms,$row.LicenseRevenue)
    }
    Write-Output "P|Revenue|Growth|OpMargin|OpIncome|SBC|D&A|Capex|dNWC|CashTax|NetIncome|OwnerCF|EndingNOL|DF|PV"
    foreach ($row in $base.Rows) {
        Write-Output ("{0}|{1:N3}|{2:P2}|{3:P2}|{4:N3}|{5:N3}|{6:N3}|{7:N3}|{8:N3}|{9:N3}|{10:N3}|{11:N3}|{12:N3}|{13:N8}|{14:N3}" -f $row.Period,$row.Revenue,$row.Growth,$row.OperatingMargin,$row.OperatingIncome,$row.Sbc,$row.Da,$row.Capex,$row.WorkingCapitalInvestment,$row.CashTax,$row.NetIncome,$row.OwnerCashFlow,$row.EndingNol,$row.DiscountFactor,$row.PresentValue)
    }
    Write-Output ("VALUE PV-OCF={0:N3}; PV-TV={1:N3}; excess={2:N3}; unfloored-equity={3:N3}; unfloored/share={4:N4}; floored/share={5:N4}; R={6:P4}; reinvest-share={7:P4}" -f $base.PvOwnerCashFlow,$base.PvTerminalValue,$base.ExcessAssets,$base.UnflooredEquityValue,$base.UnflooredPerShare,$base.PerShare,$base.R,$base.TerminalReinvestmentShare)
    Write-Output ("SENS minus100={0:N4}; plus100={1:N4}; no-borrow={2:N4}; pre-fade-ratios={3:N4}" -f $minus.PerShare,$plus.PerShare,$noBorrowing.PerShare,$preFade.PerShare)
    Write-Output "BALANCE P|Cash|Op current assets|Fixed assets|ROU asset|Other op assets|Total assets|Op current liabilities|Lease liabilities|Other op liabilities|Debt|Operating equity|Check"
    foreach ($row in $base.Rows) {
        Write-Output ("B|{0}|{1:N3}|{2:N3}|{3:N3}|{4:N3}|{5:N3}|{6:N3}|{7:N3}|{8:N3}|{9:N3}|{10:N3}|{11:N3}|{12:N12}" -f $row.Period,$row.OperatingCash,$row.OperatingCurrentAssets,$row.FixedAssets,$row.RouAsset,$row.OtherOperatingAssets,$row.TotalAssets,$row.OperatingCurrentLiabilities,$row.LeaseLiability,$row.OtherOperatingLiabilities,$row.Debt,$row.OperatingEquity,$row.BalanceCheck)
    }
    Write-Output ("TERMINAL P11-revenue={0:N3}; P11-NOPAT={1:N3}; P11-net-investment={2:N3}; P11-owner-CF={3:N3}; TV={4:N3}; PV-TV={5:N3}" -f $base.P11Revenue,$base.P11Nopat,$base.P11NetInvestment,$base.P11OwnerCashFlow,$base.TerminalValue,$base.PvTerminalValue)
    [decimal]$maxBalanceCheck = 0d
    foreach ($row in $base.Rows) {
        [decimal]$absCheck = $row.BalanceCheck
        if ($absCheck -lt 0d) { $absCheck = -$absCheck }
        if ($absCheck -gt $maxBalanceCheck) { $maxBalanceCheck = $absCheck }
    }
    Write-Output ("BALANCE max-check={0:N12}" -f $maxBalanceCheck)
}

# Funding-failure liquidation recovery at the end of period 1.
[decimal]$LiquidationCash = 150d
[decimal]$LiquidationRestrictedCash = 17d
[decimal]$LiquidationPpeRecovery = 189d * 0.40d
[decimal]$LiquidationOtherAssetRecovery = (31d + 55d) * 0.50d
[decimal]$LiquidationLiabilities = 211d
[decimal]$LiquidationWindDownClaims = 250d
[decimal]$LiquidationUnflooredAtFailure = $LiquidationCash + $LiquidationRestrictedCash + $LiquidationPpeRecovery + $LiquidationOtherAssetRecovery - $LiquidationLiabilities - $LiquidationWindDownClaims
[decimal]$LiquidationDf = 1d / (1d + $BaseDiscountRate)
[decimal]$LiquidationPv = $LiquidationUnflooredAtFailure * $LiquidationDf
[decimal]$LiquidationUnflooredPerShare = $LiquidationPv / $DilutedShares
[decimal]$LiquidationPerShare = if ($LiquidationUnflooredPerShare -lt 0d) { 0d } else { $LiquidationUnflooredPerShare }
Write-Output ""
Write-Output ("OUTCOME E Funding failure: gross-recovery={0:N3}; liabilities={1:N3}; wind-down={2:N3}; unfloored-at-failure={3:N3}; PV={4:N3}; unfloored/share={5:N4}; floored/share={6:N4}" -f ($LiquidationCash+$LiquidationRestrictedCash+$LiquidationPpeRecovery+$LiquidationOtherAssetRecovery),$LiquidationLiabilities,$LiquidationWindDownClaims,$LiquidationUnflooredAtFailure,$LiquidationPv,$LiquidationUnflooredPerShare,$LiquidationPerShare)

[decimal]$ProbabilityWeightedValue = 0d
foreach ($result in $Results) { $ProbabilityWeightedValue += $result.Base.Probability * $result.Base.PerShare }
$ProbabilityWeightedValue += 0.10d * $LiquidationPerShare
Write-Output ("PROBABILITY_WEIGHTED_VALUE={0:N4}" -f $ProbabilityWeightedValue)


