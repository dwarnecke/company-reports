$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

function Amount($Value) { '{0:0.0}' -f [decimal]$Value }
function Percent($Value) { '{0:0.0}%' -f (100*[decimal]$Value) }
function Pack($Row, [string[]]$Fields) {
    ($Fields | ForEach-Object { Amount $Row.$_ }) -join '/'
}

$md = [Collections.Generic.List[string]]::new()
$values = Import-Csv (Join-Path $PSScriptRoot '02-model-values.csv')
$weighted = [decimal]0
$rate = $treasuryYield + $equityRiskPremium
$awsAverageEquipment = ([decimal]110.683 + [decimal]190.055)/2
$awsReturn = [decimal]45.606*(1-$netMatureTax)/$awsAverageEquipment
$coreCapital2024 = [decimal]7.926+[decimal]0.092+[decimal]1.722-[decimal]0.414-[decimal]1.361
$coreCapital2025 = [decimal]21.373+[decimal]0.254+[decimal]3.335-[decimal]3.161
$core2025Roic = [decimal]-0.046*(1-$netMatureTax)/(($coreCapital2024+$coreCapital2025)/2)
'AWS after-tax EBIT / mean net PP&E = {0:P4}; CoreWeave FY25 NOPAT / mean net financial capital = {1:P4}; capital endpoints = {2:N3}/{3:N3}' -f $awsReturn,$core2025Roic,$coreCapital2024,$coreCapital2025
foreach ($v in $values) {
    $weighted += [decimal]$v.Prob*[decimal]$v.Value
    if ($v.Id -eq 'E') { continue }
    $rows = @(Import-Csv (Join-Path $PSScriptRoot "02-model-schedule-$($v.Id).csv"))
    $md.Add("### $($v.Id) $($v.Name)")
    $md.Add('')
    $md.Add('| P | GW | Sales [signed/new/spot/software] | Site/engineering/overhead/SBC/D&A | EBIT (margin)/interest/tax/NI | Capex/ΔWC/other | Borrow/owner cash/PV | Closing PP&E/trade/advances/other | Debt/equity |')
    $md.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    $unleveredPv = [decimal]0
    $df = [decimal]1
    foreach ($row in $rows) {
        $df /= 1+$rate
        $unleveredPv += ([decimal]$row.EBIT*(1-$netMatureTax)-[decimal]$row.NetInvestment)*$df
        $sales = Pack $row 'Legacy','New','Spot','Software'
        $costs = Pack $row 'Site','Engineering','Overhead','SBC','DA'
        $net = Pack $row 'Interest','Tax','NI'
        $reinvest = Pack $row 'Capex','WorkingCapitalInvestment','OtherReinvestment'
        $cash = Pack $row 'NetBorrowing','OwnerCash','PVCash'
        $assets = Pack $row 'PPE','TradeWC','Advances','OtherCapital'
        $capital = Pack $row 'Debt','OperatingEquity'
        $md.Add("| $($row.Period) | $(Amount $row.GW) | $(Amount $row.Revenue) [$sales] | $costs | $(Amount $row.EBIT) ($(Percent $row.Margin))/$net | $reinvest | $cash | $assets | $capital |")
    }
    $md.Add('')
    $last = $rows[-1]
    $case = $cases[$v.Id]
    $assetValue = $unleveredPv + (([decimal]$v.TerminalNopat-[decimal]$v.TerminalInvestment)/($rate-$growthInPerpetuity))*$df
    $warrantIllustration = if ([decimal]$v.Value -gt 95) { ([decimal]$v.Value*$shares+[decimal]4.75)/($shares+[decimal]0.05) } else { [decimal]$v.Value }
    '{0}: value {1:N4} raw {2:N4} p5 {3:N2} ({4:P2}) p10 {5:N2} ({6:P2}) p10growth {7:P2} lastgrowth {8:P2} lastmargin {9:P2} unlevered operating PV at r {10:N2} intrinsic warrant illustration {11:N2}' -f
        $v.Id,[decimal]$v.Value,[decimal]$v.Raw,[decimal]$v.P5,([decimal]$v.P5/[decimal]$case.P5-1),[decimal]$v.P10,([decimal]$v.P10/[decimal]$case.P10-1),
        [decimal]$rows[9].Growth,[decimal]$last.Growth,[decimal]$last.Margin,$assetValue,$warrantIllustration
    '{0} terminal: sale {1:N2} EBIT {2:N2} NOPAT {3:N2} int {4:N2} NI {5:N2} Inv {6:N2} Borrow {7:N2} FCFE {8:N2} TV {9:N2} TVPV {10:N2} PVP {11:N2} last net invest {12:N2}' -f
        $v.Id,[decimal]$v.TerminalRevenue,[decimal]$v.TerminalEBIT,[decimal]$v.TerminalNopat,[decimal]$v.TerminalInterest,[decimal]$v.TerminalNI,[decimal]$v.TerminalInvestment,
        [decimal]$v.TerminalBorrowing,[decimal]$v.TerminalCash,[decimal]$v.TerminalValue,[decimal]$v.TerminalPV,[decimal]$v.ExplicitPV,[decimal]$last.NetInvestment
}
'Weighted value = {0:N4}' -f $weighted
$md | Set-Content -Encoding utf8 (Join-Path $PSScriptRoot '02-model-annual-tables.md')
