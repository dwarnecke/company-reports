$ErrorActionPreference = 'Stop'

# USD, USD millions, and thousands of completed melanoma courses.
$usNetPrice = [decimal]205000
$internationalNetPrice = [decimal]113000
$usCourseShare = [decimal]0.40
$revisedOncologyPrice = $usNetPrice * $usCourseShare + $internationalNetPrice * (1 - $usCourseShare)
$coursePrice = [decimal]::Round($revisedOncologyPrice / 1000) * 1000
$revisedRDPeriod3 = [decimal]2300
$revisedRDPeriod4 = [decimal]2100
$revisedMelanoma = @(0.4, 2.5, 7, 11.5, 16, 19, 21.5, 22.5, 23.4, 24)
$sensitivityPath = Join-Path $PSScriptRoot '04-reinforce-sensitivity.ps1'

function Write-Row([object[]]$Cells) {
    '| ' + ($Cells -join ' | ') + ' |'
}

function Dollars([decimal]$Value, [int]$Digits = 0) {
    $Value.ToString("F$Digits", [cultureinfo]::InvariantCulture)
}

$before = & $sensitivityPath -Schedules
$afterN2 = & $sensitivityPath -Schedules -Revision {
    $intismeranNetPrice = $coursePrice
}
$afterN4 = & $sensitivityPath -Schedules -Revision {
    $intismeranNetPrice = $coursePrice
    $cases.B.RD[2] = $revisedRDPeriod3
    $cases.B.RD[3] = $revisedRDPeriod4
}
$after = & $sensitivityPath -Schedules -Revision {
    $intismeranNetPrice = $coursePrice
    $cases.B.RD[2] = $revisedRDPeriod3
    $cases.B.RD[3] = $revisedRDPeriod4
    foreach ($id in @('A','B')) { $cases[$id].Melanoma = $revisedMelanoma }
}

'Annual operations'
foreach ($id in @('A','B')) {
    $after.Outcomes[$id].Valuation.Rows | ForEach-Object {
        Write-Row @($id, $_.Period, (Dollars $_.Melanoma), (Dollars $_.Lung), (Dollars $_.Revenue),
            (Dollars $_.Gross), (Dollars $_.RD), (Dollars $_.EBIT), (Dollars ($_.Margin * 100) 1),
            (Dollars $_.Interest), (Dollars $_.Taxes), (Dollars $_.NetIncome))
    }
}
'Annual owner cash and closing operating balance sheet'
foreach ($id in @('A','B')) {
    $after.Outcomes[$id].Valuation.Rows | ForEach-Object {
        Write-Row @($id, $_.Period, (Dollars $_.NwcInvestment), (Dollars $_.NetInvestment),
            (Dollars $_.NetBorrowing), (Dollars $_.OwnerCash), (Dollars $_.PvCash), (Dollars $_.Nwc),
            (Dollars $_.Fixed), (Dollars $_.OperatingCapital), (Dollars $_.Debt), (Dollars $_.Common), (Dollars $_.Nol))
    }
}
'Terminal'
foreach ($id in @('A','B')) {
    $v = $after.Outcomes[$id].Valuation
    Write-Row @($id, (Dollars $v.TermRevenue), (Dollars $v.TermEbit), (Dollars $v.TermInterest),
        (Dollars $v.TermTax), (Dollars $v.TermIncome), (Dollars $v.TermNopat), (Dollars $v.TermInvestment),
        (Dollars $v.TermDA), (Dollars $v.TermCapex), (Dollars $v.TermNwcInvestment), (Dollars $v.TermCash),
        (Dollars $v.TerminalValue))
    Write-Row @($id, (Dollars $v.PvYears), (Dollars $v.PvTerminal), (Dollars $v.PvShield),
        (Dollars $after.Excess), (Dollars $v.Unfloored 2), (Dollars $v.Value 2), (Dollars $v.TotalDrawn),
        (Dollars $v.FundingTrough), $v.TailYears)
}
'Sensitivities'
foreach ($id in @('A','B')) {
    $case = $after.Outcomes[$id]
    Write-Row @($id, (Dollars $case.Down 2), (Dollars $case.Up 2), (Dollars $case.NoNew 2), (Dollars $case.Hold 2))
}
'Outcomes'
foreach ($id in $after.Outcomes.Keys) {
    Write-Row @($id, $after.Outcomes[$id].Probability, (Dollars $after.Outcomes[$id].Valuation.Value 2))
}
'Change log'
$steps = @(
    @{ Id = 'N2'; Before = $before; After = $afterN2 },
    @{ Id = 'N4'; Before = $afterN2; After = $afterN4 },
    @{ Id = 'N5'; Before = $afterN4; After = $after }
)
foreach ($step in $steps) {
    foreach ($id in $after.Outcomes.Keys) {
        $prior = $step.Before.Outcomes[$id]
        $next = $step.After.Outcomes[$id]
        if ($prior.Valuation.Value -ne $next.Valuation.Value -or $prior.Probability -ne $next.Probability) {
            Write-Row @($step.Id, $id, "$($prior.Probability) -> $($next.Probability)",
                "$(Dollars $prior.Valuation.Value 2) -> $(Dollars $next.Valuation.Value 2)")
        }
    }
    "After $($step.Id) weighted value per share: $(Dollars $step.After.Weighted 2)"
}
