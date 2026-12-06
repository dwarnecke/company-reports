$ErrorActionPreference = 'Stop'

# All cash and share amounts in millions. Columns: sales, EBIT, pretax income, net income.
# MarketScreener, Projected Income Statement, quarterly and annual tables, Nov. 25 snapshot.
$Street = [ordered]@{
    Q426 = [decimal[]]@(3.161,-251.5,-253.8,-253.8)
    Q127 = [decimal[]]@(12.29,-255.9,-260,-237.4)
    Q227 = [decimal[]]@(26.4,-261,-265.8,-265.8)
    Q327 = [decimal[]]@(47.09,-262.4,-268.6,-268.6)
    Q427 = [decimal[]]@(70.6,-276.2,-272.2,-272.2)
    Q128 = [decimal[]]@(100,-232,-217,-217)
    Q228 = [decimal[]]@(122,-215,-200,-200)
    Q328 = [decimal[]]@(197.9,-170,-155,-155)
    FY27 = [decimal[]]@(150,-1024,-1018,-1018)
    FY28 = [decimal[]]@(803.5,-771.1,-773.1,-772.9)
}
$StreetAnnualEPS = [decimal[]]@(-0.4825,-0.3482)
$CoverShares = [decimal]2020.447857

# Published outside conventions. These are diagnostic only.
$MorningstarReportedWACC = [decimal]0.125
$CapitalConvictionBaseWACC = [decimal]0.145
$CapitalConvictionBullWACC = [decimal]0.125
$CapitalConvictionBearRate = [decimal]0.175
$CapitalConvictionBaseG = [decimal]0.025
$CapitalConvictionBullG = [decimal]0.03
$CapitalConvictionBaseShares = [decimal]3370
$DianaliticsWACC = [decimal]0.14
$DianaliticsExitMultiples = [decimal[]]@(5,6,3)
$DianaliticsShares = [decimal[]]@(2300,2150,2500)
$SimplyWallStRate = [decimal]0.0861
$SimplyWallStG = [decimal]0.0391
$SimplyWallStDisclosedYears = 10
$SimplyWallStDCF = @{
    TerminalFCFE = [decimal]10100; PVExplicit = [decimal]20200
    TerminalValue = [decimal]223600; PVTerminal = [decimal]98000
    Equity = [decimal]118200; FairValue = [decimal]58.49
}
$WolfeReportedRate = [decimal]0.125

$knownFactor = [decimal]1
foreach ($year in 1..2) { $knownFactor *= [decimal]1.1 }
if ([decimal]121 / $knownFactor -ne [decimal]100) { throw 'Decimal discount test failed.' }

# Load the audited case engine and recover corrected schedules before applying
# any outside conventions. The outside inputs above never enter that engine.
. (Join-Path $PSScriptRoot '04-refute-rebuild.ps1') > $null
$CorrectedShares = $ModelShares - $WithheldMillions
$CorrectedExcess = $ModelLiquid - $OperatingReserve - $WithholdingCash
$Original = [ordered]@{}
foreach ($id in $ScenarioProbability.Keys) {
    $Original[$id] = Invoke-Rebuild $id $BaseRate $BaseRate $false $true $true $true
}
$going = @('A','B','C')
$goingProbability = Sum-Decimal ($going | ForEach-Object { $ScenarioProbability[$_] })
$baseWeighted = Sum-Decimal ($ScenarioProbability.Keys | ForEach-Object { $Original[$_].PerShare * $ScenarioProbability[$_] })

$Street.Q428 = [decimal[]]@(foreach ($line in 0..3) {
    $Street.FY28[$line] - $Street.Q128[$line] - $Street.Q228[$line] - $Street.Q328[$line]
})
$StreetQ27Sum = [decimal[]]@(foreach ($line in 0..3) {
    $Street.Q127[$line] + $Street.Q227[$line] + $Street.Q327[$line] + $Street.Q427[$line]
})
$StreetP1 = [decimal[]]@(foreach ($line in 0..3) {
    $Street.Q426[$line] / 3 + $Street.Q127[$line] + $Street.Q227[$line] + $Street.Q327[$line] + 2 * $Street.Q427[$line] / 3
})
$StreetP2 = [decimal[]]@(foreach ($line in 0..3) {
    $Street.Q427[$line] / 3 + $Street.Q128[$line] + $Street.Q228[$line] + $Street.Q328[$line] + 2 * $Street.Q428[$line] / 3
})
'Street Q4 2028 residual, sales/EBIT/EBT/NI: {0}' -f ($Street.Q428 -join ' / ')
'Street 2027 sum of quarters, sales/EBIT/EBT/NI: {0}; separately published FY27: {1}' -f ($StreetQ27Sum -join ' / '), ($Street.FY27 -join ' / ')
'Street fiscal EPS published FY27/28: {0}; NI divided by vendor table shares={1:F5}/{2:F5}' -f
    ($StreetAnnualEPS -join ' / '), ($Street.FY27[3] / $CoverShares), ($Street.FY28[3] / $CoverShares)

for ($index = 0; $index -lt 2; $index++) {
    $cons = $StreetP1
    if ($index -eq 1) { $cons = $StreetP2 }
    $likely = $Original.B.Schedule[$index]
    $knownSales = Sum-Decimal ($going | ForEach-Object { $Original[$_].Schedule[$index].Sales * $ScenarioProbability[$_] })
    $knownIncome = Sum-Decimal ($going | ForEach-Object { $Original[$_].Schedule[$index].NICommon * $ScenarioProbability[$_] })
    $operatingToPretax = $cons[2] - $cons[1]
    $pretaxToNI = $cons[3] - $cons[2]
    $ourBasis = $likely.NICommon - $likely.EBIT
    $basis = $operatingToPretax + $pretaxToNI - $ourBasis
    $gap = $cons[3] - $likely.NICommon
    $scale = ($cons[0] - $likely.Sales) * ($likely.NICommon / $likely.Sales)
    $margin = $gap - $basis - $scale
    if ([math]::Abs($basis + $scale + $margin - $gap) -gt [decimal]0.00000001) { throw 'Gap failed to reconcile.' }
    'P{0} consensus revenue={1:F6} EBIT={2:F6} EBT={3:F6} NI={4:F6} EPS={5:F8}; B revenue={6:F6} NI={7:F6} EPS={8:F8} margin={9:P4}' -f
        ($index+1), $cons[0], $cons[1], $cons[2], $cons[3], ($cons[3]/$CorrectedShares), $likely.Sales,
        $likely.NICommon, ($likely.NICommon/$CorrectedShares), ($likely.NICommon/$likely.Sales)
    'P{0} going-concern probability contributions revenue={1:F6} NI={2:F6} EPS={3:F8}; conditional revenue={4:F6} NI={5:F6} EPS={6:F8}' -f
        ($index+1), $knownSales, $knownIncome, ($knownIncome/$CorrectedShares),
        ($knownSales/$goingProbability), ($knownIncome/$goingProbability), ($knownIncome/$goingProbability/$CorrectedShares)
    'P{0} gap={1:F6} basis observed={2:F6} (EBT-EBIT {3:F6}, NI-EBT {4:F6}, B NI-EBIT {5:F6}) scale={6:F6} margin residual={7:F6}; EPS denominator effect={8:F8}' -f
        ($index+1), $gap, $basis, $operatingToPretax, $pretaxToNI, $ourBasis, $scale, $margin,
        ($cons[3]/$CorrectedShares - $cons[3]/$CoverShares)
}

function Get-DiagnosticValue($Options) {
    $weighted = [decimal]0
    foreach ($id in $ScenarioProbability.Keys) {
        $caseRun = $Original[$id]
        if ($id -eq 'D') {
            $distressRate = $Options.Rate
            if ($null -ne $Options.DistressRate) { $distressRate = $Options.DistressRate }
            $dRecovery = $caseRun.NominalRecovery
            if ($Options.DropDistressSale) { $dRecovery -= Sum-Decimal $DistressProceeds }
            $factor = [decimal]1 + $distressRate
            $factor *= [decimal]1 + $distressRate
            $weighted += $ScenarioProbability[$id] * [math]::Max([decimal]0, $dRecovery / $factor / $Options.Shares)
            continue
        }

        $growth = $caseRun.G
        if ($null -ne $Options.Growth) { $growth = $Options.Growth }
        $incrementalReturn = $caseRun.R
        if ($null -ne $Options.RONIC) { $incrementalReturn = $Options.RONIC }
        $explicitPV = [decimal]0
        $discount = [decimal]1
        $availableToFund = $Options.Excess
        for ($i = 0; $i -lt $Options.Horizon; $i++) {
            $cashFlow = $caseRun.Schedule[$i].OCF
            $discount *= 1 + $Options.Rate
            $funding = [decimal]0
            if ($Options.FundOutside -and $cashFlow -lt 0) {
                $used = [math]::Min($availableToFund, -$cashFlow)
                $availableToFund -= $used
                $funding = -$cashFlow - $used
            }
            if ($Options.UndiscountBurn -and $cashFlow -lt 0) { $explicitPV += $cashFlow + $funding }
            else { $explicitPV += ($cashFlow + $funding) / $discount }
        }
        $last = $caseRun.Schedule[$Options.Horizon - 1]
        $taxShieldPV = [decimal]0
        if ($null -ne $Options.ExitSalesMultiple) {
            $terminal = $last.Sales * $Options.ExitSalesMultiple
        } else {
            $lastNormalizedNOPAT = $last.RecurringEBIT * (1 - $CombinedTaxRate)
            $normalizedNextNOPAT = $lastNormalizedNOPAT * (1 + $growth)
            $nextOwnerCash = $normalizedNextNOPAT * (1 - $growth / $incrementalReturn)
            if ($Options.DirectFCFEGrowth) {
                $baseNormalizedOwner10 = $lastNormalizedNOPAT * (1 - $caseRun.G / $caseRun.R)
                $nextOwnerCash = $baseNormalizedOwner10 * (1 + $growth)
            }
            $terminal = $nextOwnerCash / ($Options.Rate - $growth)
            $discount10 = $discount
            $federalEBIT11 = $last.RecurringEBIT * (1 + $growth)
            if ($Options.Horizon -eq 9) {
                $discount10 *= 1 + $Options.Rate
                $year10 = $caseRun.Schedule[9]
                $p10TaxSaving = $year10.EBIT * $CombinedTaxRate - $year10.IncomeTax
                $taxShieldPV += $p10TaxSaving / $discount10
                $federalEBIT11 *= 1 + $growth
            }
            $taxShieldPV += (Get-FiniteFederalShield $federalEBIT11 $caseRun.EndFederalRecent $growth $Options.Rate $discount10).PV
        }
        $unfloored = $explicitPV + $terminal / $discount + $Options.Excess + $taxShieldPV
        $weighted += $ScenarioProbability[$id] * [math]::Max([decimal]0, $unfloored / $Options.Shares)
    }
    $weighted
}

function Start-Bridge {
    @{
        Rate = $BaseRate; Horizon = $Original.A.Schedule.Count; Shares = $CorrectedShares; Excess = $CorrectedExcess
        Growth = $null; RONIC = $null; DirectFCFEGrowth = $false
        ExitSalesMultiple = $null; UndiscountBurn = $false; DistressRate = $null; DropDistressSale = $false
        FundOutside = $false
    }
}
function Write-Step([string]$Label, $Options, [decimal]$Previous) {
    $next = Get-DiagnosticValue $Options
    Write-Host ('{0}: {1:F9} to {2:F9}; signed delta {3:F9}' -f $Label, $Previous, $next, ($next-$Previous))
    $next
}

$test = Get-DiagnosticValue (Start-Bridge)
if ([math]::Abs($test - $baseWeighted) -gt [decimal]0.00000001) { throw 'Opening bridge does not match refute.' }
'Corrected opening: {0:F10}; shares={1:F6}; excess assets={2:F6}' -f $baseWeighted,$CorrectedShares,$CorrectedExcess

$config = Start-Bridge
$config.Rate = $MorningstarReportedWACC
$value = Write-Step 'Morningstar rate' $config $baseWeighted
$config.RONIC = $MorningstarReportedWACC
$value = Write-Step 'Morningstar terminal RONIC converges to WACC' $config $value
'Morningstar FCFF substitution has zero modeled net-debt or interest adjustment.'

$config = Start-Bridge
$config.Rate = $CapitalConvictionBaseWACC
$value = Write-Step 'Capital and Conviction base rate' $config $baseWeighted
$config.Horizon = 9
$value = Write-Step 'Capital and Conviction base horizon' $config $value
$config.Growth = $CapitalConvictionBaseG
$value = Write-Step 'Capital and Conviction base terminal growth' $config $value
$config.Shares = $CapitalConvictionBaseShares
$value = Write-Step 'Capital and Conviction base share count' $config $value
$config.FundOutside = $true
$value = Write-Step 'Capital and Conviction base external funding of modeled deficits' $config $value

$config = Start-Bridge
$config.Rate = $CapitalConvictionBullWACC
$value = Write-Step 'Capital and Conviction upside rate' $config $baseWeighted
$config.Horizon = 9
$value = Write-Step 'Capital and Conviction upside horizon' $config $value
$config.Growth = $CapitalConvictionBullG
$value = Write-Step 'Capital and Conviction upside terminal growth' $config $value

$config = Start-Bridge
$config.DistressRate = $CapitalConvictionBearRate
$value = Write-Step 'Capital and Conviction distressed rate for D' $config $baseWeighted
$config.DropDistressSale = $true
$value = Write-Step 'Capital and Conviction distressed zero sale for D' $config $value

$config = Start-Bridge
$config.Rate = $DianaliticsWACC
$dianRateOnly = Write-Step 'Dianalitics common rate' $config $baseWeighted
for ($i = 0; $i -lt $DianaliticsExitMultiples.Count; $i++) {
    $config = Start-Bridge
    $config.Rate = $DianaliticsWACC
    $config.Horizon = 4
    $config.ExitSalesMultiple = $DianaliticsExitMultiples[$i]
    $value = Write-Step ("Dianalitics {0}x exit at P4" -f $config.ExitSalesMultiple) $config $dianRateOnly
    $config.UndiscountBurn = $true
    $value = Write-Step ("Dianalitics {0}x undiscounted model interim burn" -f $config.ExitSalesMultiple) $config $value
    $config.Shares = $DianaliticsShares[$i]
    $value = Write-Step ("Dianalitics {0}x share count" -f $config.ExitSalesMultiple) $config $value
    $config.FundOutside = $true
    $value = Write-Step ("Dianalitics {0}x external funding of modeled deficits" -f $config.ExitSalesMultiple) $config $value
}

$config = Start-Bridge
$config.Rate = $SimplyWallStRate
$value = Write-Step 'Simply Wall St rate' $config $baseWeighted
$config.Horizon = $SimplyWallStDisclosedYears
$value = Write-Step 'Simply Wall St explicit horizon' $config $value
$config.Growth = $SimplyWallStG
$value = Write-Step 'Simply Wall St terminal growth proxy' $config $value
$config.DirectFCFEGrowth = $true
$value = Write-Step 'Simply Wall St direct terminal owner cash growth' $config $value
$config.Excess = [decimal]0
$value = Write-Step 'Simply Wall St implied no separate excess cash addition' $config $value
$config.Shares = $CoverShares
$value = Write-Step 'Simply Wall St filed basic share denominator' $config $value
'Simply Wall St approximate denominator implied by rounded equity and per-share inputs={0:F4}; P10 FCF capitalization at rate/g proxy={1:F2}, published terminal={2:F2}; sum of published PVs={3:F2}' -f
    ($SimplyWallStDCF.Equity / $SimplyWallStDCF.FairValue),
    ($SimplyWallStDCF.TerminalFCFE * (1+$SimplyWallStG) / ($SimplyWallStRate-$SimplyWallStG)),
    $SimplyWallStDCF.TerminalValue, ($SimplyWallStDCF.PVExplicit + $SimplyWallStDCF.PVTerminal)

$config = Start-Bridge
$config.Rate = $WolfeReportedRate
$value = Write-Step 'Wolfe rate as reported by Investing.com' $config $baseWeighted
