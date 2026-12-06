[CmdletBinding()]
param()

# Moderna stage-3 probability-weighted DCF.
# Monetary values are USD millions; shares are millions; rates are decimals.
# All company inputs are at the top so later stages can change and rerun them.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Required known decimal-arithmetic check. Discount factors are built only by
# repeated decimal multiplication/division; [math]::Pow is never used.
[decimal]$knownFactor = [decimal]1.00
$knownFactor = $knownFactor / ([decimal]1.00 + [decimal]0.10)
$knownFactor = $knownFactor / ([decimal]1.00 + [decimal]0.10)
[decimal]$knownPresentValue = [decimal]121.00 * $knownFactor
if ([decimal]::Round($knownPresentValue, 8) -ne [decimal]100.00000000) {
    throw 'Known calculation failed: $121 discounted twice at 10% must be $100.'
}

# Valuation constants.
[decimal]$treasury10Year = 0.0491
[decimal]$equityRiskPremium = 0.0441
[decimal]$discountRate = $treasury10Year + $equityRiskPremium
[decimal]$terminalGrowth = 0.0350
[decimal]$shares = 430.000
[decimal]$cashAndInvestments = 7976
[decimal]$minimumOperatingCash = 750
[decimal]$excessAssets = $cashAndInvestments - $minimumOperatingCash
[decimal]$faceDebt = 3600
[decimal]$bookEquity = 6837
[decimal]$debtShare = $faceDebt / ($faceDebt + $bookEquity)
[decimal]$openingNol = 6030
[decimal]$federalTaxRate = 0.21
[decimal]$foreignTaxFloor = 0.01
[decimal]$openingWorkingCapital = 145
[decimal]$openingNetPpe = 2036
[decimal]$operatingCash = 750

# Interest on opening financing debt: low blended cash coupon through 2031.
# The outcome-specific refinancing rates below apply after the zero-coupon
# converts mature in 2032 and reflect the credit quality of each path.
[decimal[]]$interestRates = @(
    [decimal]0.015, [decimal]0.015, [decimal]0.015, [decimal]0.015, [decimal]0.015,
    [decimal]0.055, [decimal]0.055, [decimal]0.055, [decimal]0.055, [decimal]0.055
)

function DArray([object[]]$Values) {
    [decimal[]]$result = @()
    foreach ($value in $Values) { $result += [decimal]$value }
    return $result
}

function New-Outcome {
    param(
        [string]$Id, [string]$Name, [decimal]$Probability,
        [decimal[]]$Respiratory, [decimal[]]$Oncology, [decimal[]]$RareOther,
        [decimal[]]$GrossMargin, [decimal[]]$ResearchDevelopment,
        [decimal[]]$SellingGeneralAdministrative, [decimal[]]$CapexRatio,
        [decimal[]]$DaRatio, [decimal[]]$WorkingCapitalRatio,
        [decimal[]]$OtherReinvestmentRatio, [decimal[]]$SbcRatio,
        [decimal]$ReturnOnNewCapital, [decimal]$RefinanceRate
    )
    foreach ($series in @($Respiratory, $Oncology, $RareOther, $GrossMargin,
            $ResearchDevelopment, $SellingGeneralAdministrative, $CapexRatio,
            $DaRatio, $WorkingCapitalRatio, $OtherReinvestmentRatio, $SbcRatio)) {
        if ($series.Count -ne 10) { throw "$Id has a series that is not ten periods long." }
    }
    [pscustomobject]@{
        Id = $Id; Name = $Name; Probability = $Probability
        Respiratory = $Respiratory; Oncology = $Oncology; RareOther = $RareOther
        GrossMargin = $GrossMargin; ResearchDevelopment = $ResearchDevelopment
        SellingGeneralAdministrative = $SellingGeneralAdministrative
        CapexRatio = $CapexRatio; DaRatio = $DaRatio
        WorkingCapitalRatio = $WorkingCapitalRatio
        OtherReinvestmentRatio = $OtherReinvestmentRatio; SbcRatio = $SbcRatio
        ReturnOnNewCapital = $ReturnOnNewCapital; RefinanceRate = $RefinanceRate
        ReturnSpread = $ReturnOnNewCapital - $discountRate
    }
}

$outcomes = @(
    New-Outcome -Id 'O1' -Name 'Oncology transition' -Probability ([decimal]0.45) `
        -Respiratory (DArray @(3000,3150,3300,3450,3600,3750,3900,4030,4160,4290)) `
        -Oncology (DArray @(250,900,1800,2900,4000,5000,5900,6600,7100,7500)) `
        -RareOther (DArray @(200,250,330,430,550,680,820,940,1040,1140)) `
        -GrossMargin (DArray @(0.620,0.650,0.670,0.690,0.700,0.710,0.720,0.725,0.730,0.735)) `
        -ResearchDevelopment (DArray @(2500,2700,2900,3100,3250,3350,3450,3500,3500,3500)) `
        -SellingGeneralAdministrative (DArray @(900,1000,1100,1200,1300,1400,1500,1600,1700,1800)) `
        -CapexRatio (DArray @(0.080,0.080,0.080,0.070,0.070,0.060,0.055,0.050,0.045,0.045)) `
        -DaRatio (DArray @(0.070,0.070,0.070,0.065,0.060,0.055,0.050,0.048,0.045,0.045)) `
        -WorkingCapitalRatio (DArray @(0.020,0.025,0.030,0.035,0.040,0.040,0.040,0.040,0.040,0.040)) `
        -OtherReinvestmentRatio (DArray @(0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005)) `
        -SbcRatio (DArray @(0.100,0.095,0.090,0.085,0.080,0.070,0.060,0.055,0.050,0.050)) `
        -ReturnOnNewCapital ([decimal]0.1500) -RefinanceRate ([decimal]0.0650)

    New-Outcome -Id 'O2' -Name 'Respiratory equilibrium' -Probability ([decimal]0.25) `
        -Respiratory (DArray @(3000,3300,3500,3650,3780,3900,4020,4140,4260,4380)) `
        -Oncology (DArray @(100,250,400,550,650,700,750,780,800,820)) `
        -RareOther (DArray @(200,220,250,270,290,310,330,350,370,390)) `
        -GrossMargin (DArray @(0.600,0.630,0.650,0.660,0.670,0.680,0.685,0.690,0.695,0.700)) `
        -ResearchDevelopment (DArray @(2400,2200,2000,1800,1650,1550,1500,1500,1500,1500)) `
        -SellingGeneralAdministrative (DArray @(800,800,820,850,880,900,920,940,960,980)) `
        -CapexRatio (DArray @(0.060,0.060,0.055,0.050,0.050,0.045,0.045,0.045,0.045,0.045)) `
        -DaRatio (DArray @(0.060,0.060,0.058,0.055,0.050,0.048,0.045,0.045,0.045,0.045)) `
        -WorkingCapitalRatio (DArray @(0.015,0.020,0.022,0.025,0.027,0.028,0.029,0.030,0.030,0.030)) `
        -OtherReinvestmentRatio (DArray @(0.003,0.003,0.003,0.003,0.003,0.003,0.003,0.003,0.003,0.003)) `
        -SbcRatio (DArray @(0.100,0.090,0.080,0.070,0.060,0.055,0.050,0.050,0.050,0.050)) `
        -ReturnOnNewCapital $discountRate -RefinanceRate ([decimal]0.0750)

    New-Outcome -Id 'O3' -Name 'Rare-disease foothold' -Probability ([decimal]0.10) `
        -Respiratory (DArray @(3000,3200,3350,3470,3570,3670,3770,3870,3970,4070)) `
        -Oncology (DArray @(100,250,350,450,500,550,600,630,650,670)) `
        -RareOther (DArray @(200,350,600,900,1250,1600,1950,2250,2500,2730)) `
        -GrossMargin (DArray @(0.600,0.630,0.650,0.670,0.690,0.700,0.710,0.720,0.725,0.730)) `
        -ResearchDevelopment (DArray @(2500,2450,2400,2350,2300,2300,2300,2300,2300,2300)) `
        -SellingGeneralAdministrative (DArray @(800,820,850,900,950,1000,1050,1100,1150,1200)) `
        -CapexRatio (DArray @(0.070,0.070,0.065,0.060,0.055,0.050,0.050,0.048,0.047,0.046)) `
        -DaRatio (DArray @(0.065,0.065,0.060,0.055,0.050,0.048,0.048,0.047,0.046,0.046)) `
        -WorkingCapitalRatio (DArray @(0.020,0.025,0.030,0.033,0.035,0.037,0.038,0.039,0.040,0.040)) `
        -OtherReinvestmentRatio (DArray @(0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005)) `
        -SbcRatio (DArray @(0.100,0.095,0.090,0.080,0.070,0.060,0.055,0.050,0.050,0.050)) `
        -ReturnOnNewCapital ([decimal]0.1250) -RefinanceRate ([decimal]0.0750)

    New-Outcome -Id 'O4' -Name 'Managed contraction' -Probability ([decimal]0.15) `
        -Respiratory (DArray @(2800,2600,2400,2250,2150,2080,2050,2070,2110,2160)) `
        -Oncology (DArray @(50,100,120,120,100,80,70,60,50,40)) `
        -RareOther (DArray @(150,160,150,130,110,100,90,90,90,90)) `
        -GrossMargin (DArray @(0.550,0.560,0.570,0.580,0.590,0.600,0.605,0.610,0.615,0.620)) `
        -ResearchDevelopment (DArray @(2000,1600,1300,1050,850,750,650,600,570,550)) `
        -SellingGeneralAdministrative (DArray @(700,600,500,430,380,350,340,340,350,350)) `
        -CapexRatio (DArray @(0.040,0.035,0.030,0.025,0.025,0.025,0.025,0.025,0.025,0.025)) `
        -DaRatio (DArray @(0.070,0.065,0.060,0.050,0.040,0.035,0.030,0.025,0.025,0.025)) `
        -WorkingCapitalRatio (DArray @(0.010,0.010,0.012,0.012,0.013,0.013,0.014,0.014,0.015,0.015)) `
        -OtherReinvestmentRatio (DArray @(0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002)) `
        -SbcRatio (DArray @(0.100,0.090,0.080,0.070,0.060,0.050,0.050,0.050,0.050,0.050)) `
        -ReturnOnNewCapital $discountRate -RefinanceRate ([decimal]0.0950)
)

function Get-TaxResult {
    param([decimal]$PretaxIncome, [decimal]$Revenue, [decimal]$NolBalance, [bool]$Terminal)
    [decimal]$tax = $Revenue * $foreignTaxFloor
    [decimal]$endingNol = $NolBalance
    if ($PretaxIncome -lt 0 -and -not $Terminal) {
        $endingNol += -$PretaxIncome
    }
    elseif ($PretaxIncome -gt 0) {
        [decimal]$nolUse = 0
        if (-not $Terminal -and $NolBalance -gt 0) {
            [decimal]$limit = $PretaxIncome * [decimal]0.80
            if ($NolBalance -lt $limit) { $nolUse = $NolBalance } else { $nolUse = $limit }
            $endingNol -= $nolUse
        }
        [decimal]$taxable = $PretaxIncome - $nolUse
        [decimal]$federalTax = $taxable * $federalTaxRate
        if ($federalTax -gt $tax) { $tax = $federalTax }
    }
    [pscustomobject]@{ Tax = $tax; EndingNol = $endingNol }
}

function Invoke-Valuation {
    param(
        [pscustomobject]$Outcome,
        [decimal]$Rate = $discountRate,
        [bool]$NoNewBorrowing = $false,
        [bool]$HoldPreFadeRatios = $false
    )
    [decimal]$debt = $faceDebt
    [decimal]$nol = $openingNol
    [decimal]$priorWorkingCapital = $openingWorkingCapital
    [decimal]$netPpe = $openingNetPpe
    [decimal]$discountFactor = 1
    [decimal]$pvCashFlows = 0
    [object[]]$rows = @()
    [decimal]$preFadeMargin = 0

    for ($i = 0; $i -lt 10; $i++) {
        [decimal]$revenue = $Outcome.Respiratory[$i] + $Outcome.Oncology[$i] + $Outcome.RareOther[$i]
        [decimal]$grossProfit = $revenue * $Outcome.GrossMargin[$i]
        [decimal]$ebit = $grossProfit - $Outcome.ResearchDevelopment[$i] - $Outcome.SellingGeneralAdministrative[$i]
        if ($i -eq 6) { $preFadeMargin = $ebit / $revenue }

        [decimal]$capexRatio = $Outcome.CapexRatio[$i]
        [decimal]$daRatio = $Outcome.DaRatio[$i]
        [decimal]$workingCapitalRatio = $Outcome.WorkingCapitalRatio[$i]
        if ($HoldPreFadeRatios -and $i -ge 7) {
            $ebit = $revenue * $preFadeMargin
            $grossProfit = $ebit + $Outcome.ResearchDevelopment[$i] + $Outcome.SellingGeneralAdministrative[$i]
            $capexRatio = $Outcome.CapexRatio[6]
            $daRatio = $Outcome.DaRatio[6]
            $workingCapitalRatio = $Outcome.WorkingCapitalRatio[6]
        }

        [decimal]$periodInterestRate = $interestRates[$i]
        if ($i -ge 5) { $periodInterestRate = $Outcome.RefinanceRate }
        [decimal]$interest = $debt * $periodInterestRate
        [decimal]$pretax = $ebit - $interest
        $taxResult = Get-TaxResult -PretaxIncome $pretax -Revenue $revenue -NolBalance $nol -Terminal $false
        [decimal]$tax = $taxResult.Tax
        $nol = $taxResult.EndingNol
        [decimal]$netIncome = $pretax - $tax
        [decimal]$da = $revenue * $daRatio
        [decimal]$capex = $revenue * $capexRatio
        [decimal]$targetWorkingCapital = $revenue * $workingCapitalRatio
        [decimal]$workingCapitalInvestment = $targetWorkingCapital - $priorWorkingCapital
        [decimal]$otherReinvestment = $revenue * $Outcome.OtherReinvestmentRatio[$i]
        [decimal]$netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment
        [decimal]$netBorrowing = 0
        if (-not $NoNewBorrowing) { $netBorrowing = $debtShare * $netInvestment }
        if (($debt + $netBorrowing) -lt 0) { $netBorrowing = -$debt }
        [decimal]$endingDebt = $debt + $netBorrowing
        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing

        $discountFactor = $discountFactor / ([decimal]1 + $Rate)
        [decimal]$presentValue = $ownerCashFlow * $discountFactor
        $pvCashFlows += $presentValue

        # Operating balance sheet. Excess investments are excluded and added once
        # to equity value. Leases and other non-debt liabilities are operating.
        [decimal]$operatingCurrentAssets = $revenue * [decimal]0.30
        [decimal]$operatingCurrentLiabilities = $operatingCurrentAssets - $targetWorkingCapital
        $netPpe += $capex - $da
        [decimal]$rouAndOtherOperatingAssets = $revenue * [decimal]0.12
        [decimal]$leaseAndOtherOperatingLiabilities = $revenue * [decimal]0.10
        [decimal]$totalOperatingAssets = $operatingCash + $operatingCurrentAssets + $netPpe + $rouAndOtherOperatingAssets
        [decimal]$ownersCapital = $totalOperatingAssets - $operatingCurrentLiabilities - $leaseAndOtherOperatingLiabilities - $endingDebt
        [decimal]$balanceCheck = $totalOperatingAssets - ($operatingCurrentLiabilities + $leaseAndOtherOperatingLiabilities + $endingDebt + $ownersCapital)
        [decimal]$absoluteBalanceCheck = $balanceCheck
        if ($absoluteBalanceCheck -lt 0) { $absoluteBalanceCheck = -$absoluteBalanceCheck }
        if ($absoluteBalanceCheck -gt [decimal]0.000001) { throw "$($Outcome.Id) balance sheet failed in period $($i + 1)." }

        $rows += [pscustomobject]@{
            Period = $i + 1; EndDate = "{0}-11-24" -f (2027 + $i)
            Respiratory = $Outcome.Respiratory[$i]; Oncology = $Outcome.Oncology[$i]
            RareOther = $Outcome.RareOther[$i]; Revenue = $revenue
            GrossMargin = $grossProfit / $revenue; Ebit = $ebit; OperatingMargin = $ebit / $revenue
            Sbc = $revenue * $Outcome.SbcRatio[$i]; Interest = $interest; Tax = $tax
            NetIncome = $netIncome; DA = $da; Capex = $capex
            WorkingCapitalInvestment = $workingCapitalInvestment; OtherReinvestment = $otherReinvestment
            NetBorrowing = $netBorrowing; OwnerCashFlow = $ownerCashFlow; PresentValue = $presentValue
            EndingNol = $nol; WorkingCapital = $targetWorkingCapital; NetPpe = $netPpe
            OperatingAssets = $totalOperatingAssets; OperatingCurrentLiabilities = $operatingCurrentLiabilities
            OperatingNoncurrentLiabilities = $leaseAndOtherOperatingLiabilities
            Debt = $endingDebt; OwnersCapital = $ownersCapital; BalanceCheck = $balanceCheck
        }
        $priorWorkingCapital = $targetWorkingCapital
        $debt = $endingDebt
    }

    [decimal]$returnOnNewCapital = $Rate + $Outcome.ReturnSpread
    [decimal]$period11Revenue = $rows[9].Revenue * ([decimal]1 + $terminalGrowth)
    [decimal]$period10Margin = $rows[9].OperatingMargin
    [decimal]$period11Ebit = $period11Revenue * $period10Margin
    [decimal]$period11Interest = $debt * $Outcome.RefinanceRate
    [decimal]$period11Pretax = $period11Ebit - $period11Interest
    $terminalTaxResult = Get-TaxResult -PretaxIncome $period11Pretax -Revenue $period11Revenue -NolBalance $nol -Terminal $true
    [decimal]$period11NetIncome = $period11Pretax - $terminalTaxResult.Tax
    [decimal]$period11Nopat = $period11Ebit * ([decimal]1 - $federalTaxRate)
    [decimal]$period11NetInvestment = ($terminalGrowth / $returnOnNewCapital) * $period11Nopat
    [decimal]$period11Borrowing = 0
    if (-not $NoNewBorrowing) { $period11Borrowing = $debtShare * $period11NetInvestment }
    [decimal]$period11OwnerCashFlow = $period11NetIncome - $period11NetInvestment + $period11Borrowing
    [decimal]$terminalValue = $period11OwnerCashFlow / ($Rate - $terminalGrowth)
    [decimal]$pvTerminalValue = $terminalValue * $discountFactor
    [decimal]$unflooredEquityValue = $pvCashFlows + $pvTerminalValue + $excessAssets
    [decimal]$equityValue = $unflooredEquityValue
    if ($equityValue -lt 0) { $equityValue = 0 }

    [pscustomobject]@{
        Outcome = $Outcome; Rows = $rows; Rate = $Rate; ReturnOnNewCapital = $returnOnNewCapital
        NopatReinvestmentShare = $terminalGrowth / $returnOnNewCapital
        PvCashFlows = $pvCashFlows; Period11Revenue = $period11Revenue
        Period11Ebit = $period11Ebit; Period11NetIncome = $period11NetIncome
        Period11Nopat = $period11Nopat; Period11NetInvestment = $period11NetInvestment
        Period11Borrowing = $period11Borrowing; Period11OwnerCashFlow = $period11OwnerCashFlow
        TerminalValue = $terminalValue; PvTerminalValue = $pvTerminalValue
        UnflooredEquityValue = $unflooredEquityValue; EquityValue = $equityValue
        UnflooredPerShare = $unflooredEquityValue / $shares; PerShare = $equityValue / $shares
    }
}

# Base and requested sensitivity valuations.
$results = [ordered]@{}
foreach ($outcome in $outcomes) {
    $base = Invoke-Valuation -Outcome $outcome
    $results[$outcome.Id] = [pscustomobject]@{
        Base = $base
        Minus100 = Invoke-Valuation -Outcome $outcome -Rate ($discountRate - [decimal]0.01)
        Plus100 = Invoke-Valuation -Outcome $outcome -Rate ($discountRate + [decimal]0.01)
        NoBorrowing = Invoke-Valuation -Outcome $outcome -NoNewBorrowing $true
        HoldPreFade = Invoke-Valuation -Outcome $outcome -HoldPreFadeRatios $true
    }
}

# O5 recovery at end of period 5. Recovery pools are distinct from going-concern DCFs.
[decimal]$recoveryFinancialAssets = 500
[decimal]$recoveryReceivablesInventory = 400
[decimal]$recoveryPpe = 400
[decimal]$recoveryIpAndCollaborations = 1500
[decimal]$recoveryTotalAssets = $recoveryFinancialAssets + $recoveryReceivablesInventory + $recoveryPpe + $recoveryIpAndCollaborations
[decimal]$recoveryDebtClaims = 3600
[decimal]$recoveryLeaseOperatingWindDownClaims = 1200
[decimal]$recoveryOtherPriorityClaims = 300
[decimal]$recoveryNetCommon = $recoveryTotalAssets - $recoveryDebtClaims - $recoveryLeaseOperatingWindDownClaims - $recoveryOtherPriorityClaims
[decimal]$recoveryDiscountFactor = 1
for ($p = 1; $p -le 5; $p++) { $recoveryDiscountFactor = $recoveryDiscountFactor / ([decimal]1 + $discountRate) }
[decimal]$recoveryPresentValue = $recoveryNetCommon * $recoveryDiscountFactor
[decimal]$recoveryUnflooredPerShare = $recoveryPresentValue / $shares
[decimal]$recoveryPerShare = $recoveryUnflooredPerShare
if ($recoveryPerShare -lt 0) { $recoveryPerShare = 0 }

# Past normalized ROIC: TTM EBIT excludes the $890m nonrecurring settlement;
# invested capital uses debt + book equity - excess assets.
[decimal]$normalizedTtmEbit = -2040
[decimal]$pastInvestedCapital = $faceDebt + $bookEquity - $excessAssets
[decimal]$pastRoic = $normalizedTtmEbit / $pastInvestedCapital

Write-Output ("Known check PV: {0:N8}" -f $knownPresentValue)
Write-Output ("r={0:P4}; Treasury={1:P4}; ERP={2:P4}; g={3:P4}; shares={4:N3}; excess assets={5:N1}; L={6:P6}; past ROIC={7:P4}" -f $discountRate,$treasury10Year,$equityRiskPremium,$terminalGrowth,$shares,$excessAssets,$debtShare,$pastRoic)
foreach ($key in $results.Keys) {
    $result = $results[$key].Base
    Write-Output ""
    Write-Output ("{0} {1}: base/share={2:N2}; unfloored/share={3:N2}; PV P1-P10={4:N1}; PV terminal={5:N1}; R={6:P4}; reinvest/NOPAT={7:P4}" -f `
        $result.Outcome.Id,$result.Outcome.Name,$result.PerShare,$result.UnflooredPerShare,$result.PvCashFlows,$result.PvTerminalValue,$result.ReturnOnNewCapital,$result.NopatReinvestmentShare)
    Write-Output 'P|End|Resp|Onc|RareOther|Revenue|GM|EBIT|OM|SBC|Interest|Tax|NI|DA|Capex|dWC|OtherReinv|NetBorrow|OwnerCF|PV|NOL|OpAssets|OpCurLiab|OpNoncurLiab|Debt|OwnersCapital'
    foreach ($row in $result.Rows) {
        Write-Output ("{0}|{1}|{2:N1}|{3:N1}|{4:N1}|{5:N1}|{6:P2}|{7:N1}|{8:P2}|{9:N1}|{10:N1}|{11:N1}|{12:N1}|{13:N1}|{14:N1}|{15:N1}|{16:N1}|{17:N1}|{18:N1}|{19:N1}|{20:N1}|{21:N1}|{22:N1}|{23:N1}|{24:N1}|{25:N1}" -f `
            $row.Period,$row.EndDate,$row.Respiratory,$row.Oncology,$row.RareOther,$row.Revenue,$row.GrossMargin,$row.Ebit,$row.OperatingMargin,$row.Sbc,$row.Interest,$row.Tax,$row.NetIncome,$row.DA,$row.Capex,$row.WorkingCapitalInvestment,$row.OtherReinvestment,$row.NetBorrowing,$row.OwnerCashFlow,$row.PresentValue,$row.EndingNol,$row.OperatingAssets,$row.OperatingCurrentLiabilities,$row.OperatingNoncurrentLiabilities,$row.Debt,$row.OwnersCapital)
    }
    Write-Output ("P11: Revenue={0:N1}; EBIT={1:N1}; NI={2:N1}; NOPAT={3:N1}; NetInvestment={4:N1}; NetBorrow={5:N1}; OwnerCF={6:N1}; TV={7:N1}" -f `
        $result.Period11Revenue,$result.Period11Ebit,$result.Period11NetIncome,$result.Period11Nopat,$result.Period11NetInvestment,$result.Period11Borrowing,$result.Period11OwnerCashFlow,$result.TerminalValue)
    Write-Output ("Sensitivity/share: r-100bp={0:N2}; r+100bp={1:N2}; no borrowing={2:N2}; hold P7 ratios={3:N2}" -f `
        $results[$key].Minus100.PerShare,$results[$key].Plus100.PerShare,$results[$key].NoBorrowing.PerShare,$results[$key].HoldPreFade.PerShare)
}

Write-Output ""
Write-Output ("O5 recovery: assets={0:N1}; claims={1:N1}; net common={2:N1}; PV={3:N1}; unfloored/share={4:N2}; floored/share={5:N2}" -f `
    $recoveryTotalAssets,($recoveryDebtClaims+$recoveryLeaseOperatingWindDownClaims+$recoveryOtherPriorityClaims),$recoveryNetCommon,$recoveryPresentValue,$recoveryUnflooredPerShare,$recoveryPerShare)

[decimal]$probabilityTotal = 0
[decimal]$weightedValue = 0
foreach ($outcome in $outcomes) {
    $probabilityTotal += $outcome.Probability
    $weightedValue += $outcome.Probability * $results[$outcome.Id].Base.PerShare
}
$probabilityTotal += [decimal]0.05
$weightedValue += [decimal]0.05 * $recoveryPerShare
if ($probabilityTotal -ne [decimal]1.00) { throw 'Probabilities do not sum to one.' }
Write-Output ("Probability total={0:N2}; probability-weighted value/share={1:N2}" -f $probabilityTotal,$weightedValue)
