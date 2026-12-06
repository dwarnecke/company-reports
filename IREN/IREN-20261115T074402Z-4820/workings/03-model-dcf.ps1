# IREN model-stage outcome DCFs
# Valuation date: November 15, 2026. Units: USD millions except per-share data,
# percentages, IT MW, and revenue per IT MW.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Required decimal-arithmetic test.
$test = ([decimal]1.25 + [decimal]2.75) / [decimal]2
if ($test -ne [decimal]2) { throw 'Decimal arithmetic test failed' }

# Common constants. Rates are entered as decimals with no intermediate rounding.
$treasury10Y = [decimal]0.0515       # U.S. Treasury, November 13, 2026
$impliedErp = [decimal]0.0441        # Damodaran, November 1, 2026
$r = $treasury10Y + $impliedErp
$valuationDate = [datetime]'2026-11-15'
$shares = [decimal]618.353348        # research gross diluted planning count, including convertible shares
$excessAssets = [decimal]2522
$balanceSheetDebt = [decimal]10208   # carrying debt plus finance leases; used for L
$convertiblePrincipalTreatedAsShares = [decimal]6745
$openingDebt = $balanceSheetDebt - $convertiblePrincipalTreatedAsShares
$openingPpe = [decimal]12344
$openingOtherOperatingAssets = [decimal]1818
$openingDeferredRevenue = [decimal]2544
$minimumOperatingCash = [decimal]1000
$latestTotalAssets = [decimal]20613
$latestTotalLiabilities = [decimal]15497
$latestNonOperatingAssets = [decimal]2522 + [decimal]410 + [decimal]70 + [decimal]1
$latestNonDebtLiabilities = $latestTotalLiabilities - $balanceSheetDebt
$openingInvestedCapital = $latestTotalAssets - $latestNonOperatingAssets - $latestNonDebtLiabilities
$openingOrdinaryNwc = $openingInvestedCapital - $minimumOperatingCash - $openingPpe -
    $openingOtherOperatingAssets + $openingDeferredRevenue
$L = $balanceSheetDebt / $openingInvestedCapital
$openingTaxLossCarryforward = [decimal]1731.7
$taxRate = [decimal]0.21

function D([string]$x) { return [decimal]$x }

function New-Outcome {
    param(
        [string]$Id,
        [string]$Name,
        [decimal]$Probability,
        [decimal]$TerminalGrowth,
        [decimal[]]$Mw,
        [decimal[]]$RevenuePerMw,
        [decimal[]]$MiningRevenue,
        [decimal[]]$DirectCostRate,
        [decimal[]]$CashOpexRate,
        [decimal[]]$SbcRate,
        [decimal[]]$DaRate,
        [decimal[]]$Capex,
        [decimal[]]$OrdinaryNwcRate,
        [decimal[]]$DeferredRevenue,
        [decimal[]]$OtherReinvestment,
        [decimal[]]$OtherAmortRate,
        [decimal[]]$DebtShare,
        [decimal[]]$InterestRate,
        [int]$PreFadePeriod
    )
    $arrays = @($Mw,$RevenuePerMw,$MiningRevenue,$DirectCostRate,$CashOpexRate,$SbcRate,
        $DaRate,$Capex,$OrdinaryNwcRate,$DeferredRevenue,$OtherReinvestment,
        $OtherAmortRate,$DebtShare,$InterestRate)
    foreach ($a in $arrays) { if ($a.Count -ne 10) { throw "$Id input array does not contain 10 periods" } }
    return [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability; G=$TerminalGrowth; Mw=$Mw;
        RevenuePerMw=$RevenuePerMw; MiningRevenue=$MiningRevenue; DirectCostRate=$DirectCostRate;
        CashOpexRate=$CashOpexRate; SbcRate=$SbcRate; DaRate=$DaRate; Capex=$Capex;
        OrdinaryNwcRate=$OrdinaryNwcRate; DeferredRevenue=$DeferredRevenue;
        OtherReinvestment=$OtherReinvestment; OtherAmortRate=$OtherAmortRate;
        DebtShare=$DebtShare; InterestRate=$InterestRate; PreFadePeriod=$PreFadePeriod
    }
}

$outcomes = @(
    (New-Outcome -Id 'O1' -Name 'Platform compounding' -Probability (D '0.32') -TerminalGrowth (D '0.025') `
        -Mw ((D '250'),(D '620'),(D '850'),(D '1000'),(D '1100'),(D '1180'),(D '1240'),(D '1280'),(D '1310'),(D '1335')) `
        -RevenuePerMw ((D '18.5'),(D '19.3'),(D '19.5'),(D '19.2'),(D '18.8'),(D '18.4'),(D '18.0'),(D '17.7'),(D '17.5'),(D '17.4')) `
        -MiningRevenue ((D '20'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
        -DirectCostRate ((D '0.14'),(D '0.14'),(D '0.145'),(D '0.15'),(D '0.155'),(D '0.16'),(D '0.165'),(D '0.17'),(D '0.175'),(D '0.18')) `
        -CashOpexRate ((D '0.14'),(D '0.11'),(D '0.10'),(D '0.09'),(D '0.085'),(D '0.085'),(D '0.09'),(D '0.095'),(D '0.10'),(D '0.10')) `
        -SbcRate ((D '0.075'),(D '0.05'),(D '0.04'),(D '0.035'),(D '0.03'),(D '0.028'),(D '0.027'),(D '0.026'),(D '0.025'),(D '0.025')) `
        -DaRate ((D '0.40'),(D '0.42'),(D '0.43'),(D '0.43'),(D '0.425'),(D '0.42'),(D '0.415'),(D '0.41'),(D '0.405'),(D '0.40')) `
        -Capex ((D '14000'),(D '11000'),(D '10000'),(D '10000'),(D '10000'),(D '10200'),(D '10400'),(D '10600'),(D '10800'),(D '11000')) `
        -OrdinaryNwcRate ((D '0.05'),(D '0.05'),(D '0.05'),(D '0.05'),(D '0.05'),(D '0.05'),(D '0.05'),(D '0.05'),(D '0.05'),(D '0.05')) `
        -DeferredRevenue ((D '3500'),(D '4300'),(D '4800'),(D '5000'),(D '5100'),(D '5200'),(D '5300'),(D '5400'),(D '5500'),(D '5600')) `
        -OtherReinvestment ((D '46.45'),(D '119.66'),(D '165.75'),(D '192'),(D '206.8'),(D '217.12'),(D '223.2'),(D '226.56'),(D '229.25'),(D '232.29')) `
        -OtherAmortRate ((D '0.005'),(D '0.005'),(D '0.005'),(D '0.005'),(D '0.005'),(D '0.005'),(D '0.005'),(D '0.005'),(D '0.005'),(D '0.005')) `
        -DebtShare ((D '0.60'),(D '0.60'),(D '0.60'),(D '0.60'),(D '0.60'),(D '0.60'),(D '0.60'),(D '0.60'),(D '0.60'),(D '0.60')) `
        -InterestRate ((D '0.085'),(D '0.08'),(D '0.075'),(D '0.07'),(D '0.07'),(D '0.07'),(D '0.07'),(D '0.07'),(D '0.07'),(D '0.07')) `
        -PreFadePeriod 5),
    (New-Outcome -Id 'O2' -Name 'Contract harvest' -Probability (D '0.38') -TerminalGrowth (D '0.015') `
        -Mw ((D '210'),(D '300'),(D '300'),(D '295'),(D '290'),(D '285'),(D '280'),(D '278'),(D '278'),(D '280')) `
        -RevenuePerMw ((D '18.2'),(D '17.5'),(D '16.5'),(D '15.5'),(D '14.8'),(D '14.3'),(D '14.0'),(D '13.8'),(D '13.7'),(D '13.7')) `
        -MiningRevenue ((D '20'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
        -DirectCostRate ((D '0.14'),(D '0.145'),(D '0.15'),(D '0.16'),(D '0.17'),(D '0.18'),(D '0.19'),(D '0.20'),(D '0.20'),(D '0.20')) `
        -CashOpexRate ((D '0.16'),(D '0.13'),(D '0.12'),(D '0.12'),(D '0.12'),(D '0.12'),(D '0.12'),(D '0.12'),(D '0.12'),(D '0.12')) `
        -SbcRate ((D '0.09'),(D '0.06'),(D '0.05'),(D '0.045'),(D '0.04'),(D '0.035'),(D '0.03'),(D '0.03'),(D '0.03'),(D '0.03')) `
        -DaRate ((D '0.42'),(D '0.46'),(D '0.48'),(D '0.48'),(D '0.46'),(D '0.44'),(D '0.42'),(D '0.40'),(D '0.38'),(D '0.37')) `
        -Capex ((D '9000'),(D '3000'),(D '1500'),(D '1000'),(D '800'),(D '800'),(D '1000'),(D '1200'),(D '1400'),(D '1550')) `
        -OrdinaryNwcRate ((D '0.05'),(D '0.05'),(D '0.05'),(D '0.05'),(D '0.05'),(D '0.05'),(D '0.05'),(D '0.05'),(D '0.05'),(D '0.05')) `
        -DeferredRevenue ((D '3200'),(D '2800'),(D '2200'),(D '1600'),(D '1100'),(D '800'),(D '650'),(D '600'),(D '600'),(D '600')) `
        -OtherReinvestment ((D '19.21'),(D '26.25'),(D '24.75'),(D '22.8625'),(D '21.46'),(D '20.3775'),(D '19.6'),(D '19.182'),(D '19.043'),(D '19.18')) `
        -OtherAmortRate ((D '0.005'),(D '0.005'),(D '0.005'),(D '0.005'),(D '0.005'),(D '0.005'),(D '0.005'),(D '0.005'),(D '0.005'),(D '0.005')) `
        -DebtShare ((D '0.60'),(D '0.60'),(D '0.60'),(D '0.60'),(D '0.60'),(D '0.60'),(D '0.60'),(D '0.60'),(D '0.60'),(D '0.60')) `
        -InterestRate ((D '0.085'),(D '0.08'),(D '0.075'),(D '0.07'),(D '0.07'),(D '0.07'),(D '0.07'),(D '0.07'),(D '0.07'),(D '0.07')) `
        -PreFadePeriod 5),
    (New-Outcome -Id 'O3' -Name 'Renewal squeeze' -Probability (D '0.15') -TerminalGrowth (D '0.01') `
        -Mw ((D '210'),(D '300'),(D '300'),(D '285'),(D '250'),(D '210'),(D '180'),(D '165'),(D '160'),(D '160')) `
        -RevenuePerMw ((D '18.2'),(D '17.5'),(D '15.0'),(D '12.0'),(D '10.0'),(D '9.0'),(D '8.5'),(D '8.0'),(D '8.0'),(D '8.1')) `
        -MiningRevenue ((D '20'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
        -DirectCostRate ((D '0.14'),(D '0.145'),(D '0.16'),(D '0.18'),(D '0.22'),(D '0.25'),(D '0.28'),(D '0.30'),(D '0.30'),(D '0.29')) `
        -CashOpexRate ((D '0.17'),(D '0.14'),(D '0.14'),(D '0.15'),(D '0.16'),(D '0.17'),(D '0.18'),(D '0.18'),(D '0.175'),(D '0.17')) `
        -SbcRate ((D '0.09'),(D '0.06'),(D '0.05'),(D '0.04'),(D '0.035'),(D '0.03'),(D '0.03'),(D '0.03'),(D '0.03'),(D '0.03')) `
        -DaRate ((D '0.42'),(D '0.48'),(D '0.52'),(D '0.54'),(D '0.52'),(D '0.48'),(D '0.43'),(D '0.38'),(D '0.34'),(D '0.32')) `
        -Capex ((D '8000'),(D '2500'),(D '1000'),(D '600'),(D '500'),(D '500'),(D '500'),(D '500'),(D '500'),(D '500')) `
        -OrdinaryNwcRate ((D '0.05'),(D '0.05'),(D '0.05'),(D '0.05'),(D '0.05'),(D '0.05'),(D '0.05'),(D '0.05'),(D '0.05'),(D '0.05')) `
        -DeferredRevenue ((D '3200'),(D '2500'),(D '1800'),(D '1100'),(D '600'),(D '300'),(D '200'),(D '150'),(D '130'),(D '130')) `
        -OtherReinvestment ((D '19.21'),(D '26.25'),(D '-400'),(D '-400'),(D '-300'),(D '-200'),(D '0'),(D '0'),(D '0'),(D '0')) `
        -OtherAmortRate ((D '0.005'),(D '0.005'),(D '0.005'),(D '0.005'),(D '0.005'),(D '0.005'),(D '0.005'),(D '0.005'),(D '0.005'),(D '0.005')) `
        -DebtShare ((D '0.60'),(D '0.60'),$L,$L,$L,$L,$L,$L,$L,$L) `
        -InterestRate ((D '0.085'),(D '0.08'),(D '0.075'),(D '0.07'),(D '0.07'),(D '0.07'),(D '0.07'),(D '0.07'),(D '0.07'),(D '0.07')) `
        -PreFadePeriod 5),
    (New-Outcome -Id 'O4' -Name 'Delivery breach' -Probability (D '0.10') -TerminalGrowth (D '0.01') `
        -Mw ((D '100'),(D '160'),(D '200'),(D '210'),(D '205'),(D '200'),(D '195'),(D '190'),(D '188'),(D '188')) `
        -RevenuePerMw ((D '15.0'),(D '14.0'),(D '14.0'),(D '13.5'),(D '13.0'),(D '12.5'),(D '12.0'),(D '11.8'),(D '11.8'),(D '11.9')) `
        -MiningRevenue ((D '20'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
        -DirectCostRate ((D '0.25'),(D '0.22'),(D '0.20'),(D '0.20'),(D '0.21'),(D '0.22'),(D '0.23'),(D '0.24'),(D '0.24'),(D '0.24')) `
        -CashOpexRate ((D '0.30'),(D '0.22'),(D '0.18'),(D '0.16'),(D '0.15'),(D '0.15'),(D '0.15'),(D '0.15'),(D '0.15'),(D '0.15')) `
        -SbcRate ((D '0.10'),(D '0.07'),(D '0.05'),(D '0.04'),(D '0.035'),(D '0.03'),(D '0.03'),(D '0.03'),(D '0.03'),(D '0.03')) `
        -DaRate ((D '0.90'),(D '0.70'),(D '0.55'),(D '0.48'),(D '0.44'),(D '0.40'),(D '0.37'),(D '0.35'),(D '0.33'),(D '0.32')) `
        -Capex ((D '5000'),(D '1000'),(D '600'),(D '500'),(D '500'),(D '600'),(D '700'),(D '800'),(D '900'),(D '1000')) `
        -OrdinaryNwcRate ((D '0.06'),(D '0.06'),(D '0.06'),(D '0.06'),(D '0.06'),(D '0.06'),(D '0.06'),(D '0.06'),(D '0.06'),(D '0.06')) `
        -DeferredRevenue ((D '2000'),(D '1000'),(D '600'),(D '400'),(D '300'),(D '250'),(D '220'),(D '200'),(D '200'),(D '200')) `
        -OtherReinvestment ((D '0'),(D '-800'),(D '-600'),(D '-200'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
        -OtherAmortRate ((D '0.005'),(D '0.005'),(D '0.005'),(D '0.005'),(D '0.005'),(D '0.005'),(D '0.005'),(D '0.005'),(D '0.005'),(D '0.005')) `
        -DebtShare ((D '0'),(D '1'),(D '1'),(D '1'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
        -InterestRate ((D '0.105'),(D '0.10'),(D '0.09'),(D '0.08'),(D '0.08'),(D '0.075'),(D '0.07'),(D '0.07'),(D '0.07'),(D '0.07')) `
        -PreFadePeriod 5)
)

function Get-DiscountFactor([decimal]$rate,[int]$period) {
    $factor = [decimal]1
    1..$period | ForEach-Object { $factor = $factor * ([decimal]1 + $rate) }
    return $factor
}

function Invoke-OperatingOutcome {
    param([pscustomobject]$Outcome,[decimal]$DiscountRate,[bool]$ZeroNetBorrowing,[bool]$UsePreFadeTerminal)

    $rows = @()
    $openingDebtThisPeriod = $openingDebt
    $openingPpeThisPeriod = $openingPpe
    $openingOtherAssetsThisPeriod = $openingOtherOperatingAssets
    $openingNwcThisPeriod = $openingOrdinaryNwc
    $openingDeferredThisPeriod = $openingDeferredRevenue
    $nol = $openingTaxLossCarryforward
    $pvOwnerCash = [decimal]0

    for ($i=0; $i -lt 10; $i++) {
        $period = $i + 1
        $aiRevenue = $Outcome.Mw[$i] * $Outcome.RevenuePerMw[$i]
        $revenue = $aiRevenue + $Outcome.MiningRevenue[$i]
        $directCost = $revenue * $Outcome.DirectCostRate[$i]
        $cashOpex = $revenue * $Outcome.CashOpexRate[$i]
        $sbc = $revenue * $Outcome.SbcRate[$i]
        $da = $revenue * $Outcome.DaRate[$i]
        $otherAmort = $revenue * $Outcome.OtherAmortRate[$i]
        if ($otherAmort -gt $da) { throw "$($Outcome.Id) other amortization exceeds D&A" }
        $ppeDepreciation = $da - $otherAmort
        $ebit = $revenue - $directCost - $cashOpex - $sbc - $da
        $interest = $openingDebtThisPeriod * $Outcome.InterestRate[$i]
        $pretax = $ebit - $interest
        if ($pretax -gt [decimal]0) {
            $nolUsed = if ($nol -lt $pretax) { $nol } else { $pretax }
            $nol = $nol - $nolUsed
            $taxableAfterNol = $pretax - $nolUsed
            $tax = $taxableAfterNol * $taxRate
        } else {
            $nol = $nol - $pretax
            $tax = [decimal]0
        }
        $netIncome = $pretax - $tax
        $endingNwc = $revenue * $Outcome.OrdinaryNwcRate[$i]
        $endingDeferred = $Outcome.DeferredRevenue[$i]
        $wcInvestment = ($endingNwc - $openingNwcThisPeriod) - ($endingDeferred - $openingDeferredThisPeriod)
        $otherReinvestment = $Outcome.OtherReinvestment[$i]
        $netInvestment = $Outcome.Capex[$i] - $da + $wcInvestment + $otherReinvestment
        if ($ZeroNetBorrowing) {
            $netBorrowing = [decimal]0
        } else {
            $netBorrowing = $Outcome.DebtShare[$i] * $netInvestment
            if (($openingDebtThisPeriod + $netBorrowing) -lt [decimal]0) {
                $netBorrowing = -$openingDebtThisPeriod
            }
        }
        $endingDebt = $openingDebtThisPeriod + $netBorrowing
        $ownerCash = $netIncome + $da - $Outcome.Capex[$i] - $wcInvestment -
            $otherReinvestment + $netBorrowing
        $endingPpe = $openingPpeThisPeriod + $Outcome.Capex[$i] - $ppeDepreciation
        $endingOtherAssets = $openingOtherAssetsThisPeriod + $otherReinvestment - $otherAmort
        $endingInvestedCapital = $minimumOperatingCash + $endingPpe + $endingOtherAssets +
            $endingNwc - $endingDeferred
        $discountFactor = Get-DiscountFactor $DiscountRate $period
        $pv = $ownerCash / $discountFactor
        $pvOwnerCash += $pv
        $rows += [pscustomobject]@{
            Period=$period; EndDate=$valuationDate.AddYears($period).ToString('yyyy-MM-dd');
            Mw=$Outcome.Mw[$i]; RevenuePerMw=$Outcome.RevenuePerMw[$i]; AiRevenue=$aiRevenue;
            MiningRevenue=$Outcome.MiningRevenue[$i]; Revenue=$revenue; DirectCost=$directCost;
            CashOpex=$cashOpex; SBC=$sbc; DA=$da; EBIT=$ebit; Interest=$interest; Tax=$tax;
            NetIncome=$netIncome; Capex=$Outcome.Capex[$i]; WCInvestment=$wcInvestment;
            OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment;
            DebtShare=$Outcome.DebtShare[$i]; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash;
            OwnerCashMargin=if ($revenue -eq 0) {[decimal]0} else {$ownerCash/$revenue};
            EndPPE=$endingPpe; EndOrdinaryNWC=$endingNwc; EndDeferredRevenue=$endingDeferred;
            EndOtherOperatingAssets=$endingOtherAssets; EndDebt=$endingDebt;
            EndInvestedCapital=$endingInvestedCapital; PV=$pv; NOL=$nol
        }
        $openingDebtThisPeriod = $endingDebt
        $openingPpeThisPeriod = $endingPpe
        $openingOtherAssetsThisPeriod = $endingOtherAssets
        $openingNwcThisPeriod = $endingNwc
        $openingDeferredThisPeriod = $endingDeferred
    }

    $last = $rows[-1]
    $terminalIndex = if ($UsePreFadeTerminal) { $Outcome.PreFadePeriod - 1 } else { 9 }
    $terminalRevenue = $last.Revenue * ([decimal]1 + $Outcome.G)
    $terminalDirectCost = $terminalRevenue * $Outcome.DirectCostRate[$terminalIndex]
    $terminalCashOpex = $terminalRevenue * $Outcome.CashOpexRate[$terminalIndex]
    $terminalSbc = $terminalRevenue * $Outcome.SbcRate[$terminalIndex]
    $terminalDa = $terminalRevenue * $Outcome.DaRate[$terminalIndex]
    $terminalOtherAmort = $terminalRevenue * $Outcome.OtherAmortRate[$terminalIndex]
    $terminalEbit = $terminalRevenue - $terminalDirectCost - $terminalCashOpex - $terminalSbc - $terminalDa
    $terminalInterest = $last.EndDebt * $Outcome.InterestRate[$terminalIndex]
    $terminalPretax = $terminalEbit - $terminalInterest
    $terminalTax = if ($terminalPretax -gt [decimal]0) { $terminalPretax * $taxRate } else { [decimal]0 }
    $terminalNetIncome = $terminalPretax - $terminalTax
    $terminalCapexRate = $Outcome.Capex[$terminalIndex] / $rows[$terminalIndex].Revenue
    $terminalCapex = $terminalRevenue * $terminalCapexRate
    $terminalNwc = $terminalRevenue * $Outcome.OrdinaryNwcRate[$terminalIndex]
    $terminalDeferred = $last.EndDeferredRevenue * ([decimal]1 + $Outcome.G)
    $terminalWcInvestment = ($terminalNwc - $last.EndOrdinaryNWC) -
        ($terminalDeferred - $last.EndDeferredRevenue)
    $terminalOtherReinvestmentRate = $Outcome.OtherReinvestment[$terminalIndex] / $rows[$terminalIndex].Revenue
    $terminalOtherReinvestment = $terminalRevenue * $terminalOtherReinvestmentRate
    $terminalNetInvestment = $terminalCapex - $terminalDa + $terminalWcInvestment + $terminalOtherReinvestment
    if ($ZeroNetBorrowing) {
        $terminalNetBorrowing = [decimal]0
    } else {
        $terminalNetBorrowing = $Outcome.DebtShare[$terminalIndex] * $terminalNetInvestment
    }
    $terminalOwnerCash = $terminalNetIncome + $terminalDa - $terminalCapex -
        $terminalWcInvestment - $terminalOtherReinvestment + $terminalNetBorrowing
    if ($DiscountRate -le $Outcome.G) { throw 'Discount rate must exceed terminal growth' }
    $terminalValueAtT10 = $terminalOwnerCash / ($DiscountRate - $Outcome.G)
    $terminalPv = $terminalValueAtT10 / (Get-DiscountFactor $DiscountRate 10)
    $equityValue = $pvOwnerCash + $terminalPv + $excessAssets
    $perShareUnfloored = $equityValue / $shares
    $perShare = if ($perShareUnfloored -lt [decimal]0) { [decimal]0 } else { $perShareUnfloored }

    $terminalNopat = $terminalEbit * ([decimal]1 - $taxRate)
    $reinvestmentRate = if ($terminalNopat -eq 0) {[decimal]0} else {$terminalNetInvestment/$terminalNopat}
    $cashFlowRonic = if ($reinvestmentRate -eq 0) {[decimal]0} else {$Outcome.G/$reinvestmentRate}
    $terminalEndingPpe = $last.EndPPE + $terminalCapex - ($terminalDa - $terminalOtherAmort)
    $terminalEndingOtherAssets = $last.EndOtherOperatingAssets + $terminalOtherReinvestment - $terminalOtherAmort
    $terminalEndingInvestedCapital = $minimumOperatingCash + $terminalEndingPpe +
        $terminalEndingOtherAssets + $terminalNwc - $terminalDeferred
    $deltaInvestedCapital = $terminalEndingInvestedCapital - $last.EndInvestedCapital
    $balanceSheetReinvestmentRate = if ($terminalNopat -eq 0) {[decimal]0} else {$deltaInvestedCapital/$terminalNopat}
    $balanceSheetRonic = if ($balanceSheetReinvestmentRate -eq 0) {[decimal]0} else {$Outcome.G/$balanceSheetReinvestmentRate}

    return [pscustomobject]@{
        Outcome=$Outcome; Rows=$rows; PvOwnerCash=$pvOwnerCash; TerminalRevenue=$terminalRevenue;
        TerminalEbitMargin=$terminalEbit/$terminalRevenue; TerminalDA=$terminalDa;
        TerminalCapex=$terminalCapex; TerminalWCInvestment=$terminalWcInvestment;
        TerminalOtherReinvestment=$terminalOtherReinvestment; TerminalNetInvestment=$terminalNetInvestment;
        TerminalNetBorrowing=$terminalNetBorrowing; TerminalOwnerCash=$terminalOwnerCash;
        TerminalValueAtT10=$terminalValueAtT10; TerminalPV=$terminalPv; EquityValue=$equityValue;
        PerShareUnfloored=$perShareUnfloored; PerShare=$perShare; TerminalNOPAT=$terminalNopat;
        ReinvestmentRate=$reinvestmentRate; CashFlowRONIC=$cashFlowRonic;
        TerminalInvestedCapital=$terminalEndingInvestedCapital; DeltaInvestedCapital=$deltaInvestedCapital;
        BalanceSheetReinvestmentRate=$balanceSheetReinvestmentRate; BalanceSheetRONIC=$balanceSheetRonic
    }
}

function Round2([decimal]$x) { return [math]::Round($x,2) }
function Pct1([decimal]$x) { return [math]::Round($x*[decimal]100,1) }

"Decimal arithmetic test: (1.25 + 2.75) / 2 = $test"
"Constants"
"Treasury10Y=$treasury10Y"
"ImpliedERP=$impliedErp"
"r=$r"
"Shares_m=$shares"
"ExcessAssets_USDm=$excessAssets"
"OpeningInvestedCapital_USDm=$openingInvestedCapital"
"BalanceSheetDebtForL_USDm=$balanceSheetDebt"
"ConvertiblePrincipalTreatedAsShares_USDm=$convertiblePrincipalTreatedAsShares"
"OpeningDebtAfterIfConvertedTreatment_USDm=$openingDebt"
"L=$L"
"OpeningOrdinaryNWC_USDm=$openingOrdinaryNwc"

$results = @()
foreach ($o in $outcomes) {
    $base = Invoke-OperatingOutcome $o $r $false $false
    $zeroBorrowing = Invoke-OperatingOutcome $o $r $true $false
    $lowRate = Invoke-OperatingOutcome $o ($r-(D '0.01')) $false $false
    $highRate = Invoke-OperatingOutcome $o ($r+(D '0.01')) $false $false
    $preFade = Invoke-OperatingOutcome $o $r $false $true
    $results += [pscustomobject]@{
        Id=$o.Id; Base=$base; ZeroBorrowing=$zeroBorrowing; LowRate=$lowRate;
        HighRate=$highRate; PreFade=$preFade
    }
    "`n$($o.Id) $($o.Name) schedule"
    $base.Rows | Select-Object Period,EndDate,
        @{n='MW';e={Round2 $_.Mw}},@{n='RevPerMW';e={Round2 $_.RevenuePerMw}},
        @{n='Revenue';e={Round2 $_.Revenue}},@{n='DirectCost';e={Round2 $_.DirectCost}},
        @{n='CashOpex';e={Round2 $_.CashOpex}},@{n='SBC';e={Round2 $_.SBC}},
        @{n='DA';e={Round2 $_.DA}},@{n='EBIT';e={Round2 $_.EBIT}},
        @{n='Interest';e={Round2 $_.Interest}},@{n='Tax';e={Round2 $_.Tax}},
        @{n='NetIncome';e={Round2 $_.NetIncome}},@{n='Capex';e={Round2 $_.Capex}},
        @{n='WCInv';e={Round2 $_.WCInvestment}},@{n='OtherReinv';e={Round2 $_.OtherReinvestment}},
        @{n='NetBorrow';e={Round2 $_.NetBorrowing}},@{n='OwnerCash';e={Round2 $_.OwnerCash}},
        @{n='OCFMarginPct';e={Pct1 $_.OwnerCashMargin}} | Format-Table -AutoSize
    "$($o.Id) operating balance sheet"
    $base.Rows | Select-Object Period,EndDate,
        @{n='PPE';e={Round2 $_.EndPPE}},@{n='OrdNWC';e={Round2 $_.EndOrdinaryNWC}},
        @{n='DeferredRev';e={Round2 $_.EndDeferredRevenue}},
        @{n='OtherOpAssets';e={Round2 $_.EndOtherOperatingAssets}},
        @{n='Debt';e={Round2 $_.EndDebt}},@{n='InvestedCapital';e={Round2 $_.EndInvestedCapital}} | Format-Table -AutoSize
    "$($o.Id) valuation"
    "PV owner cash=$(Round2 $base.PvOwnerCash)"
    "Terminal revenue=$(Round2 $base.TerminalRevenue); EBIT margin=$(Pct1 $base.TerminalEbitMargin)%"
    "Terminal D&A=$(Round2 $base.TerminalDA); capex=$(Round2 $base.TerminalCapex); WC investment=$(Round2 $base.TerminalWCInvestment); other reinvestment=$(Round2 $base.TerminalOtherReinvestment)"
    "Terminal net investment=$(Round2 $base.TerminalNetInvestment); terminal net borrowing=$(Round2 $base.TerminalNetBorrowing); terminal owner cash=$(Round2 $base.TerminalOwnerCash)"
    "Terminal value at period 10=$(Round2 $base.TerminalValueAtT10); terminal PV=$(Round2 $base.TerminalPV); equity value including excess assets=$(Round2 $base.EquityValue)"
    "Terminal NOPAT=$(Round2 $base.TerminalNOPAT); reinvestment rate=$(Pct1 $base.ReinvestmentRate)%; cash-flow RONIC=$(Pct1 $base.CashFlowRONIC)%"
    "Terminal invested capital=$(Round2 $base.TerminalInvestedCapital); delta invested capital=$(Round2 $base.DeltaInvestedCapital); balance-sheet reinvestment rate=$(Pct1 $base.BalanceSheetReinvestmentRate)%; balance-sheet RONIC=$(Pct1 $base.BalanceSheetRONIC)%"
    "Unfloored per share=$(Round2 $base.PerShareUnfloored); reported per share=$(Round2 $base.PerShare)"
    "No-net-borrowing per share=$(Round2 $zeroBorrowing.PerShare); r-100bp=$(Round2 $lowRate.PerShare); r+100bp=$(Round2 $highRate.PerShare); pre-fade-ratios terminal sensitivity=$(Round2 $preFade.PerShare)"
}

# O5 is a recovery waterfall, not a going-concern schedule. Recovery factors are judgments.
$o5 = [pscustomobject]@{ Id='O5'; Name='Capital restructuring'; Probability=(D '0.05') }
$o5CashRecovery = (D '3522')
$o5RestrictedCashRecovery = (D '2256')
$o5PpeRecovery = $openingPpe * (D '0.40')
$o5OtherAssetRecovery = (D '2010') * (D '0.50')
$o5DerivativeAndHfsRecovery = (D '410') + (D '70')
$o5GrossRecovery = $o5CashRecovery + $o5RestrictedCashRecovery + $o5PpeRecovery +
    $o5OtherAssetRecovery + $o5DerivativeAndHfsRecovery
$o5RestructuringCosts = $o5GrossRecovery * (D '0.05')
$o5Claims = $latestTotalLiabilities
$o5UnflooredEquity = $o5GrossRecovery - $o5RestructuringCosts - $o5Claims
$o5PerShareUnfloored = $o5UnflooredEquity / $shares
$o5PerShare = if ($o5PerShareUnfloored -lt 0) { [decimal]0 } else { $o5PerShareUnfloored }
"`nO5 Capital restructuring recovery waterfall"
"Excess unrestricted cash recovery=$(Round2 $o5CashRecovery)"
"Restricted cash recovery=$(Round2 $o5RestrictedCashRecovery)"
"PP&E recovery at 40%=$(Round2 $o5PpeRecovery)"
"Other asset recovery at 50%=$(Round2 $o5OtherAssetRecovery)"
"Derivative and held-for-sale recovery=$(Round2 $o5DerivativeAndHfsRecovery)"
"Gross recovery=$(Round2 $o5GrossRecovery); restructuring costs=$(Round2 $o5RestructuringCosts); liabilities=$(Round2 $o5Claims)"
"Unfloored common value=$(Round2 $o5UnflooredEquity); unfloored per share=$(Round2 $o5PerShareUnfloored); reported per share=$(Round2 $o5PerShare)"

$probabilitySum = [decimal](($outcomes | Measure-Object -Property Probability -Sum).Sum) + $o5.Probability
if ($probabilitySum -ne [decimal]1) { throw "Probabilities sum to $probabilitySum" }
$weightedValue = [decimal]0
foreach ($x in $results) { $weightedValue += $x.Base.Outcome.Probability * $x.Base.PerShare }
$weightedValue += $o5.Probability * $o5PerShare
"`nOutcome summary"
$summary = foreach ($x in $results) {
    [pscustomobject]@{ID=$x.Id; Name=$x.Base.Outcome.Name; Probability=$x.Base.Outcome.Probability;
        PerShare=(Round2 $x.Base.PerShare); Unfloored=(Round2 $x.Base.PerShareUnfloored);
        NoNetBorrowing=(Round2 $x.ZeroBorrowing.PerShare)}
}
$summary += [pscustomobject]@{ID='O5'; Name='Capital restructuring'; Probability=$o5.Probability;
    PerShare=(Round2 $o5PerShare); Unfloored=(Round2 $o5PerShareUnfloored); NoNetBorrowing=(Round2 $o5PerShare)}
$summary | Format-Table -AutoSize
"Probability sum=$probabilitySum"
"Probability-weighted scenario value per share=$(Round2 $weightedValue)"

"`nMachine-readable markdown schedules"
foreach ($x in $results) {
    "`n[$($x.Id)-INCOME]"
    "Period|End date|IT MW|Revenue/MW|AI revenue|Mining revenue|Total revenue|Direct cost|Cash opex|SBC|D&A|EBIT|Interest|Tax|Net income"
    foreach ($z in $x.Base.Rows) {
        "$($z.Period)|$($z.EndDate)|$(Round2 $z.Mw)|$(Round2 $z.RevenuePerMw)|$(Round2 $z.AiRevenue)|$(Round2 $z.MiningRevenue)|$(Round2 $z.Revenue)|$(Round2 $z.DirectCost)|$(Round2 $z.CashOpex)|$(Round2 $z.SBC)|$(Round2 $z.DA)|$(Round2 $z.EBIT)|$(Round2 $z.Interest)|$(Round2 $z.Tax)|$(Round2 $z.NetIncome)"
    }
    "[$($x.Id)-OWNER-CASH]"
    "Period|Net income|D&A|Capex|WC investment|Other reinvestment|Net investment|Debt share|Net borrowing|Owner cash|Owner-cash margin"
    foreach ($z in $x.Base.Rows) {
        "$($z.Period)|$(Round2 $z.NetIncome)|$(Round2 $z.DA)|$(Round2 $z.Capex)|$(Round2 $z.WCInvestment)|$(Round2 $z.OtherReinvestment)|$(Round2 $z.NetInvestment)|$(Pct1 $z.DebtShare)%|$(Round2 $z.NetBorrowing)|$(Round2 $z.OwnerCash)|$(Pct1 $z.OwnerCashMargin)%"
    }
    "[$($x.Id)-BALANCE-SHEET]"
    "Period|Minimum cash|PP&E|Ordinary NWC|Customer prepayments|Other operating assets|Debt|Invested capital"
    foreach ($z in $x.Base.Rows) {
        "$($z.Period)|$(Round2 $minimumOperatingCash)|$(Round2 $z.EndPPE)|$(Round2 $z.EndOrdinaryNWC)|$(Round2 $z.EndDeferredRevenue)|$(Round2 $z.EndOtherOperatingAssets)|$(Round2 $z.EndDebt)|$(Round2 $z.EndInvestedCapital)"
    }
}
