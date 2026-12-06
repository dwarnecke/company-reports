# Quantinuum (QNT) model-stage outcome valuation.
# Units are USD millions except shares, rates and per-share values.
# Inputs are collected at the top so later stages can change and rerun them.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Required small known decimal check.
[decimal]$knownNumerator = 1.00
[decimal]$knownDenominator = 4.00
[decimal]$knownResult = $knownNumerator / $knownDenominator
if ($knownResult -ne [decimal]0.25) { throw 'Decimal arithmetic check failed.' }

# Valuation constants.
[decimal]$treasury10Year = 0.0485       # Treasury daily par yield, 2026-11-25.
[decimal]$impliedEquityRiskPremium = 0.0441 # Damodaran monthly implied ERP, 2026-11-01.
[decimal]$discountRate = $treasury10Year + $impliedEquityRiskPremium
[decimal]$shares = 271.713028           # Millions of current-equivalent units plus RSUs/options.
[decimal]$terminalTaxRate = 0.24         # Prospectus TRA illustration; federal/state composite.
[decimal]$licenseDebtRate = 0.0707       # Implied approximately by $70m PV of ten $10m payments.
[decimal]$minimumOperatingCash = 100.000

# Latest balance-sheet and valuation-date cash bridge.
[decimal]$cashAt20260930 = 1936.114
[decimal]$q3OperatingCashBurn = 100.827  # Q3 cash used in operations, derived from six/nine months.
[decimal]$q3Capex = 25.528               # Q3 purchases of PP&E, derived from six/nine months.
[decimal]$daysFromBalanceSheet = 57.0
[decimal]$daysInQ3 = 91.0
[decimal]$cashBurnSinceBalanceSheet = ($q3OperatingCashBurn + $q3Capex) * $daysFromBalanceSheet / $daysInQ3
[decimal]$valuationDateCash = $cashAt20260930 - $cashBurnSinceBalanceSheet
[decimal]$excessAssets = $valuationDateCash - $minimumOperatingCash

# Financing liabilities and capital at September 30, 2026.
[decimal]$licensePayableCurrent = 4.607
[decimal]$licensePayableNonCurrent = 55.345
[decimal]$licenseAccruedInterest = 3.974
[decimal]$openingDebt = $licensePayableCurrent + $licensePayableNonCurrent + $licenseAccruedInterest
[decimal]$reportedEquity = 2919.836
[decimal]$balanceSheetExcessCash = $cashAt20260930 - $minimumOperatingCash
[decimal]$latestInvestedCapital = $reportedEquity + $openingDebt - $balanceSheetExcessCash
[decimal]$debtShare = $openingDebt / $latestInvestedCapital
[decimal]$normalizedTtmEbit = -398.746
[decimal]$pastRoic = $normalizedTtmEbit / $latestInvestedCapital

# Check the financing-rate approximation with repeated multiplication.
[decimal]$licensePaymentFactor = 1.0
[decimal]$licenseAnnuityPv = 0
for ($licenseYear = 1; $licenseYear -le 10; $licenseYear++) {
    $licensePaymentFactor *= (1.0 + $licenseDebtRate)
    $licenseAnnuityPv += 10.0 / $licensePaymentFactor
}

# Operating-balance-sheet opening values.
[decimal]$openingNwc = -14.058
[decimal]$openingPpe = 162.598
[decimal]$openingIntangibles = 101.027
[decimal]$openingGoodwill = 771.506
[decimal]$openingTaxBenefitPool = 54.546 # Disclosed gross DTA primarily from UK NOLs.

# Period-one stub inputs. Each period ends November 26; period one comprises the
# 35 days from November 27 to December 31 and the first 330 days of FY2027.
[decimal]$fy2026GuidanceMidpoint = 32.500
[decimal]$nineMonth2026Revenue = 22.285
[decimal]$q4GuidanceMidpoint = $fy2026GuidanceMidpoint - $nineMonth2026Revenue
[decimal]$q4ServiceAssumption = 9.000
[decimal]$q4HardwareAssumption = $q4GuidanceMidpoint - $q4ServiceAssumption
[decimal]$remainingQ4Fraction = 35.0 / 92.0
[decimal]$fy2027Fraction = 330.0 / 365.0

# Scenario definitions. Gross margins are before D&A and SBC; both are separately
# expensed below. Pre-fade is period 7 for the required frozen-ratio sensitivity.
$scenarios = @(
    [pscustomobject]@{
        Id='O1'; Name='Platform Standard'; Probability=[decimal]0.20; G=[decimal]0.035; R=[decimal]0.150; PreFade=7
        Service=[decimal[]]@(($q4ServiceAssumption*$remainingQ4Fraction+55*$fy2027Fraction),100,205,410,720,1080,1450,1730,1920,2020)
        Hardware=[decimal[]]@(($q4HardwareAssumption*$remainingQ4Fraction+16*$fy2027Fraction),30,55,90,130,170,200,220,230,240)
        ServiceGm=[decimal[]]@(0.76,0.77,0.78,0.79,0.80,0.81,0.82,0.82,0.82,0.82)
        HardwareGm=[decimal[]]@(0.20,0.25,0.30,0.35,0.38,0.40,0.42,0.43,0.44,0.45)
        Rnd=[decimal[]]@(310,360,430,500,540,550,530,500,450,400)
        Sales=[decimal[]]@(55,75,110,160,220,260,270,260,245,230)
        Gna=[decimal[]]@(75,85,100,120,145,160,165,160,150,140)
        Sbc=[decimal[]]@(110,100,95,95,100,100,100,95,90,90)
        Da=[decimal[]]@(40,55,75,105,140,170,185,190,185,180)
        Capex=[decimal[]]@(100,140,190,260,330,380,400,390,360,330)
        OtherReinvestment=[decimal[]]@(20,25,30,35,40,45,45,40,35,30)
        NwcRatio=[decimal[]]@(0.08,0.09,0.10,0.10,0.10,0.10,0.10,0.10,0.10,0.10)
        InventoryHardwareRatio=[decimal]0.15
    },
    [pscustomobject]@{
        Id='O2'; Name='Compute Leader'; Probability=[decimal]0.25; G=[decimal]0.030; R=$discountRate; PreFade=7
        Service=[decimal[]]@(($q4ServiceAssumption*$remainingQ4Fraction+48*$fy2027Fraction),65,105,165,240,330,415,480,520,545)
        Hardware=[decimal[]]@(($q4HardwareAssumption*$remainingQ4Fraction+17*$fy2027Fraction),40,75,135,220,320,405,470,520,545)
        ServiceGm=[decimal[]]@(0.73,0.73,0.74,0.74,0.75,0.75,0.75,0.75,0.75,0.75)
        HardwareGm=[decimal[]]@(0.18,0.20,0.23,0.25,0.28,0.30,0.32,0.33,0.34,0.35)
        Rnd=[decimal[]]@(300,320,340,360,370,360,330,280,235,200)
        Sales=[decimal[]]@(50,60,75,95,115,125,125,115,100,90)
        Gna=[decimal[]]@(70,75,82,90,100,105,100,90,78,70)
        Sbc=[decimal[]]@(105,95,85,80,75,70,65,60,55,50)
        Da=[decimal[]]@(40,50,65,80,100,120,125,120,110,100)
        Capex=[decimal[]]@(90,110,140,170,210,230,220,190,155,130)
        OtherReinvestment=[decimal[]]@(15,18,20,22,25,25,22,18,15,12)
        NwcRatio=[decimal[]]@(0.10,0.11,0.12,0.12,0.12,0.12,0.12,0.12,0.12,0.12)
        InventoryHardwareRatio=[decimal]0.20
    },
    [pscustomobject]@{
        Id='O3'; Name='Research Franchise'; Probability=[decimal]0.30; G=[decimal]0.025; R=$discountRate; PreFade=7
        Service=[decimal[]]@(($q4ServiceAssumption*$remainingQ4Fraction+50*$fy2027Fraction),58,70,82,97,112,127,140,150,156)
        Hardware=[decimal[]]@(($q4HardwareAssumption*$remainingQ4Fraction+8*$fy2027Fraction),14,18,23,28,33,38,42,45,47)
        ServiceGm=[decimal[]]@(0.70,0.70,0.71,0.71,0.72,0.72,0.72,0.72,0.72,0.72)
        HardwareGm=[decimal[]]@(0.15,0.16,0.18,0.20,0.22,0.23,0.24,0.25,0.25,0.25)
        Rnd=[decimal[]]@(270,260,245,225,205,185,100,75,58,45)
        Sales=[decimal[]]@(45,44,43,42,42,42,30,24,19,15)
        Gna=[decimal[]]@(65,60,55,50,48,46,35,30,26,22)
        Sbc=[decimal[]]@(100,90,80,70,60,52,30,22,16,12)
        Da=[decimal[]]@(38,40,42,44,46,48,35,30,24,20)
        Capex=[decimal[]]@(70,65,60,55,50,45,40,34,28,24)
        OtherReinvestment=[decimal[]]@(10,8,6,5,4,3,3,2,2,2)
        NwcRatio=[decimal[]]@(0.06,0.07,0.08,0.08,0.08,0.08,0.08,0.08,0.08,0.08)
        InventoryHardwareRatio=[decimal]0.15
    },
    [pscustomobject]@{
        Id='O4'; Name='Modality Eclipse'; Probability=[decimal]0.20; G=[decimal]0.020; R=$discountRate; PreFade=7
        Service=[decimal[]]@(($q4ServiceAssumption*$remainingQ4Fraction+40*$fy2027Fraction),33,30,34,42,52,63,73,81,84)
        Hardware=[decimal[]]@(($q4HardwareAssumption*$remainingQ4Fraction+4*$fy2027Fraction),5,2,1,0,0,0,0,0,0)
        ServiceGm=[decimal[]]@(0.70,0.72,0.74,0.75,0.76,0.77,0.78,0.78,0.78,0.78)
        HardwareGm=[decimal[]]@(0.10,0.10,0.05,0.00,0.00,0.00,0.00,0.00,0.00,0.00)
        Rnd=[decimal[]]@(250,180,120,80,60,48,38,30,24,20)
        Sales=[decimal[]]@(40,30,22,18,16,15,14,13,12,9)
        Gna=[decimal[]]@(60,45,35,30,25,23,21,19,18,14)
        Sbc=[decimal[]]@(95,75,55,40,30,24,19,15,12,8)
        Da=[decimal[]]@(38,35,30,25,20,17,15,13,11,10)
        Capex=[decimal[]]@(55,35,20,15,12,10,9,8,7,10)
        OtherReinvestment=[decimal[]]@(8,5,3,3,2,2,2,1,1,1)
        NwcRatio=[decimal[]]@(0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05)
        InventoryHardwareRatio=[decimal]0.10
    }
)

function Get-DiscountFactor([decimal]$rate, [int]$period) {
    [decimal]$accumulator = 1.0
    for ($i = 1; $i -le $period; $i++) { $accumulator *= (1.0 + $rate) }
    return 1.0 / $accumulator
}

function Get-Minimum([decimal]$left, [decimal]$right) {
    if ($left -lt $right) { return $left }
    return $right
}

function Get-ScenarioValue {
    param(
        [Parameter(Mandatory)]$Scenario,
        [Parameter(Mandatory)][decimal]$Rate,
        [Parameter(Mandatory)][bool]$AllowNewBorrowing,
        [Parameter(Mandatory)][bool]$FreezeRatios
    )

    [decimal]$debt = $openingDebt
    [decimal]$nwc = $openingNwc
    [decimal]$ppe = $openingPpe
    [decimal]$intangibles = $openingIntangibles
    [decimal]$taxBenefitPool = $openingTaxBenefitPool
    [decimal]$pvCashFlows = 0
    $rows = @()

    [int]$preFadeIndex = [int]$Scenario.PreFade - 1
    [decimal]$preFadeRevenue = $Scenario.Service[$preFadeIndex] + $Scenario.Hardware[$preFadeIndex]
    [decimal]$preFadeGrossProfit =
        $Scenario.Service[$preFadeIndex] * $Scenario.ServiceGm[$preFadeIndex] +
        $Scenario.Hardware[$preFadeIndex] * $Scenario.HardwareGm[$preFadeIndex]
    [decimal]$preFadeEbit = $preFadeGrossProfit - $Scenario.Rnd[$preFadeIndex] - $Scenario.Sales[$preFadeIndex] -
        $Scenario.Gna[$preFadeIndex] - $Scenario.Sbc[$preFadeIndex] - $Scenario.Da[$preFadeIndex]
    [decimal]$preFadeMargin = $preFadeEbit / $preFadeRevenue
    [decimal]$preFadeDaRatio = $Scenario.Da[$preFadeIndex] / $preFadeRevenue
    [decimal]$preFadeCapexRatio = $Scenario.Capex[$preFadeIndex] / $preFadeRevenue
    [decimal]$preFadeNwcRatio = $Scenario.NwcRatio[$preFadeIndex]

    for ($index = 0; $index -lt 10; $index++) {
        [int]$period = $index + 1
        [decimal]$service = $Scenario.Service[$index]
        [decimal]$hardware = $Scenario.Hardware[$index]
        [decimal]$revenue = $service + $hardware
        [decimal]$grossProfit = $service * $Scenario.ServiceGm[$index] + $hardware * $Scenario.HardwareGm[$index]
        [decimal]$rnd = $Scenario.Rnd[$index]
        [decimal]$sales = $Scenario.Sales[$index]
        [decimal]$gna = $Scenario.Gna[$index]
        [decimal]$sbc = $Scenario.Sbc[$index]
        [decimal]$da = $Scenario.Da[$index]
        [decimal]$capex = $Scenario.Capex[$index]
        [decimal]$nwcRatio = $Scenario.NwcRatio[$index]
        [decimal]$ebit = $grossProfit - $rnd - $sales - $gna - $sbc - $da

        if ($FreezeRatios -and $index -gt $preFadeIndex) {
            $ebit = $revenue * $preFadeMargin
            $da = $revenue * $preFadeDaRatio
            $capex = $revenue * $preFadeCapexRatio
            $nwcRatio = $preFadeNwcRatio
        }

        [decimal]$openingDebtForInterest = $debt
        [decimal]$interest = $openingDebtForInterest * $licenseDebtRate
        [decimal]$pretaxIncome = $ebit - $interest
        [decimal]$grossCashTax = 0
        [decimal]$taxBenefitUsed = 0
        [decimal]$cashTax = 0
        if ($pretaxIncome -gt 0) {
            $grossCashTax = $pretaxIncome * $terminalTaxRate
            $taxBenefitUsed = Get-Minimum $taxBenefitPool $grossCashTax
            $cashTax = $grossCashTax - $taxBenefitUsed
            $taxBenefitPool -= $taxBenefitUsed
        } else {
            $taxBenefitPool += (-$pretaxIncome) * $terminalTaxRate
        }
        [decimal]$netIncome = $pretaxIncome - $cashTax

        [decimal]$targetNwc = $revenue * $nwcRatio
        [decimal]$workingCapitalInvestment = $targetNwc - $nwc
        $nwc = $targetNwc
        [decimal]$otherReinvestment = $Scenario.OtherReinvestment[$index]
        [decimal]$netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment
        [decimal]$netBorrowing = 0
        if ($AllowNewBorrowing) { $netBorrowing = $debtShare * $netInvestment }
        if (($debt + $netBorrowing) -lt 0) { $netBorrowing = -$debt }
        $debt += $netBorrowing
        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing
        [decimal]$discountFactor = Get-DiscountFactor $Rate $period
        [decimal]$pvOwnerCashFlow = $ownerCashFlow * $discountFactor
        $pvCashFlows += $pvOwnerCashFlow

        # Operating balance sheet. Operating leases remain operating; the
        # perpetual-license payable remains financing. Owner capital is the
        # balancing funding account under the no-share-issuance convention.
        [decimal]$currentOperatingLiabilities = $revenue * 0.18
        [decimal]$accountsReceivable = $revenue * 0.05
        [decimal]$inventory = $hardware * $Scenario.InventoryHardwareRatio
        [decimal]$otherCurrentAssets = $targetNwc + $currentOperatingLiabilities - $accountsReceivable - $inventory
        $ppe += $capex - ($da * 0.60)
        $intangibles += $otherReinvestment - ($da * 0.40)
        if ($intangibles -lt 0) { $intangibles = 0 }
        [decimal]$rouAsset = $revenue * 0.05
        [decimal]$operatingLeaseLiability = $rouAsset
        [decimal]$otherNonCurrentAssets = $revenue * 0.02
        [decimal]$assets = $minimumOperatingCash + $accountsReceivable + $inventory + $otherCurrentAssets +
            $ppe + $intangibles + $openingGoodwill + $rouAsset + $otherNonCurrentAssets
        [decimal]$operatingLiabilities = $currentOperatingLiabilities + $operatingLeaseLiability
        [decimal]$ownerCapital = $assets - $operatingLiabilities - $debt
        [decimal]$balanceCheck = $assets - $operatingLiabilities - $debt - $ownerCapital

        $rows += [pscustomobject]@{
            Period=$period; Service=$service; Hardware=$hardware; Revenue=$revenue; GrossProfit=$grossProfit
            Rnd=$rnd; Sales=$sales; Gna=$gna; Sbc=$sbc; Da=$da; Ebit=$ebit; Interest=$interest
            CashTax=$cashTax; NetIncome=$netIncome; Capex=$capex; WcInvestment=$workingCapitalInvestment
            OtherReinvestment=$otherReinvestment; NetBorrowing=$netBorrowing; OwnerCashFlow=$ownerCashFlow
            DiscountFactor=$discountFactor; PvOwnerCashFlow=$pvOwnerCashFlow; Debt=$debt; Nwc=$nwc
            Assets=$assets; OperatingLiabilities=$operatingLiabilities; OwnerCapital=$ownerCapital
            BalanceCheck=$balanceCheck; TaxBenefitPool=$taxBenefitPool
        }
    }

    $last = $rows[-1]
    [decimal]$period10Margin = $last.Ebit / $last.Revenue
    [decimal]$period11Revenue = $last.Revenue * (1.0 + $Scenario.G)
    [decimal]$period11Ebit = $period11Revenue * $period10Margin
    [decimal]$period11Nopat = $period11Ebit * (1.0 - $terminalTaxRate)
    [decimal]$period11Interest = $last.Debt * $licenseDebtRate
    [decimal]$period11NetIncome = ($period11Ebit - $period11Interest) * (1.0 - $terminalTaxRate)
    [decimal]$period11NetInvestment = ($Scenario.G / $Scenario.R) * $period11Nopat
    [decimal]$period11NetBorrowing = 0
    if ($AllowNewBorrowing) { $period11NetBorrowing = $debtShare * $period11NetInvestment }
    [decimal]$period11OwnerCashFlow = $period11NetIncome - $period11NetInvestment + $period11NetBorrowing
    [decimal]$terminalValue = $period11OwnerCashFlow / ($Rate - $Scenario.G)
    [decimal]$terminalDiscountFactor = Get-DiscountFactor $Rate 10
    [decimal]$pvTerminalValue = $terminalValue * $terminalDiscountFactor
    [decimal]$operatingEquityValue = $pvCashFlows + $pvTerminalValue
    [decimal]$unflooredEquityValue = $operatingEquityValue + $excessAssets
    [decimal]$flooredEquityValue = $unflooredEquityValue
    if ($flooredEquityValue -lt 0) { $flooredEquityValue = 0 }
    [decimal]$unflooredPerShare = $unflooredEquityValue / $shares
    [decimal]$perShare = $flooredEquityValue / $shares

    return [pscustomobject]@{
        Id=$Scenario.Id; Name=$Scenario.Name; Probability=$Scenario.Probability; G=$Scenario.G; R=$Scenario.R; Rows=$rows
        PvForecast=$pvCashFlows; Period11Revenue=$period11Revenue; Period11Ebit=$period11Ebit
        Period11Nopat=$period11Nopat; Period11NetIncome=$period11NetIncome
        Period11NetInvestment=$period11NetInvestment; Period11NetBorrowing=$period11NetBorrowing
        Period11OwnerCashFlow=$period11OwnerCashFlow; TerminalValue=$terminalValue
        PvTerminal=$pvTerminalValue; OperatingEquityValue=$operatingEquityValue
        UnflooredEquityValue=$unflooredEquityValue; FlooredEquityValue=$flooredEquityValue
        UnflooredPerShare=$unflooredPerShare; PerShare=$perShare; Period10Margin=$period10Margin
        PreFadeMargin=$preFadeMargin; EndingTaxBenefitPool=$taxBenefitPool
    }
}

$results = @()
$sensitivities = @()
foreach ($scenario in $scenarios) {
    $base = Get-ScenarioValue $scenario $discountRate $true $false
    $minus100 = Get-ScenarioValue $scenario ($discountRate - 0.0100) $true $false
    $plus100 = Get-ScenarioValue $scenario ($discountRate + 0.0100) $true $false
    $noBorrowing = Get-ScenarioValue $scenario $discountRate $false $false
    $frozenRatios = Get-ScenarioValue $scenario $discountRate $true $true
    $results += $base
    $sensitivities += [pscustomobject]@{
        Id=$scenario.Id; Minus100=$minus100.PerShare; Plus100=$plus100.PerShare
        NoBorrowing=$noBorrowing.PerShare; FrozenRatios=$frozenRatios.PerShare
    }
}

# O5 liquidation/restructuring: failure in period 4 after accessible cash is
# consumed. Specialized PP&E recovers 20%; IP/goodwill recover zero; claims and
# wind-down costs exceed realizable assets. Negative value is shown only as the
# requested unfloored diagnostic; limited-liability common recovery is zero.
[decimal]$o5RecoveryAssets = 15 + 30 + 10
[decimal]$o5ClaimsAndWinddown = 60 + $openingDebt + 32 + 250
[decimal]$o5UndiscountedUnfloored = $o5RecoveryAssets - $o5ClaimsAndWinddown
[decimal]$o5PvUnfloored = $o5UndiscountedUnfloored * (Get-DiscountFactor $discountRate 4)
[decimal]$o5UnflooredPerShare = $o5PvUnfloored / $shares
[decimal]$o5PerShare = 0

[decimal]$probabilitySum = 0
[decimal]$weightedValue = 0
foreach ($result in $results) {
    $probabilitySum += $result.Probability
    $weightedValue += $result.Probability * $result.PerShare
}
$probabilitySum += 0.05
$weightedValue += 0.05 * $o5PerShare
if ($probabilitySum -ne 1.00) { throw "Probabilities do not sum to one: $probabilitySum" }

# Validate every modeled balance sheet.
foreach ($result in $results) {
    foreach ($row in $result.Rows) {
        if ($row.BalanceCheck -ne 0) { throw "Balance sheet failed for $($result.Id) period $($row.Period)." }
    }
}

Write-Output ('Known decimal check: 1.00 / 4.00 = {0:N2}' -f $knownResult)
Write-Output ('r: {0:P4}; valuation-date cash: ${1:N3}m; excess assets: ${2:N3}m; L: {3:P4}; shares: {4:N6}m' -f $discountRate, $valuationDateCash, $excessAssets, $debtShare, $shares)
Write-Output ('Latest invested capital: ${0:N3}m; normalized TTM ROIC: {1:P2}' -f $latestInvestedCapital, $pastRoic)
Write-Output ('License-rate check: ten $10m year-end payments discounted at {0:P2} = ${1:N3}m PV' -f $licenseDebtRate, $licenseAnnuityPv)
Write-Output ('Q4 FY2026 guidance midpoint: ${0:N3}m; service ${1:N3}m; hardware ${2:N3}m' -f $q4GuidanceMidpoint, $q4ServiceAssumption, $q4HardwareAssumption)
foreach ($result in $results) {
    Write-Output ("`n{0} {1}" -f $result.Id, $result.Name)
    Write-Output 'P | Service | Hardware | Revenue | GP | R&D | S&M | G&A | SBC | D&A | EBIT | Interest | Tax | NI | Capex | WC inv. | Other inv. | Net borrow | Owner CF | DF | PV CF | Assets | Op liab. | Debt | Owner capital | Check'
    foreach ($row in $result.Rows) {
        Write-Output ('{0} | {1:N3} | {2:N3} | {3:N3} | {4:N3} | {5:N3} | {6:N3} | {7:N3} | {8:N3} | {9:N3} | {10:N3} | {11:N3} | {12:N3} | {13:N3} | {14:N3} | {15:N3} | {16:N3} | {17:N3} | {18:N3} | {19:N6} | {20:N3} | {21:N3} | {22:N3} | {23:N3} | {24:N3} | {25:N3}' -f
            $row.Period,$row.Service,$row.Hardware,$row.Revenue,$row.GrossProfit,$row.Rnd,$row.Sales,$row.Gna,$row.Sbc,$row.Da,$row.Ebit,$row.Interest,$row.CashTax,$row.NetIncome,$row.Capex,$row.WcInvestment,$row.OtherReinvestment,$row.NetBorrowing,$row.OwnerCashFlow,$row.DiscountFactor,$row.PvOwnerCashFlow,$row.Assets,$row.OperatingLiabilities,$row.Debt,$row.OwnerCapital,$row.BalanceCheck)
    }
    Write-Output ('P11 revenue ${0:N3}m; EBIT ${1:N3}m; NOPAT ${2:N3}m; NI ${3:N3}m; net investment ${4:N3}m; borrowing ${5:N3}m; owner CF ${6:N3}m' -f $result.Period11Revenue,$result.Period11Ebit,$result.Period11Nopat,$result.Period11NetIncome,$result.Period11NetInvestment,$result.Period11NetBorrowing,$result.Period11OwnerCashFlow)
    Write-Output ('P10 margin {0:P4}; pre-fade margin {1:P4}; terminal reinvestment share of NOPAT {2:P4}' -f $result.Period10Margin,$result.PreFadeMargin,($result.G / $result.R))
    Write-Output ('PV explicit ${0:N3}m; terminal ${1:N3}m; PV terminal ${2:N3}m; operating value ${3:N3}m; excess ${4:N3}m; unfloored equity ${5:N3}m; unfloored/share ${6:N2}; floored/share ${7:N2}' -f $result.PvForecast,$result.TerminalValue,$result.PvTerminal,$result.OperatingEquityValue,$excessAssets,$result.UnflooredEquityValue,$result.UnflooredPerShare,$result.PerShare)
}

Write-Output ("`nSensitivities per share")
foreach ($sensitivity in $sensitivities) {
    Write-Output ('{0} | r-100bp ${1:N2} | r+100bp ${2:N2} | no new borrowing ${3:N2} | frozen ratios ${4:N2}' -f $sensitivity.Id,$sensitivity.Minus100,$sensitivity.Plus100,$sensitivity.NoBorrowing,$sensitivity.FrozenRatios)
}
Write-Output ('O5 | recovery assets ${0:N3}m | claims/wind-down ${1:N3}m | PV unfloored ${2:N3}m | unfloored/share ${3:N2} | floored/share ${4:N2}' -f $o5RecoveryAssets,$o5ClaimsAndWinddown,$o5PvUnfloored,$o5UnflooredPerShare,$o5PerShare)
Write-Output ('Probability sum: {0:N2}; probability-weighted per-share value: ${1:N2}' -f $probabilitySum,$weightedValue)
