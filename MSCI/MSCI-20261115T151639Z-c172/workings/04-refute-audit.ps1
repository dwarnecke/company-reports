# MSCI refute-stage independent audit and corrected DCF.
# USD millions except per-share values. Inputs are restated from filings and the model-stage driver register.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$x) { [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }
function F([decimal]$x, [int]$n = 3) { [math]::Round($x, $n, [MidpointRounding]::AwayFromZero).ToString("N$n") }
function P([decimal]$x, [int]$n = 4) { F ($x * (D '100')) $n }
function A([string[]]$values) { [decimal[]]($values | ForEach-Object { D $_ }) }

# Required known-value decimal test.
$decimalTest = (D '2') + (D '3')
if ($decimalTest -ne (D '5')) { throw 'Decimal arithmetic test failed.' }

# Filed TTM inputs: FY2025 + 9M2026 - 9M2025.
$ttmInputs = [ordered]@{
    Revenue       = @((D '3134.459'), (D '2609.8'), (D '2311.9'))
    NetIncome     = @((D '1202.305'), (D '1099.0'), (D '917.6'))
    DA            = @((D '192.885'), (D '149.5'), (D '144.5'))
    PropertyCapex = @((D '39.319'), (D '27.2'), (D '26.9'))
    Software      = @((D '90.542'), (D '96.7'), (D '66.7'))
    WCInvestment  = @((D '-15.129'), (D '169.5'), (D '99.3'))
}

# Rate, valuation and capital structure inputs.
$treasury10Y = D '0.0515'
$erp = D '0.0441'
$r = $treasury10Y + $erp
$shares = D '71.7'
$excessAssets = D '7.4'
$totalAssets = D '5595.3'
$operatingLiabilities = (D '1574.9') + (D '149.2') + (D '29.7') + (D '141.0')
$openingIC = $totalAssets - $excessAssets - $operatingLiabilities
$openingDebt = D '6716.9'
$L = $openingDebt / $openingIC

$segmentBase = [ordered]@{ Index=D '2130.4'; Analytics=D '764.0'; SC=D '374.8'; Private=D '298.8' }
$stubDays = D '46'
$nextDays = D '319'
$days = D '365'
$q4Days = D '92'
$periodEnds = @('2027-11-15','2028-11-15','2029-11-15','2030-11-15','2031-11-15','2032-11-15','2033-11-15','2034-11-15','2035-11-15','2036-11-15')
[decimal[]]$interestRates = @('0.0430','0.0435','0.0445','0.0465','0.0490','0.0495','0.0500','0.0505','0.0510','0.0515') | ForEach-Object { D $_ }
$terminalInterestRate = D '0.0525'

# Filing-guided remainder of Q4 2026. Capex is company-defined property capex plus capitalized software.
$fyCapexGuideMid = D '165.0'
$nineMonthCapex = D '123.9'
$fyDAGuideMid = D '200.0'
$nineMonthDA = D '149.5'
$q4Capex = $fyCapexGuideMid - $nineMonthCapex
$q4DA = $fyDAGuideMid - $nineMonthDA
$stubCapex = $q4Capex * $stubDays / $q4Days
$stubDA = $q4DA * $stubDays / $q4Days
$q3Property = D '13.4'
$q3Software = D '37.3'
$stubPropertyShare = $q3Property / ($q3Property + $q3Software)

$scenarios = @(
    [pscustomobject]@{
        ID='O1'; Name='Integrated Platform'; Probability=D '0.24'; G=D '0.035'
        Growth=@{ Index=(A @('0.08','0.08','0.08','0.08','0.08','0.07','0.06','0.0525','0.045','0.04')); Analytics=(A @('0.10','0.10','0.10','0.10','0.10','0.09','0.08','0.07','0.06','0.05')); SC=(A @('0.07','0.07','0.07','0.07','0.07','0.065','0.06','0.05','0.045','0.04')); Private=(A @('0.13','0.13','0.13','0.13','0.13','0.11','0.09','0.075','0.06','0.05')) }
        Margin=@{ Index=(A @('0.775','0.776','0.777','0.778','0.779','0.780','0.780','0.780','0.780','0.780')); Analytics=(A @('0.450','0.458','0.466','0.474','0.482','0.488','0.492','0.496','0.500','0.500')); SC=(A @('0.410','0.413','0.416','0.419','0.422','0.425','0.428','0.430','0.430','0.430')); Private=(A @('0.250','0.265','0.280','0.295','0.310','0.325','0.338','0.350','0.360','0.370')) }
        DA=(A @('0.057','0.0565','0.056','0.055','0.054','0.053','0.052','0.051','0.050','0.050')); Property=(A @('0.0115','0.0115','0.0115','0.0115','0.0115','0.0115','0.0115','0.011','0.011','0.011')); Software=(A @('0.045','0.045','0.045','0.045','0.045','0.045','0.045','0.045','0.045','0.045')); Tax=(A @('0.1875','0.190','0.193','0.196','0.199','0.201','0.202','0.203','0.204','0.205'))
    },
    [pscustomobject]@{
        ID='O2'; Name='Index Compounding'; Probability=D '0.50'; G=D '0.030'
        Growth=@{ Index=(A @('0.06','0.06','0.06','0.06','0.06','0.05','0.045','0.04','0.035','0.035')); Analytics=(A @('0.05','0.05','0.05','0.05','0.05','0.045','0.04','0.035','0.03','0.03')); SC=(A @('0.02','0.02','0.02','0.02','0.02','0.03','0.03','0.03','0.03','0.03')); Private=(A @('0.07','0.07','0.07','0.07','0.07','0.06','0.05','0.04','0.035','0.035')) }
        Margin=@{ Index=(A @('0.774','0.772','0.770','0.768','0.766','0.764','0.762','0.760','0.760','0.760')); Analytics=(A @('0.448','0.448','0.449','0.449','0.450','0.450','0.450','0.450','0.450','0.450')); SC=(A @('0.405','0.400','0.395','0.390','0.385','0.380','0.375','0.370','0.370','0.370')); Private=(A @('0.250','0.252','0.254','0.256','0.258','0.260','0.260','0.260','0.260','0.260')) }
        DA=(A @('0.057','0.0565','0.056','0.055','0.054','0.053','0.052','0.051','0.050','0.050')); Property=(A @('0.0115','0.0115','0.011','0.011','0.011','0.0105','0.0105','0.010','0.010','0.010')); Software=(A @('0.044','0.044','0.044','0.044','0.044','0.044','0.044','0.045','0.045','0.045')); Tax=(A @('0.1875','0.190','0.193','0.196','0.199','0.201','0.202','0.203','0.204','0.205'))
    },
    [pscustomobject]@{
        ID='O3'; Name='Workflow Squeeze'; Probability=D '0.20'; G=D '0.010'
        Growth=@{ Index=(A @('0.04','0.04','0.04','0.04','0.04','0.03','0.025','0.020','0.015','0.010')); Analytics=(A @('0.00','0.00','0.00','0.00','0.00','-0.01','-0.01','-0.005','0.00','0.00')); SC=(A @('-0.02','-0.02','-0.02','-0.02','-0.02','-0.01','-0.01','-0.005','0.00','0.00')); Private=(A @('0.03','0.03','0.03','0.03','0.03','0.02','0.02','0.015','0.01','0.01')) }
        Margin=@{ Index=(A @('0.770','0.765','0.760','0.752','0.745','0.740','0.735','0.730','0.725','0.720')); Analytics=(A @('0.440','0.390','0.340','0.290','0.250','0.230','0.210','0.200','0.190','0.180')); SC=(A @('0.390','0.320','0.250','0.190','0.150','0.140','0.130','0.120','0.110','0.100')); Private=(A @('0.235','0.200','0.170','0.140','0.100','0.100','0.090','0.090','0.080','0.080')) }
        DA=(A @('0.058','0.056','0.053','0.050','0.047','0.044','0.041','0.038','0.035','0.032')); Property=(A @('0.011','0.011','0.0105','0.0105','0.010','0.010','0.0095','0.0095','0.009','0.009')); Software=(A @('0.043','0.042','0.041','0.040','0.038','0.036','0.034','0.032','0.030','0.028')); Tax=(A @('0.1875','0.190','0.193','0.196','0.199','0.201','0.202','0.203','0.204','0.205'))
    },
    [pscustomobject]@{
        ID='O4'; Name='Benchmark Break'; Probability=D '0.05'; G=D '-0.0095'
        Growth=@{ Index=(A @('0.03','0.03','0.03','0.03','0.03','0.02','0.02','0.015','-0.15','-0.02')); Analytics=(A @('0.01','0.01','0.01','0.01','0.01','0.00','0.00','0.00','-0.05','-0.015')); SC=(A @('-0.02','-0.02','-0.02','-0.02','-0.02','-0.01','-0.01','-0.01','-0.05','-0.015')); Private=(A @('0.02','0.02','0.02','0.02','0.02','0.01','0.01','0.01','-0.03','-0.015')) }
        Margin=@{ Index=(A @('0.760','0.740','0.720','0.700','0.680','0.670','0.660','0.640','0.600','0.490')); Analytics=(A @('0.430','0.390','0.360','0.330','0.300','0.280','0.260','0.240','0.220','0.250')); SC=(A @('0.380','0.320','0.260','0.200','0.150','0.140','0.130','0.120','0.100','0.150')); Private=(A @('0.230','0.200','0.170','0.140','0.100','0.100','0.090','0.080','0.070','0.120')) }
        DA=(A @('0.058','0.057','0.056','0.055','0.054','0.053','0.052','0.052','0.065','0.060')); Property=(A @('0.0105','0.010','0.010','0.0095','0.0095','0.009','0.009','0.0085','0.0075','0.007')); Software=(A @('0.040','0.039','0.038','0.037','0.036','0.034','0.032','0.030','0.026','0.024')); Tax=(A @('0.1875','0.190','0.193','0.196','0.199','0.201','0.202','0.203','0.204','0.205'))
    },
    [pscustomobject]@{
        ID='O5'; Name='Capital Distress'; Probability=D '0.01'; G=D '0'
        Growth=@{ Index=(A @('0.06','0.06','0.06','-0.20','-0.10','0.02','0.02','0.02','0.02','0.02')); Analytics=(A @('0.05','0.05','0.05','-0.20','-0.10','0.02','0.02','0.02','0.02','0.02')); SC=(A @('0.02','0.02','0.02','-0.20','-0.10','0.02','0.02','0.02','0.02','0.02')); Private=(A @('0.07','0.07','0.07','-0.20','-0.10','0.02','0.02','0.02','0.02','0.02')) }
        Margin=@{ Index=(A @('0.774','0.775','0.776','0.250','0.300','0.350','0.380','0.400','0.420','0.440')); Analytics=(A @('0.448','0.450','0.453','0.250','0.300','0.350','0.380','0.400','0.420','0.440')); SC=(A @('0.405','0.402','0.400','0.250','0.300','0.350','0.380','0.400','0.420','0.440')); Private=(A @('0.250','0.255','0.260','0.250','0.300','0.350','0.380','0.400','0.420','0.440')) }
        DA=(A @('0.057','0.055','0.053','0.060','0.060','0.058','0.056','0.054','0.052','0.050')); Property=(A @('0.0115','0.0115','0.011','0.008','0.008','0.009','0.009','0.010','0.010','0.010')); Software=(A @('0.044','0.043','0.042','0.010','0.010','0.015','0.017','0.018','0.019','0.020')); Tax=(A @('0.1875','0.190','0.193','0.00','0.10','0.15','0.17','0.18','0.19','0.20'))
    }
)

function Build-Schedule($s, [bool]$spliceP1, [bool]$preFade = $false) {
    $rows = [System.Collections.Generic.List[object]]::new()
    $prior = @{}
    foreach ($key in $segmentBase.Keys) { $prior[$key] = [decimal]$segmentBase[$key] }
    $icOpen = $openingIC
    $debtOpen = $openingDebt
    for ($i=0; $i -lt 10; $i++) {
        $j = if ($preFade -and $i -ge 5) { 4 } else { $i }
        $segRevenue = @{}
        $revenue = D '0'
        $ebitda = D '0'
        $nextAnnualRevenue = D '0'
        foreach ($key in $segmentBase.Keys) {
            $growth = [decimal]$s.Growth[$key][$j]
            if ($i -eq 0) {
                $annual = [decimal]$segmentBase[$key] * ((D '1') + $growth)
                $segRevenue[$key] = [decimal]$segmentBase[$key] * $stubDays/$days + $annual*$nextDays/$days
                $nextAnnualRevenue += $annual
            } else {
                $segRevenue[$key] = [decimal]$prior[$key] * ((D '1') + $growth)
            }
            $revenue += [decimal]$segRevenue[$key]
            $ebitda += [decimal]$segRevenue[$key] * [decimal]$s.Margin[$key][$j]
        }
        $da = $revenue * [decimal]$s.DA[$j]
        $property = $revenue * [decimal]$s.Property[$j]
        $software = $revenue * [decimal]$s.Software[$j]
        if ($spliceP1 -and $i -eq 0) {
            $da = $stubDA + ($nextAnnualRevenue * [decimal]$s.DA[0] * $nextDays/$days)
            $nextProperty = $nextAnnualRevenue * [decimal]$s.Property[0] * $nextDays/$days
            $nextSoftware = $nextAnnualRevenue * [decimal]$s.Software[0] * $nextDays/$days
            $property = ($stubCapex * $stubPropertyShare) + $nextProperty
            $software = ($stubCapex * ((D '1')-$stubPropertyShare)) + $nextSoftware
        }
        $netInvest = $property + $software - $da
        $financeShare = if ($s.ID -eq 'O5' -and $i -ge 3) { D '0' } else { $L }
        $netBorrow = $financeShare * $netInvest
        $debtEnd = $debtOpen + $netBorrow
        $interest = $debtOpen * $interestRates[$i]
        $ebit = $ebitda - $da
        $pretax = $ebit - $interest
        $tax = if ($pretax -gt (D '0')) { $pretax * [decimal]$s.Tax[$j] } else { D '0' }
        $netIncome = $pretax - $tax
        $ownerCash = $netIncome + $da - $property - $software + $netBorrow
        $nopat = $ebit * ((D '1') - [decimal]$s.Tax[$j])
        $icEnd = $icOpen + $netInvest
        $opEquity = $icEnd - $debtEnd
        $rows.Add([pscustomobject]@{
            Period=$i+1; End=$periodEnds[$i]; IndexRevenue=[decimal]$segRevenue.Index; AnalyticsRevenue=[decimal]$segRevenue.Analytics; SCRevenue=[decimal]$segRevenue.SC; PrivateRevenue=[decimal]$segRevenue.Private
            Revenue=$revenue; EBITDA=$ebitda; DA=$da; EBIT=$ebit; DebtOpen=$debtOpen; Interest=$interest; Pretax=$pretax; Tax=$tax; NetIncome=$netIncome
            Property=$property; Software=$software; WC=D '0'; Other=D '0'; NetInvest=$netInvest; NetBorrow=$netBorrow; OwnerCash=$ownerCash; NOPAT=$nopat
            ICOpen=$icOpen; ICEnd=$icEnd; DebtEnd=$debtEnd; OperatingEquity=$opEquity
        })
        foreach ($key in $segmentBase.Keys) { $prior[$key] = [decimal]$segRevenue[$key] }
        $icOpen = $icEnd
        $debtOpen = $debtEnd
    }
    return $rows
}

function Get-Terminal($s, $schedule, [bool]$sustainableO4, [bool]$preFade = $false) {
    if ($s.ID -eq 'O5') { return $null }
    $last = $schedule[9]
    $j = if ($preFade) { 4 } else { 9 }
    $revenue = $last.Revenue * ((D '1') + [decimal]$s.G)
    $ebitda = D '0'
    foreach ($key in $segmentBase.Keys) { $ebitda += [decimal]$last.("${key}Revenue") * ((D '1')+[decimal]$s.G) * [decimal]$s.Margin[$key][$j] }
    $property = $revenue * [decimal]$s.Property[$j]
    $software = $revenue * [decimal]$s.Software[$j]
    $da = $revenue * [decimal]$s.DA[$j]
    $targetNetInvest = $property + $software - $da
    if ($sustainableO4 -and $s.ID -eq 'O4') {
        # Maximum sustainable runoff: terminal invested capital declines at the same rate as revenue.
        $targetNetInvest = [decimal]$s.G * [decimal]$last.ICEnd
        $da = $property + $software - $targetNetInvest
    }
    $netBorrow = $L * $targetNetInvest
    $interest = $last.DebtEnd * $terminalInterestRate
    $ebit = $ebitda - $da
    $pretax = $ebit - $interest
    $tax = if ($pretax -gt (D '0')) { $pretax * [decimal]$s.Tax[$j] } else { D '0' }
    $netIncome = $pretax - $tax
    $ownerCash = $netIncome + $da - $property - $software + $netBorrow
    $nopat = $ebit * ((D '1')-[decimal]$s.Tax[$j])
    $reinvestRate = $targetNetInvest / $nopat
    $impliedReturn = [decimal]$s.G / $reinvestRate
    return [pscustomobject]@{ Revenue=$revenue; EBITDA=$ebitda; DA=$da; EBIT=$ebit; NetIncome=$netIncome; Property=$property; Software=$software; NetInvest=$targetNetInvest; NetBorrow=$netBorrow; OwnerCash=$ownerCash; NOPAT=$nopat; ReinvestRate=$reinvestRate; ImpliedReturn=$impliedReturn; EndIC=$last.ICEnd+$targetNetInvest }
}

function Get-Value($s, $schedule, $terminal) {
    $factor = D '1'
    $pvCash = D '0'
    $limit = if ($s.ID -eq 'O5') { 3 } else { 10 }
    for ($i=0; $i -lt $limit; $i++) {
        $factor *= ((D '1')+$r)
        $pvCash += [decimal]$schedule[$i].OwnerCash/$factor
    }
    $tv = D '0'; $pvTV = D '0'
    if ($s.ID -ne 'O5') {
        $tv = [decimal]$terminal.OwnerCash / ($r-[decimal]$s.G)
        $pvTV = $tv/$factor
    }
    $equity = $pvCash+$pvTV+$excessAssets
    $perShare = $equity/$shares
    if ($perShare -lt (D '0')) { $perShare = D '0' }
    return [pscustomobject]@{ PVCash=$pvCash; TV=$tv; PVTV=$pvTV; Equity=$equity; PerShare=$perShare }
}

function Run-Case($s, [bool]$spliceP1, [bool]$sustainableO4) {
    $schedule = Build-Schedule $s $spliceP1
    $terminal = Get-Terminal $s $schedule $sustainableO4
    $value = Get-Value $s $schedule $terminal
    return [pscustomobject]@{ Schedule=$schedule; Terminal=$terminal; Value=$value }
}

function Run-PreFade($s) {
    $schedule = Build-Schedule $s $false $true
    $terminal = Get-Terminal $s $schedule $false $true
    $value = Get-Value $s $schedule $terminal
    return $value
}

$audit = @{}
$probabilitySum = D '0'
foreach ($s in $scenarios) {
    $probabilitySum += [decimal]$s.Probability
    $audit[$s.ID] = [pscustomobject]@{
        Original = Run-Case $s $false $false
        P1Only = Run-Case $s $true $false
        TerminalOnly = Run-Case $s $false $true
        Corrected = Run-Case $s $true $true
    }
}
if ($probabilitySum -ne (D '1')) { throw "Probability sum is $probabilitySum" }

# Independent internal checks.
$maxSegmentError=D '0'; $maxBridgeError=D '0'; $maxRollError=D '0'; $maxBalanceError=D '0'
foreach ($s in $scenarios) {
    foreach ($row in $audit[$s.ID].Corrected.Schedule) {
        $segmentError = [math]::Abs([decimal]($row.Revenue-($row.IndexRevenue+$row.AnalyticsRevenue+$row.SCRevenue+$row.PrivateRevenue)))
        $bridgeError = [math]::Abs([decimal]($row.OwnerCash-($row.NetIncome+$row.DA-$row.Property-$row.Software-$row.WC-$row.Other+$row.NetBorrow)))
        $rollError = [math]::Abs([decimal]($row.ICEnd-($row.ICOpen+$row.NetInvest)))
        $balanceError = [math]::Abs([decimal]($row.ICEnd-($row.DebtEnd+$row.OperatingEquity)))
        if ($segmentError -gt $maxSegmentError) {$maxSegmentError=$segmentError}; if ($bridgeError -gt $maxBridgeError) {$maxBridgeError=$bridgeError}; if ($rollError -gt $maxRollError) {$maxRollError=$rollError}; if ($balanceError -gt $maxBalanceError) {$maxBalanceError=$balanceError}
    }
}

"DECIMAL TEST|2+3=$(F $decimalTest 0)"
"RATE|Treasury=$(P $treasury10Y 2)%|ERP=$(P $erp 2)%|r=$(P $r 2)%"
"CAPITAL|Assets=$(F $totalAssets 1)|OperatingLiabilities=$(F $operatingLiabilities 1)|IC=$(F $openingIC 1)|Debt=$(F $openingDebt 1)|L=$(P $L 4)%|Shares=$(F $shares 1)|Excess=$(F $excessAssets 1)"
"PROBABILITY|Sum=$(F $probabilitySum 9)"

"`nTTM RECOMPUTATION"
"Line|FY2025|9M2026|9M2025|TTM"
foreach ($line in $ttmInputs.Keys) { $x=$ttmInputs[$line]; "$line|$(F $x[0] 3)|$(F $x[1] 3)|$(F $x[2] 3)|$(F ($x[0]+$x[1]-$x[2]) 3)" }
$ttmOwnerCash = (D '1383.705')+(D '197.885')-(D '39.619')-(D '55.071')-(D '120.542')-(D '185.645')+(D '1209.088')
"TTM owner cash|NI=1383.705|DA=197.885|Property=39.619|WC=55.071|Software=120.542|Acquisition=185.645|NetBorrow=1209.088|Result=$(F $ttmOwnerCash 3)"

"`nDISCOUNT FACTORS"
$df=D '1'
for($i=1;$i -le 10;$i++){ $df=$df/((D '1')+$r); "$i|$(F $df 9)" }

"`nP1 SPLICE"
"FY capex midpoint=$(F $fyCapexGuideMid 1); 9M capex=$(F $nineMonthCapex 1); Q4 residual=$(F $q4Capex 1); post-valuation stub=$(F $stubCapex 3)"
"FY D&A midpoint=$(F $fyDAGuideMid 1); 9M D&A=$(F $nineMonthDA 1); Q4 residual=$(F $q4DA 1); post-valuation stub=$(F $stubDA 3)"
"ID|OriginalCapex|SplicedCapex|OriginalDA|SplicedDA|OriginalOwnerCash|SplicedOwnerCash"
foreach($s in $scenarios){ $o=$audit[$s.ID].Original.Schedule[0]; $c=$audit[$s.ID].P1Only.Schedule[0]; "$($s.ID)|$(F ($o.Property+$o.Software) 3)|$(F ($c.Property+$c.Software) 3)|$(F $o.DA 3)|$(F $c.DA 3)|$(F $o.OwnerCash 3)|$(F $c.OwnerCash 3)" }
"ID|Revenue|OperatingMargin|Capex|CapexVsGuideMid|CapexVsQ3Annual|DA|DAVsGuideMid|DAVsQ3Annual|TaxRate"
foreach($s in $scenarios){ $c=$audit[$s.ID].Corrected.Schedule[0]; $cap=$c.Property+$c.Software; "$($s.ID)|$(F $c.Revenue 3)|$(P ($c.EBIT/$c.Revenue) 3)%|$(F $cap 3)|$(P (($cap/$fyCapexGuideMid)-(D '1')) 3)%|$(P (($cap/(D '202.8'))-(D '1')) 3)%|$(F $c.DA 3)|$(P (($c.DA/$fyDAGuideMid)-(D '1')) 3)%|$(P (($c.DA/(D '206.8'))-(D '1')) 3)%|$(P ([decimal]$s.Tax[0]) 3)%" }

"`nVALUE RECOMPUTATION AND CORRECTIONS"
"ID|ModeledRecomputed|P1Only|TerminalOnly|Corrected|R1Effect|R2Effect|CombinedEffect|CorrectedPVCash|CorrectedTV|CorrectedPVTV"
$weightedOriginal=D '0'; $weightedP1=D '0'; $weightedTerminal=D '0'; $weightedCorrected=D '0'
foreach($s in $scenarios){
    $x=$audit[$s.ID]; $vo=$x.Original.Value.PerShare; $vp=$x.P1Only.Value.PerShare; $vt=$x.TerminalOnly.Value.PerShare; $vc=$x.Corrected.Value.PerShare
    $weightedOriginal += $s.Probability*$vo; $weightedP1 += $s.Probability*$vp; $weightedTerminal += $s.Probability*$vt; $weightedCorrected += $s.Probability*$vc
    "$($s.ID)|$(F $vo 6)|$(F $vp 6)|$(F $vt 6)|$(F $vc 6)|$(F ($vp-$vo) 6)|$(F ($vt-$vo) 6)|$(F ($vc-$vo) 6)|$(F $x.Corrected.Value.PVCash 3)|$(F $x.Corrected.Value.TV 3)|$(F $x.Corrected.Value.PVTV 3)"
}
"WEIGHTED|$(F $weightedOriginal 6)|$(F $weightedP1 6)|$(F $weightedTerminal 6)|$(F $weightedCorrected 6)|R1=$(F ($weightedP1-$weightedOriginal) 6)|R2=$(F ($weightedTerminal-$weightedOriginal) 6)|Combined=$(F ($weightedCorrected-$weightedOriginal) 6)"

"`nPRE-FADE SENSITIVITY RECOMPUTATION"
"ID|Value with period-5 growth, margins, D&A, capex and tax ratios held through P10"
foreach($s in $scenarios){ if($s.ID -eq 'O5'){"O5|N/M"}else{"$($s.ID)|$(F (Run-PreFade $s).PerShare 6)"} }

"`nO4 TERMINAL SUSTAINABILITY"
$o4old=$audit.O4.Original; $o4new=$audit.O4.Corrected
$oldCumulative=$o4old.Terminal.NetInvest/(-[decimal]($scenarios|Where-Object ID -eq 'O4').G)
$newCumulative=$o4new.Terminal.NetInvest/(-[decimal]($scenarios|Where-Object ID -eq 'O4').G)
"OriginalIC10=$(F $o4old.Schedule[9].ICEnd 3)|OriginalTerminalNetInvest=$(F $o4old.Terminal.NetInvest 3)|UndiscountedPerpetualCumulative=$(F $oldCumulative 3)|EndICLimit=$(F ($o4old.Schedule[9].ICEnd+$oldCumulative) 3)"
"CorrectedIC10=$(F $o4new.Schedule[9].ICEnd 3)|CorrectedTerminalNetInvest=$(F $o4new.Terminal.NetInvest 3)|UndiscountedPerpetualCumulative=$(F $newCumulative 3)|EndICLimit=$(F ($o4new.Schedule[9].ICEnd+$newCumulative) 3)"
"CorrectedTerminal|Revenue=$(F $o4new.Terminal.Revenue 3)|EBITDA=$(F $o4new.Terminal.EBITDA 3)|DA=$(F $o4new.Terminal.DA 3)|Property=$(F $o4new.Terminal.Property 3)|Software=$(F $o4new.Terminal.Software 3)|NetInvest=$(F $o4new.Terminal.NetInvest 3)|NetBorrow=$(F $o4new.Terminal.NetBorrow 3)|NI=$(F $o4new.Terminal.NetIncome 3)|OwnerCash=$(F $o4new.Terminal.OwnerCash 3)|TV=$(F $o4new.Value.TV 3)|PVTV=$(F $o4new.Value.PVTV 3)|RONIC=$(P $o4new.Terminal.ImpliedReturn 3)%"

"`nTERMINAL INDEX EBITDA SHARE / MOAT CARRY TEST"
"ID|TerminalIndexEBITDA|TerminalTotalEBITDA|IndexShare"
foreach($s in $scenarios){ if($s.ID -ne 'O5'){ $case=$audit[$s.ID].Corrected; $indexEbitda=$case.Schedule[9].IndexRevenue*((D '1')+[decimal]$s.G)*[decimal]$s.Margin.Index[9]; "$($s.ID)|$(F $indexEbitda 3)|$(F $case.Terminal.EBITDA 3)|$(P ($indexEbitda/$case.Terminal.EBITDA) 3)%" } }

"`nCORRECTED OWNER-CASH BRIDGES"
"ID|Period|NI|DA|Property|WC|Software|Other|NetBorrow|OwnerCash"
foreach($s in $scenarios){ $p=if($s.ID -eq 'O5'){2}else{9}; $row=$audit[$s.ID].Corrected.Schedule[$p]; "$($s.ID)|$($row.Period)|$(F $row.NetIncome 3)|$(F $row.DA 3)|$(F $row.Property 3)|$(F $row.WC 3)|$(F $row.Software 3)|$(F $row.Other 3)|$(F $row.NetBorrow 3)|$(F $row.OwnerCash 3)" }

"`nCHECKS|MaxSegment=$(F $maxSegmentError 12)|MaxBridge=$(F $maxBridgeError 12)|MaxICRoll=$(F $maxRollError 12)|MaxBalance=$(F $maxBalanceError 12)"
