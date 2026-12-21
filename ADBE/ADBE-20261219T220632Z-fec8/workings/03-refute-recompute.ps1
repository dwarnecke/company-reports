param(
    [switch]$Original,
    [switch]$Export
)
$ErrorActionPreference = 'Stop'

# Filed USD billions. The opening detailed allocations are documented model judgments.
$Reported = @{
    Revenue = [decimal]26.642
    QuarterRevenue = [decimal]6.866
    QuarterNetIncome = [decimal]1.865
    QuarterEbit = [decimal]2.418
    CashSecurities = [decimal]5.947
    GrossAssets = [decimal]31.001
    Liabilities = [decimal]18.840
    CommonEquity = [decimal]12.161
    CurrentDebt = [decimal]1.349
    LongDebt = [decimal]4.743
    NetPpe = [decimal]1.862
    Intangibles = [decimal]0.954
    FixedAssetBalances = [decimal]14.273 + [decimal]0.337 + [decimal]1.839
    FixedOpLiabilities = [decimal]0.451 + [decimal]0.650
    OpeningCurrentOpAssets = [decimal]2.381 + [decimal]0.238 + [decimal]0.815 + [decimal]1.055
    OpeningCurrentOpLiabilities = [decimal]0.518 + [decimal]3.098 + [decimal]7.452 + [decimal]0.579
    OpeningOtherAsset = [decimal]1.300
}
$Rate = [decimal]0.0498 + [decimal]0.0462
$Growth = [decimal]0.03
$Shares = [decimal]0.385
$CashReserve = [decimal]1.500
$PlanAssets = [decimal]0.391
$PlanLiabilities = $PlanAssets + [decimal]0.012
if ($Original) { $PlanAssets = $PlanLiabilities = [decimal]0 }
$Excess = $Reported.CashSecurities - $CashReserve
$Debt = $Reported.CurrentDebt + $Reported.LongDebt
$OperatingEquity = $Reported.CommonEquity - $Excess
$Leverage = $Debt / ($OperatingEquity + $Debt)
$OriginalCycle = [decimal]11.354 / [decimal]12.949
$Cycle = [decimal[]]@(1,1,1,1,$OriginalCycle,0.955,0.985,1,1,1)
$MaturePhase = [decimal[]]@(0,0,0,0,0,0,0,0.35,0.70,1)
$CostP1 = [decimal[]]@(0.061,0.063,0.171,0.60,0.30,0.0040,0.184,0.276,0.067)
$MeterP1 = [decimal[]]@(0.38,0.18,0.32)
$Fiscal27 = [decimal[]]@(11.88,8.09,7.17,0.86)
$FirstQuarter = [decimal[]]@(3.090,2.110,1.910,0.215)
$LeapWeek = [decimal[]]@(0.221,0.150,0.134,0.015)
$NextGrowth = [decimal[]]@(0.025,0.080,0.100,0)
$OpeningDate = [datetime]'2026-12-19'
$Fiscal26End = [datetime]'2026-11-27'
$Fiscal27End = $Fiscal26End.AddDays(371)
$RemovedDays = ($OpeningDate - $Fiscal26End).Days
$AddedDays = ($OpeningDate.AddYears(1) - $Fiscal27End).Days
$P1 = @(for ($e = 0; $e -lt 4; $e++) {
    $Fiscal27[$e] + $AddedDays * ($FirstQuarter[$e] - $LeapWeek[$e]) * (1 + $NextGrowth[$e]) / 91 -
        $RemovedDays * $FirstQuarter[$e] / 98
})

# Read only the forecast driver literals. Never execute the model or consume its schedules here.
$source = Get-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-dcf.ps1') -Raw
$literalDrivers = [regex]::Match($source, '(?s)\$ResidualDrivers = @\{.*?\n\}').Value
$literalCases = [regex]::Match($source, '(?s)\$Cases = \[ordered\]@\{.*?\n\}').Value
if (!$literalDrivers -or !$literalCases) { throw 'Driver inputs missing' }
. ([scriptblock]::Create($literalDrivers + "`n" + $literalCases))
$Size5 = @{A=35.9; B=45.6; C=29.8; D=22.8; E=29.8}
$Size10 = @{A=49; B=74; C=34; D=24; E=37}

function Interpolate([decimal]$Beginning, [decimal]$Ending, [decimal]$Fraction) {
    $Beginning * (1 - $Fraction) + $Ending * $Fraction
}

function Denominator([decimal]$DiscountRate, [int]$Years) {
    $denom = [decimal]1
    for ($k = 1; $k -le $Years; $k++) { $denom *= 1 + $DiscountRate }
    $denom
}

if ((Denominator 0.10 2) -ne [decimal]1.21) { throw 'Known discount test failed' }
if (($Reported.GrossAssets - $Reported.Liabilities) -ne $Reported.CommonEquity) {
    throw 'Filed opening balance does not reconcile'
}

function Rebuild([string]$Id, [decimal]$DiscountRate, [bool]$Fund, [bool]$HoldRatios) {
    $d = $Cases[$Id]
    if ($Id -eq 'F') {
        $floorTest = ([decimal]6.0+[decimal]0.4+[decimal]0.9-[decimal]10.0-[decimal]1.0) /
            (Denominator $DiscountRate 7) / $Shares
        return [pscustomobject]@{
            ID=$Id; Name=$d.Name; Probability=$d.Weight; Value=[math]::Max([decimal]0,$floorTest); Raw=$floorTest
        }
    }

    $paidC = $P1[0] - $MeterP1[0]
    $paidP = $P1[1] - $MeterP1[1]
    $paidX = $P1[2] - $MeterP1[2]
    $use = [decimal[]]$MeterP1.Clone()
    $license = [decimal]0.325
    $service = [decimal]0.420
    $rear = $P1[3] - $license - $service
    $rd = [decimal[]]$ResidualDrivers[$Id]

    $working = $CashReserve + $Reported.OpeningCurrentOpAssets - ($Reported.OpeningCurrentOpLiabilities - $PlanLiabilities)
    $ppe = $Reported.NetPpe
    $intangibles = $Reported.Intangibles
    $other = $Reported.OpeningOtherAsset - $PlanAssets
    $netDebt = $Debt
    $equity = $OperatingEquity
    $pvExplicit = [decimal]0
    $p11NopatRatio = $Growth / [decimal]$d.R
    $previousRevenue = $Reported.Revenue

    $annual = @(for ($year = 1; $year -le 10; $year++) {
        $t = [decimal]($year - 1) / 9
        if ($year -gt 1) {
            $index = $year - 2
            $paidC *= (1 + [decimal]$d.CSeat[$index]/100) * (1 + [decimal]$d.CPrice[$index]/100)
            $paidP *= (1 + [decimal]$d.PSeat[$index]/100) * (1 + [decimal]$d.PPrice[$index]/100)
            $paidX *= ([decimal]$d.XRet[$index] + [decimal]$d.XNew[$index]) / 100
            $use[0] *= 1 + [decimal]$d.CAi[$index]/100
            $use[1] *= 1 + [decimal]$d.PAi[$index]/100
            $use[2] *= 1 + [decimal]$d.XAi[$index]/100
            $license *= (1 + $rd[0]) * (1 + $rd[1])
            $service *= 1 + $rd[2]
            $rear *= 1 + $rd[3]
        }
        $phase = $MaturePhase[$year-1]
        $shock = $Cycle[$year-1]
        $salesByGroup = [decimal[]]@(
            ($paidC+$use[0]), ($paidP+$use[1]), ($paidX+$use[2]), ($license+$service+$rear)
        )
        $potential = $salesByGroup[0] + $salesByGroup[1] + $salesByGroup[2] + $salesByGroup[3]
        $revenue = $potential * $shock
        $missingSales = $potential - $revenue
        $meter = ($use[0]+$use[1]+$use[2]) * $shock
        $costStart = $CostP1
        $costStop = $d.P4
        $costT = [decimal]($year - 1)/3
        if ($year -ge 4) {
            $costStart = $d.P4
            $costStop = $d.P7
            $costT = [decimal]($year - 4)/3
        }
        if ($year -ge 7) {
            $costStart = $d.P7
            $costStop = $d.P10
            $costT = [decimal]($year - 7)/3
        }
        $rateByCost = @(for ($k = 0; $k -lt 9; $k++) { Interpolate $costStart[$k] $costStop[$k] $costT })
        $capex = $revenue * (Interpolate 0.010 $d.Capex $t)
        $normalRights = $revenue * (Interpolate 0.0035 $d.Rights $t)
        $normalDeployment = $revenue * (Interpolate 0.0052 0.0060 $t)
        $ppeDa = [math]::Min($ppe + $capex, $revenue * (Interpolate 0.009 0.0095 $t))
        $rightsDa = [math]::Min($intangibles + $normalRights, $intangibles*[decimal]0.22 + $normalRights*[decimal]0.10)
        $otherDa = [math]::Min($other + $normalDeployment, $other*[decimal]0.145 + $normalDeployment*[decimal]0.08)
        $totalBeforeSbcBreakout = $rightsDa + $missingSales*[decimal]0.022
        for ($k=0; $k -lt 4; $k++) { $totalBeforeSbcBreakout += $rateByCost[$k] * $salesByGroup[$k] * $shock }
        $inference = $meter*$rateByCost[4] + $revenue*($rateByCost[5] + [decimal]0.006 * [math]::Min([decimal]1,[decimal]($year-1)/3))
        $rdCost = $rateByCost[6]*($revenue + [decimal]0.52*$missingSales)
        $sellCost = $rateByCost[7]*($revenue + [decimal]0.30*$missingSales)
        $gaCost = $rateByCost[8]*($revenue + [decimal]0.68*$missingSales)
        $ebit = $revenue - $totalBeforeSbcBreakout - $inference - $rdCost - $sellCost - $gaCost - $revenue*[decimal]0.004*$phase
        $tax = Interpolate 0.205 0.215 $t
        $coupon = Interpolate 0.044 $d.Interest ([math]::Min([decimal]1,[decimal]($year-1)/7))
        $cash = $revenue*$CashReserve/$Reported.Revenue
        $ar = ($revenue+[decimal]0.35*$missingSales) * (Interpolate 0.089 $d.Receivable $t)
        $contracts = $revenue*(Interpolate 0.009 0.008 $t)
        $salesCommissions = ($revenue+[decimal]0.55*$missingSales)*(Interpolate 0.031 0.033 $t)
        $prepaids = $revenue*[decimal]0.0395
        $ap = $revenue*[decimal]0.0195
        $accrual = ($revenue+[decimal]0.35*$missingSales)*[decimal]0.115
        $defRev = $revenue*(Interpolate 0.270 $d.Deferred $t)
        $otherCurrentLiab = $revenue*([decimal]0.0217 - $PlanLiabilities/$Reported.Revenue)
        $opa = $cash + $ar + $contracts + $salesCommissions + $prepaids
        $opl = $ap + $accrual + $defRev + $otherCurrentLiab
        if ($year -eq 7) {
            $reference = @{
                Margin=$ebit/$revenue; Capex=$capex/$revenue; PpeDa=$ppeDa/$revenue; RightsDa=$rightsDa/$revenue;
                OtherDa=$otherDa/$revenue; Opa=$opa/$revenue; Opl=$opl/$revenue; Deferred=$defRev/$revenue
            }
        }
        if ($HoldRatios -and $year -ge 8) {
            $ebit = $reference.Margin*$revenue
            $capex = $reference.Capex*$revenue
            $ppeDa = $reference.PpeDa*$revenue
            $rightsDa = $reference.RightsDa*$revenue
            $otherDa = $reference.OtherDa*$revenue
            $opa = $reference.Opa*$revenue
            $opl = $reference.Opl*$revenue
            $defRev = $reference.Deferred*$revenue
        }
        $depreciation = $ppeDa + $rightsDa + $otherDa
        $nopat = $ebit * (1-$tax)
        $interest = $coupon*$netDebt
        $netIncome = $nopat - $interest*(1-$tax)
        $wcNext = $opa - $opl
        $wcInvestment = $wcNext - $working
        $organic = $capex + $wcInvestment + $normalRights + $normalDeployment - $depreciation
        $stepInvestment = [math]::Max([decimal]0,$p11NopatRatio*$nopat - $organic) * $phase
        $otherInvestment = $normalRights + $normalDeployment + $stepInvestment
        $investment = $organic + $stepInvestment
        $newDebt = if ($Fund) { $investment*$Leverage } else { [decimal]0 }
        $owners = $netIncome + $depreciation - $capex - $wcInvestment - $otherInvestment + $newDebt
        $pv = $owners/(Denominator $DiscountRate $year)
        $netDebt += $newDebt
        $equity += $netIncome - $owners
        $ppe += $capex - $ppeDa
        $intangibles += $normalRights - $rightsDa
        $other += $normalDeployment + $stepInvestment - $otherDa
        $assets = $opa + $ppe + $intangibles + $other + $Reported.FixedAssetBalances + $PlanAssets
        $liabilities = $opl + $Reported.FixedOpLiabilities + $PlanLiabilities + $netDebt
        $check = $assets - $liabilities - $equity
        if ([math]::Abs($check) -gt [decimal]0.000000001) { throw "Balance does not reconcile: $Id $year $check" }
        $pvExplicit += $pv
        $working = $wcNext
        [pscustomobject]@{
            ID=$Id; P=$year; End=$OpeningDate.AddYears($year).ToString('yyyy-MM-dd')
            Creativity=$salesByGroup[0]*$shock; Productivity=$salesByGroup[1]*$shock
            CXO=$salesByGroup[2]*$shock; Residual=$salesByGroup[3]*$shock; Revenue=$revenue
            Growth=$revenue/$previousRevenue-1; EBITDA=$ebit+$depreciation; EBIT=$ebit; Margin=$ebit/$revenue
            Nopat=$nopat; Sbc=$revenue*(Interpolate 0.080 $d.Sbc $t); Interest=$interest; Tax=$tax; NI=$netIncome
            DA=$depreciation; Capex=$capex; WCInvestment=$wcInvestment; OtherInvestment=$otherInvestment
            MaturityInvestment=$stepInvestment; NetInvestment=$investment; NetDebtRaised=$newDebt
            OwnerCash=$owners; PV=$pv; Deferred=$defRev; OpAssets=$assets; Liab=$liabilities; Debt=$netDebt
            Equity=$equity; BSResidual=$check
        }
        $previousRevenue = $revenue
    })
    $last = $annual[9]
    $nextNopat = $last.Nopat * (1 + $Growth)
    $p11Investment = $nextNopat * $p11NopatRatio
    $p11Interest = $netDebt * [decimal]$d.Interest
    $p11Ni = $nextNopat - $p11Interest * (1 - $last.Tax)
    $p11Debt = if ($Fund) { $p11Investment * $Leverage } else { [decimal]0 }
    $p11Cash = $p11Ni - $p11Investment + $p11Debt
    $terminal = $p11Cash / ($DiscountRate-$Growth)
    $pvTerminal = $terminal/(Denominator $DiscountRate 10)
    $raw = ($pvExplicit+$pvTerminal+$Excess)/$Shares
    [pscustomobject]@{
        ID=$Id; Name=$d.Name; Probability=$d.Weight; Value=[math]::Max([decimal]0,$raw); Raw=$raw
        R=[decimal]$d.R; P11ReinvestmentRate=$p11NopatRatio; P11Nopat=$nextNopat
        P11Ni=$p11Ni; P11Investment=$p11Investment; P11Debt=$p11Debt; P11Cash=$p11Cash
        Terminal=$terminal; TerminalPV=$pvTerminal; ExplicitPV=$pvExplicit
        P5Gap=$annual[4].Revenue/[decimal]$Size5[$Id]-1; P10Gap=$last.Revenue/[decimal]$Size10[$Id]-1
        Annual=$annual
    }
}

$base = @(foreach ($id in $Cases.Keys) { Rebuild $id $Rate $true $false })
$tests = @(foreach ($id in $Cases.Keys) {
    [pscustomobject]@{
        ID=$id
        Minus100=(Rebuild $id ($Rate-[decimal]0.01) $true $false).Value
        Plus100=(Rebuild $id ($Rate+[decimal]0.01) $true $false).Value
        WithoutBorrowing=(Rebuild $id $Rate $false $false).Value
        PreFade=(Rebuild $id $Rate $true $true).Value
    }
})
$totalWeight = [decimal]0
$weightedValue = [decimal]0
$weightedPrinted = [decimal]0
foreach ($row in $base) {
    $totalWeight += $row.Probability
    $weightedValue += $row.Probability*$row.Value
    $weightedPrinted += $row.Probability*[math]::Round($row.Value,2)
}
if ([math]::Abs($totalWeight - 1) -gt [decimal]0.000000001) { throw 'Weights do not add to one' }
if ([math]::Round($weightedValue,2) -ne [math]::Round($weightedPrinted,2)) { throw 'Printed value does not tie' }
if ($Export) {
    $annualRows = foreach ($row in $base) { if ($row.Annual) { $row.Annual } }
    $annualRows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-annual.csv') -NoTypeInformation
    $base | Select-Object * -ExcludeProperty Annual | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv') -NoTypeInformation
    $tests | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-sensitivities.csv') -NoTypeInformation
}
[pscustomobject]@{
    Rate=$Rate; Growth=$Growth; Shares=$Shares; Excess=$Excess; Leverage=$Leverage
    Cases=$base; Sensitivities=$tests; Weights=$totalWeight; Weighted=$weightedValue; PrintedWeighted=$weightedPrinted
}
