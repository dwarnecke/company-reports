param(
    [ValidateSet('Screen','Baseline','Reinforced','Benchmarks')]
    [string]$Mode = 'Screen'
)

$ErrorActionPreference = 'Stop'
$modelText = Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-model-dcf.ps1') -Raw
$startCalculations = $modelText.IndexOf('if (([decimal]0.1', [StringComparison]::Ordinal)
$startReport = $modelText.IndexOf('Write-Output "Rate $r;', [StringComparison]::Ordinal)
if ($startCalculations -lt 0 -or $startReport -le $startCalculations) {
    throw 'The original model input and report boundaries could not be located.'
}
$inputText = $modelText.Substring(0, $startCalculations)
$loadedText = $modelText.Substring($startCalculations, $startReport - $startCalculations)
$loadModel = $inputText + "`n. `$edit`n" + $loadedText

$benchmarkInputs = @{
    AtlasQ2Revenue = [decimal]1900000; AtlasTrucksMarch = [decimal]28; AtlasTrucksJune = [decimal]35
    WernerQ3Empty = [decimal]0.1596; WernerYtdEmpty = [decimal]0.1550
    KnightQ3Empty = [decimal]0.121; KnightYtdEmpty = [decimal]0.126
    KnightYtdMiles = [decimal]62460; QuarterCount = [decimal]4; QuartersReported = [decimal]3
    WaiverMiles = [decimal]500000; WaiverTrucks = [decimal]34
    WaiverStart = [datetime]'2025-10-10'; WaiverEnd = [datetime]'2026-01-09'; CalendarDays = [decimal]365
    AFee = [decimal]0.85; AOperated = [decimal]240000; ABilledOld = [decimal]0.90; ABilledNew = [decimal]0.88
    BFee = [decimal]0.68; BOperated = [decimal]220000; BBilledOld = [decimal]0.88; BBilledNew = [decimal]0.86
}

if (([decimal]31 / [decimal]4) -ne [decimal]7.75) { throw 'Decimal check failed.' }

# Reanchor the stated driver, leaving the first forecast year fixed. P6 onward
# carries the recurring level difference, so the late growth profile is preserved.
function MoveDriver($outcomes, [string]$driver, $targets, [switch]$Multiplicative) {
    foreach ($id in $targets.Keys) {
        $values = $outcomes[$id][$driver]
        $baselineP10 = [decimal]$values[9]
        $target = [decimal]$targets[$id]
        for ($i = 0; $i -lt $values.Count; $i++) {
            $weight = [decimal]$i / [decimal]5
            if ($weight -gt [decimal]1) { $weight = [decimal]1 }
            if ($Multiplicative) {
                $values[$i] = [decimal]$values[$i] * ([decimal]1 + $weight * ($target / $baselineP10 - [decimal]1))
            } else {
                $values[$i] = [decimal]$values[$i] + $weight * ($target - $baselineP10)
            }
        }
    }
}

function MoveLegacyTiming($outcomes, [bool]$Earlier) {
    foreach ($id in @('A','B','C')) {
        $old = $outcomes[$id].TechAmort
        $shifted = @([decimal]0) * 10
        for ($i = 0; $i -lt 9; $i++) {
            $j = $i
            if ($Earlier -and $i -gt 0) { $j = $i - 1 }
            if (!$Earlier -and $i -lt 8) { $j = $i + 1 }
            $shifted[$j] += [decimal]$old[$i]
        }
        $outcomes[$id].TechAmort = $shifted
    }
}

function TestLine([string]$key, [string]$range, [scriptblock]$low, [scriptblock]$high, [string]$basis) {
    [pscustomobject]@{ Key = $key; Range = $range; Low = $low; High = $high; Basis = $basis }
}

# Endpoints use the evidence and competing mechanisms recorded before new research.
# Each line re-runs all outcomes from a new, unmodified set of Model inputs.
$tests = @(
    (TestLine 'DaaS deployed fleet' 'P10 A 25000-50000, B 9000-22000' {MoveDriver $cases DTrucks @{A=25000;B=9000} -Multiplicative} {MoveDriver $cases DTrucks @{A=50000;B=22000} -Multiplicative} 'Restricted OEM and multi-vendor allocation through the Weigh customer-owned fleet case.'),
    (TestLine 'DaaS operated miles' 'P10 A 180-250k, B 165-240k' {MoveDriver $cases DMiles @{A=180;B=165}} {MoveDriver $cases DMiles @{A=250;B=240}} 'Weather-constrained operations and early regional use through the Investor Day utilization illustration.'),
    (TestLine 'DaaS billable fraction' 'P10 A .76-.94, B .74-.92' {MoveDriver $cases DBilled @{A=.76;B=.74}} {MoveDriver $cases DBilled @{A=.94;B=.92}} 'Unpaid repositioning under freight benchmarks versus minimum-mile and availability arrangements.'),
    (TestLine 'DaaS realized fee' 'P10 A USD .68-.98, B .55-.85' {MoveDriver $cases DPrice @{A=.68;B=.55}} {MoveDriver $cases DPrice @{A=.98;B=.85}} 'Competitive allocation and customer sharing of labor savings versus the company illustration and conventional driver-cost room.'),
    (TestLine 'DaaS kit and support' 'P10 A USD .25-.50, B .24-.45' {MoveDriver $cases KitCost @{A=.25;B=.24}} {MoveDriver $cases KitCost @{A=.50;B=.45}} 'Hardware industrialization and shared support versus retained fallback, hardware fee and intervention burden.'),
    (TestLine 'TaaS deployed fleet' 'P10 A 200-500, B 160-420, C 500-1500' {MoveDriver $cases TTrucks @{A=200;B=160;C=500} -Multiplicative} {MoveDriver $cases TTrucks @{A=500;B=420;C=1500} -Multiplicative} 'Company TaaS cap and weaker regional uptake through Weigh regional funded capacity.'),
    (TestLine 'TaaS operated miles' 'P10 A 175-225k, B 170-220k, C 145-200k' {MoveDriver $cases TMiles @{A=175;B=170;C=145}} {MoveDriver $cases TMiles @{A=225;B=220;C=200}} 'Regional use and weather constraints through the selected-customer disclosed utilization run rate.'),
    (TestLine 'TaaS billable fraction' 'P10 A .76-.92, B .75-.91, C .75-.90' {MoveDriver $cases TBilled @{A=.76;B=.75;C=.75}} {MoveDriver $cases TBilled @{A=.92;B=.91;C=.90}} 'Conventional empty miles and route variability versus dense return lanes.'),
    (TestLine 'TaaS realized rate' 'P10 A $1.80-2.34, B $1.78-2.28, C $1.72-2.20' {MoveDriver $cases TPrice @{A=1.80;B=1.78;C=1.72}} {MoveDriver $cases TPrice @{A=2.34;B=2.28;C=2.20}} 'Freight bid and utilization pressure through conventional total-cost and service-price room.'),
    (TestLine 'TaaS road cost' 'P10 A $1.18-1.66, B $1.22-1.72, C $1.10-1.60' {MoveDriver $cases RoadCost @{A=1.18;B=1.22;C=1.10}} {MoveDriver $cases RoadCost @{A=1.66;B=1.72;C=1.60}} 'Conventional operating costs after removing direct driver labor, with support and endpoint cost added.'),
    (TestLine 'Fixed direct support' 'P10 A $70-170m, B $40-95m, C $6-17m' {MoveDriver $cases FixedCost @{A=70;B=40;C=6} -Multiplicative} {MoveDriver $cases FixedCost @{A=170;B=95;C=17} -Multiplicative} 'Regional dispatch and facilities consolidation versus geographic field-service coverage.'),
    (TestLine 'Engineering expense' 'P10 A $750-1500m, B $340-680m, C $18-42m' {MoveDriver $cases RD @{A=750;B=340;C=18} -Multiplicative} {MoveDriver $cases RD @{A=1500;B=680;C=42} -Multiplicative} 'Aurora trailing R&D and Investor Day efficiency expectation through simultaneous OEM and release validation.'),
    (TestLine 'SG&A expense' 'P10 A $545-850m, B $145-255m, C $20-35m' {MoveDriver $cases SGA @{A=545;B=145;C=20} -Multiplicative} {MoveDriver $cases SGA @{A=850;B=255;C=35} -Multiplicative} 'Issuer scaled SG&A illustration through added sales, liability and ongoing geographic operating complexity.'),
    (TestLine 'Cash capex' 'P10 A $330-770m, B $85-235m, C $28-52m' {MoveDriver $cases Capex @{A=330;B=85;C=28} -Multiplicative} {MoveDriver $cases Capex @{A=770;B=235;C=52} -Multiplicative} 'Supplier-equipment intensity observed at Mobileye through more field tooling and retained fleet exposure.'),
    (TestLine 'Ordinary depreciation' 'P10 A $180-310m, B $95-155m, C $24-37m' {MoveDriver $cases PropertyDA @{A=180;B=95;C=24} -Multiplicative} {MoveDriver $cases PropertyDA @{A=310;B=155;C=37} -Multiplicative} 'Different mixes of shorter-life equipment, trucks and longer-lived facility projects.'),
    (TestLine 'Legacy technology amortization' 'First nine periods, one annual slot earlier or later' {MoveLegacyTiming $cases $true} {MoveLegacyTiming $cases $false} 'Revenue-dependent useful-life schedule, preserving total amortization and sunset.'),
    (TestLine 'C technology impairment' '$380-560m' {
        $cases.C.Impairment=380
        $cases.C.TechAmort=@(2,7,15,24,31,43,46,52,17,0)
    } {
        $cases.C.Impairment=560
        $cases.C.TechAmort=@(2,3,4,6,8,9,10,11,4,0)
    } 'Different usable portions of the filed $617m technology asset in a regional path.'),
    (TestLine 'Net trading working capital' 'A/B 2%-10% of revenue, C 0%-8%' {
        $cases.A.AssetRatio=.125; $cases.B.AssetRatio=.12; $cases.C.AssetRatio=.075
    } {
        $cases.A.AssetRatio=.205; $cases.B.AssetRatio=.20; $cases.C.AssetRatio=.155
    } 'Credit and prepayment burden relative to payables, excluding cash and fixed accruals.'),
    (TestLine 'Nontrade operating accruals' 'P10 payroll accrual A 100-180m, B 45-80m, C 16-30m' {MoveDriver $cases PayrollAccrual @{A=100;B=45;C=16} -Multiplicative} {MoveDriver $cases PayrollAccrual @{A=180;B=80;C=30} -Multiplicative} 'Reported aggregate liabilities and different fixed staffing bases.'),
    (TestLine 'Operating reserve' 'Opening A/B/C $75-150m; matched A/B policy and C proportional runoff' {
        $openingReserve=[decimal]75
        foreach ($case in $cases.Values) { $case.Reserve=@($case.Reserve | ForEach-Object { [decimal]$_ * .75 }) }
    } {
        $openingReserve=[decimal]150
        foreach ($case in $cases.Values) { $case.Reserve=@($case.Reserve | ForEach-Object { [decimal]$_ * 1.5 }) }
    } 'About one to two months of the late-2026 operating and fleet cash burden.'),
    (TestLine 'Opening 2027 fleet acceptance' 'P1 active T/D trucks A 180/50-360/215, B 165/35-300/130, C 115-180 T' {
        $cases.A.TTrucks[0]=180; $cases.A.DTrucks[0]=50; $cases.B.TTrucks[0]=165; $cases.B.DTrucks[0]=35; $cases.C.TTrucks[0]=115
    } {
        $cases.A.TTrucks[0]=360; $cases.A.DTrucks[0]=215; $cases.B.TTrucks[0]=300; $cases.B.DTrucks[0]=130; $cases.C.TTrucks[0]=180
    } 'Production start delays, already planned early 2027 builds and year-end 2027 management milestones, with C concentrated in Texas.'),
    (TestLine 'Opening 2027 engineering expense' 'P1 annualized A $795-925m, B $725-865m, C $300-540m' {
        $cases.A.RD[0]=795; $cases.B.RD[0]=725; $cases.C.RD[0]=300
    } {
        $cases.A.RD[0]=925; $cases.B.RD[0]=865; $cases.C.RD[0]=540
    } 'Latest-quarter Aurora cost base, slower engineering scope reduction or its acceleration in the regional transition.'),
    (TestLine 'Opening 2027 cash capex' 'P1 annualized A $130-240m, B $100-190m, C $45-105m' {
        $cases.A.Capex[0]=130; $cases.B.Capex[0]=100; $cases.C.Capex[0]=45
    } {
        $cases.A.Capex[0]=240; $cases.B.Capex[0]=190; $cases.C.Capex[0]=105
    } 'Recent quarter and FY2026 capex anchors through continued line tooling and field equipment buildout.'),
    (TestLine 'Prepaid operating balances' 'P10 A $0-24m, B $0-23m, C $0-20m' {
        MoveDriver $cases Prepayments @{A=0;B=0;C=0} -Multiplicative
    } {
        MoveDriver $cases Prepayments @{A=24;B=23;C=20} -Multiplicative
    } 'Runoff of launch payments through maintaining the modeled P1 prepaid balances.'),
    (TestLine 'Operating lease balances' 'P10 A $80-145m, B $72-120m, C $25-65m, mirrored in ROU' {
        MoveDriver $cases LeaseLiability @{A=80;B=72;C=25} -Multiplicative
    } {
        MoveDriver $cases LeaseLiability @{A=145;B=120;C=65} -Multiplicative
    } 'September filed lease base through a growing facility footprint, or the C regional consolidation. Rent is screened in operating expense.'),
    (TestLine 'Q4 cash-use bridge' '$206-285m' {$q4.CashUse=206} {$q4.CashUse=285} 'Q3 realized cash burn and a possible higher commissioning burden around the October $250m outlook.'),
    (TestLine 'December stub revenue' 'Q4 $2-4m' {$q4.Revenue=2} {$q4.Revenue=4} 'Recent $2-$3m quarters and the revised $3m implied fourth-quarter outlook.'),
    (TestLine 'December stub operating burden' 'Q4 operating loss $235-295m' {
        $q4.RD=190; $q4.SGA=40; $q4.Cost=8
    } {
        $q4.RD=225; $q4.SGA=58; $q4.Cost=15
    } 'Prior-quarter GAAP expense and production and support risk around the quarter boundary.'),
    (TestLine 'Q4 capex and opening PPE' 'Q4 $36-75m capex' {$q4.Capex=36} {$q4.Capex=75} 'Realized Q3 capex and the earlier $150m full-year capital plan with procurement timing risk.'),
    (TestLine 'Usable legacy tax attributes' '0%-100% of filed federal pools' {$legacyTaxAvailability=[decimal]0} {$legacyTaxAvailability=[decimal]1} 'Disclosed potential ownership-change limits through the face amount.'),
    (TestLine 'Usable pre-valuation 2026 losses' '0%-100% of estimated pretax book loss' {$prior2026LossAvailability=[decimal]0} {$prior2026LossAvailability=[decimal]1} 'Unknown return adjustments and usability versus use of the pretax book proxy.'),
    (TestLine 'Multistate cash rate' 'A/B 2%-6% before federal deduction' {$stateIncomeTax=[decimal]0.02} {$stateIncomeTax=[decimal]0.06} 'Apportionment across zero-income-tax and taxable jurisdictions.'),
    (TestLine 'Terminal revenue growth' 'A/B 1.5%-3.25%, C 1%-2.75%' {$cases.A.G=.015;$cases.B.G=.015;$cases.C.G=.01} {$cases.A.G=.0325;$cases.B.G=.0325;$cases.C.G=.0275} 'Mature nominal price growth and FHWA mileage trend, with slower Texas saturation.'),
    (TestLine 'A terminal incremental return' '10.5%-16.0%' {$cases.A.MoatR=.105} {$cases.A.MoatR=.16} 'Limited persistent economic rent versus hardware-plus-software industry economics.'),
    (TestLine 'D runway cash spend' '$620-868m' {$distress.RunwayCashUse=620} {$distress.RunwayCashUse=868} 'Earlier stop with cash preserved or exhaustion at the estimated opening unrestricted balance.'),
    (TestLine 'D distribution timing' 'P1-P3' {$distress.DistributionYear=1} {$distress.DistributionYear=3} 'Earlier strategic transaction or a longer wind-down.'),
    (TestLine 'D technology proceeds' '$0-100m' {$distress.IPRecovery=0} {$distress.IPRecovery=100} 'No viable transferee through a strategic buyer of part of the usable stack.'),
    (TestLine 'D equipment proceeds' '$35-100m' {$distress.PPERecovery=35} {$distress.PPERecovery=100} 'Specialized kit liquidation through sale of truck and general equipment categories.'),
    (TestLine 'D other collections' '$15-55m' {$distress.OtherAssetRecovery=15} {$distress.OtherAssetRecovery=55} 'Collectibility of the disclosed residual operating assets.'),
    (TestLine 'D restricted cash release' '$0-17m' {$distress.RestrictedRecovery=0} {$distress.RestrictedRecovery=17} 'Full application to secured obligations through full release of the filed balance.'),
    (TestLine 'D operating claims' '$75-108m' {$distress.OperatingClaims=75} {$distress.OperatingClaims=108} 'Runoff at cessation through filed nonlease operating liabilities.'),
    (TestLine 'D lease exits' '$25-80m' {$distress.LeaseExit=25} {$distress.LeaseExit=80} 'Negotiated exits through the lease liability.'),
    (TestLine 'D purchase exits' '$10-60m' {$distress.PurchaseExit=10} {$distress.PurchaseExit=60} 'Disclosed commitment schedule and supplier renegotiation after near-term commitments burn down.'),
    (TestLine 'D wind-down costs' '$25-85m' {$distress.WindDown=25} {$distress.WindDown=85} 'Embark wind-down benchmark versus Aurora larger organization and contingent expenses.')
)

# Tests recorded before opening new sources, in order of weighted valuation spread.
# N1 Fee: raise for signed recurring use prices or disclosed savings-sharing that
# supports a higher realized rate. Lower for comparable cheaper contracts or
# documented retained labor, discounts, or substitution that erode the fee ceiling.
# N2 Kit and support: raise for recurring replacement, field-service or remote
# staffing requirements beyond the case. Lower for paid supplier invoices or actual
# deployment data that show durable hardware and more vehicles per support worker.
# N3 Fleet: raise for binding customer take-or-pay volume plus demonstrated OEM
# output. Lower for canceled allocations, narrow authorized scope, weak funded
# factory throughput, or documented competing allocations at shared OEMs.
# N4 Billable fraction: raise for minimum-mile clauses or freight data with sustained
# paired loads. Lower for material uncompensated repositioning or stranded lanes in
# relevant carrier records. A change requires a link from movement to revenue.
# N5 Operated miles: raise for measured calendar-year mileage per active truck, on
# comparable lanes and including downtime, or demonstrated shifts above plan.
# Lower for measured downtime, route or weather restrictions and maintenance that
# materially cut that same denominator. Paid miles and annualizations alone differ.

# N4. Give less credit to billable repositioning and freight pairing as the fleet expands.
$reinforcement = { MoveDriver $cases DBilled @{A=0.88; B=0.86} }

$weightedCode = @'
$total = [decimal]0
foreach ($entry in $cases.GetEnumerator()) {
    $caseValue = Model $entry.Value $r $l $null
    $total += $caseValue.Price * [decimal]$entry.Value.Probability
}
$recovery = $valuationCash - [decimal]$distress.RunwayCashUse + [decimal]$distress.RestrictedRecovery +
    [decimal]$distress.OtherAssetRecovery + [decimal]$distress.PPERecovery + [decimal]$distress.IPRecovery -
    [decimal]$distress.OperatingClaims - [decimal]$distress.LeaseExit - [decimal]$distress.PurchaseExit -
    [decimal]$distress.WindDown - $fundedDebt
$total += [decimal]$distress.Probability * (Higher 0 $recovery) * (Discount $r $distress.DistributionYear) / $shares
$total
'@

if ($Mode -eq 'Baseline' -or $Mode -eq 'Reinforced') {
    $edit = { }
    $report = $loadModel + $modelText.Substring($startReport)
    if ($Mode -eq 'Reinforced') {
        $edit = $reinforcement
        $report += @'

foreach ($id in @('A','B')) {
    Write-Output "REINFORCED DETAILS $id"
    $caseResult = Model $cases[$id] $r $l $null
    Write-Output ('DaaS billable shares: ' + ($cases[$id].DBilled -join ', '))
    PrintRows $caseResult.Rows @('P','Cost','WC','BookNI','CAMT','NolEnd','CreditsEnd','CamtCreditEnd')
}
'@
    }
    & ([scriptblock]::Create($report))
    return
}

if ($Mode -eq 'Benchmarks') {
    $b = $benchmarkInputs
    $annualAtlas = $b.AtlasQ2Revenue * $b.QuarterCount
    Write-Output "Atlas annualized recognized USD per truck at 35 and 28 trucks: $($annualAtlas / $b.AtlasTrucksJune), $($annualAtlas / $b.AtlasTrucksMarch)."
    Write-Output "Werner Q3 and YTD loaded share: $([decimal]1 - $b.WernerQ3Empty), $([decimal]1 - $b.WernerYtdEmpty)."
    Write-Output "Knight Q3 and YTD paid-mile complement: $([decimal]1 - $b.KnightQ3Empty), $([decimal]1 - $b.KnightYtdEmpty)."
    Write-Output "Knight annualized nine-month operated miles: $($b.KnightYtdMiles * $b.QuarterCount / $b.QuartersReported)."
    $waiverDays = [decimal]($b.WaiverEnd - $b.WaiverStart).TotalDays + [decimal]1
    Write-Output "Aurora waiver mileage illustration using $waiverDays inclusive days and assuming all 34 trucks throughout: $($b.WaiverMiles * $b.CalendarDays / ($waiverDays * $b.WaiverTrucks))."
    Write-Output "Prior and revised A annual license revenue per truck: $($b.AFee * $b.AOperated * $b.ABilledOld), $($b.AFee * $b.AOperated * $b.ABilledNew)."
    Write-Output "Prior and revised B annual license revenue per truck: $($b.BFee * $b.BOperated * $b.BBilledOld), $($b.BFee * $b.BOperated * $b.BBilledNew)."
    return
}

$weightedOnly = [scriptblock]::Create($loadModel + $weightedCode)
$edit = { }
[decimal]$baseline = @(& $weightedOnly)[-1]
Write-Output "Baseline weighted USD/share: $($baseline.ToString('0.000000'))"
$results = foreach ($test in $tests) {
    $edit = $test.Low
    [decimal]$low = @(& $weightedOnly)[-1]
    $edit = $test.High
    [decimal]$high = @(& $weightedOnly)[-1]
    [pscustomobject]@{
        Driver = $test.Key; Range = $test.Range; Low = $low; High = $high
        Spread = [decimal][math]::Abs($high - $low); Basis = $test.Basis
    }
}
foreach ($row in ($results | Sort-Object Spread -Descending)) {
    $lowText, $highText, $spreadText = @($row.Low, $row.High, $row.Spread) | ForEach-Object { $_.ToString('0.0000') }
    Write-Output "| $($row.Driver) | $($row.Range) | $lowText | $highText | $spreadText | $($row.Basis) |"
}
