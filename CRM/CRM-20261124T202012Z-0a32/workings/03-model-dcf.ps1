# Salesforce (CRM) outcome model
# Units: USD millions except per-share amounts, rates as decimals.
# All financial arithmetic is [decimal]. Discount factors are rolled by division;
# [math]::Pow is deliberately not used.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ------------------------------ Inputs ---------------------------------------
[decimal]$treasury10Y = 0.0492
[decimal]$equityRiskPremium = 0.0441
[decimal]$baseR = $treasury10Y + $equityRiskPremium
[decimal]$terminalGrowth = 0.035
[decimal]$taxRate = 0.23
[decimal]$debtInterestRate = 0.0475
[decimal]$shares = 789.63736263736263736263736264

# July 31, 2026 reported balance sheet.
[decimal]$cash = 8310
[decimal]$marketableSecurities = 3093
[decimal]$strategicInvestments = 11324
[decimal]$strategicTaxLiability = 347 + (3171 * $taxRate) # Jan DTL plus H1 gain at modeled tax rate; judgment
[decimal]$netStrategicInvestments = $strategicInvestments - $strategicTaxLiability
[decimal]$reportedDebt = 39288
[decimal]$financeLeaseLiability = 633
[decimal]$debt = $reportedDebt + $financeLeaseLiability
[decimal]$equity = 38378
[decimal]$minimumOperatingCash = 2000
[decimal]$completedPostQuarterAcquisitions = 5100 # Contentful + Fin

# Latest balance-sheet invested capital retains minimum cash as operating and
# removes only excess cash, marketable securities, and strategic investments.
[decimal]$latestExcessCash = $cash + $marketableSecurities - $minimumOperatingCash
[decimal]$latestInvestedCapital = $debt + $equity - $latestExcessCash - $netStrategicInvestments
[decimal]$debtShare = $debt / $latestInvestedCapital

# Valuation-date pro forma: known completed acquisitions exchange excess cash
# for operating assets. No unreported operating cash generation is estimated.
[decimal]$excessCashAtValuation = $cash + $marketableSecurities - $completedPostQuarterAcquisitions - $minimumOperatingCash
[decimal]$excessAssets = $excessCashAtValuation + $netStrategicInvestments
[decimal]$openingInvestedCapital = $latestInvestedCapital + $completedPostQuarterAcquisitions

# July operating balances used to start the roll-forward.
[decimal]$openingNwc = 6320 + 2286 - 7018 - 18787 # A/R + prepaids - A/P/accruals - unearned revenue
[decimal]$openingContractAsset = 2074 + 2870

# FY2027 guidance midpoint allocated to the old product categories. Total is
# sourced; allocation is a judgment because Salesforce changed presentation.
$fy27Revenue = [ordered]@{
    Sales = [decimal]9750
    Service = [decimal]10700
    Platform = [decimal]11000
    Marketing = [decimal]5700
    Integration = [decimal]6950
    Professional = [decimal]2150
}
[decimal]$fy27Weight = [decimal]68 / [decimal]365
[decimal]$fy28Weight = [decimal]297 / [decimal]365

[decimal]$brazePeriod1Cash = 5660

$scenarios = @(
    [pscustomobject]@{
        Id='O1'; Name='Agentic control plane'; Probability=[decimal]0.25; HasMoat=$true; ReturnOnNewCapital=[decimal]0.12
        PreGrowth=[ordered]@{Sales=[decimal]0.10;Service=[decimal]0.12;Platform=[decimal]0.18;Marketing=[decimal]0.10;Integration=[decimal]0.12;Professional=[decimal]0.00}
        EndGrowth=[ordered]@{Sales=[decimal]0.045;Service=[decimal]0.050;Platform=[decimal]0.055;Marketing=[decimal]0.045;Integration=[decimal]0.050;Professional=[decimal]0.020}
        PreMargin=[decimal]0.215; EndMargin=[decimal]0.300
        PreSbc=[decimal]0.080; EndSbc=[decimal]0.060
        PreDa=[decimal]0.085; EndDa=[decimal]0.050
        PreCapex=[decimal]0.015; EndCapex=[decimal]0.018
        PreNwc=[decimal]-0.3914; EndNwc=[decimal]-0.360
        PreContract=[decimal]0.1125; EndContract=[decimal]0.100
        PreAcq=[decimal]0.020; EndAcq=[decimal]0.010
    },
    [pscustomobject]@{
        Id='O2'; Name='Durable incumbent'; Probability=[decimal]0.40; HasMoat=$true; ReturnOnNewCapital=[decimal]0.12
        PreGrowth=[ordered]@{Sales=[decimal]0.060;Service=[decimal]0.070;Platform=[decimal]0.090;Marketing=[decimal]0.050;Integration=[decimal]0.070;Professional=[decimal]0.000}
        EndGrowth=[ordered]@{Sales=[decimal]0.035;Service=[decimal]0.035;Platform=[decimal]0.035;Marketing=[decimal]0.035;Integration=[decimal]0.035;Professional=[decimal]0.020}
        PreMargin=[decimal]0.205; EndMargin=[decimal]0.250
        PreSbc=[decimal]0.080; EndSbc=[decimal]0.060
        PreDa=[decimal]0.085; EndDa=[decimal]0.050
        PreCapex=[decimal]0.015; EndCapex=[decimal]0.015
        PreNwc=[decimal]-0.3914; EndNwc=[decimal]-0.350
        PreContract=[decimal]0.1125; EndContract=[decimal]0.100
        PreAcq=[decimal]0.030; EndAcq=[decimal]0.015
    },
    [pscustomobject]@{
        Id='O3'; Name='Interface erosion'; Probability=[decimal]0.25; HasMoat=$false; ReturnOnNewCapital=$null
        PreGrowth=[ordered]@{Sales=[decimal]-0.010;Service=[decimal]0.010;Platform=[decimal]0.020;Marketing=[decimal]-0.020;Integration=[decimal]0.000;Professional=[decimal]-0.050}
        EndGrowth=[ordered]@{Sales=[decimal]0.020;Service=[decimal]0.020;Platform=[decimal]0.020;Marketing=[decimal]0.020;Integration=[decimal]0.020;Professional=[decimal]0.000}
        PreMargin=[decimal]0.175; EndMargin=[decimal]0.150
        PreSbc=[decimal]0.090; EndSbc=[decimal]0.080
        PreDa=[decimal]0.080; EndDa=[decimal]0.045
        PreCapex=[decimal]0.015; EndCapex=[decimal]0.012
        PreNwc=[decimal]-0.3914; EndNwc=[decimal]-0.300
        PreContract=[decimal]0.1125; EndContract=[decimal]0.080
        PreAcq=[decimal]0.040; EndAcq=[decimal]0.020
    },
    [pscustomobject]@{
        Id='O4'; Name='Acquisition drag'; Probability=[decimal]0.08; HasMoat=$true; ReturnOnNewCapital=[decimal]0.12
        PreGrowth=[ordered]@{Sales=[decimal]0.080;Service=[decimal]0.090;Platform=[decimal]0.120;Marketing=[decimal]0.080;Integration=[decimal]0.100;Professional=[decimal]0.020}
        EndGrowth=[ordered]@{Sales=[decimal]0.030;Service=[decimal]0.030;Platform=[decimal]0.030;Marketing=[decimal]0.030;Integration=[decimal]0.030;Professional=[decimal]0.010}
        PreMargin=[decimal]0.185; EndMargin=[decimal]0.180
        PreSbc=[decimal]0.100; EndSbc=[decimal]0.090
        PreDa=[decimal]0.095; EndDa=[decimal]0.060
        PreCapex=[decimal]0.015; EndCapex=[decimal]0.015
        PreNwc=[decimal]-0.3914; EndNwc=[decimal]-0.330
        PreContract=[decimal]0.1125; EndContract=[decimal]0.110
        PreAcq=[decimal]0.070; EndAcq=[decimal]0.030
    }
)

# ---------------------------- Calculation engine -----------------------------
function Get-FadedDecimal {
    param([decimal]$Start, [decimal]$End, [int]$Period)
    if ($Period -le 5) { return $Start }
    [decimal]$step = [decimal]($Period - 5) / [decimal]5
    return $Start + (($End - $Start) * $step)
}

function Invoke-GoingConcern {
    param(
        [Parameter(Mandatory)]$Scenario,
        [decimal]$DiscountRate = $baseR,
        [switch]$NoNewBorrowing,
        [switch]$HoldPreFadeRatios
    )

    $segmentNames = @('Sales','Service','Platform','Marketing','Integration','Professional')
    $segmentRevenue = [ordered]@{}
    foreach ($segment in $segmentNames) {
        [decimal]$fy28 = $fy27Revenue[$segment] * (1 + $Scenario.PreGrowth[$segment])
        $segmentRevenue[$segment] = ($fy27Revenue[$segment] * $fy27Weight) + ($fy28 * $fy28Weight)
    }

    [decimal]$priorNwc = $openingNwc
    [decimal]$priorContract = $openingContractAsset
    [decimal]$priorInvestedCapital = $openingInvestedCapital
    [decimal]$priorDebt = $debt
    [decimal]$discountFactor = 1
    [decimal]$pvExplicit = 0
    $rows = @()

    for ($period = 1; $period -le 10; $period++) {
        if ($period -gt 1) {
            foreach ($segment in $segmentNames) {
                [decimal]$growth = Get-FadedDecimal -Start $Scenario.PreGrowth[$segment] -End $Scenario.EndGrowth[$segment] -Period $period
                $segmentRevenue[$segment] = $segmentRevenue[$segment] * (1 + $growth)
            }
        }

        [decimal]$revenue = 0
        foreach ($segment in $segmentNames) { $revenue += $segmentRevenue[$segment] }

        if ($HoldPreFadeRatios) {
            [decimal]$margin = $Scenario.PreMargin
            [decimal]$daRatio = $Scenario.PreDa
            [decimal]$capexRatio = $Scenario.PreCapex
            [decimal]$nwcRatio = $Scenario.PreNwc
        } else {
            [decimal]$margin = Get-FadedDecimal -Start $Scenario.PreMargin -End $Scenario.EndMargin -Period $period
            [decimal]$daRatio = Get-FadedDecimal -Start $Scenario.PreDa -End $Scenario.EndDa -Period $period
            [decimal]$capexRatio = Get-FadedDecimal -Start $Scenario.PreCapex -End $Scenario.EndCapex -Period $period
            [decimal]$nwcRatio = Get-FadedDecimal -Start $Scenario.PreNwc -End $Scenario.EndNwc -Period $period
        }
        [decimal]$sbcRatio = Get-FadedDecimal -Start $Scenario.PreSbc -End $Scenario.EndSbc -Period $period
        [decimal]$contractRatio = Get-FadedDecimal -Start $Scenario.PreContract -End $Scenario.EndContract -Period $period
        [decimal]$acqRatio = Get-FadedDecimal -Start $Scenario.PreAcq -End $Scenario.EndAcq -Period $period

        [decimal]$operatingIncome = $revenue * $margin
        [decimal]$interest = $priorDebt * $debtInterestRate
        [decimal]$pretaxIncome = $operatingIncome - $interest
        [decimal]$tax = $pretaxIncome * $taxRate
        [decimal]$netIncome = $pretaxIncome - $tax
        [decimal]$sbc = $revenue * $sbcRatio
        [decimal]$da = $revenue * $daRatio
        [decimal]$capex = $revenue * $capexRatio
        [decimal]$nwc = $revenue * $nwcRatio
        [decimal]$workingCapitalInvestment = $nwc - $priorNwc
        [decimal]$contractAsset = $revenue * $contractRatio
        [decimal]$contractInvestment = $contractAsset - $priorContract
        [decimal]$acquisitionReinvestment = if ($period -eq 1) { $brazePeriod1Cash } else { $revenue * $acqRatio }
        [decimal]$otherReinvestment = $contractInvestment + $acquisitionReinvestment
        [decimal]$netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment
        [decimal]$proposedBorrowing = $debtShare * $netInvestment
        if ($NoNewBorrowing -and $proposedBorrowing -gt 0) {
            [decimal]$netBorrowing = 0
        } else {
            [decimal]$netBorrowing = $proposedBorrowing
        }
        if (($priorDebt + $netBorrowing) -lt 0) { $netBorrowing = -$priorDebt }
        [decimal]$endingDebt = $priorDebt + $netBorrowing
        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing
        [decimal]$investedCapital = $priorInvestedCapital + $netInvestment
        [decimal]$longTermOperatingAssets = $investedCapital - $nwc
        [decimal]$ownersCapital = $investedCapital - $endingDebt
        [decimal]$balanceCheck = $investedCapital - $endingDebt - $ownersCapital

        $discountFactor = $discountFactor / (1 + $DiscountRate)
        [decimal]$pvOwnerCashFlow = $ownerCashFlow * $discountFactor
        $pvExplicit += $pvOwnerCashFlow

        $rows += [pscustomobject]@{
            Period=$period; EndDate=([datetime]'2026-11-24').AddYears($period).ToString('yyyy-MM-dd')
            Sales=$segmentRevenue.Sales; Service=$segmentRevenue.Service; Platform=$segmentRevenue.Platform
            Marketing=$segmentRevenue.Marketing; Integration=$segmentRevenue.Integration; Professional=$segmentRevenue.Professional
            Revenue=$revenue; Margin=$margin; OperatingIncome=$operatingIncome; Interest=$interest; Tax=$tax; NetIncome=$netIncome
            Sbc=$sbc; Da=$da; Capex=$capex; WorkingCapitalInvestment=$workingCapitalInvestment
            OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing
            OwnerCashFlow=$ownerCashFlow; PvOwnerCashFlow=$pvOwnerCashFlow
            Nwc=$nwc; LongTermOperatingAssets=$longTermOperatingAssets; InvestedCapital=$investedCapital
            Debt=$endingDebt; OwnersCapital=$ownersCapital; BalanceCheck=$balanceCheck
        }
        $priorNwc = $nwc
        $priorContract = $contractAsset
        $priorInvestedCapital = $investedCapital
        $priorDebt = $endingDebt
    }

    $last = $rows[-1]
    [decimal]$terminalMargin = if ($HoldPreFadeRatios) { $Scenario.PreMargin } else { $Scenario.EndMargin }
    [decimal]$returnOnNewCapital = if ($Scenario.HasMoat) { $Scenario.ReturnOnNewCapital } else { $DiscountRate }
    [decimal]$period11Revenue = $last.Revenue * (1 + $terminalGrowth)
    [decimal]$period11OperatingIncome = $period11Revenue * $terminalMargin
    [decimal]$period11Nopat = $period11OperatingIncome * (1 - $taxRate)
    [decimal]$period11Interest = $last.Debt * $debtInterestRate
    [decimal]$period11NetIncome = ($period11OperatingIncome - $period11Interest) * (1 - $taxRate)
    [decimal]$period11NetInvestment = ($terminalGrowth / $returnOnNewCapital) * $period11Nopat
    [decimal]$terminalDebtShare = if ($NoNewBorrowing) { 0 } else { $debtShare }
    [decimal]$period11OwnerCashFlow = $period11NetIncome - $period11NetInvestment + ($terminalDebtShare * $period11NetInvestment)
    [decimal]$terminalValue = $period11OwnerCashFlow / ($DiscountRate - $terminalGrowth)
    [decimal]$pvTerminal = $terminalValue * $discountFactor
    [decimal]$operatingEquityValue = $pvExplicit + $pvTerminal
    [decimal]$unflooredEquityValue = $operatingEquityValue + $excessAssets
    [decimal]$flooredEquityValue = if ($unflooredEquityValue -lt 0) { 0 } else { $unflooredEquityValue }
    [decimal]$perShare = $flooredEquityValue / $shares

    return [pscustomobject]@{
        Scenario=$Scenario; Rows=$rows; DiscountRate=$DiscountRate; ReturnOnNewCapital=$returnOnNewCapital
        ReinvestmentShare=($terminalGrowth / $returnOnNewCapital); Period11Nopat=$period11Nopat
        Period11NetIncome=$period11NetIncome; Period11NetInvestment=$period11NetInvestment
        Period11OwnerCashFlow=$period11OwnerCashFlow; PvExplicit=$pvExplicit; TerminalValue=$terminalValue
        PvTerminal=$pvTerminal; OperatingEquityValue=$operatingEquityValue; ExcessAssets=$excessAssets
        UnflooredEquityValue=$unflooredEquityValue; FlooredEquityValue=$flooredEquityValue; PerShare=$perShare
    }
}

function Format-Number([decimal]$Value) { return $Value.ToString('0.0') }
function Format-Percent([decimal]$Value) { return ($Value * 100).ToString('0.00') + '%' }

# ----------------------------- Checks and output ------------------------------
[decimal]$knownDiscount = 100
$knownDiscount = $knownDiscount / [decimal]1.10
$knownDiscount = $knownDiscount / [decimal]1.10
Write-Output ('CHECK 100 discounted for two years at 10% = ' + $knownDiscount.ToString('0.000000') + ' (expected 82.644628)')
Write-Output ('r=' + (Format-Percent $baseR) + '; invested capital=' + (Format-Number $latestInvestedCapital) + '; L=' + (Format-Percent $debtShare) + '; excess assets=' + (Format-Number $excessAssets))

$baseResults = @{}
$sensitivityResults = @{}
foreach ($scenario in $scenarios) {
    $base = Invoke-GoingConcern -Scenario $scenario
    $baseResults[$scenario.Id] = $base
    $sensitivityResults[$scenario.Id] = [pscustomobject]@{
        Minus100 = Invoke-GoingConcern -Scenario $scenario -DiscountRate ($baseR - [decimal]0.01)
        Plus100 = Invoke-GoingConcern -Scenario $scenario -DiscountRate ($baseR + [decimal]0.01)
        NoBorrowing = Invoke-GoingConcern -Scenario $scenario -NoNewBorrowing
        HoldRatios = Invoke-GoingConcern -Scenario $scenario -HoldPreFadeRatios
    }

    Write-Output ''
    Write-Output ($scenario.Id + ' ' + $scenario.Name)
    Write-Output 'SEGMENTS P|Sales|Service|Platform|Marketing|Integration|Professional|Total'
    foreach ($row in $base.Rows) {
        Write-Output (($row.Period), (Format-Number $row.Sales), (Format-Number $row.Service), (Format-Number $row.Platform),
            (Format-Number $row.Marketing), (Format-Number $row.Integration), (Format-Number $row.Professional),
            (Format-Number $row.Revenue) -join '|')
    }
    Write-Output 'P|Revenue|Margin|OpInc|Interest|Tax|NetIncome|SBC(expensed)|D&A|Capex|WCInv|OtherReinv|NetBorrow|OwnerCF|PV OwnerCF|Debt|InvestedCap|BalCheck'
    foreach ($row in $base.Rows) {
        Write-Output (($row.Period), (Format-Number $row.Revenue), (Format-Percent $row.Margin), (Format-Number $row.OperatingIncome),
            (Format-Number $row.Interest), (Format-Number $row.Tax), (Format-Number $row.NetIncome), (Format-Number $row.Sbc), (Format-Number $row.Da), (Format-Number $row.Capex),
            (Format-Number $row.WorkingCapitalInvestment), (Format-Number $row.OtherReinvestment), (Format-Number $row.NetBorrowing),
            (Format-Number $row.OwnerCashFlow), (Format-Number $row.PvOwnerCashFlow), (Format-Number $row.Debt), (Format-Number $row.InvestedCapital),
            (Format-Number $row.BalanceCheck) -join '|')
    }
    Write-Output 'OPERATING BS P|NWC|Long-term operating assets|Invested capital|Debt|Owners capital|Check'
    foreach ($row in $base.Rows) {
        Write-Output (($row.Period), (Format-Number $row.Nwc), (Format-Number $row.LongTermOperatingAssets),
            (Format-Number $row.InvestedCapital), (Format-Number $row.Debt), (Format-Number $row.OwnersCapital),
            (Format-Number $row.BalanceCheck) -join '|')
    }
    Write-Output ('PV explicit=' + (Format-Number $base.PvExplicit) + '; TV=' + (Format-Number $base.TerminalValue) +
        '; PV TV=' + (Format-Number $base.PvTerminal) + '; excess=' + (Format-Number $base.ExcessAssets) +
        '; equity=' + (Format-Number $base.UnflooredEquityValue) + '; per share=' + $base.PerShare.ToString('0.00'))
    Write-Output ('Terminal R=' + (Format-Percent $base.ReturnOnNewCapital) + '; NOPAT11=' + (Format-Number $base.Period11Nopat) +
        '; reinvestment share=' + (Format-Percent $base.ReinvestmentShare) + '; net investment11=' + (Format-Number $base.Period11NetInvestment) +
        '; net income11=' + (Format-Number $base.Period11NetIncome) + '; owner CF11=' + (Format-Number $base.Period11OwnerCashFlow))
    Write-Output ('Sensitivity -100bp=' + $sensitivityResults[$scenario.Id].Minus100.PerShare.ToString('0.00') +
        '; +100bp=' + $sensitivityResults[$scenario.Id].Plus100.PerShare.ToString('0.00') +
        '; no new borrowing=' + $sensitivityResults[$scenario.Id].NoBorrowing.PerShare.ToString('0.00') +
        '; hold pre-fade ratios=' + $sensitivityResults[$scenario.Id].HoldRatios.PerShare.ToString('0.00'))
}

# Severe-impairment recovery: strategic/excess assets at book value plus 25% of
# pro-forma net operating capital, less debt. The negative amount is floored at 0.
[decimal]$impairmentRecoveryAssets = $excessAssets + ([decimal]0.25 * $openingInvestedCapital)
[decimal]$impairmentUnflooredEquity = $impairmentRecoveryAssets - $debt
[decimal]$impairmentFlooredEquity = if ($impairmentUnflooredEquity -lt 0) { 0 } else { $impairmentUnflooredEquity }
[decimal]$impairmentUnflooredPerShare = $impairmentUnflooredEquity / $shares
[decimal]$impairmentPerShare = $impairmentFlooredEquity / $shares
Write-Output ''
Write-Output ('O5 recovery assets=' + (Format-Number $impairmentRecoveryAssets) + '; debt=' + (Format-Number $debt) +
    '; unfloored equity=' + (Format-Number $impairmentUnflooredEquity) + '; unfloored/share=' + $impairmentUnflooredPerShare.ToString('0.00') +
    '; floored/share=' + $impairmentPerShare.ToString('0.00'))

# Trailing reported ROIC for comparison.
[decimal]$janInvestedCapital = 14439 + 535 + 59142 - (7327 + 2238 - $minimumOperatingCash) - (7591 - 347)
[decimal]$averageInvestedCapital = ($janInvestedCapital + $latestInvestedCapital) / 2
[decimal]$ttmNopat = 8735 * (1 - $taxRate)
[decimal]$ttmRoic = $ttmNopat / $averageInvestedCapital
Write-Output ('TTM reported ROIC=' + (Format-Percent $ttmRoic) + '; Jan IC=' + (Format-Number $janInvestedCapital) + '; average IC=' + (Format-Number $averageInvestedCapital))

[decimal]$probabilitySum = [decimal]0.02
[decimal]$weightedPerShare = 0
foreach ($scenario in $scenarios) {
    $probabilitySum += $scenario.Probability
    $weightedPerShare += $scenario.Probability * $baseResults[$scenario.Id].PerShare
}
$weightedPerShare += [decimal]0.02 * $impairmentPerShare
Write-Output ('Probability sum=' + $probabilitySum.ToString('0.00') + '; probability-weighted per share=' + $weightedPerShare.ToString('0.00'))
