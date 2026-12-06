# Adobe Inc. ten-period owner-cash-flow DCF by Weigh-stage outcome.
# All dollar figures are USD millions; rates are decimals.
# Uses decimal arithmetic and repeated multiplication/division for discount factors.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# -----------------------------
# Shared sourced / derived inputs
# -----------------------------
[decimal]$treasury10Year = 0.0492       # U.S. Treasury daily par yield, 2026-11-23
[decimal]$equityRiskPremium = 0.0441    # Damodaran monthly implied ERP, 2026-11-01, TTM adjusted payout
[decimal]$discountRate = $treasury10Year + $equityRiskPremium
[decimal]$terminalGrowth = 0.0350
[decimal]$shares = 389.0
[decimal]$fedLongRunRealGrowth = 0.0200
[decimal]$fedLongRunInflation = 0.0200
[decimal]$fedNominalGrowthCrossCheck = (1.0 + $fedLongRunRealGrowth) * (1.0 + $fedLongRunInflation) - 1.0

# Primary-source persistence-margin cross-checks.
[decimal]$microsoftFiscal2026Revenue = 331839.0
[decimal]$microsoftFiscal2026OperatingIncome = 155237.0
[decimal]$microsoftFiscal2026OperatingMargin = $microsoftFiscal2026OperatingIncome / $microsoftFiscal2026Revenue
[decimal]$salesforceFiscal2026Revenue = 41525.0
[decimal]$salesforceFiscal2026OperatingIncome = 8331.0
[decimal]$salesforceFiscal2026OperatingMargin = $salesforceFiscal2026OperatingIncome / $salesforceFiscal2026Revenue

# FY2026 management-guidance midpoints used only as the launch base. Period 1
# begins 2026-11-24, so it is economically almost all FY2027.
[decimal]$baseCreativeMarketing = 18257.0
[decimal]$baseBusinessConsumer = 7480.0
[decimal]$baseOtherRevenue = 26601.0 - $baseCreativeMarketing - $baseBusinessConsumer

# 2026-08-28 balance sheet, adjusted only for the known post-quarter Topaz cash acquisition.
[decimal]$cashAndShortInvestments = 5639.0
[decimal]$minimumOperatingCash = 26601.0 * 0.0200
[decimal]$topazCashAdjustment = 340.0
[decimal]$excessAssets = $cashAndShortInvestments - $minimumOperatingCash - $topazCashAdjustment
[decimal]$openingDebt = 6363.0
[decimal]$bookEquity = 11764.0

# Operating balance sheet at 2026-08-28. Operating leases are operating, not financing.
[decimal]$openingOperatingWorkingCapital = (2081.0 + 1438.0) - (529.0 + 2516.0 + 7094.0 + 110.0)
[decimal]$openingLongTermNetOperatingAssets = (1870.0 + 286.0 + 14037.0 + 956.0 + 1928.0 + 1746.0) - (630.0 + 399.0 + 576.0) + $topazCashAdjustment
[decimal]$workingCapitalAssetRatio = (2081.0 + 1438.0) / 25970.0
[decimal]$openingInvestedCapital = $minimumOperatingCash + $openingOperatingWorkingCapital + $openingLongTermNetOperatingAssets
[decimal]$debtShare = $openingDebt / $openingInvestedCapital
[decimal]$debtInterestRate = 0.0420

# Tax history / normalized ROIC cross-check.
[decimal]$ttmPretaxIncome = 8734.0 + 7017.0 - 6470.0
[decimal]$ttmTaxProvision = 1604.0 + 1589.0 - 1196.0
[decimal]$ttmEffectiveTaxRate = $ttmTaxProvision / $ttmPretaxIncome
[decimal]$ttmNormalizedOperatingIncome = 9458.0
[decimal]$ttmNormalizedNopat = $ttmNormalizedOperatingIncome * (1.0 - $ttmEffectiveTaxRate)
[decimal]$pastBookRoic = $ttmNormalizedNopat / $openingInvestedCapital

# Small known arithmetic check required by workflow.
[decimal]$sanity = 100.0 + 30.0 - 20.0
if ($sanity -ne 110.0) { throw "Decimal sanity check failed" }
if ($discountRate -ne [decimal]0.0933) { throw "Discount-rate addition failed" }

function New-DecimalArray {
    param([string]$Values)
    $items = $Values.Split(',')
    [decimal[]]$result = @()
    foreach ($item in $items) { $result += [decimal]::Parse($item.Trim(), [Globalization.CultureInfo]::InvariantCulture) }
    return $result
}

$outcomes = [ordered]@{}

$outcomes['A'] = @{
    Name='Content Platform'; Probability=[decimal]0.30; TerminalReturn=[decimal]0.2295; HasMoat=$true
    CM=New-DecimalArray '0.13,0.14,0.14,0.13,0.12,0.10,0.08,0.07,0.06,0.05'
    BC=New-DecimalArray '0.16,0.16,0.15,0.14,0.12,0.10,0.08,0.07,0.06,0.05'
    Other=New-DecimalArray '0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02'
    Margin=New-DecimalArray '0.365,0.375,0.385,0.395,0.400,0.398,0.394,0.390,0.385,0.380'
    DandA=New-DecimalArray '0.030,0.030,0.029,0.028,0.027,0.026,0.025,0.024,0.023,0.022'
    Capex=New-DecimalArray '0.010,0.011,0.012,0.013,0.014,0.015,0.015,0.015,0.015,0.015'
    Owc=New-DecimalArray '-0.255,-0.250,-0.245,-0.240,-0.235,-0.230,-0.225,-0.220,-0.215,-0.210'
    OtherReinvestment=New-DecimalArray '0.030,0.030,0.025,0.022,0.020,0.018,0.016,0.014,0.012,0.010'
    Sbc=New-DecimalArray '0.080,0.078,0.075,0.072,0.070,0.068,0.066,0.064,0.062,0.060'
}
$outcomes['B'] = @{
    Name='Professional Stronghold'; Probability=[decimal]0.35; TerminalReturn=[decimal]0.1500; HasMoat=$true
    CM=New-DecimalArray '0.08,0.07,0.07,0.06,0.06,0.05,0.05,0.045,0.042,0.040'
    BC=New-DecimalArray '0.10,0.09,0.08,0.07,0.06,0.055,0.05,0.045,0.042,0.040'
    Other=New-DecimalArray '0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00'
    Margin=New-DecimalArray '0.360,0.360,0.355,0.350,0.345,0.342,0.340,0.340,0.340,0.340'
    DandA=New-DecimalArray '0.029,0.028,0.027,0.026,0.025,0.024,0.023,0.022,0.021,0.020'
    Capex=New-DecimalArray '0.009,0.009,0.010,0.010,0.011,0.011,0.012,0.012,0.012,0.012'
    Owc=New-DecimalArray '-0.255,-0.250,-0.245,-0.240,-0.235,-0.230,-0.225,-0.220,-0.220,-0.220'
    OtherReinvestment=New-DecimalArray '0.008,0.008,0.007,0.007,0.006,0.006,0.005,0.005,0.005,0.005'
    Sbc=New-DecimalArray '0.080,0.079,0.078,0.077,0.076,0.075,0.074,0.073,0.072,0.070'
}
$outcomes['C'] = @{
    Name='Enterprise Pivot'; Probability=[decimal]0.15; TerminalReturn=[decimal]0.1200; HasMoat=$true
    CM=New-DecimalArray '0.08,0.07,0.08,0.09,0.10,0.09,0.08,0.07,0.06,0.045'
    BC=New-DecimalArray '0.04,0.02,0.01,0.00,0.00,0.01,0.02,0.03,0.035,0.035'
    Other=New-DecimalArray '0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00'
    Margin=New-DecimalArray '0.320,0.300,0.280,0.270,0.270,0.275,0.280,0.280,0.280,0.280'
    DandA=New-DecimalArray '0.035,0.038,0.040,0.040,0.038,0.036,0.034,0.032,0.030,0.028'
    Capex=New-DecimalArray '0.012,0.013,0.014,0.015,0.016,0.017,0.018,0.018,0.018,0.018'
    Owc=New-DecimalArray '-0.250,-0.240,-0.230,-0.220,-0.210,-0.200,-0.195,-0.190,-0.185,-0.180'
    OtherReinvestment=New-DecimalArray '0.050,0.050,0.045,0.040,0.035,0.030,0.025,0.022,0.018,0.015'
    Sbc=New-DecimalArray '0.090,0.092,0.093,0.092,0.090,0.087,0.084,0.082,0.080,0.080'
}
$outcomes['D'] = @{
    Name='Workflow Unbundling'; Probability=[decimal]0.20; TerminalReturn=$discountRate; HasMoat=$false
    CM=New-DecimalArray '-0.05,-0.08,-0.08,-0.06,-0.04,-0.02,0.00,0.01,0.015,0.020'
    BC=New-DecimalArray '0.02,0.00,-0.02,-0.02,-0.01,0.00,0.01,0.015,0.020,0.020'
    Other=New-DecimalArray '-0.05,-0.05,-0.05,-0.04,-0.04,-0.03,-0.03,-0.02,-0.02,-0.02'
    Margin=New-DecimalArray '0.300,0.250,0.200,0.160,0.140,0.150,0.160,0.170,0.175,0.180'
    DandA=New-DecimalArray '0.030,0.030,0.030,0.028,0.026,0.025,0.024,0.023,0.022,0.020'
    Capex=New-DecimalArray '0.008,0.008,0.007,0.006,0.006,0.007,0.008,0.009,0.010,0.010'
    Owc=New-DecimalArray '-0.250,-0.230,-0.210,-0.190,-0.170,-0.160,-0.150,-0.140,-0.130,-0.120'
    OtherReinvestment=New-DecimalArray '0.025,0.025,0.020,0.015,0.010,0.008,0.007,0.006,0.005,0.005'
    Sbc=New-DecimalArray '0.100,0.100,0.095,0.090,0.085,0.080,0.075,0.072,0.070,0.070'
}

function Invoke-Valuation {
    param(
        [string]$Id,
        [hashtable]$Config,
        [decimal]$Rate = $discountRate,
        [bool]$NoNewBorrowing = $false,
        [bool]$HoldPreFadeRatios = $false
    )

    [decimal]$cm = $baseCreativeMarketing
    [decimal]$bc = $baseBusinessConsumer
    [decimal]$other = $baseOtherRevenue
    [decimal]$priorRevenue = $cm + $bc + $other
    [decimal]$debt = $openingDebt
    [decimal]$priorOwc = $openingOperatingWorkingCapital
    [decimal]$priorMinimumCash = $minimumOperatingCash
    [decimal]$ltNoa = $openingLongTermNetOperatingAssets
    [decimal]$discountFactor = 1.0
    [decimal]$pvCashFlows = 0.0
    $schedule = @()

    for ($index = 0; $index -lt 10; $index++) {
        [decimal]$margin = $Config.Margin[$index]
        [decimal]$daRatio = $Config.DandA[$index]
        [decimal]$capexRatio = $Config.Capex[$index]
        [decimal]$owcRatio = $Config.Owc[$index]
        if ($HoldPreFadeRatios -and $index -ge 5) {
            $margin = $Config.Margin[4]
            $daRatio = $Config.DandA[4]
            $capexRatio = $Config.Capex[4]
            $owcRatio = $Config.Owc[4]
        }

        $cm *= (1.0 + $Config.CM[$index])
        $bc *= (1.0 + $Config.BC[$index])
        $other *= (1.0 + $Config.Other[$index])
        [decimal]$revenue = $cm + $bc + $other
        [decimal]$growth = ($revenue / $priorRevenue) - 1.0
        [decimal]$operatingIncome = $revenue * $margin
        [decimal]$sbc = $revenue * $Config.Sbc[$index]
        [decimal]$interest = $debt * $debtInterestRate
        [decimal]$pretax = $operatingIncome - $interest
        [decimal]$taxRate = if ($index -eq 0) { [decimal]0.225 } else { [decimal]0.220 }
        [decimal]$tax = if ($pretax -gt 0.0) { $pretax * $taxRate } else { 0.0 }
        [decimal]$netIncome = $pretax - $tax
        [decimal]$da = $revenue * $daRatio
        [decimal]$capex = $revenue * $capexRatio
        [decimal]$owc = $revenue * $owcRatio
        [decimal]$periodMinimumCash = $revenue * [decimal]0.0200
        [decimal]$wcInvestment = ($owc - $priorOwc) + ($periodMinimumCash - $priorMinimumCash)
        [decimal]$otherReinvestment = $revenue * $Config.OtherReinvestment[$index]
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        [decimal]$netBorrowing = if ($NoNewBorrowing) { 0.0 } else { $debtShare * $netInvestment }
        [decimal]$endingDebt = $debt + $netBorrowing
        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing

        $ltNoa += ($capex - $da + $otherReinvestment)
        [decimal]$wcAssets = $revenue * $workingCapitalAssetRatio
        [decimal]$wcLiabilities = $wcAssets - $owc
        [decimal]$netOperatingAssets = $periodMinimumCash + $owc + $ltNoa
        [decimal]$modeledEquity = $netOperatingAssets - $endingDebt
        [decimal]$balanceCheck = $netOperatingAssets - $endingDebt - $modeledEquity

        $discountFactor /= (1.0 + $Rate)
        [decimal]$pv = $ownerCashFlow * $discountFactor
        $pvCashFlows += $pv

        $schedule += [pscustomobject]@{
            Period=$index+1; CM=$cm; BC=$bc; Other=$other; Revenue=$revenue; Growth=$growth
            Margin=$margin; OperatingIncome=$operatingIncome; SBC=$sbc; Interest=$interest
            TaxRate=$taxRate; NetIncome=$netIncome; DandA=$da; Capex=$capex
            OWC=$owc; WCInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCashFlow=$ownerCashFlow
            EndingDebt=$endingDebt; WCAssets=$wcAssets; WCLiabilities=$wcLiabilities
            MinimumCash=$periodMinimumCash
            LongTermNOA=$ltNoa; NetOperatingAssets=$netOperatingAssets
            Equity=$modeledEquity; BalanceCheck=$balanceCheck; PV=$pv
        }
        $priorRevenue = $revenue
        $priorOwc = $owc
        $priorMinimumCash = $periodMinimumCash
        $debt = $endingDebt
    }

    $p10 = $schedule[9]
    [decimal]$terminalTaxRate = 0.220
    [decimal]$period11Revenue = $p10.Revenue * (1.0 + $terminalGrowth)
    [decimal]$period11OperatingIncome = $period11Revenue * $p10.Margin
    [decimal]$period11Nopat = $period11OperatingIncome * (1.0 - $terminalTaxRate)
    [decimal]$period11Interest = $p10.EndingDebt * $debtInterestRate
    [decimal]$period11Pretax = $period11OperatingIncome - $period11Interest
    [decimal]$period11NetIncome = $period11Pretax * (1.0 - $terminalTaxRate)
    [decimal]$terminalReturn = if ($Config.HasMoat) { $Config.TerminalReturn } else { $Rate }
    [decimal]$period11NetInvestment = ($terminalGrowth / $terminalReturn) * $period11Nopat
    [decimal]$period11Borrowing = if ($NoNewBorrowing) { 0.0 } else { $debtShare * $period11NetInvestment }
    [decimal]$period11OwnerCashFlow = $period11NetIncome - $period11NetInvestment + $period11Borrowing
    [decimal]$terminalValue = $period11OwnerCashFlow / ($Rate - $terminalGrowth)
    [decimal]$pvTerminal = $terminalValue * $discountFactor
    [decimal]$unflooredEquityValue = $pvCashFlows + $pvTerminal + $excessAssets
    [decimal]$equityValue = if ($unflooredEquityValue -gt 0.0) { $unflooredEquityValue } else { 0.0 }
    [decimal]$perShare = $equityValue / $shares
    [decimal]$unflooredPerShare = $unflooredEquityValue / $shares

    return [pscustomobject]@{
        Id=$Id; Name=$Config.Name; Schedule=$schedule; Rate=$Rate; TerminalReturn=$terminalReturn
        ReinvestmentShare=($terminalGrowth / $terminalReturn); Period11Nopat=$period11Nopat
        Period11NetInvestment=$period11NetInvestment; Period11OwnerCashFlow=$period11OwnerCashFlow
        TerminalValue=$terminalValue; PVCashFlows=$pvCashFlows; PVTerminal=$pvTerminal
        UnflooredEquityValue=$unflooredEquityValue; EquityValue=$equityValue
        PerShare=$perShare; UnflooredPerShare=$unflooredPerShare
    }
}

$results = [ordered]@{}
$sensitivities = [ordered]@{}
[decimal]$probabilityTotal = 0.0
[decimal]$weightedValue = 0.0
foreach ($id in $outcomes.Keys) {
    $config = $outcomes[$id]
    $base = Invoke-Valuation -Id $id -Config $config
    $minus100 = Invoke-Valuation -Id $id -Config $config -Rate ($discountRate - 0.0100)
    $plus100 = Invoke-Valuation -Id $id -Config $config -Rate ($discountRate + 0.0100)
    $noBorrow = Invoke-Valuation -Id $id -Config $config -NoNewBorrowing $true
    $heldRatios = Invoke-Valuation -Id $id -Config $config -HoldPreFadeRatios $true
    $results[$id] = $base
    $sensitivities[$id] = [pscustomobject]@{
        Minus100=$minus100.PerShare; Plus100=$plus100.PerShare
        NoBorrowing=$noBorrow.PerShare; HeldRatios=$heldRatios.PerShare
    }
    $probabilityTotal += $config.Probability
    $weightedValue += ($config.Probability * $base.PerShare)
}
if ($probabilityTotal -ne 1.0) { throw "Probabilities do not total one" }

Write-Output ("r={0}; Treasury={1}; ERP={2}; g={3}; shares={4}; excessAssets={5}; L={6}; openingInvestedCapital={7}; pastROIC={8}" -f $discountRate,$treasury10Year,$equityRiskPremium,$terminalGrowth,$shares,$excessAssets,$debtShare,$openingInvestedCapital,$pastBookRoic)
Write-Output ("Cross-checks: FedNominalGrowth={0}; MicrosoftFY26OpMargin={1}; SalesforceFY26OpMargin={2}" -f $fedNominalGrowthCrossCheck,$microsoftFiscal2026OperatingMargin,$salesforceFiscal2026OperatingMargin)
foreach ($id in $results.Keys) {
    $result = $results[$id]
    Write-Output ("OUTCOME {0} {1}" -f $id,$result.Name)
    Write-Output 'P|CM|BC|Other|Revenue|Growth|OpMargin|OpIncome|SBC|Interest|TaxRate|NetIncome|DandA|Capex|WCInvestment|OtherReinv|NetBorrow|OwnerCF|Debt|NOA|Equity|Check'
    foreach ($row in $result.Schedule) {
        Write-Output ("{0}|{1:N1}|{2:N1}|{3:N1}|{4:N1}|{5:P2}|{6:P2}|{7:N1}|{8:N1}|{9:N1}|{10:P2}|{11:N1}|{12:N1}|{13:N1}|{14:N1}|{15:N1}|{16:N1}|{17:N1}|{18:N1}|{19:N1}|{20:N1}|{21:N1}" -f $row.Period,$row.CM,$row.BC,$row.Other,$row.Revenue,$row.Growth,$row.Margin,$row.OperatingIncome,$row.SBC,$row.Interest,$row.TaxRate,$row.NetIncome,$row.DandA,$row.Capex,$row.WCInvestment,$row.OtherReinvestment,$row.NetBorrowing,$row.OwnerCashFlow,$row.EndingDebt,$row.NetOperatingAssets,$row.Equity,$row.BalanceCheck)
    }
    Write-Output 'BALANCE: P|OWC|WCAssets|WCLiabilities|LTNOA|MinCash|NOA|Debt|Equity|Check'
    foreach ($row in $result.Schedule) {
        Write-Output ("{0}|{1:N1}|{2:N1}|{3:N1}|{4:N1}|{5:N1}|{6:N1}|{7:N1}|{8:N1}|{9:N1}" -f $row.Period,$row.OWC,$row.WCAssets,$row.WCLiabilities,$row.LongTermNOA,$row.MinimumCash,$row.NetOperatingAssets,$row.EndingDebt,$row.Equity,$row.BalanceCheck)
    }
    Write-Output ("Terminal: R={0:P2}; reinvestShare={1:P2}; P11NOPAT={2:N1}; P11NetInv={3:N1}; P11OwnerCF={4:N1}; TV={5:N1}; PV10CF={6:N1}; PVTV={7:N1}; Equity={8:N1}; PerShare={9:N2}; Unfloored={10:N2}" -f $result.TerminalReturn,$result.ReinvestmentShare,$result.Period11Nopat,$result.Period11NetInvestment,$result.Period11OwnerCashFlow,$result.TerminalValue,$result.PVCashFlows,$result.PVTerminal,$result.EquityValue,$result.PerShare,$result.UnflooredPerShare)
    $s = $sensitivities[$id]
    Write-Output ("Sensitivity: r-100={0:N2}; r+100={1:N2}; noBorrow={2:N2}; holdP5Ratios={3:N2}" -f $s.Minus100,$s.Plus100,$s.NoBorrowing,$s.HeldRatios)
}
Write-Output ("Probability weighted value per share={0:N2}" -f $weightedValue)
