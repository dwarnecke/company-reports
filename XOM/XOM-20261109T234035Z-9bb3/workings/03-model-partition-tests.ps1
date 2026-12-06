# ExxonMobil (XOM) model-stage partition-test schedules
# Valuation date: 2026-11-09. Physical and operating test inputs are judgments
# tied to each representative outcome. The script recomputes every gate.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Decimals([string]$Values) { return @($Values.Split(',') | ForEach-Object { [decimal]$_.Trim() }) }
function Integers([string]$Values) { return @($Values.Split(',') | ForEach-Object { [int]$_.Trim() }) }

function Repeat-Decimal([decimal]$Value) { return @($Value,$Value,$Value,$Value,$Value,$Value,$Value,$Value,$Value,$Value) }
function Repeat-Int([int]$Value) { return @($Value,$Value,$Value,$Value,$Value,$Value,$Value,$Value,$Value,$Value) }

$tests = @(
    [pscustomobject]@{
        ID='O1'; Name='Integrated conversion'
        S=Repeat-Int 0; RLoss=Repeat-Decimal 0; RMonths=Repeat-Int 0; StabWI=Repeat-Decimal 0; StabCap=Repeat-Decimal 0
        Stranded=Decimals '0,0,1,1,2,2,3,3,4,4'; Replacement=Repeat-Decimal 100
        Permian=Decimals '1.80,2.00,2.20,2.50,2.60,2.68,2.75,2.82,2.88,2.94'; CostIndex=Decimals '1.02,1.00,0.98,0.95,0.93,0.92,0.91,0.90,0.90,0.90'; Synergy=Decimals '2.0,2.8,3.2,4.0,4.2,4.3,4.4,4.5,4.5,4.5'
        GuyanaProjects=Integers '2,2,3,3,3,3,3,3,3,3'; GuyanaCapacity=Decimals '1.25,1.35,1.50,1.50,1.55,1.60,1.65,1.70,1.75,1.80'; PSA=Repeat-Int 1
        LNGTrains=Integers '3,3,3,3,3,3,3,3,3,3'; LNGOther=Repeat-Int 1; LNGSales=Decimals '34,35,36,37,38,39,40,41,42,43'
        ProductGrowth=Decimals '1.5,2.8,4.0,5.5,6.5,7.2,7.8,8.3,8.7,9.0'; HighValue=Decimals '26,29,32,34,36,38,39,40,41,42'; CO2=Decimals '1.0,3.0,5.5,8.0,9.5,11.0,12.5,14.0,15.0,16.0'; NewBusinesses=Integers '1,1,2,2,3,3,3,4,4,4'; NewBizOCF=Decimals '-0.2,0.0,0.2,0.6,1.0,1.5,2.0,2.5,3.0,3.5'
    },
    [pscustomobject]@{
        ID='O2'; Name='Core asset growth'
        S=Repeat-Int 0; RLoss=Repeat-Decimal 0; RMonths=Repeat-Int 0; StabWI=Repeat-Decimal 0; StabCap=Repeat-Decimal 0
        Stranded=Decimals '0,0,1,1,2,2,3,4,4,5'; Replacement=Repeat-Decimal 100
        Permian=Decimals '1.80,1.98,2.18,2.35,2.45,2.52,2.58,2.63,2.68,2.72'; CostIndex=Decimals '1.02,1.00,0.99,0.98,0.97,0.96,0.96,0.96,0.96,0.96'; Synergy=Decimals '1.8,2.5,3.0,3.4,3.6,3.7,3.8,3.8,3.8,3.8'
        GuyanaProjects=Integers '2,2,3,3,3,3,3,3,3,3'; GuyanaCapacity=Decimals '1.25,1.35,1.50,1.50,1.55,1.60,1.65,1.70,1.75,1.80'; PSA=Repeat-Int 1
        LNGTrains=Integers '3,3,3,3,3,3,3,3,3,3'; LNGOther=Repeat-Int 1; LNGSales=Decimals '33,34,35,36,37,38,39,40,41,42'
        ProductGrowth=Decimals '1.0,2.0,2.8,3.5,4.0,4.2,4.3,4.4,4.5,4.5'; HighValue=Decimals '25,27,29,30,31,32,32,33,33,33'; CO2=Decimals '1.0,2.5,4.0,6.0,7.5,8.0,8.0,8.0,8.0,8.0'; NewBusinesses=Integers '1,1,1,2,2,2,2,2,2,2'; NewBizOCF=Decimals '-0.3,-0.2,-0.1,0.0,0.1,0.1,0.1,0.1,0.1,0.1'
    },
    [pscustomobject]@{
        ID='O3'; Name='Execution dilution'
        S=Repeat-Int 0; RLoss=Repeat-Decimal 0; RMonths=Repeat-Int 0; StabWI=Repeat-Decimal 0; StabCap=Repeat-Decimal 0
        Stranded=Decimals '0,0,1,2,3,4,5,6,7,8'; Replacement=Repeat-Decimal 100
        Permian=Decimals '1.72,1.80,1.86,1.92,1.98,2.02,2.04,2.05,2.05,2.05'; CostIndex=Decimals '1.04,1.04,1.05,1.06,1.06,1.07,1.07,1.08,1.08,1.08'; Synergy=Decimals '1.2,1.6,1.9,2.1,2.3,2.4,2.5,2.5,2.5,2.5'
        GuyanaProjects=Integers '1,2,3,3,3,3,3,3,3,3'; GuyanaCapacity=Decimals '1.15,1.30,1.50,1.50,1.50,1.50,1.50,1.50,1.50,1.50'; PSA=Repeat-Int 1
        LNGTrains=Integers '2,2,3,3,3,3,3,3,3,3'; LNGOther=Repeat-Int 0; LNGSales=Decimals '30,30,31,31,31,31,31,31,31,31'
        ProductGrowth=Decimals '0.5,1.0,1.5,2.0,2.3,2.5,2.7,2.8,2.9,3.0'; HighValue=Decimals '24,25,26,27,28,28,29,29,30,30'; CO2=Decimals '0.8,1.5,2.5,3.5,4.5,5.0,5.0,5.0,5.0,5.0'; NewBusinesses=Integers '0,1,1,1,1,1,1,1,1,1'; NewBizOCF=Decimals '-0.4,-0.4,-0.3,-0.3,-0.2,-0.2,-0.1,-0.1,0,0'
    },
    [pscustomobject]@{
        ID='O4'; Name='Transition displacement'
        S=Repeat-Int 0; RLoss=Repeat-Decimal 0; RMonths=Repeat-Int 0; StabWI=Repeat-Decimal 0; StabCap=Repeat-Decimal 0
        Stranded=Decimals '0,2,8,16,20,25,28,30,32,35'; Replacement=Decimals '100,100,80,30,35,40,45,45,45,45'
        Permian=Decimals '1.80,2.00,2.20,2.35,2.40,2.42,2.40,2.35,2.30,2.25'; CostIndex=Decimals '1.02,1.00,0.98,0.97,0.97,0.98,0.99,1.00,1.01,1.02'; Synergy=Decimals '1.8,2.6,3.1,3.5,3.6,3.6,3.5,3.4,3.3,3.2'
        GuyanaProjects=Integers '2,2,3,3,3,3,3,3,3,3'; GuyanaCapacity=Decimals '1.25,1.35,1.50,1.50,1.55,1.60,1.60,1.60,1.60,1.60'; PSA=Repeat-Int 1
        LNGTrains=Integers '3,3,3,3,3,3,3,3,3,3'; LNGOther=Repeat-Int 1; LNGSales=Decimals '33,34,35,36,37,38,38,38,38,38'
        ProductGrowth=Decimals '0.8,1.5,2.2,2.5,2.5,2.3,2.0,1.8,1.5,1.0'; HighValue=Decimals '25,27,29,30,30,29,28,27,26,25'; CO2=Decimals '1,2,3,4,5,6,6,6,6,6'; NewBusinesses=Integers '1,1,1,2,2,2,2,2,2,2'; NewBizOCF=Decimals '-0.3,-0.2,-0.1,0,0.1,0.1,0,0,0,0'
    },
    [pscustomobject]@{
        ID='O5'; Name='Sovereign rupture'
        S=Repeat-Int 0; RLoss=Decimals '0,12,12,10,8,6,5,4,3,3'; RMonths=Integers '0,12,24,36,48,60,72,84,96,108'; StabWI=Repeat-Decimal 0; StabCap=Decimals '0,30,30,30,25,20,15,10,10,10'
        Stranded=Repeat-Decimal 0; Replacement=Repeat-Decimal 100
        Permian=Decimals '1.80,1.95,2.12,2.28,2.40,2.50,2.58,2.65,2.71,2.77'; CostIndex=Decimals '1.02,1.01,1.00,0.99,0.98,0.97,0.96,0.96,0.96,0.96'; Synergy=Decimals '1.8,2.4,2.9,3.2,3.4,3.5,3.6,3.7,3.7,3.7'
        GuyanaProjects=Integers '2,2,2,2,2,2,2,2,2,2'; GuyanaCapacity=Decimals '1.25,1.05,1.05,1.05,1.10,1.20,1.30,1.35,1.35,1.35'; PSA=Integers '1,0,0,0,0,0,0,0,0,0'
        LNGTrains=Integers '3,3,3,3,3,3,3,3,3,3'; LNGOther=Repeat-Int 1; LNGSales=Decimals '33,34,35,36,37,38,39,40,41,42'
        ProductGrowth=Decimals '0.8,1.0,1.5,2.0,2.5,3.0,3.3,3.5,3.7,4.0'; HighValue=Decimals '25,26,27,28,29,30,31,31,32,32'; CO2=Decimals '1,2,3,4,5,6,7,7,7,7'; NewBusinesses=Integers '1,1,1,1,2,2,2,2,2,2'; NewBizOCF=Decimals '-0.3,-0.3,-0.2,-0.1,0,0.1,0.2,0.2,0.2,0.2'
    },
    [pscustomobject]@{
        ID='O6'; Name='Solvency break'
        S=Integers '1,1,1,1,1,1,1,1,1,1'; RLoss=Repeat-Decimal 0; RMonths=Repeat-Int 0; StabWI=Repeat-Decimal 0; StabCap=Repeat-Decimal 0
        Stranded=Repeat-Decimal 0; Replacement=Repeat-Decimal 0
        Permian=Repeat-Decimal 0; CostIndex=Repeat-Decimal 2; Synergy=Repeat-Decimal 0
        GuyanaProjects=Repeat-Int 0; GuyanaCapacity=Repeat-Decimal 0; PSA=Repeat-Int 0
        LNGTrains=Repeat-Int 0; LNGOther=Repeat-Int 0; LNGSales=Repeat-Decimal 0
        ProductGrowth=Repeat-Decimal 0; HighValue=Repeat-Decimal 0; CO2=Repeat-Decimal 0; NewBusinesses=Repeat-Int 0; NewBizOCF=Repeat-Decimal 0
    }
)

function Get-Outcome([int]$S,[int]$R,[int]$D,[int]$A,[int]$C) {
    if ($S -eq 1) { return 'O6' }
    if ($R -eq 1) { return 'O5' }
    if ($D -eq 1) { return 'O4' }
    if ($A -eq 0) { return 'O3' }
    if ($C -eq 1) { return 'O1' }
    return 'O2'
}

foreach ($s in $tests) {
    Write-Output "`n$($s.ID) $($s.Name)"
    Write-Output 'P | S | R loss%/months/WI%/cap% | R | stranded%/replacement% | D | Permian mboed/cost/synergy | Guyana projects/cap/PSA | LNG trains/other/mtpa | A | Product $bn/HV% | CO2/new count/new OCF $bn | C | Assignment'
    $priorDQualifies = $false
    $rEver = 0
    $dEver = 0
    for ($i=0; $i -lt 10; $i++) {
        $p=$i+1
        $rCurrent = if ((($s.RLoss[$i] -ge 10) -and ($s.RMonths[$i] -ge 24)) -or ($s.StabWI[$i] -ge 25) -or (($s.StabCap[$i] -ge 25) -and ($s.RMonths[$i] -ge 12))) {1}else{0}
        if ($rCurrent -eq 1) { $rEver = 1 }
        $rFlag = $rEver
        $dQualifies = (($p -ge 4) -and ($s.Stranded[$i] -ge 15) -and ($s.Replacement[$i] -lt 50))
        if ($dQualifies -and $priorDQualifies) { $dEver = 1 }
        $dFlag = $dEver
        $priorDQualifies = $dQualifies
        $permianPass = (($s.Permian[$i] -ge [decimal]2.2) -and (($s.CostIndex[$i] -le [decimal]1.0) -or ($s.Synergy[$i] -ge [decimal]3.0)))
        $guyanaPass = (($s.GuyanaProjects[$i] -ge 3) -and ($s.GuyanaCapacity[$i] -ge [decimal]1.5) -and ($s.PSA[$i] -eq 1))
        $lngPass = (($s.LNGTrains[$i] -ge 3) -and ($s.LNGOther[$i] -eq 1) -and ($s.LNGSales[$i] -ge 35))
        $engines = @($permianPass,$guyanaPass,$lngPass | Where-Object {$_}).Count
        $aRaw = ($engines -ge 2)
        $aFlag = if (($p -ge 5) -and $aRaw) {1}else{0}
        $productPass = (($s.ProductGrowth[$i] -ge 6) -and ($s.HighValue[$i] -ge 35))
        $newPass = (($s.CO2[$i] -ge 9) -and ($s.NewBusinesses[$i] -ge 2) -and ($s.NewBizOCF[$i] -gt 0))
        $cFlag = if (($p -ge 5) -and $productPass -and $newPass) {1}else{0}
        if (($p -lt 5) -and ($s.S[$i] -eq 0) -and ($rFlag -eq 0) -and ($dFlag -eq 0)) { $assignment='Pending' } else { $assignment=Get-Outcome $s.S[$i] $rFlag $dFlag $aFlag $cFlag }
        Write-Output ("{0} | {1} | {2:N0}/{3}/{4:N0}/{5:N0} | {6} | {7:N0}/{8:N0} | {9} | {10:N2}/{11:N2}/{12:N1} | {13}/{14:N2}/{15} | {16}/{17}/{18:N1} | {19} | {20:N1}/{21:N0} | {22:N1}/{23}/{24:N1} | {25} | {26}" -f $p,$s.S[$i],$s.RLoss[$i],$s.RMonths[$i],$s.StabWI[$i],$s.StabCap[$i],$rFlag,$s.Stranded[$i],$s.Replacement[$i],$dFlag,$s.Permian[$i],$s.CostIndex[$i],$s.Synergy[$i],$s.GuyanaProjects[$i],$s.GuyanaCapacity[$i],$s.PSA[$i],$s.LNGTrains[$i],$s.LNGOther[$i],$s.LNGSales[$i],$aFlag,$s.ProductGrowth[$i],$s.HighValue[$i],$s.CO2[$i],$s.NewBusinesses[$i],$s.NewBizOCF[$i],$cFlag,$assignment)
    }
    $last = $s # for clarity
}

Write-Output "`nAll partition tests completed."
