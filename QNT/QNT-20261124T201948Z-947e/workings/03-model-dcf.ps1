$ErrorActionPreference = 'Stop'

# Quantinuum model. All monetary inputs and outputs are USD millions except per-share values.
# All arithmetic is [decimal]. Discount factors are built by repeated multiplication; [math]::Pow is not used.

[decimal]$known = [decimal]'1.2' + [decimal]'3.4'
if ($known -ne [decimal]'4.6') { throw 'Known decimal calculation failed.' }
function AbsDec([decimal]$value) { if ($value -lt [decimal]'0') { return -$value }; return $value }
function MinDec([decimal]$a, [decimal]$b) { if ($a -le $b) { return $a }; return $b }
function MaxDec([decimal]$a, [decimal]$b) { if ($a -ge $b) { return $a }; return $b }

# Core market and company inputs
[decimal]$treasury10Y = [decimal]'0.0492'          # U.S. Treasury, 2026-11-23
[decimal]$equityRiskPremium = [decimal]'0.0441'   # Damodaran, 2026-11-01, TTM adjusted payout
[decimal]$baseRate = $treasury10Y + $equityRiskPremium
[decimal]$terminalGrowth = [decimal]'0.04'
[decimal]$taxRate = [decimal]'0.21'
[decimal]$dilutedShares = [decimal]'271.590237'

# September 30, 2026 balance-sheet and valuation-date cash bridge
[decimal]$reportedCash = [decimal]'1936.114'
[decimal]$nineMonthCfoUse = [decimal]'229.912'
[decimal]$nineMonthCapex = [decimal]'64.705'
[decimal]$bridgeDays = [decimal]'55'
[decimal]$nineMonthDays = [decimal]'273'
[decimal]$cashUseToValuation = (($nineMonthCfoUse + $nineMonthCapex) / $nineMonthDays) * $bridgeDays
[decimal]$valuationDateCash = $reportedCash - $cashUseToValuation
[decimal]$minimumCash = [decimal]'100'
[decimal]$excessAssets = $valuationDateCash - $minimumCash

[decimal]$reportedEquity = [decimal]'2919.836'
[decimal]$valuationDateBookEquity = $reportedEquity - $cashUseToValuation
[decimal]$financingDebt = [decimal]'63.926'       # license payable plus accrued license interest
[decimal]$investedCapital = $valuationDateBookEquity + $financingDebt - $excessAssets
[decimal]$debtShare = $financingDebt / $investedCapital

# Net operating balance sheet: operating leases are operating and netted with ROU assets.
[decimal]$openingOperatingNwc = (
    [decimal]'3.254' + [decimal]'0.336' + [decimal]'8.057' + [decimal]'11.546' +
    [decimal]'39.894' + [decimal]'20.373' - [decimal]'19.478' -
    ([decimal]'60.475' - [decimal]'4.607' - [decimal]'3.974' - [decimal]'2.858') - [decimal]'0.605'
)
[decimal]$openingLongLivedNet = (
    [decimal]'162.598' + [decimal]'771.506' + [decimal]'101.027' +
    [decimal]'30.171' - [decimal]'31.995'
)
[decimal]$openingNetOperatingAssets = $minimumCash + $openingOperatingNwc + $openingLongLivedNet
[decimal]$openingOwnerCapital = $openingNetOperatingAssets - $financingDebt
[decimal]$openingTaxShield = [decimal]'54.546'
[decimal]$normalizedTtmEbit = [decimal]'-345.747'
[decimal]$pastRoic = $normalizedTtmEbit / $investedCapital

# Keysight FY2025 peer ROIC benchmark: NOPAT / average (equity + debt - cash), all from its FY2025 10-K.
[decimal]$keysightNopat2025 = [decimal]'876' * ([decimal]'1' - [decimal]'0.20')
[decimal]$keysightInvestedCapital2025 = [decimal]'5881' + [decimal]'2534' - [decimal]'1873'
[decimal]$keysightInvestedCapital2024 = [decimal]'5105' + [decimal]'1790' - [decimal]'1796'
[decimal]$keysightAverageInvestedCapital = ($keysightInvestedCapital2025 + $keysightInvestedCapital2024) / [decimal]'2'
[decimal]$keysightRoic = $keysightNopat2025 / $keysightAverageInvestedCapital

if ((AbsDec ($openingNetOperatingAssets - $investedCapital)) -gt [decimal]'0.000001') {
    throw 'Opening operating balance sheet does not reconcile to invested capital.'
}

# Period 1 is 2026-11-25 through 2027-11-24: 37/92 of implied Q4 2026 plus 328/365 of scenario FY2027.
[decimal]$fy2026GuidanceMidpoint = [decimal]'32.5'
[decimal]$revenueNineMonths2026 = [decimal]'22.285'
[decimal]$q4ImpliedRevenue = $fy2026GuidanceMidpoint - $revenueNineMonths2026
[decimal]$postValuationQ4Revenue = $q4ImpliedRevenue * [decimal]'37' / [decimal]'92'
[decimal]$fy2027Fraction = [decimal]'328' / [decimal]'365'

function D([string]$value) { return [decimal]$value }

$scenarios = @(
    [pscustomobject]@{
        Id='O1'; Name='Platform leader'; Probability=(D '0.20'); R=(D '0.12')
        Fy2027Hardware=(D '20'); Fy2027Cloud=(D '40')
        HardwareGrowth=@((D '1.00'),(D '0.80'),(D '0.70'),(D '0.50'),(D '0.35'),(D '0.25'),(D '0.18'),(D '0.12'),(D '0.06'))
        CloudGrowth=@((D '0.70'),(D '0.65'),(D '0.55'),(D '0.45'),(D '0.35'),(D '0.25'),(D '0.18'),(D '0.12'),(D '0.06'))
        Margin=@((D '-6.00'),(D '-3.00'),(D '-1.20'),(D '-0.40'),(D '0.00'),(D '0.08'),(D '0.14'),(D '0.18'),(D '0.21'),(D '0.22'))
        DaRatio=@((D '0.70'),(D '0.55'),(D '0.40'),(D '0.28'),(D '0.20'),(D '0.15'),(D '0.12'),(D '0.10'),(D '0.09'),(D '0.08'))
        CapexRatio=@((D '1.60'),(D '1.00'),(D '0.70'),(D '0.40'),(D '0.25'),(D '0.18'),(D '0.14'),(D '0.12'),(D '0.11'),(D '0.10'))
        NwcRatio=@((D '0.20'),(D '0.18'),(D '0.16'),(D '0.14'),(D '0.13'),(D '0.12'),(D '0.12'),(D '0.12'),(D '0.12'),(D '0.12'))
        OtherRatio=@((D '0.25'),(D '0.15'),(D '0.10'),(D '0.07'),(D '0.05'),(D '0.04'),(D '0.03'),(D '0.025'),(D '0.02'),(D '0.02'))
        SbcRatio=@((D '1.55'),(D '0.75'),(D '0.35'),(D '0.18'),(D '0.10'),(D '0.07'),(D '0.05'),(D '0.04'),(D '0.04'),(D '0.04'))
    },
    [pscustomobject]@{
        Id='O2'; Name='Sovereign specialist'; Probability=(D '0.35'); R=$baseRate
        Fy2027Hardware=(D '15'); Fy2027Cloud=(D '30')
        HardwareGrowth=@((D '0.30'),(D '0.25'),(D '0.20'),(D '0.15'),(D '0.10'),(D '0.08'),(D '0.06'),(D '0.05'),(D '0.04'))
        CloudGrowth=@((D '0.35'),(D '0.30'),(D '0.25'),(D '0.20'),(D '0.15'),(D '0.10'),(D '0.08'),(D '0.06'),(D '0.04'))
        Margin=@((D '-7.00'),(D '-4.00'),(D '-2.00'),(D '-1.00'),(D '-0.40'),(D '-0.10'),(D '0.02'),(D '0.05'),(D '0.07'),(D '0.08'))
        DaRatio=@((D '0.70'),(D '0.55'),(D '0.40'),(D '0.32'),(D '0.25'),(D '0.20'),(D '0.17'),(D '0.15'),(D '0.13'),(D '0.12'))
        CapexRatio=@((D '1.50'),(D '1.00'),(D '0.70'),(D '0.50'),(D '0.35'),(D '0.25'),(D '0.20'),(D '0.18'),(D '0.16'),(D '0.15'))
        NwcRatio=@((D '0.30'),(D '0.28'),(D '0.26'),(D '0.24'),(D '0.22'),(D '0.20'),(D '0.20'),(D '0.20'),(D '0.20'),(D '0.20'))
        OtherRatio=@((D '0.20'),(D '0.15'),(D '0.10'),(D '0.08'),(D '0.06'),(D '0.05'),(D '0.04'),(D '0.03'),(D '0.025'),(D '0.02'))
        SbcRatio=@((D '1.80'),(D '1.10'),(D '0.70'),(D '0.40'),(D '0.25'),(D '0.18'),(D '0.12'),(D '0.08'),(D '0.06'),(D '0.05'))
    },
    [pscustomobject]@{
        Id='O3'; Name='Software survivor'; Probability=(D '0.10'); R=(D '0.12')
        Fy2027Hardware=(D '3'); Fy2027Cloud=(D '37')
        HardwareGrowth=@((D '-0.30'),(D '-0.30'),(D '-0.25'),(D '-0.20'),(D '-0.15'),(D '-0.10'),(D '-0.10'),(D '-0.05'),(D '0.00'))
        CloudGrowth=@((D '0.35'),(D '0.35'),(D '0.30'),(D '0.25'),(D '0.20'),(D '0.15'),(D '0.10'),(D '0.07'),(D '0.05'))
        Margin=@((D '-6.00'),(D '-3.00'),(D '-1.20'),(D '-0.40'),(D '0.00'),(D '0.08'),(D '0.14'),(D '0.17'),(D '0.18'),(D '0.18'))
        DaRatio=@((D '0.75'),(D '0.50'),(D '0.32'),(D '0.22'),(D '0.15'),(D '0.10'),(D '0.08'),(D '0.065'),(D '0.055'),(D '0.05'))
        CapexRatio=@((D '0.90'),(D '0.50'),(D '0.30'),(D '0.20'),(D '0.15'),(D '0.10'),(D '0.08'),(D '0.07'),(D '0.06'),(D '0.06'))
        NwcRatio=@((D '0.15'),(D '0.14'),(D '0.13'),(D '0.12'),(D '0.11'),(D '0.10'),(D '0.10'),(D '0.10'),(D '0.10'),(D '0.10'))
        OtherRatio=@((D '0.20'),(D '0.15'),(D '0.10'),(D '0.08'),(D '0.06'),(D '0.05'),(D '0.04'),(D '0.03'),(D '0.025'),(D '0.02'))
        SbcRatio=@((D '1.87'),(D '1.10'),(D '0.65'),(D '0.35'),(D '0.22'),(D '0.15'),(D '0.10'),(D '0.07'),(D '0.05'),(D '0.04'))
    },
    [pscustomobject]@{
        Id='O4'; Name='Modality displaced'; Probability=(D '0.20'); R=$baseRate
        Fy2027Hardware=(D '8'); Fy2027Cloud=(D '24')
        HardwareGrowth=@((D '-0.25'),(D '-0.20'),(D '-0.15'),(D '-0.10'),(D '-0.05'),(D '0.00'),(D '0.02'),(D '0.03'),(D '0.03'))
        CloudGrowth=@((D '-0.10'),(D '-0.05'),(D '0.00'),(D '0.02'),(D '0.03'),(D '0.04'),(D '0.04'),(D '0.03'),(D '0.03'))
        Margin=@((D '-6.00'),(D '-3.50'),(D '-2.00'),(D '-1.20'),(D '-0.60'),(D '-0.20'),(D '-0.05'),(D '0.00'),(D '0.01'),(D '0.02'))
        DaRatio=@((D '0.90'),(D '0.70'),(D '0.50'),(D '0.35'),(D '0.25'),(D '0.15'),(D '0.10'),(D '0.08'),(D '0.06'),(D '0.05'))
        CapexRatio=@((D '0.60'),(D '0.30'),(D '0.20'),(D '0.15'),(D '0.10'),(D '0.08'),(D '0.07'),(D '0.06'),(D '0.05'),(D '0.05'))
        NwcRatio=@((D '0.30'),(D '0.28'),(D '0.25'),(D '0.23'),(D '0.22'),(D '0.20'),(D '0.20'),(D '0.20'),(D '0.20'),(D '0.20'))
        OtherRatio=@((D '0.10'),(D '0.08'),(D '0.06'),(D '0.04'),(D '0.03'),(D '0.02'),(D '0.015'),(D '0.01'),(D '0.01'),(D '0.01'))
        SbcRatio=@((D '1.98'),(D '1.20'),(D '0.80'),(D '0.50'),(D '0.30'),(D '0.20'),(D '0.14'),(D '0.10'),(D '0.08'),(D '0.06'))
    }
)

function Invoke-Scenario {
    param(
        [Parameter(Mandatory)]$Scenario,
        [Parameter(Mandatory)][decimal]$Rate,
        [bool]$AllowBorrowing = $true,
        [bool]$HoldPreFadeRatios = $false
    )

    [decimal]$hardware = $Scenario.Fy2027Hardware * $fy2027Fraction
    [decimal]$cloud = $postValuationQ4Revenue + ($Scenario.Fy2027Cloud * $fy2027Fraction)
    [decimal]$openingDebt = $financingDebt
    [decimal]$openingNwc = $openingOperatingNwc
    [decimal]$longLivedNet = $openingLongLivedNet
    [decimal]$ownerCapital = $openingOwnerCapital
    [decimal]$taxShield = $openingTaxShield
    [decimal]$discountFactor = [decimal]'1'
    [decimal]$pvCashFlows = [decimal]'0'
    [decimal]$one = [decimal]'1'
    $rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        if ($i -gt 0) {
            $hardware = $hardware * ($one + $Scenario.HardwareGrowth[$i - 1])
            $cloud = $cloud * ($one + $Scenario.CloudGrowth[$i - 1])
        }
        [decimal]$revenue = $hardware + $cloud
        [int]$ratioIndex = $i
        if ($HoldPreFadeRatios -and $i -ge 7) { $ratioIndex = 6 }

        [decimal]$margin = $Scenario.Margin[$ratioIndex]
        [decimal]$daRatio = $Scenario.DaRatio[$ratioIndex]
        [decimal]$capexRatio = $Scenario.CapexRatio[$ratioIndex]
        [decimal]$nwcRatio = $Scenario.NwcRatio[$ratioIndex]
        [decimal]$otherRatio = $Scenario.OtherRatio[$i]
        [decimal]$sbcRatio = $Scenario.SbcRatio[$i]

        [decimal]$ebit = $revenue * $margin
        [decimal]$da = $revenue * $daRatio
        [decimal]$capex = $revenue * $capexRatio
        [decimal]$sbc = $revenue * $sbcRatio
        [decimal]$operatingCostsBeforeDaSbc = $revenue - $ebit - $da - $sbc
        [decimal]$nwc = $revenue * $nwcRatio
        [decimal]$nwcInvestment = $nwc - $openingNwc
        [decimal]$otherReinvestment = $revenue * $otherRatio
        [decimal]$netInvestment = $capex - $da + $nwcInvestment + $otherReinvestment

        [decimal]$netBorrowing = [decimal]'0'
        if ($AllowBorrowing) {
            $netBorrowing = $debtShare * $netInvestment
            if (($openingDebt + $netBorrowing) -lt [decimal]'0') { $netBorrowing = -$openingDebt }
        }
        [decimal]$closingDebt = $openingDebt + $netBorrowing
        [decimal]$interestExpense = $openingDebt * $Rate
        [decimal]$pretaxIncome = $ebit - $interestExpense
        [decimal]$taxExpense = [decimal]'0'
        if ($pretaxIncome -gt [decimal]'0') {
            [decimal]$taxBeforeShield = $pretaxIncome * $taxRate
            [decimal]$shieldUsed = MinDec $taxShield $taxBeforeShield
            $taxExpense = $taxBeforeShield - $shieldUsed
            $taxShield = $taxShield - $shieldUsed
        } else {
            $taxShield = $taxShield + ((-$pretaxIncome) * $taxRate)
        }
        [decimal]$netIncome = $pretaxIncome - $taxExpense
        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $nwcInvestment - $otherReinvestment + $netBorrowing

        $longLivedNet = $longLivedNet + $capex + $otherReinvestment - $da
        [decimal]$netOperatingAssets = $minimumCash + $nwc + $longLivedNet
        [decimal]$closingOwnerCapital = $netOperatingAssets - $closingDebt
        [decimal]$equityRollCheck = $closingOwnerCapital - ($ownerCapital + $netIncome - $ownerCashFlow)
        [decimal]$balanceCheck = $netOperatingAssets - $closingDebt - $closingOwnerCapital
        if ((AbsDec $equityRollCheck) -gt [decimal]'0.000001' -or (AbsDec $balanceCheck) -gt [decimal]'0.000001') {
            throw "$($Scenario.Id) period $($i + 1) balance sheet failed."
        }

        $discountFactor = $discountFactor / ($one + $Rate)
        [decimal]$presentValue = $ownerCashFlow * $discountFactor
        $pvCashFlows += $presentValue

        $rows += [pscustomobject]@{
            Period=($i + 1); Hardware=$hardware; Cloud=$cloud; Revenue=$revenue
            OperatingCostsBeforeDaSbc=$operatingCostsBeforeDaSbc; DA=$da; SBC=$sbc; EBIT=$ebit
            Interest=$interestExpense; Tax=$taxExpense; NetIncome=$netIncome
            Capex=$capex; Nwc=$nwc; NwcInvestment=$nwcInvestment; OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCashFlow=$ownerCashFlow
            OperatingCash=$minimumCash; LongLivedNet=$longLivedNet; NetOperatingAssets=$netOperatingAssets
            Debt=$closingDebt; OwnerCapital=$closingOwnerCapital; BalanceCheck=$balanceCheck
            DiscountFactor=$discountFactor; PresentValue=$presentValue; TaxShield=$taxShield
        }

        $openingDebt = $closingDebt
        $openingNwc = $nwc
        $ownerCapital = $closingOwnerCapital
    }

    $last = $rows[-1]
    [decimal]$revenue11 = $last.Revenue * ($one + $terminalGrowth)
    [decimal]$ebit11 = $revenue11 * $Scenario.Margin[9]
    [decimal]$nopat11 = $ebit11 * ($one - $taxRate)
    [decimal]$interest11 = $last.Debt * $Rate
    [decimal]$pretax11 = $ebit11 - $interest11
    [decimal]$tax11 = if ($pretax11 -gt [decimal]'0') { $pretax11 * $taxRate } else { [decimal]'0' }
    [decimal]$netIncome11 = $pretax11 - $tax11
    [decimal]$terminalReturn = if ($Scenario.Id -eq 'O2' -or $Scenario.Id -eq 'O4') { $Rate } else { $Scenario.R }
    [decimal]$netInvestment11 = ($terminalGrowth / $terminalReturn) * $nopat11
    [decimal]$netBorrowing11 = if ($AllowBorrowing) { $debtShare * $netInvestment11 } else { [decimal]'0' }
    [decimal]$ownerCashFlow11 = $netIncome11 - $netInvestment11 + $netBorrowing11
    [decimal]$terminalValue = $ownerCashFlow11 / ($Rate - $terminalGrowth)
    [decimal]$pvTerminal = $terminalValue * $last.DiscountFactor
    [decimal]$unflooredEquityValue = $pvCashFlows + $pvTerminal + $excessAssets
    [decimal]$equityValue = MaxDec ([decimal]'0') $unflooredEquityValue
    [decimal]$unflooredPerShare = $unflooredEquityValue / $dilutedShares
    [decimal]$perShare = $equityValue / $dilutedShares

    return [pscustomobject]@{
        Id=$Scenario.Id; Name=$Scenario.Name; Probability=$Scenario.Probability; Rate=$Rate; Rows=$rows
        PvCashFlows=$pvCashFlows; Revenue11=$revenue11; EBIT11=$ebit11; Nopat11=$nopat11
        Interest11=$interest11; Tax11=$tax11; NetIncome11=$netIncome11; NetInvestment11=$netInvestment11
        NetBorrowing11=$netBorrowing11; OwnerCashFlow11=$ownerCashFlow11; TerminalValue=$terminalValue
        PvTerminal=$pvTerminal; UnflooredEquityValue=$unflooredEquityValue; EquityValue=$equityValue
        UnflooredPerShare=$unflooredPerShare; PerShare=$perShare; R=$terminalReturn
        ReinvestmentShare=($terminalGrowth / $terminalReturn); AllowBorrowing=$AllowBorrowing
        HoldPreFadeRatios=$HoldPreFadeRatios
    }
}

$baseResults = @()
$sensitivityResults = @()
[decimal]$probabilityCheck = [decimal]'0.15'
foreach ($scenario in $scenarios) {
    $probabilityCheck += $scenario.Probability
    $base = Invoke-Scenario -Scenario $scenario -Rate $baseRate
    $baseResults += $base
    $sensitivityResults += [pscustomobject]@{
        Id=$scenario.Id
        Minus100=(Invoke-Scenario -Scenario $scenario -Rate ($baseRate - (D '0.01'))).PerShare
        Plus100=(Invoke-Scenario -Scenario $scenario -Rate ($baseRate + (D '0.01'))).PerShare
        NoBorrowing=(Invoke-Scenario -Scenario $scenario -Rate $baseRate -AllowBorrowing $false).PerShare
        HoldPreFade=(Invoke-Scenario -Scenario $scenario -Rate $baseRate -HoldPreFadeRatios $true).PerShare
    }
}
if ($probabilityCheck -ne [decimal]'1') { throw "Outcome probabilities sum to $probabilityCheck, not 1." }

# O5 liquidation at the end of period 4 after unrestricted cash is exhausted.
[decimal]$liquidationReceivableBase = [decimal]'83.124'
[decimal]$liquidationPpeRouBase = [decimal]'192.769'
[decimal]$liquidationIntangibleBase = [decimal]'101.027'
[decimal]$liquidationRecoveries = ($liquidationReceivableBase * (D '0.50')) + ($liquidationPpeRouBase * (D '0.20')) + ($liquidationIntangibleBase * (D '0.10'))
[decimal]$liquidationClaims = [decimal]'165.040' + [decimal]'100'
[decimal]$liquidationUnflooredAtFailure = $liquidationRecoveries - $liquidationClaims
[decimal]$liquidationDf = [decimal]'1'
for ($i = 0; $i -lt 4; $i++) { $liquidationDf = $liquidationDf / ([decimal]'1' + $baseRate) }
[decimal]$liquidationUnflooredPv = $liquidationUnflooredAtFailure * $liquidationDf
[decimal]$liquidationUnflooredPerShare = $liquidationUnflooredPv / $dilutedShares
[decimal]$liquidationPerShare = [decimal]'0'

[decimal]$weightedValue = [decimal]'0'
foreach ($result in $baseResults) { $weightedValue += $result.Probability * $result.PerShare }
$weightedValue += [decimal]'0.15' * $liquidationPerShare

function F([decimal]$number, [int]$places = 3) { return $number.ToString("F$places") }
function P([decimal]$number, [int]$places = 2) { return ($number * [decimal]'100').ToString("F$places") + '%' }

Write-Output "Known decimal check: $(F $known 1)"
Write-Output "r=$(P $baseRate 2); Treasury=$(P $treasury10Y 2); ERP=$(P $equityRiskPremium 2); g=$(P $terminalGrowth 2)"
Write-Output "Cash bridge use=$(F $cashUseToValuation); valuation-date cash=$(F $valuationDateCash); minimum cash=$(F $minimumCash); excess assets=$(F $excessAssets)"
Write-Output "Invested capital=$(F $investedCapital); financing debt=$(F $financingDebt); L=$(P $debtShare 4); opening NWC=$(F $openingOperatingNwc); opening long-lived net=$(F $openingLongLivedNet); past ROIC=$(P $pastRoic 2)"
Write-Output "Keysight peer: NOPAT=$(F $keysightNopat2025); average invested capital=$(F $keysightAverageInvestedCapital); ROIC=$(P $keysightRoic 2)"
Write-Output "Period-1 bridge: Q4 implied=$(F $q4ImpliedRevenue); post-valuation Q4=$(F $postValuationQ4Revenue); FY2027 fraction=$(F $fy2027Fraction 6)"

foreach ($result in $baseResults) {
    Write-Output ""
    Write-Output "$($result.Id) $($result.Name)"
    Write-Output "P|Hardware|Cloud|Revenue|OpCostsPreDA/SBC|D&A|SBC|EBIT|Interest|Tax|NetIncome|Capex|NWCinv|OtherInv|NetBorrow|OwnerCF|NetOpAssets|Debt|OwnerCapital|Check|DF|PV"
    foreach ($row in $result.Rows) {
        Write-Output ((@(
            $row.Period,(F $row.Hardware),(F $row.Cloud),(F $row.Revenue),(F $row.OperatingCostsBeforeDaSbc),
            (F $row.DA),(F $row.SBC),(F $row.EBIT),(F $row.Interest),(F $row.Tax),(F $row.NetIncome),
            (F $row.Capex),(F $row.NwcInvestment),(F $row.OtherReinvestment),(F $row.NetBorrowing),
            (F $row.OwnerCashFlow),(F $row.NetOperatingAssets),(F $row.Debt),(F $row.OwnerCapital),
            (F $row.BalanceCheck 6),(F $row.DiscountFactor 6),(F $row.PresentValue)
        ) -join '|'))
    }
    Write-Output "P11 revenue=$(F $result.Revenue11); EBIT=$(F $result.EBIT11); NOPAT=$(F $result.Nopat11); NI=$(F $result.NetIncome11); net investment=$(F $result.NetInvestment11); net borrowing=$(F $result.NetBorrowing11); owner CF=$(F $result.OwnerCashFlow11)"
    Write-Output "PV explicit=$(F $result.PvCashFlows); TV=$(F $result.TerminalValue); PV TV=$(F $result.PvTerminal); excess=$(F $excessAssets); unfloored equity=$(F $result.UnflooredEquityValue); unfloored/share=$(F $result.UnflooredPerShare 2); value/share=$(F $result.PerShare 2); R=$(P $result.R 2); reinvestment/NOPAT=$(P $result.ReinvestmentShare 2)"
}

Write-Output ""
Write-Output "O5 Capital failure"
Write-Output "Failure at end P4; cash=0.000; receivable/other recovery=$(F ($liquidationReceivableBase * (D '0.50'))); PP&E/ROU recovery=$(F ($liquidationPpeRouBase * (D '0.20'))); intangible recovery=$(F ($liquidationIntangibleBase * (D '0.10'))); recoveries=$(F $liquidationRecoveries); claims=$(F $liquidationClaims); unfloored at failure=$(F $liquidationUnflooredAtFailure); DF=$(F $liquidationDf 6); unfloored PV=$(F $liquidationUnflooredPv); unfloored/share=$(F $liquidationUnflooredPerShare 2); floored/share=$(F $liquidationPerShare 2)"

Write-Output ""
Write-Output "Sensitivities"
Write-Output "ID|r-100bp|r+100bp|NoBorrowing|HoldP7Ratios"
foreach ($s in $sensitivityResults) {
    Write-Output "$($s.Id)|$(F $s.Minus100 2)|$(F $s.Plus100 2)|$(F $s.NoBorrowing 2)|$(F $s.HoldPreFade 2)"
}
Write-Output "O5|0.00|0.00|0.00|0.00"

Write-Output ""
Write-Output "Outcome values"
foreach ($result in $baseResults) { Write-Output "$($result.Id)|$($result.Name)|$(P $result.Probability 0)|$(F $result.PerShare 2)" }
Write-Output "O5|Capital failure|15%|0.00"
Write-Output "Probability-weighted value/share=$(F $weightedValue 2)"
