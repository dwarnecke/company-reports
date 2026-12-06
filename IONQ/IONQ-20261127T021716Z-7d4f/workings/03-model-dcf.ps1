# IonQ model-stage scenario valuation.
# USD millions except rates and per-share amounts. Inputs are grouped at the top.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Valuation constants
$valuationDate = [datetime]'2026-11-26'
$treasuryYield = [decimal]0.0485
$equityRiskPremium = [decimal]0.0441
$discountRate = $treasuryYield + $equityRiskPremium
$terminalGrowth = [decimal]0.0400
$shares = [decimal]530.74172526901472942956522728
$fy2026GuidanceMidpoint = [decimal]510.000
$nineMonth2026Revenue = [decimal]318.549
$impliedQ4Revenue = $fy2026GuidanceMidpoint - $nineMonth2026Revenue
$annualizedQ4ExitRevenue = $impliedQ4Revenue * [decimal]4
$period1Days = [decimal]365
$remainingFy2026Days = [decimal]35
$period1Fy2027Days = $period1Days - $remainingFy2026Days

# Balance-sheet and financing inputs at September 30, 2026
$reportedDebt = [decimal]65.610
$financeLeases = [decimal]28.392
$openingDebt = $reportedDebt + $financeLeases
$parentBookEquity = [decimal]4990.373
$investedCapital = $openingDebt + $parentBookEquity
$debtShare = $openingDebt / $investedCapital
$weightedDebtRate = (([decimal]30.533 * [decimal]0.0344) +
    ([decimal]36.581 * [decimal]0.1110) +
    ([decimal]28.392 * [decimal]0.0940)) / ([decimal]30.533 + [decimal]36.581 + [decimal]28.392)

# Excess-asset bridge at the valuation date
$liquidAssetsSep30 = [decimal]1662.394
$octoberOfferingNet = [decimal]1990.000
$estimatedInterimCashUse = [decimal]130.000
$minimumOperatingCash = [decimal]300.000
$valuationDateLiquidAssets = $liquidAssetsSep30 + $octoberOfferingNet - $estimatedInterimCashUse
$excessAssets = $valuationDateLiquidAssets - $minimumOperatingCash

# Operating balance-sheet opening values
$openingNonCashNowc = [decimal]0.000
$openingGoodwill = [decimal]3222.103
$openingDepreciableAssets = [decimal]859.423 + [decimal]1145.061
$otherOperatingAssets = [decimal]423.746
$operatingLiabilityRatio = [decimal]0.20

# Tax inputs. The model conservatively starts with only the NOL and credits filed at Dec. 31, 2025.
$openingFederalNol = [decimal]653.800
$openingTaxCredits = [decimal]64.200
$cashTaxRate = [decimal]0.2500
$federalNolAnnualLimit = [decimal]0.8000

# TTM ROIC reference
$ttmOperatingIncome = [decimal]-1270.456
$pastRoic = $ttmOperatingIncome / $investedCapital

# Terminal returns on new capital. O1 and O2 use the durable moats assigned in the weigh stage.
$returnO1 = [decimal]0.1500
$returnO2 = [decimal]0.1050

# Peer return brackets (source-currency millions; ratios do not require currency translation).
$gfsEbit = [decimal]797
$gfsTaxRate = [decimal]0.21
$gfsEquity = [decimal]11983
$gfsDebt = [decimal]1151
$gfsLeases = [decimal]556
$gfsCashAndSecurities = [decimal]3990
$gfsInvestedCapital = $gfsEquity + $gfsDebt + $gfsLeases - $gfsCashAndSecurities
$gfsRoic = ($gfsEbit * ([decimal]1-$gfsTaxRate)) / $gfsInvestedCapital
$tsmcEbit = [decimal]1936091.7
$tsmcIncomeBeforeTax = [decimal]2041654.7
$tsmcIncomeTax = [decimal]346529.8
$tsmcEquity = [decimal]5396219.2
$tsmcDebt = [decimal]1032988
$tsmcLeases = [decimal]35000
$tsmcCashAndSecurities = [decimal]3068595
$tsmcInvestedCapital = $tsmcEquity + $tsmcDebt + $tsmcLeases - $tsmcCashAndSecurities
$tsmcEffectiveTaxRate = $tsmcIncomeTax / $tsmcIncomeBeforeTax
$tsmcRoic = ($tsmcEbit * ([decimal]1-$tsmcEffectiveTaxRate)) / $tsmcInvestedCapital

# Analytical segments are Quantum platform/adjacent, Foundry, and Security.
# Each scenario has period-1 revenue, period 2-10 segment growth, and consolidated ratios.
$cases = @(
    @{
        Id='O1'; Name='Quantum leadership'; Probability=[decimal]0.20; R=$returnO1
        P1=[decimal[]]@(450,520,60)
        QuantumGrowth=[decimal[]]@(0.40,0.38,0.35,0.30,0.25,0.20,0.15,0.10,0.05)
        FoundryGrowth=[decimal[]]@(0.12,0.11,0.10,0.09,0.08,0.07,0.06,0.05,0.04)
        SecurityGrowth=[decimal[]]@(0.30,0.28,0.25,0.22,0.18,0.15,0.12,0.08,0.05)
        GrossMargin=[decimal[]]@(0.34,0.38,0.42,0.47,0.51,0.54,0.56,0.58,0.59,0.60)
        RAndD=[decimal[]]@(0.42,0.37,0.32,0.28,0.24,0.21,0.19,0.18,0.17,0.16)
        SalesMarketing=[decimal[]]@(0.12,0.11,0.10,0.09,0.08,0.075,0.07,0.07,0.07,0.07)
        GAndA=[decimal[]]@(0.26,0.22,0.18,0.15,0.13,0.11,0.10,0.09,0.085,0.08)
        DA=[decimal[]]@(0.50,0.38,0.29,0.22,0.16,0.12,0.09,0.07,0.06,0.055)
        Capex=[decimal[]]@(0.08,0.08,0.08,0.075,0.07,0.065,0.06,0.06,0.06,0.06)
        Nowc=[decimal[]]@(0.18,0.17,0.16,0.15,0.14,0.13,0.12,0.11,0.10,0.10)
        OtherReinvestment=[decimal[]]@(0.08,0.075,0.07,0.065,0.06,0.055,0.05,0.045,0.04,0.04)
        SBC=[decimal[]]@(0.40,0.32,0.26,0.21,0.17,0.14,0.11,0.09,0.07,0.06)
    },
    @{
        Id='O2'; Name='Domestic infrastructure'; Probability=[decimal]0.25; R=$returnO2
        P1=[decimal[]]@(320,560,55)
        QuantumGrowth=[decimal[]]@(0.10,0.10,0.08,0.07,0.06,0.05,0.05,0.045,0.04)
        FoundryGrowth=[decimal[]]@(0.14,0.12,0.03,0.10,0.09,0.08,0.07,0.05,0.04)
        SecurityGrowth=[decimal[]]@(0.12,0.10,0.08,0.07,0.06,0.05,0.05,0.045,0.04)
        GrossMargin=[decimal[]]@(0.30,0.31,0.32,0.33,0.34,0.35,0.36,0.37,0.38,0.39)
        RAndD=[decimal[]]@(0.34,0.30,0.26,0.22,0.19,0.17,0.15,0.14,0.13,0.12)
        SalesMarketing=[decimal[]]@(0.09,0.085,0.08,0.075,0.07,0.065,0.06,0.055,0.05,0.05)
        GAndA=[decimal[]]@(0.23,0.20,0.17,0.14,0.12,0.105,0.09,0.08,0.075,0.07)
        DA=[decimal[]]@(0.55,0.45,0.36,0.29,0.23,0.18,0.14,0.11,0.085,0.065)
        Capex=[decimal[]]@(0.09,0.09,0.085,0.08,0.075,0.07,0.065,0.06,0.06,0.06)
        Nowc=[decimal[]]@(0.15,0.145,0.14,0.135,0.13,0.125,0.12,0.115,0.11,0.11)
        OtherReinvestment=[decimal[]]@(0.04,0.04,0.035,0.035,0.03,0.03,0.025,0.025,0.02,0.02)
        SBC=[decimal[]]@(0.40,0.34,0.28,0.23,0.19,0.16,0.13,0.11,0.09,0.08)
    },
    @{
        Id='O3'; Name='Security pivot'; Probability=[decimal]0.10; R=$discountRate
        P1=[decimal[]]@(290,500,110)
        QuantumGrowth=[decimal[]]@(0.07,0.06,0.05,0.05,0.045,0.045,0.04,0.04,0.04)
        FoundryGrowth=[decimal[]]@(0.05,0.04,0.04,0.04,0.04,0.04,0.04,0.04,0.04)
        SecurityGrowth=[decimal[]]@(0.35,0.32,0.28,0.24,0.20,0.16,0.12,0.08,0.05)
        GrossMargin=[decimal[]]@(0.32,0.36,0.41,0.46,0.51,0.55,0.58,0.60,0.61,0.62)
        RAndD=[decimal[]]@(0.38,0.34,0.29,0.25,0.22,0.19,0.17,0.16,0.15,0.15)
        SalesMarketing=[decimal[]]@(0.14,0.14,0.135,0.13,0.125,0.12,0.115,0.11,0.105,0.10)
        GAndA=[decimal[]]@(0.24,0.21,0.18,0.15,0.13,0.11,0.10,0.09,0.08,0.08)
        DA=[decimal[]]@(0.56,0.45,0.35,0.27,0.20,0.14,0.10,0.07,0.055,0.045)
        Capex=[decimal[]]@(0.06,0.06,0.055,0.05,0.05,0.045,0.04,0.04,0.04,0.04)
        Nowc=[decimal[]]@(0.12,0.115,0.11,0.105,0.10,0.095,0.09,0.085,0.08,0.08)
        OtherReinvestment=[decimal[]]@(0.06,0.055,0.05,0.045,0.04,0.035,0.03,0.03,0.03,0.03)
        SBC=[decimal[]]@(0.38,0.31,0.24,0.19,0.15,0.12,0.10,0.08,0.07,0.06)
    },
    @{
        Id='O4'; Name='Integration stall'; Probability=[decimal]0.35; R=$discountRate
        P1=[decimal[]]@(260,455,45)
        QuantumGrowth=[decimal[]]@(0.00,-0.05,0.00,0.02,0.03,0.035,0.04,0.04,0.04)
        FoundryGrowth=[decimal[]]@(-0.03,-0.08,0.00,0.02,0.03,0.035,0.04,0.04,0.04)
        SecurityGrowth=[decimal[]]@(0.10,0.05,0.02,0.03,0.03,0.035,0.04,0.04,0.04)
        GrossMargin=[decimal[]]@(0.25,0.25,0.26,0.28,0.31,0.34,0.36,0.37,0.38,0.39)
        RAndD=[decimal[]]@(0.46,0.42,0.36,0.30,0.25,0.21,0.18,0.16,0.145,0.13)
        SalesMarketing=[decimal[]]@(0.14,0.13,0.12,0.10,0.09,0.08,0.07,0.065,0.06,0.055)
        GAndA=[decimal[]]@(0.30,0.27,0.23,0.19,0.16,0.13,0.11,0.095,0.08,0.07)
        DA=[decimal[]]@(0.66,0.60,0.52,0.44,0.36,0.28,0.20,0.14,0.09,0.065)
        Capex=[decimal[]]@(0.06,0.055,0.05,0.045,0.04,0.04,0.04,0.04,0.045,0.05)
        Nowc=[decimal[]]@(0.20,0.19,0.18,0.17,0.16,0.15,0.14,0.13,0.12,0.12)
        OtherReinvestment=[decimal[]]@(0.07,0.065,0.06,0.055,0.05,0.045,0.04,0.035,0.03,0.03)
        SBC=[decimal[]]@(0.45,0.40,0.34,0.29,0.24,0.20,0.16,0.13,0.11,0.09)
    }
)

function Assert-DecimalEqual([decimal]$Actual, [decimal]$Expected, [string]$Label) {
    if ($Actual -ne $Expected) { throw "$Label failed: actual $Actual, expected $Expected" }
}

function Get-MinDecimal([decimal]$A, [decimal]$B) {
    if ($A -lt $B) { return $A }
    return $B
}

function Get-MaxDecimal([decimal]$A, [decimal]$B) {
    if ($A -gt $B) { return $A }
    return $B
}

function Get-DiscountFactors([decimal]$Rate, [int]$Periods) {
    $factors = [decimal[]]::new($Periods)
    $factor = [decimal]1
    for ($i = 0; $i -lt $Periods; $i++) {
        $factor = $factor / ([decimal]1 + $Rate)
        $factors[$i] = $factor
    }
    return $factors
}

function Get-CaseValuation {
    param(
        [hashtable]$Case,
        [decimal]$Rate,
        [bool]$AllowBorrowing = $true,
        [bool]$HoldPreFadeRatios = $false
    )

    $quantum = [decimal[]]::new(10)
    $foundry = [decimal[]]::new(10)
    $security = [decimal[]]::new(10)
    $quantum[0] = $Case.P1[0]
    $foundry[0] = $Case.P1[1]
    $security[0] = $Case.P1[2]
    for ($i = 1; $i -lt 10; $i++) {
        $quantum[$i] = $quantum[$i-1] * ([decimal]1 + $Case.QuantumGrowth[$i-1])
        $foundry[$i] = $foundry[$i-1] * ([decimal]1 + $Case.FoundryGrowth[$i-1])
        $security[$i] = $security[$i-1] * ([decimal]1 + $Case.SecurityGrowth[$i-1])
    }

    $discountFactors = Get-DiscountFactors -Rate $Rate -Periods 10
    $schedule = @()
    $debt = $openingDebt
    $priorNonCashNowc = $openingNonCashNowc
    $priorOperatingCash = $minimumOperatingCash
    $nol = $openingFederalNol
    $taxCredits = $openingTaxCredits
    $netDepreciableAssets = $openingDepreciableAssets
    $pvOwnerCashFlow = [decimal]0

    for ($i = 0; $i -lt 10; $i++) {
        $ratioIndex = $i
        if ($HoldPreFadeRatios -and $i -ge 7) { $ratioIndex = 6 }
        $revenue = $quantum[$i] + $foundry[$i] + $security[$i]
        $grossProfit = $revenue * $Case.GrossMargin[$ratioIndex]
        $rd = $revenue * $Case.RAndD[$ratioIndex]
        $sm = $revenue * $Case.SalesMarketing[$ratioIndex]
        $ga = $revenue * $Case.GAndA[$ratioIndex]
        $da = $revenue * $Case.DA[$ratioIndex]
        # SBC is a memorandum included in operating costs; its disclosure path
        # is not one of the ratios frozen by the pre-fade sensitivity.
        $sbc = $revenue * $Case.SBC[$i]
        $ebit = $grossProfit - $rd - $sm - $ga - $da
        $openingDebtForInterest = $debt
        $interest = $openingDebtForInterest * $weightedDebtRate
        $ebt = $ebit - $interest
        $tax = [decimal]0
        if ($ebt -le 0) {
            $nol += -$ebt
        } else {
            $nolLimit = $ebt * $federalNolAnnualLimit
            $nolUsed = Get-MinDecimal -A $nol -B $nolLimit
            $taxableIncome = $ebt - $nolUsed
            $taxBeforeCredits = $taxableIncome * $cashTaxRate
            $creditUsed = Get-MinDecimal -A $taxCredits -B $taxBeforeCredits
            $tax = $taxBeforeCredits - $creditUsed
            $nol -= $nolUsed
            $taxCredits -= $creditUsed
        }
        $netIncome = $ebt - $tax
        $capex = $revenue * $Case.Capex[$ratioIndex]
        # The pre-fade sensitivity freezes only operating margin, D&A, capex,
        # and working capital. Other reinvestment keeps its base path.
        $otherReinvestment = $revenue * $Case.OtherReinvestment[$i]
        $operatingCash = Get-MaxDecimal -A $minimumOperatingCash -B ($revenue * [decimal]0.05)
        $nonCashNowc = $revenue * $Case.Nowc[$ratioIndex]
        $workingCapitalInvestment = ($nonCashNowc + $operatingCash) - ($priorNonCashNowc + $priorOperatingCash)
        $netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment
        $netBorrowing = [decimal]0
        if ($AllowBorrowing) { $netBorrowing = $debtShare * $netInvestment }
        if (($debt + $netBorrowing) -lt 0) { $netBorrowing = -$debt }
        $ownerCashFlow = $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing
        $debt += $netBorrowing

        $netDepreciableAssets = Get-MaxDecimal -A ([decimal]0) -B ($netDepreciableAssets + $capex + $otherReinvestment - $da)
        $operatingLiabilities = $revenue * $operatingLiabilityRatio
        $operatingWorkingCapitalAssets = $operatingLiabilities + $nonCashNowc
        $totalAssets = $operatingCash + $operatingWorkingCapitalAssets + $openingGoodwill + $netDepreciableAssets + $otherOperatingAssets
        $ownerCapital = $totalAssets - $operatingLiabilities - $debt
        $totalLiabilitiesAndEquity = $operatingLiabilities + $debt + $ownerCapital
        $balanceCheck = $totalAssets - $totalLiabilitiesAndEquity

        $pv = $ownerCashFlow * $discountFactors[$i]
        $pvOwnerCashFlow += $pv
        $schedule += [pscustomobject]@{
            Period=$i+1; EndDate=$valuationDate.AddYears($i+1).ToString('yyyy-MM-dd')
            Quantum=$quantum[$i]; Foundry=$foundry[$i]; Security=$security[$i]; Revenue=$revenue
            GrossMargin=$Case.GrossMargin[$ratioIndex]; GrossProfit=$grossProfit; RAndD=$rd; SalesMarketing=$sm
            GAndA=$ga; DA=$da; SBCMemo=$sbc; EBIT=$ebit; OperatingMargin=$ebit/$revenue
            Interest=$interest; CashTax=$tax; NetIncome=$netIncome; Capex=$capex
            WorkingCapitalInvestment=$workingCapitalInvestment; OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCashFlow=$ownerCashFlow
            DiscountFactor=$discountFactors[$i]; PresentValue=$pv; EndingDebt=$debt
            OperatingCash=$operatingCash; OperatingWorkingCapitalAssets=$operatingWorkingCapitalAssets
            NetLongLivedAssets=$openingGoodwill+$netDepreciableAssets; OtherOperatingAssets=$otherOperatingAssets
            TotalAssets=$totalAssets; OperatingLiabilities=$operatingLiabilities; OwnerCapital=$ownerCapital
            TotalLiabilitiesAndEquity=$totalLiabilitiesAndEquity; BalanceCheck=$balanceCheck; EndingNol=$nol
        }
        $priorNonCashNowc = $nonCashNowc
        $priorOperatingCash = $operatingCash
    }

    $p10 = $schedule[9]
    $period11Revenue = $p10.Revenue * ([decimal]1 + $terminalGrowth)
    $period11Ebit = $period11Revenue * $p10.OperatingMargin
    $period11Interest = $p10.EndingDebt * $weightedDebtRate
    $period11Ebt = $period11Ebit - $period11Interest
    $period11NetIncome = $period11Ebt * ([decimal]1 - $cashTaxRate)
    $period11Nopat = $period11Ebit * ([decimal]1 - $cashTaxRate)
    $terminalR = $Case.R
    if ($Case.Id -in @('O3','O4')) { $terminalR = $Rate }
    $period11NetInvestment = ($terminalGrowth / $terminalR) * $period11Nopat
    $terminalBorrowingShare = [decimal]0
    if ($AllowBorrowing) { $terminalBorrowingShare = $debtShare }
    $period11OwnerCashFlow = $period11NetIncome - $period11NetInvestment + ($terminalBorrowingShare * $period11NetInvestment)
    $terminalValue = $period11OwnerCashFlow / ($Rate - $terminalGrowth)
    $pvTerminal = $terminalValue * $discountFactors[9]
    $operatingValue = $pvOwnerCashFlow + $pvTerminal
    $unflooredEquityValue = $operatingValue + $excessAssets
    $equityValue = Get-MaxDecimal -A ([decimal]0) -B $unflooredEquityValue
    $perShare = $equityValue / $shares
    $unflooredPerShare = $unflooredEquityValue / $shares

    return [pscustomobject]@{
        Id=$Case.Id; Name=$Case.Name; Probability=$Case.Probability; Rate=$Rate; R=$terminalR
        Schedule=$schedule; PVExplicit=$pvOwnerCashFlow; Period11Nopat=$period11Nopat
        Period11NetIncome=$period11NetIncome; Period11NetInvestment=$period11NetInvestment
        Period11ReinvestmentShare=if ($period11Nopat -ne 0) { $period11NetInvestment/$period11Nopat } else { [decimal]0 }
        Period11OwnerCashFlow=$period11OwnerCashFlow; TerminalValue=$terminalValue; PVTerminal=$pvTerminal
        OperatingValue=$operatingValue; ExcessAssets=$excessAssets; UnflooredEquityValue=$unflooredEquityValue
        EquityValue=$equityValue; UnflooredPerShare=$unflooredPerShare; PerShare=$perShare
    }
}

# Small known checks before the valuation.
Assert-DecimalEqual -Actual ([decimal]2 + [decimal]2) -Expected ([decimal]4) -Label 'Known decimal addition test'
$knownFactors = Get-DiscountFactors -Rate ([decimal]0.10) -Periods 2
Assert-DecimalEqual -Actual $knownFactors[1] -Expected ([decimal]'0.8264462809917355371900826446') -Label 'Repeated discount factor test'

$results = @{}
foreach ($case in $cases) {
    $base = Get-CaseValuation -Case $case -Rate $discountRate -AllowBorrowing $true -HoldPreFadeRatios $false
    $minus100 = Get-CaseValuation -Case $case -Rate ($discountRate-[decimal]0.01) -AllowBorrowing $true -HoldPreFadeRatios $false
    $plus100 = Get-CaseValuation -Case $case -Rate ($discountRate+[decimal]0.01) -AllowBorrowing $true -HoldPreFadeRatios $false
    $noBorrowing = Get-CaseValuation -Case $case -Rate $discountRate -AllowBorrowing $false -HoldPreFadeRatios $false
    $preFade = Get-CaseValuation -Case $case -Rate $discountRate -AllowBorrowing $true -HoldPreFadeRatios $true
    $results[$case.Id] = [pscustomobject]@{ Base=$base; Minus100=$minus100; Plus100=$plus100; NoBorrowing=$noBorrowing; PreFade=$preFade }
}

# O5: three years of cash consumption followed by a court/asset-sale recovery.
$o5Burn = [decimal[]]@(1000,800,600)
$o5RemainingLiquid = $valuationDateLiquidAssets
foreach ($burn in $o5Burn) { $o5RemainingLiquid -= $burn }
$o5GrossNonCashRecovery = ([decimal]200*[decimal]0.60) + ([decimal]100*[decimal]0.10) +
    ([decimal]700*[decimal]0.35) + ([decimal]800*[decimal]0.05) + ([decimal]200*[decimal]0.10)
$o5SeniorDebtAndLeases = [decimal]100
$o5OperatingClaims = [decimal]500
$o5WindDownCosts = [decimal]500
$o5UnflooredRecovery = $o5RemainingLiquid + $o5GrossNonCashRecovery - $o5SeniorDebtAndLeases - $o5OperatingClaims - $o5WindDownCosts
$o5Recovery = Get-MaxDecimal -A ([decimal]0) -B $o5UnflooredRecovery
function Get-O5PerShare([decimal]$Rate) {
    $factors = Get-DiscountFactors -Rate $Rate -Periods 3
    return ($o5Recovery * $factors[2]) / $shares
}
$o5Base = Get-O5PerShare -Rate $discountRate
$o5Minus100 = Get-O5PerShare -Rate ($discountRate-[decimal]0.01)
$o5Plus100 = Get-O5PerShare -Rate ($discountRate+[decimal]0.01)

Write-Output 'Known decimal tests: PASS (2 + 2 = 4; 10% two-period discount factor by repeated division)'
Write-Output ''
Write-Output 'Constants'
[pscustomobject]@{
    ValuationDate=$valuationDate.ToString('yyyy-MM-dd'); Treasury=$treasuryYield; ERP=$equityRiskPremium
    DiscountRate=$discountRate; TerminalGrowth=$terminalGrowth; Shares=$shares; ExcessAssets=$excessAssets
    FinancingDebt=$openingDebt; InvestedCapital=$investedCapital; DebtShare=$debtShare
    WeightedDebtRate=$weightedDebtRate; PastROIC=$pastRoic
} | Format-List
Write-Output 'Peer ROIC brackets used to judge terminal R'
[pscustomobject]@{ Peer='GlobalFoundries FY2025'; NOPAT=$gfsEbit*([decimal]1-$gfsTaxRate); InvestedCapital=$gfsInvestedCapital; ROIC=$gfsRoic }
[pscustomobject]@{ Peer='TSMC FY2025'; NOPAT=$tsmcEbit*([decimal]1-$tsmcEffectiveTaxRate); InvestedCapital=$tsmcInvestedCapital; ROIC=$tsmcRoic } | Format-Table -AutoSize
Write-Output 'Period-1 bridge: 35 days of the Q4 exit run-rate plus 330 days of scenario FY2027'
$period1Bridge = @(foreach ($case in $cases) {
    $p1Revenue = $case.P1[0] + $case.P1[1] + $case.P1[2]
    [pscustomobject]@{
        Id=$case.Id; FY2026GuidanceMidpoint=$fy2026GuidanceMidpoint; NineMonthActual=$nineMonth2026Revenue
        ImpliedQ4=$impliedQ4Revenue; AnnualizedQ4Exit=$annualizedQ4ExitRevenue
        ImpliedScenarioFY2027=($p1Revenue-($annualizedQ4ExitRevenue*$remainingFy2026Days/$period1Days))*$period1Days/$period1Fy2027Days
        Period1Revenue=$p1Revenue
    }
})
$period1Bridge | Format-Table -AutoSize

foreach ($case in $cases) {
    $result = $results[$case.Id].Base
    Write-Output ''
    Write-Output ("{0} {1}: segment and income schedule" -f $case.Id,$case.Name)
    $result.Schedule | Select-Object Period,EndDate,Quantum,Foundry,Security,Revenue,GrossMargin,EBIT,OperatingMargin,Interest,CashTax,NetIncome,SBCMemo | Format-Table -AutoSize
    Write-Output ("{0} {1}: owner-cash-flow schedule" -f $case.Id,$case.Name)
    $result.Schedule | Select-Object Period,NetIncome,DA,Capex,WorkingCapitalInvestment,OtherReinvestment,NetInvestment,NetBorrowing,OwnerCashFlow,DiscountFactor,PresentValue | Format-Table -AutoSize
    Write-Output ("{0} {1}: operating balance sheet" -f $case.Id,$case.Name)
    $result.Schedule | Select-Object Period,OperatingCash,OperatingWorkingCapitalAssets,NetLongLivedAssets,OtherOperatingAssets,TotalAssets,OperatingLiabilities,EndingDebt,OwnerCapital,TotalLiabilitiesAndEquity,BalanceCheck | Format-Table -AutoSize
    Write-Output ("{0} valuation" -f $case.Id)
    $result | Select-Object PVExplicit,Period11Nopat,Period11NetIncome,Period11NetInvestment,Period11ReinvestmentShare,Period11OwnerCashFlow,TerminalValue,PVTerminal,OperatingValue,ExcessAssets,UnflooredEquityValue,EquityValue,UnflooredPerShare,PerShare | Format-List
}

Write-Output ''
Write-Output 'O5 recovery calculation'
[pscustomobject]@{
    StartingLiquidAssets=$valuationDateLiquidAssets; ThreeYearBurn=($o5Burn[0]+$o5Burn[1]+$o5Burn[2])
    RemainingLiquidAssets=$o5RemainingLiquid; GrossNonCashRecovery=$o5GrossNonCashRecovery
    SeniorDebtAndLeases=$o5SeniorDebtAndLeases; OperatingClaims=$o5OperatingClaims
    WindDownCosts=$o5WindDownCosts; UnflooredRecovery=$o5UnflooredRecovery; Recovery=$o5Recovery
    DiscountedPerShare=$o5Base
} | Format-List

Write-Output ''
Write-Output 'Sensitivity summary'
$sensitivityRows = foreach ($case in $cases) {
    [pscustomobject]@{
        Id=$case.Id; Base=$results[$case.Id].Base.PerShare; Minus100bp=$results[$case.Id].Minus100.PerShare
        Plus100bp=$results[$case.Id].Plus100.PerShare; NoNewBorrowing=$results[$case.Id].NoBorrowing.PerShare
        PreFadeRatios=$results[$case.Id].PreFade.PerShare
    }
}
$sensitivityRows += [pscustomobject]@{ Id='O5'; Base=$o5Base; Minus100bp=$o5Minus100; Plus100bp=$o5Plus100; NoNewBorrowing=$o5Base; PreFadeRatios='N/A' }
$sensitivityRows | Format-Table -AutoSize

Write-Output ''
Write-Output 'Probability-weighted value'
$weightedValue = [decimal]0
foreach ($case in $cases) { $weightedValue += $case.Probability * $results[$case.Id].Base.PerShare }
$weightedValue += [decimal]0.10 * $o5Base
[pscustomobject]@{ ProbabilityWeightedPerShare=$weightedValue } | Format-List
