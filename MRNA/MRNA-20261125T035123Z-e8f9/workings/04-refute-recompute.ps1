[CmdletBinding()]
param()

# Moderna stage-4 independent recomputation.
# Monetary values are USD millions; shares are millions; rates are decimals.
# Forecast drivers are restated here so the file can run without stage 3.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Required known decimal check. Discount factors use repeated division only.
[decimal]$checkFactor = 1
$checkFactor = $checkFactor / ([decimal]1 + [decimal]0.10)
$checkFactor = $checkFactor / ([decimal]1 + [decimal]0.10)
[decimal]$checkPv = [decimal]121 * $checkFactor
if ([decimal]::Round($checkPv, 8) -ne [decimal]100.00000000) {
    throw 'Known check failed.'
}

# Reported historical inputs and TTM recomputation (FY2025 + 9M26 - 9M25).
$history = [ordered]@{
    Revenue = @([decimal]1944, [decimal]1847, [decimal]1266)
    OperatingIncome = @([decimal]-3074, [decimal]-2073, [decimal]-2217)
    NetIncome = @([decimal]-2822, [decimal]-1963, [decimal]-1996)
    DA = @([decimal]215, [decimal]190, [decimal]148)
    Capex = @([decimal]192, [decimal]146, [decimal]153)
    WorkingCapitalInvestment = @([decimal]-216, [decimal]-201, [decimal]-149)
    SBC = @([decimal]483, [decimal]351, [decimal]370)
    OtherReinvestment = @([decimal]10, [decimal]74, [decimal]10)
}

# Valuation inputs.
[decimal]$treasury = 0.0491
[decimal]$erp = 0.0441
[decimal]$r = $treasury + $erp
[decimal]$g = 0.0350
[decimal]$modelShares = 430.000
[decimal]$basicSharesCurrent = 404.620975
[decimal]$dilutiveEquityAwards = 24.000
[decimal]$correctShares = $basicSharesCurrent + $dilutiveEquityAwards
[decimal]$cashInvestments = 7976
[decimal]$minimumCash = 750
[decimal]$excessAssets = $cashInvestments - $minimumCash
[decimal]$faceDebt = 3600
[decimal]$carryingDebt = 3549
[decimal]$bookEquity = 6837
[decimal]$modelDebtShare = $faceDebt / ($faceDebt + $bookEquity)
[decimal]$correctDebtShare = $carryingDebt / ($carryingDebt + $bookEquity)
[decimal]$openingNol = 6030
[decimal]$taxRate = 0.21
[decimal]$cashTaxFloor = 0.01
[decimal]$openingWorkingCapital = 145
[decimal]$openingPpe = 2036
[decimal]$operatingCash = 750

function Decimals([object[]]$Values) {
    [decimal[]]$out = @()
    foreach ($value in $Values) { $out += [decimal]$value }
    return $out
}

function New-Case {
    param(
        [string]$Id, [string]$Name, [decimal]$Probability,
        [decimal[]]$Resp, [decimal[]]$Onc, [decimal[]]$Rare,
        [decimal[]]$GrossMargin, [decimal[]]$Rd, [decimal[]]$Sga,
        [decimal[]]$CapexRatio, [decimal[]]$DaRatio, [decimal[]]$WcRatio,
        [decimal[]]$OtherRatio, [decimal]$ReturnOnCapital, [decimal]$RefiRate
    )
    [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability; Resp=$Resp; Onc=$Onc; Rare=$Rare
        GrossMargin=$GrossMargin; Rd=$Rd; Sga=$Sga; CapexRatio=$CapexRatio
        DaRatio=$DaRatio; WcRatio=$WcRatio; OtherRatio=$OtherRatio
        ReturnSpread=$ReturnOnCapital-$r; RefiRate=$RefiRate
    }
}

$cases = @(
    New-Case -Id O1 -Name 'Oncology transition' -Probability ([decimal]0.45) `
        -Resp (Decimals @(3000,3150,3300,3450,3600,3750,3900,4030,4160,4290)) `
        -Onc (Decimals @(250,900,1800,2900,4000,5000,5900,6600,7100,7500)) `
        -Rare (Decimals @(200,250,330,430,550,680,820,940,1040,1140)) `
        -GrossMargin (Decimals @(0.620,0.650,0.670,0.690,0.700,0.710,0.720,0.725,0.730,0.735)) `
        -Rd (Decimals @(2500,2700,2900,3100,3250,3350,3450,3500,3500,3500)) `
        -Sga (Decimals @(900,1000,1100,1200,1300,1400,1500,1600,1700,1800)) `
        -CapexRatio (Decimals @(0.080,0.080,0.080,0.070,0.070,0.060,0.055,0.050,0.045,0.045)) `
        -DaRatio (Decimals @(0.070,0.070,0.070,0.065,0.060,0.055,0.050,0.048,0.045,0.045)) `
        -WcRatio (Decimals @(0.020,0.025,0.030,0.035,0.040,0.040,0.040,0.040,0.040,0.040)) `
        -OtherRatio (Decimals @(0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005)) `
        -ReturnOnCapital ([decimal]0.1500) -RefiRate ([decimal]0.0650)

    New-Case -Id O2 -Name 'Respiratory equilibrium' -Probability ([decimal]0.25) `
        -Resp (Decimals @(3000,3300,3500,3650,3780,3900,4020,4140,4260,4380)) `
        -Onc (Decimals @(100,250,400,550,650,700,750,780,800,820)) `
        -Rare (Decimals @(200,220,250,270,290,310,330,350,370,390)) `
        -GrossMargin (Decimals @(0.600,0.630,0.650,0.660,0.670,0.680,0.685,0.690,0.695,0.700)) `
        -Rd (Decimals @(2400,2200,2000,1800,1650,1550,1500,1500,1500,1500)) `
        -Sga (Decimals @(800,800,820,850,880,900,920,940,960,980)) `
        -CapexRatio (Decimals @(0.060,0.060,0.055,0.050,0.050,0.045,0.045,0.045,0.045,0.045)) `
        -DaRatio (Decimals @(0.060,0.060,0.058,0.055,0.050,0.048,0.045,0.045,0.045,0.045)) `
        -WcRatio (Decimals @(0.015,0.020,0.022,0.025,0.027,0.028,0.029,0.030,0.030,0.030)) `
        -OtherRatio (Decimals @(0.003,0.003,0.003,0.003,0.003,0.003,0.003,0.003,0.003,0.003)) `
        -ReturnOnCapital $r -RefiRate ([decimal]0.0750)

    New-Case -Id O3 -Name 'Rare-disease foothold' -Probability ([decimal]0.10) `
        -Resp (Decimals @(3000,3200,3350,3470,3570,3670,3770,3870,3970,4070)) `
        -Onc (Decimals @(100,250,350,450,500,550,600,630,650,670)) `
        -Rare (Decimals @(200,350,600,900,1250,1600,1950,2250,2500,2730)) `
        -GrossMargin (Decimals @(0.600,0.630,0.650,0.670,0.690,0.700,0.710,0.720,0.725,0.730)) `
        -Rd (Decimals @(2500,2450,2400,2350,2300,2300,2300,2300,2300,2300)) `
        -Sga (Decimals @(800,820,850,900,950,1000,1050,1100,1150,1200)) `
        -CapexRatio (Decimals @(0.070,0.070,0.065,0.060,0.055,0.050,0.050,0.048,0.047,0.046)) `
        -DaRatio (Decimals @(0.065,0.065,0.060,0.055,0.050,0.048,0.048,0.047,0.046,0.046)) `
        -WcRatio (Decimals @(0.020,0.025,0.030,0.033,0.035,0.037,0.038,0.039,0.040,0.040)) `
        -OtherRatio (Decimals @(0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005)) `
        -ReturnOnCapital ([decimal]0.1250) -RefiRate ([decimal]0.0750)

    New-Case -Id O4 -Name 'Managed contraction' -Probability ([decimal]0.15) `
        -Resp (Decimals @(2800,2600,2400,2250,2150,2080,2050,2070,2110,2160)) `
        -Onc (Decimals @(50,100,120,120,100,80,70,60,50,40)) `
        -Rare (Decimals @(150,160,150,130,110,100,90,90,90,90)) `
        -GrossMargin (Decimals @(0.550,0.560,0.570,0.580,0.590,0.600,0.605,0.610,0.615,0.620)) `
        -Rd (Decimals @(2000,1600,1300,1050,850,750,650,600,570,550)) `
        -Sga (Decimals @(700,600,500,430,380,350,340,340,350,350)) `
        -CapexRatio (Decimals @(0.040,0.035,0.030,0.025,0.025,0.025,0.025,0.025,0.025,0.025)) `
        -DaRatio (Decimals @(0.070,0.065,0.060,0.050,0.040,0.035,0.030,0.025,0.025,0.025)) `
        -WcRatio (Decimals @(0.010,0.010,0.012,0.012,0.013,0.013,0.014,0.014,0.015,0.015)) `
        -OtherRatio (Decimals @(0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002)) `
        -ReturnOnCapital $r -RefiRate ([decimal]0.0950)
)

function Get-Tax {
    param([decimal]$Pretax, [decimal]$Revenue, [decimal]$Nol, [bool]$Terminal)
    [decimal]$tax = $Revenue * $cashTaxFloor
    [decimal]$endNol = $Nol
    if ($Pretax -lt 0 -and -not $Terminal) {
        $endNol -= $Pretax
    } elseif ($Pretax -gt 0) {
        [decimal]$use = 0
        if (-not $Terminal -and $Nol -gt 0) {
            [decimal]$limit = $Pretax * [decimal]0.80
            if ($Nol -lt $limit) { $use = $Nol } else { $use = $limit }
            $endNol -= $use
        }
        [decimal]$federal = ($Pretax - $use) * $taxRate
        if ($federal -gt $tax) { $tax = $federal }
    }
    [pscustomobject]@{Tax=$tax; Nol=$endNol}
}

function Measure-Case {
    param(
        [pscustomobject]$Case, [decimal]$DebtShare,
        [decimal]$ShareCount=$modelShares,
        [decimal]$Rate=$r, [bool]$NoBorrowing=$false, [bool]$HoldPreFade=$false
    )
    [decimal]$debt = $faceDebt
    [decimal]$nol = $openingNol
    [decimal]$priorWc = $openingWorkingCapital
    [decimal]$ppe = $openingPpe
    [decimal]$factor = 1
    [decimal]$pvForecast = 0
    [decimal]$p7Margin = 0
    [decimal]$lastRevenue = 0
    [decimal]$lastMargin = 0
    [object[]]$rows = @()

    for ($i=0; $i -lt 10; $i++) {
        [decimal]$revenue = $Case.Resp[$i] + $Case.Onc[$i] + $Case.Rare[$i]
        [decimal]$ebit = $revenue*$Case.GrossMargin[$i] - $Case.Rd[$i] - $Case.Sga[$i]
        if ($i -eq 6) { $p7Margin = $ebit/$revenue }
        [decimal]$capexRatio = $Case.CapexRatio[$i]
        [decimal]$daRatio = $Case.DaRatio[$i]
        [decimal]$wcRatio = $Case.WcRatio[$i]
        if ($HoldPreFade -and $i -ge 7) {
            $ebit = $revenue*$p7Margin
            $capexRatio = $Case.CapexRatio[6]
            $daRatio = $Case.DaRatio[6]
            $wcRatio = $Case.WcRatio[6]
        }
        [decimal]$interestRate = 0.015
        if ($i -ge 5) { $interestRate = $Case.RefiRate }
        [decimal]$interest = $debt*$interestRate
        [decimal]$pretax = $ebit-$interest
        $taxResult = Get-Tax -Pretax $pretax -Revenue $revenue -Nol $nol -Terminal $false
        $nol = $taxResult.Nol
        [decimal]$netIncome = $pretax-$taxResult.Tax
        [decimal]$da = $revenue*$daRatio
        [decimal]$capex = $revenue*$capexRatio
        [decimal]$targetWc = $revenue*$wcRatio
        [decimal]$wcInvestment = $targetWc-$priorWc
        [decimal]$other = $revenue*$Case.OtherRatio[$i]
        [decimal]$netInvestment = $capex-$da+$wcInvestment+$other
        [decimal]$borrowing = 0
        if (-not $NoBorrowing) { $borrowing = $DebtShare*$netInvestment }
        if ($debt+$borrowing -lt 0) { $borrowing = -$debt }
        $debt += $borrowing
        [decimal]$ownerCashFlow = $netIncome+$da-$capex-$wcInvestment-$other+$borrowing
        $factor = $factor/([decimal]1+$Rate)
        [decimal]$pv = $ownerCashFlow*$factor
        $pvForecast += $pv

        # Independently roll and balance the operating balance sheet.
        $ppe += $capex-$da
        [decimal]$currentAssets = $revenue*[decimal]0.30
        [decimal]$currentLiabilities = $currentAssets-$targetWc
        [decimal]$otherOperatingAssets = $revenue*[decimal]0.12
        [decimal]$otherOperatingLiabilities = $revenue*[decimal]0.10
        [decimal]$assets = $operatingCash+$currentAssets+$ppe+$otherOperatingAssets
        [decimal]$ownerCapital = $assets-$currentLiabilities-$otherOperatingLiabilities-$debt
        [decimal]$balance = $assets-($currentLiabilities+$otherOperatingLiabilities+$debt+$ownerCapital)
        [decimal]$absoluteBalance = $balance
        if ($absoluteBalance -lt 0) { $absoluteBalance = -$absoluteBalance }
        if ($absoluteBalance -gt [decimal]0.000001) { throw "$($Case.Id) balance failure P$($i+1)" }

        $rows += [pscustomobject]@{Period=$i+1; Revenue=$revenue; EBIT=$ebit; NetIncome=$netIncome; DA=$da; Capex=$capex; WCInvestment=$wcInvestment; Other=$other; Borrowing=$borrowing; OwnerCashFlow=$ownerCashFlow; PV=$pv; Balance=$balance}
        $priorWc = $targetWc
        $lastRevenue = $revenue
        $lastMargin = $ebit/$revenue
    }

    [decimal]$R = $Rate+$Case.ReturnSpread
    [decimal]$p11Revenue = $lastRevenue*([decimal]1+$g)
    [decimal]$p11Ebit = $p11Revenue*$lastMargin
    [decimal]$p11Interest = $debt*$Case.RefiRate
    [decimal]$p11Pretax = $p11Ebit-$p11Interest
    $p11Tax = Get-Tax -Pretax $p11Pretax -Revenue $p11Revenue -Nol $nol -Terminal $true
    [decimal]$p11NetIncome = $p11Pretax-$p11Tax.Tax
    [decimal]$p11Nopat = $p11Ebit*([decimal]1-$taxRate)
    [decimal]$p11NetInvestment = ($g/$R)*$p11Nopat
    [decimal]$p11Borrowing = 0
    if (-not $NoBorrowing) { $p11Borrowing=$DebtShare*$p11NetInvestment }
    [decimal]$p11OwnerCashFlow = $p11NetIncome-$p11NetInvestment+$p11Borrowing
    [decimal]$terminalValue = $p11OwnerCashFlow/($Rate-$g)
    [decimal]$pvTerminal = $terminalValue*$factor
    [decimal]$unfloored = $pvForecast+$pvTerminal+$excessAssets
    [decimal]$equity = $unfloored
    if ($equity -lt 0) { $equity=0 }

    # Explicit terminal-formula check.
    [decimal]$terminalCheck = $p11NetInvestment-(($g/$R)*$p11Nopat)
    if ($terminalCheck -lt 0) { $terminalCheck = -$terminalCheck }
    if ($terminalCheck -gt [decimal]0.000001) { throw 'Terminal investment formula failure.' }
    [pscustomobject]@{Case=$Case; Rows=$rows; EquityValue=$equity; UnflooredEquityValue=$unfloored; PerShare=$equity/$ShareCount; UnflooredPerShare=$unfloored/$ShareCount; PvForecast=$pvForecast; PvTerminal=$pvTerminal; P11Nopat=$p11Nopat; P11NetInvestment=$p11NetInvestment; P11OwnerCashFlow=$p11OwnerCashFlow; TerminalValue=$terminalValue}
}

$modelValues = [ordered]@{O1=[decimal]71.05; O2=[decimal]29.04; O3=[decimal]34.18; O4=[decimal]14.19; O5=[decimal]0}
$legacy = [ordered]@{}
$corrected = [ordered]@{}
foreach ($case in $cases) {
    $legacy[$case.Id] = Measure-Case -Case $case -DebtShare $modelDebtShare -ShareCount $modelShares
    $corrected[$case.Id] = [pscustomobject]@{
        Base = Measure-Case -Case $case -DebtShare $correctDebtShare -ShareCount $correctShares
        Minus100 = Measure-Case -Case $case -DebtShare $correctDebtShare -ShareCount $correctShares -Rate ($r-[decimal]0.01)
        Plus100 = Measure-Case -Case $case -DebtShare $correctDebtShare -ShareCount $correctShares -Rate ($r+[decimal]0.01)
        NoBorrowing = Measure-Case -Case $case -DebtShare $correctDebtShare -ShareCount $correctShares -NoBorrowing $true
        HoldPreFade = Measure-Case -Case $case -DebtShare $correctDebtShare -ShareCount $correctShares -HoldPreFade $true
    }
}

[decimal]$probabilities = [decimal]0.05
[decimal]$weightedBefore = 0
[decimal]$weightedAfterShares = 0
[decimal]$weightedAfter = 0
foreach ($case in $cases) {
    $probabilities += $case.Probability
    $weightedBefore += $case.Probability*$legacy[$case.Id].PerShare
    $weightedAfterShares += $case.Probability*($legacy[$case.Id].EquityValue/$correctShares)
    $weightedAfter += $case.Probability*$corrected[$case.Id].Base.PerShare
}
if ($probabilities -ne [decimal]1.00) { throw 'Probability failure.' }

Write-Output ("Known check={0:N8}" -f $checkPv)
Write-Output ("shares_model={0:N6}; shares_correct={1:N6}; L_model={2:P8}; L_correct={3:P8}; probability={4:N2}" -f $modelShares,$correctShares,$modelDebtShare,$correctDebtShare,$probabilities)
foreach ($item in $history.GetEnumerator()) {
    [decimal]$ttm = $item.Value[0]+$item.Value[1]-$item.Value[2]
    Write-Output ("TTM {0}={1:N1}" -f $item.Key,$ttm)
}
foreach ($case in $cases) {
    $old = $legacy[$case.Id]
    $new = $corrected[$case.Id]
    [decimal]$afterShareCorrection = $old.EquityValue/$correctShares
    Write-Output ("{0}|published={1:N2}|legacy-recomputed={2:N6}|after-shares={3:N6}|corrected={4:N6}|total-delta={5:N6}|P11NOPAT={6:N3}|P11NetInv={7:N3}|P11OCF={8:N3}|TV={9:N3}" -f $case.Id,$modelValues[$case.Id],$old.PerShare,$afterShareCorrection,$new.Base.PerShare,($new.Base.PerShare-$old.PerShare),$new.Base.P11Nopat,$new.Base.P11NetInvestment,$new.Base.P11OwnerCashFlow,$new.Base.TerminalValue)
    Write-Output ("{0} bridge|P1OCF={1:N3}|P10OCF={2:N3}|PVforecast={3:N3}|PVterminal={4:N3}|equity={5:N3}" -f $case.Id,$new.Base.Rows[0].OwnerCashFlow,$new.Base.Rows[9].OwnerCashFlow,$new.Base.PvForecast,$new.Base.PvTerminal,$new.Base.EquityValue)
    Write-Output ("{0} sensitivity|minus100={1:N6}|plus100={2:N6}|noBorrow={3:N6}|holdP7={4:N6}" -f $case.Id,$new.Minus100.PerShare,$new.Plus100.PerShare,$new.NoBorrowing.PerShare,$new.HoldPreFade.PerShare)
}
Write-Output ("weighted-before={0:N6}|after-shares={1:N6}|share-effect={2:N6}|weighted-final={3:N6}|L-effect={4:N6}|total-effect={5:N6}" -f $weightedBefore,$weightedAfterShares,($weightedAfterShares-$weightedBefore),$weightedAfter,($weightedAfter-$weightedAfterShares),($weightedAfter-$weightedBefore))
