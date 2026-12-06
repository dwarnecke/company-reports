param(
    [ValidateSet('Screen','Revised','EvidenceSteps','SourceChecks')][string]$Run = 'Screen'
)

# USD in billions, except per share and million dollars per MW-year.
# The model-stage calculation is loaded from disk. This script overrides only inputs.
# The levels below are the pre-search ranges. A, B, C values are in that order.
$screen = @(
    @{ID='ServiceYield'; Label='B P10 attached revenue / MW'; Low=@(2); High=@(7.5); Base=@(5); Basis='Booked managed inference versus a broad paid platform at scale'}
    @{ID='ComputeYield'; Label='P10 compute revenue / MW'; Low=@(8.5,10,6.5); High=@(14,16.5,9.5); Base=@(11,13,8); Basis='Generational price cuts versus scarcity pricing and renewals'}
    @{ID='Capacity'; Label='P10 average billable GW'; Low=@(8,9,1.2); High=@(10,12.5,1.8); Base=@(9,11,1.5); Basis='Weigh share and backlog versus power, shell and retention constraints'}
    @{ID='Direct'; Label='P10 compute direct cost ratio'; Low=@(.42,.39,.49); High=@(.515,.50,.58); Base=@(.465,.44,.53); Basis='Occupancy and procurement versus lease, support and power penalties'}
    @{ID='DA'; Label='P10 D&A / revenue'; Low=@(.25,.20,.23); High=@(.35,.34,.35); Base=@(.30,.255,.28); Basis='Current 53% trailing versus six-year accounting life, scale and customer-owned mix'}
    @{ID='Capex'; Label='P9 gross capex'; Low=@(29,43,2.9); High=@(47,76,4.6); Base=@(35,61,3.5); Basis='Spend versus D&A replacement requirement, upfront build and build transfer'}
    @{ID='Interest'; Label='P10 average debt coupon'; Low=@(.062,.051,.067); High=@(.102,.095,.115); Base=@(.078,.072,.085); Basis='Filed secured coupons and recent parent borrowing or stressed refinancing'}
    @{ID='Deposits'; Label='P10 customer funding'; Low=@(15,32,1.8); High=@(38,72,5.4); Base=@(26.8,54,3.8); Basis='Filed funding and CFO forward cash versus lower renewal deposits or broader customer financing'}
    @{ID='WC'; Label='P10 ex-deposit WC / revenue before cash'; Low=@(.01,.01,.02); High=@(.10,.10,.11); Base=@(.06,.055,.06); Basis='Negative filed vendor float versus AR as billings mature'}
    @{ID='RnD'; Label='P10 R&D ratio'; Low=@(.026,.04,.017); High=@(.05,.073,.036); Base=@(.034,.055,.023); Basis='Infrastructure standardization versus lasting engineering and competitive product spend'}
    @{ID='Selling'; Label='P10 selling ratio'; Low=@(.012,.019,.013); High=@(.036,.05,.039); Base=@(.022,.032,.02); Basis='Concentrated contracts versus enterprise coverage and renewals'}
    @{ID='Admin'; Label='P10 G&A ratio'; Low=@(.029,.028,.04); High=@(.057,.053,.077); Base=@(.039,.037,.055); Basis='Overhead dilution versus global compliance, staffing and runoff'}
    @{ID='ServiceDirect'; Label='B service direct cost ratio'; Low=@(.18); High=@(.45); Base=@(.27); Basis='Lightweight orchestration versus provisioned inference support and third-party inputs'}
    @{ID='Other'; Label='Other reinvestment, multiple of base'; Low=@(.4); High=@(2); Base=@(1); Basis='Current JV cash spend with possible owned-site footprint and wider ancillaries'}
    @{ID='Growth'; Label='Nominal terminal growth'; Low=@(.02); High=@(.04); Base=@(.03); Basis='Fed 2% target with zero real growth to roughly Fed 2% longer-run real growth'}
    @{ID='Return'; Label='B terminal return'; Low=@(.105); High=@(.18); Base=@(.15); Basis='Modest durable spread through AWS after-tax return proxy plus a mix allowance'}
    @{ID='Advance'; Label='Equipment advance'; Low=@(.75); High=@(.90); Base=@(.82); Basis='Filed revolver eligibility and rate range'}
    @{ID='Eligible'; Label='P10 eligible fraction'; Low=@(.61,.56,.38); High=@(.88,.87,.63); Base=@(.76,.74,.50); Basis='Ongoing equipment refinancing versus more fit-out and software or older assets'}
    @{ID='Amort'; Label='Annual scheduled principal fraction'; Low=@(.085); High=@(.19); Base=@(.12); Basis='Refinanced bullet versus 2027 scheduled burden and equipment repayment'}
    @{ID='Coverage'; Label='C retained fleet DSCR'; Low=@(1.25); High=@(1.65); Base=@(1.35); Basis='DDTL 5.5 covenant and post-runoff lender step-up'}
    @{ID='Runoff'; Label='C P6 legacy refinance allowance'; Low=@(20); High=@(37); Base=@(30); Basis='Maturing debt against residual contracted business and shrinking collateral'}
    @{ID='Disposals'; Label='C P3-P9 gross disposals at book'; Low=@(36); High=@(50); Base=@(45); Basis='Potential retained legacy deployment versus sale of most excess assets'}
    @{ID='SalePrice'; Label='C proceeds / disposed book'; Low=@(.45); High=@(.90); Base=@(.70); Basis='Distressed mining collateral versus functioning occupied AI sites'}
    @{ID='BridgeCapex'; Label='FY26 capex guidance input'; Low=@(37); High=@(39); Base=@(38); Basis='Management capex guidance band'}
    @{ID='BridgeSales'; Label='FY26 sales guidance input'; Low=@(13); High=@(13.3); Base=@(13.15); Basis='Management sales guidance band'}
    @{ID='BridgeExit'; Label='December ARR input'; Low=@(20); High=@(21); Base=@(20.5); Basis='Management exit guidance band'}
    @{ID='BridgeInterest'; Label='Q4 2026 interest'; Low=@(1.05); High=@(1.15); Base=@(1.1); Basis='Stage 03 company guidance for Q4 interest'}
    @{ID='BridgeDeposits'; Label='October-November incremental deposits'; Low=@(0); High=@(2); Base=@(.7); Basis='Quarter-end cash visibility and prospective customer funding'}
    @{ID='BridgeDebt'; Label='October-November net draws'; Low=@(-.75); High=@(3); Base=@(1); Basis='2026 maturities and undrawn capacity, excluding unclosed lending'}
    @{ID='BridgeEbit'; Label='October-November EBIT'; Low=@(.10); High=@(.43); Base=@(.25); Basis='Q3 actual pace through Q4 midpoint on earlier guidance'}
    @{ID='BridgeDA'; Label='October-November D&A'; Low=@(1.18); High=@(1.72); Base=@(1.4); Basis='Q3 D&A and accelerated commissioning'}
    @{ID='NearCapex'; Label='2027 annual gross capex'; Low=@(33,34,28); High=@(42,43,39); Base=@(38,39,34); Basis='Management in-line conditional guidance, delivery and spending mix'}
    @{ID='NearGW'; Label='2027 Jan-Nov billable GW'; Low=@(1.8,1.8,1.7); High=@(2.3,2.3,2.1); Base=@(2,2,1.92); Basis='1.7 GW active with backlog supporting further delivery'}
    @{ID='NearYield'; Label='2027 Jan-Nov compute / MW'; Low=@(12,12,11.5); High=@(16,16,15); Base=@(13.45,13.45,13.2); Basis='Recent recognized revenue against MW; new project premium can lift it'}
    @{ID='NearService'; Label='2027 Jan-Nov attached fees'; Low=@(.18); High=@(.55); Base=@(.35); Basis='Booked inference ARR and paid component uncertain'}
    @{ID='LiquidityFloor'; Label='Opening operating cash and scale ratio'; Low=@(.75,.015); High=@(2.25,.04); Base=@(1.25,.025); Basis='September gross cash and weekly funding exposure'}
    @{ID='StateTax'; Label='Incremental state/foreign tax'; Low=@(.025); High=@(.07); Base=@(.04); Basis='State NOL tax value, mix of states and international earnings'}
    @{ID='LegacyNol'; Label='Annual limit on legacy US NOL'; Low=@(0); High=@(1.6); Base=@(.8); Basis='Ownership-change limitation versus faster use under federal offset rules'}
    @{ID='CurrentTax'; Label='Explicit cash tax floor / sales'; Low=@(0); High=@(.002); Base=@(.001); Basis='Filed current tax during loss periods and variable mix'}
    @{ID='StateNol'; Label='State NOL annual capacity'; Low=@(0); High=@(.30); Base=@(.15); Basis='Possible utilization restrictions and taxable state income mix'}
    @{ID='StrategicMark'; Label='Strategic asset proceeds / book'; Low=@(0); High=@(1.25); Base=@(1); Basis='Private investments may have no realizable equity proceeds or realize above cost'}
    @{ID='ShareCount'; Label='Diluted Class A equivalents, billions'; Low=@(.613125724); High=@(.614125724); Base=@(.614125724); Basis='Model dilution before convertibles with possible overlap of up to 1m RSAs'}
    @{ID='PpeRecovery'; Label='D PP&E recovery fraction'; Low=@(.35); High=@(.85); Base=@(.55); Basis='Forced bulk GPU sale versus sites with an assigned contract'}
    @{ID='ArRecovery'; Label='D AR recovery fraction'; Low=@(.65); High=@(.99); Base=@(.85); Basis='Offsets versus contracted creditworthy payors'}
    @{ID='OtherRecovery'; Label='D other and strategic recovery'; Low=@(.20,.20); High=@(.70,.85); Base=@(.45,.50); Basis='Transfer restrictions versus realizable long-term assets and equity stakes'}
    @{ID='DepositClaims'; Label='D cash claims on customer liabilities'; Low=@(.10); High=@(.55); Base=@(.25); Basis='Assumed service continuation versus replacement and refund claims'}
    @{ID='LeaseClaims'; Label='D allowed lease claims'; Low=@(2); High=@(8); Base=@(4); Basis='Site assignments and statutory cap versus large uncommenced exposure'}
    @{ID='ExitCosts'; Label='D administration and sale costs'; Low=@(.75); High=@(2.5); Base=@(1.5); Basis='Asset transfer versus longer proceeding across projects'}
    @{ID='ProbabilityB'; Label='B probability, residual assigned to A'; Low=@(.15); High=@(.25); Base=@(.20); Basis='Weigh attachment indicators versus cross-cloud portability, one adjacent step'}
    @{ID='ProbabilityC'; Label='C probability, residual assigned to A'; Low=@(.10); High=@(.20); Base=@(.15); Basis='Weigh captive capacity investment versus concurrent merchant orders, one adjacent step'}
    @{ID='ProbabilityD'; Label='D probability, residual assigned to A'; Low=@(.10); High=@(.20); Base=@(.15); Basis='Weigh available secured draws versus near-term financing gap, one adjacent step'}
)

# Search tests were recorded before the screen was run and before any new sources were queried.
$researchTests = [ordered]@{
    ServiceYield = 'Raise for publicly priced incremental processing or production control, net revenue retention through compute moves, or paying cross-cloud deployment at scale. Lower for bundled compute, no fees, pass-through included in ARR, or durable portability.'
    ComputeYield = 'Raise for multi-year new-generation prices and binding renewal prices per installed MW, at utilization that can repeat. Lower for comparable public reservation offers, cheaper dedicated alternatives, or generational relative price erosion.'
    Capacity = 'Raise for completed power deliveries, repeatable energization and funded third-party operated volume. Lower for studied delays, interconnection queues, lower billability or conflicting commitments.'
    Direct = 'Raise for binding higher lease, utility or support costs per deliverable MW. Lower for cheaper contracted power, rising occupancy, site conversion or operating efficiency with preserved delivery.'
    DA = 'Raise for cohort cost, retirements or obsolescence suggesting higher economic replacement burdens. Lower for documented profitable re-use, longer enforceable workloads, or validated asset-light delivery.'
    Capex = 'Raise for installed dollar per MW, ownership commitments and demonstrated refresh costs. Lower for repeatable customer-supplied assets or less expensive fit-out and refurbishments.'
    Interest = 'Raise for recent similar-tenor borrower financing above the modeled coupon or covenants that force more expensive parent financing. Lower for repeatable long-tenor contracted-project financings with a full cost below the model.'
    Growth = 'Raise for long-run real output and sustainable market-level compute demand after price erosion. Lower for convergence to sub-GDP mature demand or secular efficiency and lower inflation.'
    ServiceDirect = 'Raise for managed inference billing that includes third-party compute and labor. Lower for a separately priced software layer with low obligations per transaction.'
    Deposits = 'Raise for actual prepayment or publicly binding renewal deposits. Lower for short subscriptions, reimbursement obligations and smaller advances on steady-state renewals.'
    ProbabilityB = 'Raise for verifiable paid retention based on production workflows or successful migrations onto the platform from rival providers. Lower for persistent low-fee bundling, customer portability, or interchangeable rivals.'
}

$revisions = [ordered]@{ServiceYieldOnPlannedFleet = @([decimal]3.5)}

# Primary-source unit checks. Contracts and pricing are USD as published.
$unitInputs = [ordered]@{
    PolarisBaseRentBn = [decimal]10.71; PolarisYears = [decimal]15; PolarisCriticalMW = [decimal]400
    HeliosPhaseIRentM = [decimal]315; HeliosPhaseIGrossMW = [decimal]200
    HeliosPhaseIIRentM = [decimal]675; HeliosPhaseIIGrossMW = [decimal]400
    HeliosPhaseICriticalMW = [decimal]133; HeliosPhaseIICriticalMW = [decimal]260
    IrenNvidiaValueBn = [decimal]3.4; IrenNvidiaYears = [decimal]5; IrenNvidiaMW = [decimal]60
    Hours = [decimal]8760; TexasIndustrialCents = [decimal]6.99; NDIndustrialCents = [decimal]8.35
    B200OnDemandPerNode = [decimal]115.04; B200SpotPerNode = [decimal]40.08
    GB200OnDemandPerNode = [decimal]55.08; H100OnDemandPerNode = [decimal]64.56
    B200GPUsPerNode = [decimal]8; GB200GPUsPerNode = [decimal]4
    H100GPUsPerNode = [decimal]8
    BBaseComputeP10Bn = [decimal]143; BBillableP10GW = [decimal]11
    GrossSiteLoadFactor = [decimal]0.80; GlobalP10GW = [decimal]130
    BBaseServiceP10Bn = [decimal]55
}

$inject = @'
if ($null -ne $changes) {
    foreach ($entry in $changes.GetEnumerator()) {
        $level = [decimal[]]$entry.Value
        $path = $null
        switch ($entry.Key) {
            { $_ -in @('ServiceYield','ServiceYieldOnPlannedFleet') } {
                $b = $cases[1]
                for ($j = 1; $j -lt 10; $j++) {
                    $oldYield = $b.ServiceYield[$j]
                    $b.ServiceYield[$j] *= $level[0] / [decimal]5
                    if ($entry.Key -eq 'ServiceYieldOnPlannedFleet') {
                        # Paid attachment changes sales, whereas existing compute assets still depreciate.
                        $b.DA[$j] *= ($b.ComputeYield[$j] + $oldYield) /
                            ($b.ComputeYield[$j] + $b.ServiceYield[$j])
                    }
                }
            }
            'ComputeYield' { $path = 'ComputeYield' }
            'Capacity' { $path = 'GW' }
            'Direct' { $path = 'Direct' }
            'DA' { $path = 'DA' }
            'Interest' { $path = 'Interest' }
            'Deposits' { $path = 'Deposits' }
            'WC' { $path = 'NondepositWC' }
            'RnD' { $path = 'RnD' }
            'Selling' { $path = 'Selling' }
            'Admin' { $path = 'Admin' }
            'Eligible' { $path = 'Eligible' }
            'Capex' {
                for ($c = 0; $c -lt 3; $c++) {
                    $series = $cases[$c].GrossCapex
                    $delta = $level[$c] - $series[8]
                    for ($j = 1; $j -le 8; $j++) { $series[$j] += $delta * [decimal]$j / [decimal]8 }
                }
            }
            'ServiceDirect' { $cases[1].ServiceDirect = $level[0] }
            'Other' {
                foreach ($item in $cases) {
                    for ($j = 0; $j -lt 10; $j++) { $item.Other[$j] *= $level[0] }
                }
            }
            'Growth' { $terminalGrowth = $level[0] }
            'Return' { $cases[1].TerminalReturn = $level[0] }
            'Advance' { $assetAdvancePct = $level[0] }
            'Amort' { $scheduledAmortPct = $level[0] }
            'Coverage' { $retainedFleetDSCR = $level[0] }
            'Runoff' {
                $series = $cases[2].LegacyDebtRunoff
                for ($j = 5; $j -lt 10; $j++) { $series[$j] *= $level[0] / [decimal]30 }
            }
            'Disposals' {
                $series = $cases[2].Disposals
                for ($j = 2; $j -le 8; $j++) { $series[$j] *= $level[0] / [decimal]45 }
            }
            'SalePrice' { $cases[2].ProceedsToBook = $level[0] }
            'BridgeCapex' { $stub.FYCapexMidpoint = $level[0] }
            'BridgeSales' { $stub.FYRevenueMidpoint = $level[0] }
            'BridgeExit' { $stub.ExitAnnualizedRevenue = $level[0] }
            'BridgeInterest' { $stub.Q4InterestMidpoint = $level[0] }
            'BridgeDeposits' { $stub.OctNovDepositIncrease = $level[0] }
            'BridgeDebt' { $stub.OctNovNewDraws = $stub.OctNovDebtRepayments + $level[0] }
            'BridgeEbit' { $stub.OctNovEBIT = $level[0] }
            'BridgeDA' { $stub.OctNovDA = $level[0] }
            'NearCapex' { for ($c = 0; $c -lt 3; $c++) { $cases[$c].Annual2027Capex = $level[$c] } }
            'NearGW' { for ($c = 0; $c -lt 3; $c++) { $cases[$c].JanNovGW = $level[$c] } }
            'NearYield' { for ($c = 0; $c -lt 3; $c++) { $cases[$c].JanNovComputeYield = $level[$c] } }
            'NearService' { $cases[1].JanNovServiceRevenue = $level[0] }
            'LiquidityFloor' { $minimumCash = $level[0]; $cashPct = $level[1] }
            'StateTax' { $stateForeignTax = $level[0] }
            'LegacyNol' { $legacyAnnualLimit = $level[0] }
            'CurrentTax' { $minTaxPct = $level[0] }
            'StateNol' { $stateAnnualLimit = $level[0] }
            'StrategicMark' {
                # This is a fair-value mark on the excluded asset, not a restatement of book IC.
                $strategicMark = $level[0]
            }
            'ShareCount' { $dilutedShares = $level[0] }
            'PpeRecovery' { $distress.PpeRecovery = $level[0] }
            'ArRecovery' { $distress.ReceivablesRecovery = $level[0] }
            'OtherRecovery' { $distress.OtherOperatingRecovery = $level[0]; $distress.StrategicRecovery = $level[1] }
            'DepositClaims' { $distress.DepositClaimsPct = $level[0] }
            'LeaseClaims' { $distress.LeaseClaims = $level[0] }
            'ExitCosts' { $distress.ExitCosts = $level[0] }
            'ProbabilityB' { $cases[0].Probability += $cases[1].Probability - $level[0]; $cases[1].Probability = $level[0] }
            'ProbabilityC' { $cases[0].Probability += $cases[2].Probability - $level[0]; $cases[2].Probability = $level[0] }
            'ProbabilityD' { $cases[0].Probability += $distress.Probability - $level[0]; $distress.Probability = $level[0] }
            default { throw "Unrecognized input: $($entry.Key)" }
        }
        if ($null -ne $path) {
            for ($c = 0; $c -lt 3; $c++) {
                $series = $cases[$c][$path]
                $delta = $level[$c] - $series[9]
                for ($j = 1; $j -lt 10; $j++) { $series[$j] += $delta * [decimal]$j / [decimal]9 }
            }
        }
    }
}
'@

$capture = @'
[pscustomobject]@{
    Weighted = $weighted; Rate = $r; L = $L; Excess = $excess; A = $caseResults['A']
    B = $caseResults['B']; C = $caseResults['C']; D = $distressShare
    RawD = $distressRaw / $dilutedShares; Sensitivities = $sensitivities
}
'@

$ErrorActionPreference = 'Stop'
$modelPath = Join-Path $PSScriptRoot '03-model-dcf.ps1'
$model = Get-Content -LiteralPath $modelPath -Raw
$anchor = '$r = $treasuryYield + $equityRiskPremium'
$loopAnchor = '$pSum = $distress.Probability'
$baseAnchor = '    $base = Get-CaseValuation $case $r ''Base'''
foreach ($marker in @($anchor, $loopAnchor, $baseAnchor)) {
    if ([regex]::Matches($model, [regex]::Escape($marker)).Count -ne 1) {
        throw "The original model input or result hook changed: $marker"
    }
}
$model = $model.Replace($anchor, "$inject`n$anchor")
$excessAnchor = '$open = [ordered]@{'
if ([regex]::Matches($model, [regex]::Escape($excessAnchor)).Count -ne 1) {
    throw 'The original model excess asset hook changed.'
}
$model = $model.Replace($excessAnchor,
    ('if ($null -ne $strategicMark) { $excess += ($strategicMark - 1) * $sep.StrategicInvestments }' +
        "`n" + $excessAnchor))
$model = $model.Replace($loopAnchor, ('$caseResults = @{}' + "`n" + $loopAnchor))
$model = $model.Replace($baseAnchor, ($baseAnchor + "`n" + '    $caseResults[$case.ID] = $base'))
$runner = [scriptblock]::Create("param(`$changes)`n$model`n$capture")

function Invoke-Valuation {
    param([System.Collections.IDictionary]$Changes, [switch]$Schedules)
    $output = & $runner $Changes
    if ($Schedules) { $output | Select-Object -SkipLast 1 | Write-Output }
    $output[-1]
}

$reference = Invoke-Valuation @{}
if ([math]::Abs($reference.Weighted - [decimal]52.6952874573) -gt [decimal]0.000000001) {
    throw ('Stage 03 base did not reproduce. Result: {0:G29}' -f $reference.Weighted)
}

if ($Run -eq 'Screen') {
    $reference | Select-Object Weighted,Rate,L,Excess | Format-List
    'Distinct assumption families: {0}' -f $screen.Count
    $results = foreach ($test in $screen) {
        $low = (Invoke-Valuation @{$test.ID = $test.Low}).Weighted
        $high = (Invoke-Valuation @{$test.ID = $test.High}).Weighted
        [pscustomobject]@{
            ID=$test.ID; Assumption=$test.Label; Base=($test.Base -join '/')
            Low=($test.Low -join '/'); High=($test.High -join '/')
            ValueAtLow=[math]::Round($low, 4); ValueAtHigh=[math]::Round($high, 4)
            Span=[math]::Round([math]::Abs($high-$low), 4); Basis=$test.Basis
        }
    }
    $results | Sort-Object Span -Descending | ForEach-Object {
        '{0} | {1} | {2} | {3} | {4:F2} | {5:F2} | {6:F2} | {7}' -f
            $_.ID,$_.Base,$_.Low,$_.High,$_.ValueAtLow,$_.ValueAtHigh,$_.Span,$_.Basis
    }
    $researchTests.GetEnumerator() | ForEach-Object { '{0}: {1}' -f $_.Key,$_.Value }
}
elseif ($Run -eq 'SourceChecks') {
    $u = $unitInputs
    $revised = Invoke-Valuation $revisions
    for ($p = 0; $p -lt 10; $p++) {
        if ([math]::Abs($revised.B.Rows[$p].DA - $reference.B.Rows[$p].DA) -gt [decimal]0.000000001) {
            throw 'Unchanged compute fleet did not preserve D&A.'
        }
    }
    foreach ($name in @('A','C')) {
        if ($reference.$name.RawPerShare -ne $revised.$name.RawPerShare) {
            throw "Unrelated case $name changed."
        }
    }
    if ($reference.RawD -ne $revised.RawD) { throw 'Unrelated distress case changed.' }
    $bServices = $u.BBillableP10GW * [decimal]$revisions.ServiceYieldOnPlannedFleet[0]
    [pscustomobject][ordered]@{
        BServiceShareOfCombined = $bServices / ($u.BBaseComputeP10Bn + $bServices)
        BBaseServiceShareOfCombined = $u.BBaseServiceP10Bn / ($u.BBaseComputeP10Bn + $u.BBaseServiceP10Bn)
        BServiceToCompute = $bServices / $u.BBaseComputeP10Bn
        BRequiredShareOfPeriod10Capacity = $u.BBillableP10GW / $u.GlobalP10GW
        BTerminalPVShareOfValue = $revised.B.PVTerminal / $revised.B.RawEquity
        BRawChange = $revised.B.RawEquity - $reference.B.RawEquity
        BValuePerShareChange = $revised.B.PerShare - $reference.B.PerShare
        WeightedChange = $revised.Weighted - $reference.Weighted
        PolarisRentMPerCriticalMW = $u.PolarisBaseRentBn * 1000 / $u.PolarisYears / $u.PolarisCriticalMW
        HeliosPhaseIRentMPerGrossMW = $u.HeliosPhaseIRentM / $u.HeliosPhaseIGrossMW
        HeliosPhaseIIRentMPerGrossMW = $u.HeliosPhaseIIRentM / $u.HeliosPhaseIIGrossMW
        HeliosPhaseIRentMPerCriticalMW = $u.HeliosPhaseIRentM / $u.HeliosPhaseICriticalMW
        HeliosPhaseIIRentMPerCriticalMW = $u.HeliosPhaseIIRentM / $u.HeliosPhaseIICriticalMW
        IrenNvidiaMPerQuotedMW = $u.IrenNvidiaValueBn * 1000 / $u.IrenNvidiaYears / $u.IrenNvidiaMW
        TexasPowerMPerGrossMW = $u.Hours * $u.GrossSiteLoadFactor * $u.TexasIndustrialCents / 100000
        NDPowerMPerGrossMW = $u.Hours * $u.GrossSiteLoadFactor * $u.NDIndustrialCents / 100000
        B200OnDemandPerGPU = $u.B200OnDemandPerNode / $u.B200GPUsPerNode
        B200SpotPerGPU = $u.B200SpotPerNode / $u.B200GPUsPerNode
        GB200OnDemandPerGPU = $u.GB200OnDemandPerNode / $u.GB200GPUsPerNode
        H100OnDemandPerGPU = $u.H100OnDemandPerNode / $u.H100GPUsPerNode
        BaseDirectCostsMPerMW = @(
            [decimal]11 * [decimal]0.465
            [decimal]13 * [decimal]0.44
            [decimal]8 * [decimal]0.53
        ) -join '/'
        PlannedFleetServiceLow = (Invoke-Valuation @{ServiceYieldOnPlannedFleet=@(2)}).Weighted
        PlannedFleetServiceHigh = (Invoke-Valuation @{ServiceYieldOnPlannedFleet=@(7.5)}).Weighted
    } | Format-List
}
elseif ($Run -eq 'EvidenceSteps') {
    $steps = [ordered]@{}
    $previous = $reference
    foreach ($change in $revisions.GetEnumerator()) {
        $steps[$change.Key] = $change.Value
        $current = Invoke-Valuation $steps
        '{0} | A {1:F6} -> {2:F6} | B {3:F6} -> {4:F6} | C {5:F6} -> {6:F6} | D {7:F6} -> {8:F6} | weighted {9:F6} -> {10:F6}' -f
            $change.Key,$previous.A.PerShare,$current.A.PerShare,$previous.B.PerShare,$current.B.PerShare,
            $previous.C.PerShare,$current.C.PerShare,$previous.D,$current.D,$previous.Weighted,$current.Weighted
        $previous = $current
    }
}
else {
    $output = Invoke-Valuation $revisions -Schedules
    $output | Select-Object -SkipLast 1 | Write-Output
}
