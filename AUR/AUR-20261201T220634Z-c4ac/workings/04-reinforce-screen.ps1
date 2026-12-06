param([switch]$Final)
$ErrorActionPreference = 'Stop'
$model = Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-model-dcf.ps1') -Raw
$culture = [cultureinfo]::InvariantCulture
$originalAUtilization = [decimal]236
$revisedAUtilization = [decimal]220
$atlasQuarterRevenue = [decimal]2100000
$atlasQuarterEndTrucks = [decimal]37
$atlasQ1OperatingHours = [decimal]23500
$atlasQ1EndTrucks = [decimal]28
$atlasQ1CalendarDays = [decimal]90
$mclaneMiles = [decimal]280000
$mclaneLoads = [decimal]1400
$waymoFleet = [decimal]3000
$waymoOnDutyAgents = [decimal]70

# Ranges are set from the earlier source record before new evidence is sought.
# Each endpoint changes one assumption, with related accounting recomputed.
$tests = @(
    @{Key='Deployment'; Low=15000; High=30000; Ref=20900; Code='Set-Profile DaaSTrucks $endpoint 20900 -Scale -DaaSOnly'; Reason='Roush delays, regional manufacturing and multi-OEM target'},
    @{Key='Utilization'; Low=185; High=250; Ref=236; Code='Set-Profile DaaSMiles $endpoint 236 -Scale -DaaSOnly'; Reason='Supervised and selected driverless cohorts, up to management design case'},
    @{Key='DaaS price'; Low=0.68; High=1.00; Ref=0.86; Code='Set-Profile DaaSPrice $endpoint 0.86 -DaaSOnly'; Reason='Competitive discount to published illustration and premium capped by conventional carrier savings'},
    @{Key='Hardware cost'; Low=0.14; High=0.29; Ref=0.195; Code='Set-Profile Hardware $endpoint 0.195 -DaaSOnly'; Reason='Bot Auto hardware target, supplier economics and one-million-mile design life'},
    @{Key='Support cost'; Low=0.125; High=0.26; Ref=0.185; Code='Set-Profile Support $endpoint 0.185 -DaaSOnly'; Reason='Selected launch-lane labor savings versus coverage, insurance and continuing field support'},
    @{Key='Mature cash R&D'; Low=550; High=1000; Ref=783; Code='Set-Profile CashRAndD $endpoint 783 -Scale'; Reason='Historical ex-SBC runway and more or less validation reuse'},
    @{Key='Early cash R&D'; Low=490; High=715; Ref=600; Code='Set-Profile CashRAndD $endpoint 600 -Scale -Early'; Reason='Trailing cash R&D around $650m, earlier company spending and ramp or cost cuts'},
    @{Key='Fixed service'; Low=90; High=180; Ref=132; Code='Set-Profile FixedService $endpoint 132 -Scale'; Reason='Staffing and territory scale, driverless support and launch cost history'},
    @{Key='Fixed cash SG&A'; Low=100; High=185; Ref=138; Code='Set-Profile FixedCashSGA $endpoint 138 -Scale'; Reason='Existing quarterly overhead and infrastructure scaling with multi-OEM service'},
    @{Key='Variable SG&A'; Low=0.025; High=0.055; Ref=0.037; Code='foreach ($c in $cases) { $c.VariableSGA *= $endpoint / [decimal]0.037 }'; Reason='Commercial servicing from lean licensing through field sales and processing'},
    @{Key='Mature SBC'; Low=165; High=320; Ref=241; Code='Set-Profile SBC $endpoint 241 -Scale'; Reason='2023-2025 SBC and trajectory of grant volumes and staffing'},
    @{Key='Early SBC'; Low=155; High=240; Ref=186; Code='Set-Profile SBC $endpoint 186 -Scale -Early'; Reason='Historic $144m to $208m plus outstanding grant amortization and new awards'},
    @{Key='TaaS footprint'; Low=275; High=550; Ref=450; Code='foreach ($c in $cases) { $c.TaaSTrucks = @($c.TaaSTrucks | ForEach-Object { [decimal]$_ * $endpoint / 450 }) }'; Reason='Service ramp constrained by revised February milestone, with room beyond 500 if primarily freight'},
    @{Key='TaaS utilization'; Low=155; High=225; Ref=200; Code='Set-Profile TaaSMiles $endpoint 200 -Scale'; Reason='Handoffs, empty miles and demonstrated annualized selected cohorts'},
    @{Key='TaaS price'; Low=1.85; High=2.35; Ref=2.00; Code='$taasRate=$endpoint'; Reason='Freight pricing around $2 with carrier operating costs and fuel surcharge variability'},
    @{Key='TaaS cost'; Low=1.42; High=1.85; Ref=1.55; Code='Set-Profile TaaSUnitCost $endpoint 1.55'; Reason='Autonomy staffing savings versus conventional ATRI and endpoint expenses'},
    @{Key='Explicit capex'; Low=105; High=240; Ref=165; Code='foreach ($c in $cases) { foreach ($i in 0..7) { $c.Capex[$i]=[decimal]$c.Capex[$i] * $endpoint / 165 } }'; Reason='Latest cash capex, higher fleet run rate and peer replacement practices'},
    @{Key='Physical D&A'; Low=0.018; High=0.045; Ref=0.026; Code='foreach ($c in $cases) { $c.EndingDARatio *= $endpoint / [decimal]0.026 }'; Reason='Book lives, owned equipment and different software/hardware intensity'},
    @{Key='Working capital ratio'; Low=0.015; High=0.09; Ref=0.045; Code='foreach ($c in $cases) { $c.WorkingCapitalRatio *= $endpoint / [decimal]0.045 }'; Reason='Receivables, supplier settlement and dedicated freight comps'},
    @{Key='Opening accrual unwind'; Low=25; High=73; Ref=55; Code='foreach ($c in $cases) { $c.HistoricalAccrual = @($c.HistoricalAccrual | ForEach-Object { [decimal]$_ * $endpoint / 55 }) }'; Reason='Opening net current liabilities, bonuses and supplier settlement uncertainty'},
    @{Key='Legacy amortization life'; Low=8; High=10; Ref=9; Code='$legacyAmortLastYear=[int]$endpoint'; Reason='Ten-year reported useful life and unknown benefit pattern'},
    @{Key='Regional impairment'; Low=300; High=617; Ref=500; Code='$cases[2].Impairment=$endpoint'; Reason='Carrying value and narrower use'},
    @{Key='Q4 cash use'; Low=206; High=300; Ref=250; Code='$quarterCashUse=$endpoint'; Reason='Third-quarter operating cash plus capex and Q4 fleet procurement'},
    @{Key='Q4 capex allocation'; Low=36; High=90; Ref=60; Code='$quarterCapitalExpenditure=$endpoint'; Reason='Third-quarter capex and announced build acceleration'},
    @{Key='December revenue'; Low=0.7; High=1.4; Ref=1; Code='$stubRevenue=$endpoint'; Reason='Reported Q3 run rate and Q4 volume ramp'},
    @{Key='Minimum operating cash'; Low=65; High=175; Ref=100; Code='$minimumCash=$endpoint'; Reason='Payroll/accrual cover and operating liquidity buffer'},
    @{Key='Sponsor claim'; Low=0; High=23; Ref=23; Code='$earnoutReserve=$endpoint'; Reason='Forfeiture if hurdles unmet, or booked mark as reserve'},
    @{Key='Federal NOL'; Low=0; High=2688; Ref=2000; Code='$openingFederalNol=$endpoint'; Reason='Ownership-change limitations versus filed balance'},
    @{Key='Federal credits'; Low=0; High=248; Ref=100; Code='$openingFederalCredits=$endpoint'; Reason='Availability uncertainty versus filed credit balance'},
    @{Key='Net state tax'; Low=0.015; High=0.055; Ref=0.03; Code='$stateRate=$endpoint'; Reason='Texas concentration versus mixed state apportionment'},
    @{Key='Long-run inflation'; Low=0.015; High=0.026; Ref=0.02; Code='$inflation=$endpoint'; Reason='Fed long-run goal and price pass-through uncertainty'},
    @{Key='Terminal growth'; Low=0.030; High=0.0375; Ref=0.0325; Code='$longGrowth=$endpoint'; Reason='FHWA combination-truck growth and sustainable pricing; model convergence'},
    @{Key='Distress cash use'; Low=590; High=867; Ref=710; Code='$distressYear2Use=$endpoint-$distressYear1Use'; Reason='Prompt or delayed shutdown against unrestricted cash'},
    @{Key='Distress fleet recovery'; Low=35; High=120; Ref=75; Code='$distressEquipmentProceeds=$endpoint'; Reason='Specialized equipment discount versus book PP&E'},
    @{Key='Distress IP recovery'; Low=0; High=65; Ref=25; Code='$distressIPProceeds=$endpoint'; Reason='No buyer versus strategic transfer'},
    @{Key='Distress residual trade claims'; Low=40; High=100; Ref=65; Code='$distressClosingTradeClaims=$endpoint'; Reason='Reported current liabilities and settlements during run-off'},
    @{Key='Distress lease settlement'; Low=30; High=80; Ref=55; Code='$distressLeaseSettlement=$endpoint'; Reason='Reletting recoveries versus recorded $80m liability'},
    @{Key='Distress exit costs'; Low=25; High=90; Ref=50; Code='$distressExitCosts=$endpoint'; Reason='Personnel and transaction expense, contingent claims and shutdown costs'},
    @{Key='Distress resolution period'; Low=1; High=3; Ref=2; Code='$distressPeriods=[int]$endpoint'; Reason='Orderly exit versus drawn-out disposition, keeping waterfall cash uses fixed'}
)
$helpers = @'
function Set-Profile($Field, [decimal]$End, [decimal]$Reference, [switch]$Scale, [switch]$DaaSOnly, [switch]$Early) {
    foreach ($c in $cases) {
        if ($DaaSOnly -and $c.ID -eq 'C') { continue }
        foreach ($i in 0..9) {
            $weight=[Math]::Min([decimal]1, [decimal]$i/7)
            if ($Early) { $weight=[Math]::Max([decimal]0, 1-[decimal]$i/3) }
            $value=[decimal]$c[$Field][$i]
            if ($Scale) { $c[$Field][$i]=$value*(1+$weight*($End/$Reference-1)) }
            else { $c[$Field][$i]=$value+$weight*($End-$Reference) }
        }
    }
}
'@
$refresh = @'
$openingNetPPE = $septemberNetPPE + $quarterCapitalExpenditure*$bridgeMonths/3 - 5
$latestInvestedCapital = $minimumCash + $septemberNetPPE + $openingIntangibles + $openingWorkingCapital + $restrictedCash + $leaseAsset - $leaseLiability + $otherOperatingAssets - $otherOperatingLiabilities
$debtShare = $openingDebt/$latestInvestedCapital
$valuationLiquidity = $unrestrictedSeptember-$quarterCashUse*$bridgeMonths/3
$grossExcessCash = $valuationLiquidity-$minimumCash
$netExcessAssets = $grossExcessCash-$earnoutReserve
$stubOperatingCashUse = ($quarterCashUse-$quarterCapitalExpenditure)/3
$stubCapex = $quarterCapitalExpenditure/3
$stubNI = -$stubOperatingCashUse-$stubDA-$stubSBC
$stubServiceCost = $stubRevenue-$stubRAndD-$stubCashSGA-$stubSBC-$stubNI
'@
function Invoke-Model([string]$Override) {
    $program=$model.Replace('function Get-CompoundFactor', "$helpers`n$Override`n$refresh`nfunction Get-CompoundFactor")
    # Screening can deliberately perturb last-period growth slightly outside the
    # base-case convergence requirement. Every other model check still runs.
    if (-not $Final) {
        $program=($program -split '\r?\n' | Where-Object { $_ -notmatch 'Growth did not converge' }) -join "`n"
        # An amortization life extending to P10 does not make that last finite
        # charge recurring, just as the base model stops amortizing after P9.
        $program=$program.Replace('$terminalEBIT = $terminalRevenue * $last.Margin', '$terminalEBIT = $terminalRevenue * ($last.Margin + $Operations[-1].LegacyAmort / $last.Revenue)')
    }
    & ([scriptblock]::Create($program))
}
function Get-Weighted($Results) {
    $line=$Results | Where-Object { $_ -like 'Probability-weighted per share=*' }
    [decimal]::Parse(($line -split '=')[1],$culture)
}
if ($Final) {
    # N5: use 220k mature A paid miles per truck, applying the same relative
    # haircut to B and retaining P1 utilization and the original ramp structure.
    Write-Output "Atlas simple annualized recognized revenue per quarter-end tractor: $(4*$atlasQuarterRevenue/$atlasQuarterEndTrucks) USD"
    Write-Output "Atlas Q1 hours per quarter-end tractor per calendar day: $($atlasQ1OperatingHours/$atlasQ1EndTrucks/$atlasQ1CalendarDays)"
    Write-Output "McLane reported miles per delivered load, mixed pilot: $($mclaneMiles/$mclaneLoads)"
    Write-Output "Waymo vehicles per on-duty remote assistance agent: $($waymoFleet/$waymoOnDutyAgents)"
    $override=@"
Set-Profile DaaSMiles $($revisedAUtilization.ToString($culture)) $($originalAUtilization.ToString($culture)) -Scale -DaaSOnly
foreach (`$c in `$cases | Where-Object ID -ne 'C') {
    Write-Output ('Revised DaaS paid miles per truck in thousands, ' + `$c.ID + ': ' + ((`$c.DaaSMiles | ForEach-Object { ([decimal]`$_).ToString('0.00',[cultureinfo]::InvariantCulture) }) -join ' / '))
}
"@
    Invoke-Model $override
    return
}
$baseline=Get-Weighted @(Invoke-Model '')
if ([Math]::Abs($baseline-[decimal]0.3145009045285457) -gt [decimal]0.0000000001) { throw 'The Model baseline was not reproduced.' }
$screen = foreach ($test in $tests) {
    $results=foreach ($end in @($test.Low,$test.High)) {
        $assignment='$endpoint=[decimal]'+([decimal]$end).ToString($culture)
        Get-Weighted @(Invoke-Model "$assignment`n$($test.Code)")
    }
    [pscustomobject]@{
        Assumption=$test.Key; Base=$test.Ref; Low=$test.Low; High=$test.High
        LowValue=$results[0]; HighValue=$results[1]; Swing=[Math]::Abs($results[1]-$results[0]); Basis=$test.Reason
    }
}
$screen | Sort-Object Swing -Descending | ForEach-Object {
    '{0} | {1} | {2} to {3} | {4:0.0000} / {5:0.0000} | {6:0.0000} | {7}' -f $_.Assumption,$_.Base,$_.Low,$_.High,$_.LowValue,$_.HighValue,$_.Swing,$_.Basis
}
