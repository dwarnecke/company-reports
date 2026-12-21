$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
[System.Threading.Thread]::CurrentThread.CurrentCulture = [Globalization.CultureInfo]::InvariantCulture

# USD billions, million paid full-year equivalents, USD thousands per equivalent.
$treasury = [decimal]0.0498
$premium = [decimal]0.0462
$discount = [double]($treasury + $premium)
$g = 0.025
$shares = 0.892
$startingYear = 2026
$daysInStub = 12
$daysInQuarter = 92
$daysElapsed = 80
$latest = @{Cash=4.885; PublicInvestments=1.129; StrategicInvestments=2.958; Debt=49.503; Equity=40.271; Receivables=25.231; Inventory=18.194; PrepaidOther=16.879; Rebates=24.170; CurrentOtherLiabilities=20.309; PPE=32.188; Goodwill=9.874; Intangibles=18.084; DeferredTaxAsset=10.955; OtherLongAssets=7.695; LongTax=6.070; OtherLongLiab=7.749}
$minimumCash = 4.250
$q4 = @{TUS=10.105; TEX=6.127; OralUS=0.45; OralEX=0.10; SucUS=0; SucEX=0; Legacy=2.641; OtherLegacy=2.907; OtherNew=2.000; Revenue=24.330; Cost=4.15; RD=4.42; SGA=3.27825; DA=0.61; IPDA=0.15; SBC=0.19; Capex=3.60; ChangeWC=2.75; ReceivableIncrease=1.10; InventoryIncrease=1.40; OtherInvestment=0.55; Interest=0.50; CashTaxRate=0.2175; Merida=1.25; Dividends=1.54; Buybacks=0.60; NetDebt=0}
$calendar26 = @{Revenue=91.50; NormalizedPerformanceMargin=0.5225; FirstNineMonthNormalizedEBIT=35.327}
$tax = @{P1=0.210; P2=0.213; Mature=0.215; Credit1=0.10; Credit2=0.05}
$openingCoupon = 0.0425
$datedMaturities = @(2.516,3.961,4.322,2.053,2.892,2.000,2.892,2.808,2.500,1.659)
$cost = @{TirzUS=0.380; TirzEX=0.325; Oral=0.115; Successor=0.315; TDist=0.045; OralRoyaltyDist=0.110; SuccessorDist=0.061; Legacy=0.22; OtherOld=0.220; OtherNew=0.235; Inflation=0.020; ProductProductivity=0.014; FixedSGA=3.7; FixedSGAGrowth=0.025; FixedDA=0.053; IPDAEarly=0.038; IPDALate=0.062; NonAmortizingNewIP=0.20}
$wc = @{ReceivableEarly=0.280; ReceivableLate=0.249; InventoryEarly=1.14; InventoryLate=0.77; PrepaidEarly=0.163; PrepaidLate=0.112; RebatesEarly=0.263; OtherLiabilityEarly=0.218; OtherLiabilityLate=0.195; KnownLongTax=1.1; AnnualLongTaxRunoff=0.45}
$recoveryPeriod = 3
$valuationCases = [ordered]@{
 A=@{Name='Managed Expansion'; P=0.40; Research5=142; Research10=167; Funding=0.057; SGA=0.094; RDEnd=0.175; CapEnd=0.080; OtherEnd=0.078; RebateEnd=0.249; InventoryEnd=0.78; Cycle=9; Stress=@(0,0,0,0,0,0,0,0.010,0.105,0.008); Grid=@'
P,TU,TP,TX,XP,OU,OP,OX,QP,SU,SP,SX,RP,L,OL,ON
1,9.6,4.45,14.5,2.00,1.8,2.50,1.4,1.10,0,4.10,0,1.86,11.0,11.1,10.7
3,11.3,4.06,16.1,1.81,3.9,2.46,4.2,1.03,1.05,4.02,0.8,1.82,7.4,9.0,15.0
5,12.0,3.70,17.0,1.65,5.5,2.40,7.0,1.00,2.8,3.90,2.5,1.80,5.5,6.0,23.0
8,11.0,3.30,18.0,1.60,7.5,2.20,10.0,1.00,6.5,3.80,7.0,1.65,3.2,3.1,31.9
9,10.0,3.00,18.5,1.50,8.0,2.15,11.0,0.95,9.4,3.55,7.8,1.63,3.1,2.5,34.0
10,5.0,2.45,18.0,1.48,9.3,2.12,13.0,0.95,12.9,3.45,9.8,1.61,2.8,1.9,38.1
'@}
 B=@{Name='Clinical Expansion'; P=0.15; Research5=180; Research10=235; Funding=0.055; SGA=0.091; RDEnd=0.179; CapEnd=0.087; OtherEnd=0.077; RebateEnd=0.245; InventoryEnd=0.82; Cycle=9; Stress=@(0,0,0,0,0,0,0,0.008,0.111,0.009); Grid=@'
P,TU,TP,TX,XP,OU,OP,OX,QP,SU,SP,SX,RP,L,OL,ON
1,9.7,4.47,14.6,2.01,1.9,2.57,1.51,1.10,0,4.20,0,1.95,11.0,11.1,10.8
3,12.0,4.13,17.0,1.87,4.8,2.57,6.3,1.10,2.8,4.19,1.9,1.94,7.5,9.0,19.0
5,12.7,3.85,18.0,1.65,7.6,2.54,10.0,1.12,5.9,4.10,4.8,1.90,5.5,6.0,29.5
8,11.1,3.43,20.1,1.55,9.5,2.59,15.1,1.15,10.7,4.14,10.4,1.90,3.5,3.0,40.5
9,9.5,3.35,21.0,1.52,10.4,2.61,16.0,1.15,13.7,4.13,11.8,1.88,3.2,2.6,43.9
10,5.0,2.70,21.0,1.51,10.8,2.60,17.0,1.15,16.6,4.10,14.0,1.85,3.0,2.0,48.0
'@}
 C=@{Name='Coverage Retrenchment'; P=0.20; Research5=112; Research10=120; Funding=0.061; SGA=0.109; RDEnd=0.177; CapEnd=0.074; OtherEnd=0.074; RebateEnd=0.292; InventoryEnd=0.76; Cycle=3; Stress=@(0,0.020,0.086,0.025,0.006,0.005,0.004,0.003,0.010,0.005); Grid=@'
P,TU,TP,TX,XP,OU,OP,OX,QP,SU,SP,SX,RP,L,OL,ON
1,9.45,4.39,14.25,1.98,1.7,2.45,1.3,1.08,0,3.50,0,1.7,11.0,11.1,10.3
2,9.8,3.95,14.7,1.85,2.7,2.2,2.5,1.00,0.5,3.30,0.3,1.60,9.0,10.0,12.2
3,9.0,3.15,14.0,1.62,3.0,1.96,4.8,0.84,1.1,3.10,1.0,1.52,7.3,9.0,13.5
5,9.5,3.00,14.5,1.50,4.5,1.85,7.0,0.79,2.6,2.95,2.2,1.40,5.5,6.0,21.0
9,7.4,2.15,16.0,1.32,6.4,1.63,11.0,0.72,5.8,2.85,6.2,1.33,2.8,2.4,32.1
10,4.8,1.88,17.0,1.29,6.8,1.58,12.0,0.70,7.3,2.80,7.5,1.31,2.5,1.8,36.2
'@}
 D=@{Name='Rival Substitution'; P=0.10; Research5=122; Research10=113; Funding=0.063; SGA=0.111; RDEnd=0.173; CapEnd=0.075; OtherEnd=0.078; RebateEnd=0.282; InventoryEnd=0.75; Cycle=6; Stress=@(0,0,0.006,0.009,0.010,0.090,0.031,0.014,0.010,0.007); Grid=@'
P,TU,TP,TX,XP,OU,OP,OX,QP,SU,SP,SX,RP,L,OL,ON
1,9.6,4.44,14.5,1.99,1.8,2.50,1.4,1.08,0,3.82,0,1.72,11.0,11.1,10.55
3,10.9,4.02,16.1,1.77,4.0,2.29,4.7,1.01,0.9,3.75,1.1,1.65,7.7,9.0,15.0
5,9.4,3.55,15.5,1.55,5.7,2.10,7.8,0.93,2.5,3.55,2.8,1.51,5.4,6.0,24.0
6,8.1,3.05,14.2,1.47,5.4,1.95,8.0,0.87,2.9,3.39,3.4,1.47,4.2,4.9,26.0
9,5.7,2.48,13.8,1.38,5.4,1.80,9.3,0.78,5.05,3.06,6.2,1.38,2.7,2.5,32.7
10,4.3,2.25,13.0,1.37,5.7,1.77,10.0,0.77,6.4,3.00,7.1,1.37,2.4,1.7,35.3
'@}
 E=@{Name='Early Copying'; P=0.10; Research5=102; Research10=103; Funding=0.067; SGA=0.101; RDEnd=0.179; CapEnd=0.072; OtherEnd=0.078; RebateEnd=0.257; InventoryEnd=0.75; Cycle=4; Stress=@(0,0,0.010,0.098,0.028,0.009,0.004,0.004,0.004,0.004); Grid=@'
P,TU,TP,TX,XP,OU,OP,OX,QP,SU,SP,SX,RP,L,OL,ON
1,9.6,4.45,14.5,2.00,1.8,2.50,1.4,1.10,0,3.70,0,1.68,11.0,11.1,10.7
3,11.2,3.96,15.8,1.76,3.9,2.42,4.5,1.01,0.9,3.65,0.9,1.63,7.4,9.0,16.6
4,5.9,2.72,14.0,1.52,5.0,2.30,6.4,0.94,1.9,3.52,1.4,1.58,6.3,7.8,19.9
5,5.4,2.55,13.7,1.45,6.0,2.20,8.0,0.92,2.4,3.46,2.2,1.54,5.8,6.2,25.5
9,3.2,1.77,10.7,1.26,6.0,2.05,9.2,0.79,5.7,3.14,5.7,1.44,3.0,2.6,34.2
10,2.6,1.65,10.3,1.23,6.1,2.00,9.6,0.78,6.4,3.05,6.0,1.42,2.8,1.9,36.1
'@}
 F=@{Name='Class Restriction'; P=0.04; Research5=76; Research10=90; Funding=0.073; SGA=0.107; RDEnd=0.194; CapEnd=0.072; OtherEnd=0.074; RebateEnd=0.253; InventoryEnd=0.77; Cycle=3; Stress=@(0,0.015,0.125,0.056,0.022,0.015,0.013,0.012,0.010,0.009); Grid=@'
P,TU,TP,TX,XP,OU,OP,OX,QP,SU,SP,SX,RP,L,OL,ON
1,9.6,4.42,14.4,1.98,1.8,2.50,1.4,1.07,0,3.51,0,1.66,11.0,11.1,10.7
2,9.9,4.02,14.8,1.83,2.5,2.31,2.1,0.98,0.35,3.43,0.2,1.63,9.0,10.0,12.0
3,4.5,3.49,8.6,1.60,1.30,2.17,2.7,0.86,0.55,3.30,0.50,1.55,7.0,9.0,14.8
5,4.7,3.43,9.3,1.55,2.1,2.13,4.2,0.84,1.2,3.20,1.35,1.47,5.8,6.1,20.9
9,4.0,2.72,9.8,1.38,3.0,1.99,6.0,0.79,3.7,3.22,3.8,1.43,3.25,2.7,29.9
10,2.8,2.38,10.0,1.35,3.3,1.95,6.5,0.77,4.4,3.20,4.5,1.41,3.0,1.9,33.1
'@}
 G=@{Name='Credit Failure';P=0.01}
}

# Stressed realizations are on the adjusted opening balance, before claims.
$recoveryFractions = [ordered]@{Cash=1.00; PublicInvestments=0.90; Receivables=0.65; Inventory=0.22; PrepaidOther=0.12; Fixed=0.40; Rights=0.35; OtherAssets=0.12}
$recoveryClaims = @{Administration=3.0; SecuredAndUnsecuredDebt=49.503; CurrentOperating=32.0; OtherOperating=8.0; IncrementalProductAndContractClaims=9.0}

function New-ForecastYear($data, $inputs, [int]$p) {
    $period = $p - 1
    $phase = $period / 9.0
    $tu = $data.TU * $data.TP; $tx = $data.TX * $data.XP
    $ou = $data.OU * $data.OP; $ox = $data.OX * $data.QP
    $su = $data.SU * $data.SP; $sx = $data.SX * $data.RP
    $revenue = $tu + $tx + $ou + $ox + $su + $sx + $data.L + $data.OL + $data.ON
    $unitEscalation = [Math]::Pow(1 + $cost.Inflation - $cost.ProductProductivity, $period)
    $manufacturing = $unitEscalation * ($cost.TirzUS*$data.TU + $cost.TirzEX*$data.TX + $cost.Oral*($data.OU+$data.OX) + $cost.Successor*($data.SU+$data.SX))
    $distribution = $cost.TDist*($tu+$tx) + $cost.OralRoyaltyDist*($ou+$ox) + $cost.SuccessorDist*($su+$sx)
    $cashCOGS = $manufacturing + $distribution + $cost.Legacy*$data.L + $cost.OtherOld*$data.OL + $cost.OtherNew*$data.ON
    $rdRate = 0.174 + ($inputs.RDEnd-0.174)*$phase
    if ($inputs.Name -eq 'Clinical Expansion' -and $p -ge 2 -and $p -le 7) { $rdRate += 0.010 }
    $sga = $cost.FixedSGA * [Math]::Pow(1+$cost.FixedSGAGrowth,$period) + $inputs.SGA*$revenue
    $capexInitial = 0.127
    $capFade = [Math]::Min(1.0,$period/7.0)
    $capexRate = $capexInitial + ($inputs.CapEnd-$capexInitial)*$capFade
    if ($p -ge $inputs.Cycle -and $inputs.Cycle -le 6) {
        $capexRate = [Math]::Max($inputs.CapEnd, $capexRate - 0.023)
    }
    $dealRate = 0.060 + ($inputs.OtherEnd-0.060)*$phase
    if ($inputs.Cycle -le 6 -and $p -eq $inputs.Cycle) { $dealRate -= 0.015 }
    return @{TUS=$tu; TEX=$tx; OralUS=$ou; OralEX=$ox; SucUS=$su; SucEX=$sx; Legacy=$data.L; OtherLegacy=$data.OL; OtherNew=$data.ON; Revenue=$revenue; CashCOGS=$cashCOGS; RD=$revenue*$rdRate; SGA=$sga; Special=$revenue*$inputs.Stress[$period]; Capex=$revenue*$capexRate; OtherInvestment=$revenue*$dealRate}
}

function Get-FiscalForecast($inputs) {
    $grid = @($inputs.Grid | ConvertFrom-Csv)
    $keys = @('TU','TP','TX','XP','OU','OP','OX','QP','SU','SP','SX','RP','L','OL','ON')
    $forecast = @()
    for ($p=1; $p -le 10; $p++) {
        $left = $grid | Where-Object { [int]$_.P -le $p } | Select-Object -Last 1
        $right = $grid | Where-Object { [int]$_.P -ge $p } | Select-Object -First 1
        $mix = if ($left.P -eq $right.P) { 0 } else { ($p-[int]$left.P)/([int]$right.P-[int]$left.P) }
        $data = @{}
        foreach ($k in $keys) { $data[$k] = [double]$left.$k + $mix*([double]$right.$k-[double]$left.$k) }
        $row = New-ForecastYear $data $inputs $p
        $row['IncretinCourses'] = $data.TU+$data.TX+$data.OU+$data.OX+$data.SU+$data.SX
        $row['TirzUSCourses'] = $data.TU
        $row['TirzEXCourses'] = $data.TX
        $row['OralUSCourses'] = $data.OU
        $row['OralEXCourses'] = $data.OX
        $row['SucUSCourses'] = $data.SU
        $row['SucEXCourses'] = $data.SX
        $forecast += $row
    }
    return $forecast
}

$q4EBIT = $calendar26.Revenue*$calendar26.NormalizedPerformanceMargin-$calendar26.FirstNineMonthNormalizedEBIT
$q4CashIncome = ($q4EBIT-$q4.Interest)*(1-$q4.CashTaxRate)
$q4CashFromOperations = $q4CashIncome + $q4.DA + $q4.SBC - $q4.ChangeWC
$elapsed = $daysElapsed / $daysInQuarter
$annualStub = $daysInStub / $daysInQuarter
$bridgeCash = $latest.Cash + $elapsed*($q4CashFromOperations-$q4.Capex-$q4.OtherInvestment) - $q4.Merida-$q4.Dividends-$q4.Buybacks+$q4.NetDebt
$latestOperatingCapital = $latest.Debt+$latest.Equity-$latest.PublicInvestments-[Math]::Max(0.0,$latest.Cash-$minimumCash)
$L = $latest.Debt/$latestOperatingCapital
$excessAssets = [Math]::Max(0.0,$bridgeCash-$minimumCash)+$latest.PublicInvestments
$opening = @{
 Cash=[Math]::Min($bridgeCash,$minimumCash)
 Receivable=$latest.Receivables+$elapsed*$q4.ReceivableIncrease
 Inventory=$latest.Inventory+$elapsed*$q4.InventoryIncrease
 Prepaid=$latest.PrepaidOther+$elapsed*($q4.ChangeWC-$q4.ReceivableIncrease-$q4.InventoryIncrease)
 Rebates=$latest.Rebates
 OtherCurrentLiab=$latest.CurrentOtherLiabilities
 Fixed=$latest.PPE+$elapsed*($q4.Capex-$q4.DA+$q4.IPDA)
 Rights=$latest.Intangibles+$elapsed*($q4.OtherInvestment-$q4.IPDA)+$q4.Merida
 Goodwill=$latest.Goodwill
 OtherAssets=$latest.OtherLongAssets+$latest.DeferredTaxAsset+$latest.StrategicInvestments
 LongTax=$latest.LongTax
 OtherLongLiab=$latest.OtherLongLiab
 Debt=$latest.Debt+$q4.NetDebt
}
$stub = @{TUS=$q4.TUS;TEX=$q4.TEX;OralUS=$q4.OralUS;OralEX=$q4.OralEX;SucUS=0;SucEX=0;Legacy=$q4.Legacy;OtherLegacy=$q4.OtherLegacy;OtherNew=$q4.OtherNew;Revenue=$q4.Revenue;CashCOGS=$q4.Cost-$q4.DA;RD=$q4.RD;SGA=$q4.SGA;Special=0;Capex=$q4.Capex;OtherInvestment=$q4.OtherInvestment}
$flows = @('TUS','TEX','OralUS','OralEX','SucUS','SucEX','Legacy','OtherLegacy','OtherNew','Revenue','CashCOGS','RD','SGA','Special','Capex','OtherInvestment')

function Get-CurrentNet($row) { $row.Cash+$row.Receivable+$row.Inventory+$row.Prepaid-$row.Rebates-$row.OtherCurrentLiab }
function Get-LongNet($row) { $row.OtherAssets-$row.LongTax-$row.OtherLongLiab }
function Get-OperatingCapital($row) { (Get-CurrentNet $row)+(Get-LongNet $row)+$row.Fixed+$row.Rights+$row.Goodwill }
function Mix-Period($calendar, [int]$p) {
    $year = $startingYear + $p
    $days = if ([DateTime]::IsLeapYear($year)) { 366.0 } else { 365.0 }
    $priorYearDays = if ([DateTime]::IsLeapYear($year-1)) { 366.0 } else { 365.0 }
    $currentFraction = ($days-$daysInStub)/$days
    $priorFraction = $daysInStub/$priorYearDays
    $prior = if ($p -eq 1) { $stub } else { $calendar[$p-2] }
    if ($p -eq 1) { $priorFraction = $annualStub }
    $current = $calendar[$p-1]
    $flow = @{}
    foreach ($key in $flows) { $flow[$key]=$current[$key]*$currentFraction+$prior[$key]*$priorFraction }
    return $flow
}

function Get-AnnualSchedule($inputs, [bool]$noNew, $peak) {
    $calendar = @(Get-FiscalForecast $inputs)
    $previous = $opening
    $debtRate = $openingCoupon
    $equity = (Get-OperatingCapital $previous)-$previous.Debt
    $rows = @()
    for ($p=1; $p -le 10; $p++) {
        $flow = Mix-Period $calendar $p
        $revenue = $flow.Revenue
        $phase = ($p-1)/9.0
        if ($null -ne $peak -and $p -gt $peak.P) { $flow.Capex = $revenue*$peak.Capex/$peak.Revenue }
        $assetCycle = $inputs.Stress[$p-1]
        $inventoryMultiple = $wc.InventoryEarly + ($inputs.InventoryEnd-$wc.InventoryEarly)*$phase + 0.60*$assetCycle
        $rebateRatio = $wc.RebatesEarly+($inputs.RebateEnd-$wc.RebatesEarly)*$phase
        $cash = $minimumCash*[Math]::Pow($revenue/$calendar26.Revenue,0.65)
        $receivable = $revenue*($wc.ReceivableEarly+($wc.ReceivableLate-$wc.ReceivableEarly)*$phase)
        $inventory = $flow.CashCOGS*$inventoryMultiple
        $prepaid = $revenue*($wc.PrepaidEarly+($wc.PrepaidLate-$wc.PrepaidEarly)*$phase)
        $rebates = $revenue*$rebateRatio
        $otherCurrentLiab = $revenue*($wc.OtherLiabilityEarly+($wc.OtherLiabilityLate-$wc.OtherLiabilityEarly)*$phase)
        $decreaseTax = if ($p -eq 1) { $wc.KnownLongTax } elseif ($p -le 5) { $wc.AnnualLongTaxRunoff } else { 0 }
        $row = @{
            P=$p; Year=$startingYear+$p; Revenue=$revenue
            Cash=$cash; Receivable=$receivable; Inventory=$inventory; Prepaid=$prepaid
            Rebates=$rebates; OtherCurrentLiab=$otherCurrentLiab
            LongTax=$previous.LongTax-$decreaseTax; OtherAssets=$opening.OtherAssets; OtherLongLiab=$opening.OtherLongLiab
            Goodwill=$opening.Goodwill
        }
        foreach ($key in $flows) { $row[$key]=$flow[$key] }
        $fixedDA = ($previous.Fixed+$row.Capex/2)*$cost.FixedDA
        $ipDA = [Math]::Max(0.0,$previous.Rights-$cost.NonAmortizingNewIP*($previous.Rights-$opening.Rights))*($cost.IPDAEarly+($cost.IPDALate-$cost.IPDAEarly)*$phase)
        if ($null -ne $peak -and $p -gt $peak.P) {
            $row.Cash=$revenue*$peak.Cash/$peak.Revenue
            $row.Receivable=$revenue*$peak.Receivable/$peak.Revenue
            $row.Inventory=$revenue*$peak.Inventory/$peak.Revenue
            $row.Prepaid=$revenue*$peak.Prepaid/$peak.Revenue
            $row.Rebates=$revenue*$peak.Rebates/$peak.Revenue
            $row.OtherCurrentLiab=$revenue*$peak.OtherCurrentLiab/$peak.Revenue
            $fixedDA=$revenue*$peak.FixedDA/$peak.Revenue
            $ipDA=$revenue*$peak.IPDA/$peak.Revenue
        }
        $row.FixedDA=$fixedDA
        $row.IPDA=$ipDA
        $row.DA=$fixedDA+$ipDA
        $row.Fixed=$previous.Fixed+$row.Capex-$fixedDA
        $row.Rights=$previous.Rights+$row.OtherInvestment-$ipDA
        $row.NWC=(Get-CurrentNet $row)
        $row.OtherNet=(Get-LongNet $row)
        $row.WCInvestment=$row.NWC-(Get-CurrentNet $previous)+$row.OtherNet-(Get-LongNet $previous)
        $row.NetInvestment=$row.Capex-$row.DA+$row.WCInvestment+$row.OtherInvestment
        $row.COGS=$row.CashCOGS+$row.DA
        $row.EBIT=$revenue-$row.COGS-$row.RD-$row.SGA-$row.Special
        if ($null -ne $peak -and $p -gt $peak.P) { $row.EBIT=$revenue*$peak.Margin }
        $row.Margin=$row.EBIT/$revenue
        $row.OpenDebt=$previous.Debt
        $row.Interest=$previous.Debt*$debtRate
        $row.OpenCoupon=$debtRate
        $row.Pretax=$row.EBIT-$row.Interest
        $row.TaxRate=if ($p -eq 1) { $tax.P1 } elseif ($p -eq 2) { $tax.P2 } else { $tax.Mature }
        $credit=if ($p -eq 1) { $tax.Credit1 } elseif ($p -eq 2) { $tax.Credit2 } else { 0.0 }
        $row.IncomeTax=[Math]::Max(0.0,$row.Pretax*$row.TaxRate-$credit)
        $row.NI=$row.Pretax-$row.IncomeTax
        $row.NetBorrow=if ($noNew) { 0.0 } else { $L*$row.NetInvestment }
        $row.Debt=$previous.Debt+$row.NetBorrow
        $row.OwnerCF=$row.NI-$row.NetInvestment+$row.NetBorrow
        $equity += $row.NI-$row.OwnerCF
        $row.Equity=$equity
        $row.Invested=Get-OperatingCapital $row
        $row.BalanceError=$row.Invested-$row.Equity-$row.Debt
        if ([Math]::Abs($row.BalanceError) -gt 1e-8) { throw "Unbalanced operating balance sheet in period $p" }
        $refinanced=$datedMaturities[$p-1]
        $carryCoupon=($previous.Debt-$refinanced)*$debtRate+$refinanced*$inputs.Funding
        $newCoupon=if ($row.NetBorrow -gt 0) { $inputs.Funding } else { $debtRate }
        $debtRate=($carryCoupon+$row.NetBorrow*$newCoupon)/$row.Debt
        $row.CloseCoupon=$debtRate
        $row.Courses=$calendar[$p-1].IncretinCourses
        $row.SBC=$revenue*(0.0077-0.0007*$phase)
        $rows += $row
        $previous=$row
    }
    return $rows
}
function Measure-Outcome($rows,[double]$r,[bool]$noNew) {
    $last=$rows[-1]
    $termRevenue=$last.Revenue*(1+$g)
    $termEBIT=$termRevenue*$last.Margin
    $termNOPAT=$termEBIT*(1-$tax.Mature)
    $termInterest=$last.Debt*$last.CloseCoupon
    $termNI=($termEBIT-$termInterest)*(1-$tax.Mature)
    $R=$r
    $termInvestment=($g/$R)*$termNOPAT
    $termBorrow=if ($noNew) {0.0} else {$L*$termInvestment}
    $termOwner=$termNI-$termInvestment+$termBorrow
    $termValue=$termOwner/($r-$g)
    $termPV=$termValue/[Math]::Pow(1+$r,$rows.Count)
    $explicit=0.0
    foreach ($row in $rows) { $explicit+=$row.OwnerCF/[Math]::Pow(1+$r,$row.P) }
    $value=($explicit+$termPV+$excessAssets)/$shares
    return @{TermRevenue=$termRevenue; TermEBIT=$termEBIT; TermNOPAT=$termNOPAT; TermNI=$termNI; TermInterest=$termInterest; TermInvestment=$termInvestment; TermBorrow=$termBorrow; TermOwner=$termOwner; TermValue=$termValue; TermPV=$termPV; Explicit=$explicit; Value=$value; R=$R}
}

$liquidationAssets=[ordered]@{
 Cash=$bridgeCash;PublicInvestments=$latest.PublicInvestments;Receivables=$opening.Receivable;Inventory=$opening.Inventory;PrepaidOther=$opening.Prepaid;Fixed=$opening.Fixed
 Rights=$opening.Rights;OtherAssets=$opening.OtherAssets
}
$recoverable=0.0
foreach ($key in $liquidationAssets.Keys) { $recoverable+=$liquidationAssets[$key]*$recoveryFractions[$key] }
$claims=($recoveryClaims.Values | Measure-Object -Sum).Sum
$raw=$recoverable-$claims
$liquidationPV=$raw/[Math]::Pow(1+$discount,$recoveryPeriod)/$shares

$openingCapital=Get-OperatingCapital $opening
Write-Output ('RATE r={0:0.0000}; riskfree={1:0.0000}; premium={2:0.0000}; g={3:0.0000}; L={4:0.000000000}; assets={5:0.0000}; cash={6:0.0000}; q4CFO={7:0.0000}; September net operating capital={8:0.0000}; Dec opening capital={9:0.0000}; opening WC={10:0.0000}; opening PPE={11:0.0000}; opening intangibles={12:0.0000}; opening other long net={13:0.0000}' -f $discount,$treasury,$premium,$g,$L,$excessAssets,$bridgeCash,$q4CashFromOperations,$latestOperatingCapital,$openingCapital,(Get-CurrentNet $opening),$opening.Fixed,$opening.Rights,(Get-LongNet $opening))
Write-Output ('STUB Q4 EBIT={0:0.0000}; normalized NI before bridge adjustments={1:0.0000}; whole-quarter CFO={2:0.0000}' -f $q4EBIT,$q4CashIncome,$q4CashFromOperations)
$weighted=0.0
$terms=@()
$probabilitySum=[decimal]0
$summary=@()
foreach ($id in $valuationCases.Keys) {
    $inputs=$valuationCases[$id]
    $probabilitySum+=[decimal]$inputs.P
    if ($id -eq 'G') {
        $summary+=('| G | Credit Failure | 0.01 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 |')
        continue
    }
    $base=@(Get-AnnualSchedule $inputs $false $null)
    $peak=$base | Sort-Object @{Expression={$_.Margin};Descending=$true},@{Expression={$_.P};Descending=$false} | Select-Object -First 1
    $baseVal=Measure-Outcome $base $discount $false
    $lower=Measure-Outcome $base ($discount-0.01) $false
    $higher=Measure-Outcome $base ($discount+0.01) $false
    $unlevered=Measure-Outcome @(Get-AnnualSchedule $inputs $true $null) $discount $true
    $peakValue=Measure-Outcome @(Get-AnnualSchedule $inputs $false $peak) $discount $false
    $weighted+=$inputs.P*$baseVal.Value
    $summary+=('| {0} | {1} | {2:0.00} | {3:0.00} | {4:0.00} | {5:0.00} | {6:0.00} | {7:0.00} |' -f $id,$inputs.Name,$inputs.P,$baseVal.Value,$lower.Value,$higher.Value,$unlevered.Value,$peakValue.Value)
    $before=$base[$inputs.Cycle-2]
    $trough=$base[$inputs.Cycle-1]
    $salesBefore=$base[-2].Revenue
    $last=$base[-1]
    if ([Math]::Abs($base[4].Revenue/$inputs.Research5-1) -gt 0.25 -or [Math]::Abs($last.Revenue/$inputs.Research10-1) -gt 0.25) { throw "Size check failed in $id" }
    if ([Math]::Abs($last.Revenue/$salesBefore-1-$g) -gt 0.02) { throw "P10 growth check failed in $id" }
    if ($before.Margin-$trough.Margin -lt 0.098) { throw "Scenario stress too small in $id" }
    $terms+=('| {0} | {1:0.00} | {2:0.00} | {3:0.00} | {4:0.00} | {5:0.00} | {6:0.00} | {7:0.00} | {8:0.00} | {9:0.00} | {10:0.00} |' -f $id,$baseVal.TermRevenue,$baseVal.TermEBIT,$baseVal.TermNOPAT,$baseVal.TermInterest,$baseVal.TermNI,$baseVal.TermInvestment,$baseVal.TermBorrow,$baseVal.TermOwner,$baseVal.Explicit,$baseVal.TermPV)
    Write-Output ''
    Write-Output ("## $id $($inputs.Name)")
    Write-Output ('VALUE {0:0.00}; explicit PV {1:0.00}; terminal PV {2:0.00}; last margin {3:0.00%}; term year Rev {4:0.00}; EBIT {5:0.00}; NOPAT {6:0.00}; NI {7:0.00}; interest {8:0.00}; investment {9:0.00}; borrowing {10:0.00}; OwnerCF {11:0.00}; terminal at P10 {12:0.00}; terminal reinvestment rate {13:0.00%}; peak P{14}; explicit cycle drop {15:0.00}pp; P10 growth {16:0.00%}; P5 size gap {17:0.00%}; P10 size gap {18:0.00%}; P10 explicit inv {19:0.00}' -f $baseVal.Value,$baseVal.Explicit,$baseVal.TermPV,$last.Margin,$baseVal.TermRevenue,$baseVal.TermEBIT,$baseVal.TermNOPAT,$baseVal.TermNI,$baseVal.TermInterest,$baseVal.TermInvestment,$baseVal.TermBorrow,$baseVal.TermOwner,$baseVal.TermValue,($g/$baseVal.R),$peak.P,(100*($before.Margin-$trough.Margin)),($last.Revenue/$salesBefore-1),($base[4].Revenue/$inputs.Research5-1),($last.Revenue/$inputs.Research10-1),$last.NetInvestment)
    Write-Output '| P | Tirz US / Ex-US | Oral US / Ex-US | New US / Ex-US | Legacy / other | Revenue | COGS | R&D | SG&A | Stress | EBIT | Margin | Interest | Tax | NI |'
    Write-Output '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($a in $base) {
        Write-Output ('| {0} | {1:0.0}/{2:0.0} | {3:0.0}/{4:0.0} | {5:0.0}/{6:0.0} | {7:0.0}/{8:0.0} | {9:0.0} | {10:0.0} | {11:0.0} | {12:0.0} | {13:0.0} | {14:0.0} | {15:0.0%} | {16:0.0} | {17:0.0} | {18:0.0} |' -f $a.P,$a.TUS,$a.TEX,$a.OralUS,$a.OralEX,$a.SucUS,$a.SucEX,$a.Legacy,($a.OtherLegacy+$a.OtherNew),$a.Revenue,$a.COGS,$a.RD,$a.SGA,$a.Special,$a.EBIT,$a.Margin,$a.Interest,$a.IncomeTax,$a.NI)
    }
    Write-Output ''
    Write-Output '| P | Capex | D&A | WC investment | Bought R&D | Net investment | Net borrow | Owner CF | NWC | PP&E | Rights & goodwill | Other net | Debt | Adjusted equity |'
    Write-Output '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($a in $base) {
        Write-Output ('| {0} | {1:0.0} | {2:0.0} | {3:0.0} | {4:0.0} | {5:0.0} | {6:0.0} | {7:0.0} | {8:0.0} | {9:0.0} | {10:0.0} | {11:0.0} | {12:0.0} | {13:0.0} |' -f $a.P,$a.Capex,$a.DA,$a.WCInvestment,$a.OtherInvestment,$a.NetInvestment,$a.NetBorrow,$a.OwnerCF,$a.NWC,$a.Fixed,($a.Rights+$a.Goodwill),$a.OtherNet,$a.Debt,$a.Equity)
    }
    $base | ForEach-Object { [PSCustomObject]$_ } | Select-Object P,Year,Revenue,TUS,TEX,OralUS,OralEX,SucUS,SucEX,Legacy,OtherLegacy,OtherNew,Courses,COGS,RD,SGA,SBC,Special,EBIT,Margin,Interest,OpenCoupon,IncomeTax,NI,Capex,DA,FixedDA,IPDA,OtherInvestment,WCInvestment,NetInvestment,NetBorrow,OwnerCF,Cash,Receivable,Inventory,Prepaid,Rebates,OtherCurrentLiab,Fixed,Rights,Goodwill,OtherAssets,LongTax,OtherLongLiab,Invested,Debt,Equity,BalanceError | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot "02-model-${id}-detail.csv")
}
if ($probabilitySum -ne [decimal]1.0) { throw "Probability mismatch" }
Write-Output ''
Write-Output '| ID | Terminal sales | EBIT | NOPAT | Interest | NI | Net investment | Net borrow | Owner CF | Cash-flow PV | Terminal PV |'
Write-Output '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
$terms
Write-Output ''
Write-Output '## G Credit Failure'
foreach ($key in $liquidationAssets.Keys) {
    Write-Output ('{0}: adjusted basis {1:0.00}, realization {2:0.0%}, recovery {3:0.00}' -f $key,$liquidationAssets[$key],$recoveryFractions[$key],($liquidationAssets[$key]*$recoveryFractions[$key]))
}
Write-Output ('Recovery {0:0.00}; priority and debt claims {1:0.00}; unfloored residual {2:0.00}; PV per share unfloored {3:0.00}; floored equity 0.00' -f $recoverable,$claims,$raw,$liquidationPV)
Write-Output ''
Write-Output '| ID | Name | P | Value | -100bp | +100bp | No new borrowing | Peak ratios |'
Write-Output '|---|---|---:|---:|---:|---:|---:|---:|'
$summary
Write-Output ('Probability-weighted value per share {0:0.00}' -f $weighted)
