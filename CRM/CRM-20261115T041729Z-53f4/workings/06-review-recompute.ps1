# Salesforce (CRM) stage 06 final review.
# Fresh decimal recomputation from the stated outcome drivers, followed by
# change-ledger, probability, rounded-table, and JSON contract checks.
# USD millions except per-share values.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$inv = [Globalization.CultureInfo]::InvariantCulture

function D([object]$x) { [decimal]$x }
function A([string]$x) {
    [decimal[]]($x.Split(',') | ForEach-Object { [decimal]::Parse($_, $inv) })
}
function F([decimal]$x, [int]$n = 2) { $x.ToString("N$n", $inv) }
function R2([decimal]$x) { [decimal]::Round($x, 2, [MidpointRounding]::AwayFromZero) }

"DECIMAL CHECK: 0.1 + 0.2 = $((D '.1') + (D '.2'))"

# Common inputs re-entered from the earlier documents.
$valuationDate = [datetime]'2026-11-14'
$r = (D '.0515') + (D '.0441')
$fy27RevenueMid = D '46250'
$fy27H1Revenue = D '22478'
$q3RevenueGuideMid = D '11460'
$remainingFY27Revenue = $fy27RevenueMid - $fy27H1Revenue - $q3RevenueGuideMid
$period1FY27Days = D '78'
$period1FY27QuarterDays = D '92'
$period1FY28Days = D '287'
$yearDays = D '365'

$openingDebt = D '39288'
$cash = D '8310'
$marketableSecurities = D '3093'
$minimumOperatingCash = D '6000'
$strategicInvestments = D '11324'
$operatingAssetsLessNonDebtLiabilities = D '38378'
$signedAcquisitionCash = D '5100'
$julyExcess = $cash + $marketableSecurities - $minimumOperatingCash + $strategicInvestments
$julyInvestedCapital = $openingDebt + $operatingAssetsLessNonDebtLiabilities - $julyExcess
$L = $openingDebt / $julyInvestedCapital
$excessAssets = $julyExcess - $signedAcquisitionCash
$openingInvestedCapital = $julyInvestedCapital + $signedAcquisitionCash

$brazeEV = D '5660'
$brazeQuarterRevenue = D '227.230'
$brazeAnnualizedRevenue = $brazeQuarterRevenue * (D '4')
$brazeRevenueMultiple = $brazeEV / $brazeAnnualizedRevenue

$interestRates = A '.04816,.052,.053,.054,.055,.055,.055,.055,.055,.055'
$originalShares = D '789.64'
$preAwardShares = (D '823') - ((D '25000') / (D '182') - (D '103')) + (D '1')
$postCoverAwards = (D '.156322') + (D '1.325957') + (D '.254560') + (D '.037933') + (D '.278068')
$reviewedShares = $preAwardShares + $postCoverAwards

# All outcome drivers are independently restated rather than imported or
# dot-sourced from the model/refute scripts.
$outcomes = @(
    [pscustomobject]@{
        Id='W1';Name='Agentic Platform';Probability=D '.27';FY28Growth=D '.125'
        Growth=A '.125,.13,.125,.12,.115,.10,.09,.075,.06,.055'
        Organic=A '.105,.115,.11,.105,.10,.09,.08,.065,.055,.05'
        Margin=A '.22,.23,.24,.25,.26,.265,.27,.27,.27,.27'
        DA=A '.095,.085,.075,.065,.055,.045,.04,.035,.03,.025'
        Capex=A '.015,.015,.015,.015,.015,.015,.015,.015,.015,.015'
        WC=A '0,0,0,0,0,0,0,0,0,0'
        Other=A '.015,.02,.02,.022,.025,.03,.035,.04,.046,.05'
        Tax=D '.223';TerminalGrowth=D '.04';TerminalReturn=D '.20';TerminalMargin=D '.27';TerminalDA=D '.025';TerminalCapex=D '.015';TerminalWC=D '0'
    }
    [pscustomobject]@{
        Id='W2';Name='Installed Harvest';Probability=D '.45';FY28Growth=D '.065'
        Growth=A '.065,.07,.065,.06,.055,.05,.048,.045,.042,.04'
        Organic=A '.045,.055,.05,.045,.04,.04,.038,.035,.032,.03'
        Margin=A '.21,.215,.22,.225,.23,.23,.23,.23,.23,.23'
        DA=A '.095,.09,.08,.07,.06,.05,.045,.04,.035,.03'
        Capex=A '.015,.015,.015,.015,.015,.015,.015,.015,.015,.015'
        WC=A '0,0,0,0,0,0,0,0,0,0'
        Other=A '.015,.025,.025,.028,.03,.035,.04,.045,.05,.054'
        Tax=D '.223';TerminalGrowth=D '.035';TerminalReturn=D '.15';TerminalMargin=D '.23';TerminalDA=D '.03';TerminalCapex=D '.015';TerminalWC=D '0'
    }
    [pscustomobject]@{
        Id='W3';Name='Acquisition Treadmill';Probability=D '.20';FY28Growth=D '.08'
        Growth=A '.08,.08,.08,.075,.07,.065,.06,.055,.045,.04'
        Organic=A '.02,.02,.02,.02,.02,.015,.01,.01,.005,0'
        Margin=A '.18,.18,.185,.19,.195,.20,.20,.20,.20,.20'
        DA=A '.105,.105,.10,.095,.09,.085,.08,.075,.07,.06'
        Capex=A '.015,.015,.015,.015,.015,.015,.015,.015,.015,.015'
        WC=A '0,0,0,0,0,0,0,0,0,0'
        Other=A '.015,.075,.075,.08,.08,.085,.085,.09,.092,.095'
        Tax=D '.235';TerminalGrowth=D '.03';TerminalReturn=D '.09';TerminalMargin=D '.20';TerminalDA=D '.06';TerminalCapex=D '.015';TerminalWC=D '0'
    }
    [pscustomobject]@{
        Id='W4';Name='Workflow Displacement';Probability=D '.08';FY28Growth=D '-.015'
        Growth=A '-.015,-.02,-.03,-.04,-.045,-.05,-.045,-.035,-.02,-.01'
        Organic=A '-.035,-.04,-.04,-.045,-.05,-.05,-.045,-.035,-.02,-.01'
        Margin=A '.14,.12,.10,.09,.08,.07,.06,.06,.06,.06'
        DA=A '.095,.09,.08,.07,.06,.05,.045,.04,.035,.03'
        Capex=A '.014,.014,.014,.013,.013,.013,.012,.012,.012,.012'
        WC=A '.02,.02,.015,.01,.005,.005,0,0,0,0'
        Other=A '.005,.005,.007,.01,.012,.015,.015,.017,.02,.021'
        Tax=D '.223';TerminalGrowth=D '.005';TerminalReturn=D '.05';TerminalMargin=D '.06';TerminalDA=D '.03';TerminalCapex=D '.012';TerminalWC=D '0'
    }
)

function Invoke-ReviewDCF {
    param(
        [Parameter(Mandatory)]$Outcome,
        [bool]$UseCorrectedW3Growth = $true,
        [decimal]$W3TerminalReturn = (D '-1'),
        [decimal]$ShareCount = $reviewedShares
    )

    $rows = @()
    $discount = D '1'
    $pvExplicit = D '0'
    $debt = $openingDebt
    $investedCapital = $openingInvestedCapital
    $fy28Revenue = $fy27RevenueMid * ((D '1') + $Outcome.FY28Growth)
    $revenue = $remainingFY27Revenue * $period1FY27Days / $period1FY27QuarterDays + $fy28Revenue * $period1FY28Days / $yearDays
    $maxOwnerCashResidual = D '0'

    for ($i = 0; $i -lt 10; $i++) {
        if ($i -eq 0) {
            $growth = $Outcome.Growth[0]
        } elseif ($Outcome.Id -eq 'W3' -and $UseCorrectedW3Growth) {
            $acquisitionSpendRate = $Outcome.Other[$i] - (D '.015')
            $nextRevenue = $revenue * ((D '1') + $Outcome.Organic[$i]) / ((D '1') - $acquisitionSpendRate / $brazeRevenueMultiple)
            $growth = $nextRevenue / $revenue - (D '1')
            $revenue = $nextRevenue
        } else {
            $growth = $Outcome.Growth[$i]
            $revenue *= ((D '1') + $growth)
        }

        $operatingIncome = $revenue * $Outcome.Margin[$i]
        $interest = $debt * $interestRates[$i]
        $netIncome = ($operatingIncome - $interest) * ((D '1') - $Outcome.Tax)
        $da = $revenue * $Outcome.DA[$i]
        $capex = $revenue * $Outcome.Capex[$i]
        $workingCapital = $revenue * $Outcome.WC[$i]
        $other = $revenue * $Outcome.Other[$i]
        if ($i -eq 0) { $other += $brazeEV }
        $netInvestment = $capex - $da + $workingCapital + $other
        $netBorrowing = $L * $netInvestment
        $ownerCash = $netIncome + $da - $capex - $workingCapital - $other + $netBorrowing
        $identityCheck = $netIncome - ((D '1') - $L) * $netInvestment
        $ownerCashResidual = $ownerCash - $identityCheck
        if ($ownerCashResidual -lt (D '0')) { $ownerCashResidual = -$ownerCashResidual }
        if ($ownerCashResidual -gt $maxOwnerCashResidual) { $maxOwnerCashResidual = $ownerCashResidual }
        $investedCapital += $netInvestment
        $debt += $netBorrowing
        $discount *= ((D '1') + $r)
        $pv = $ownerCash / $discount
        $pvExplicit += $pv

        $rows += [pscustomobject]@{
            Period=$i+1;EndDate=$valuationDate.AddYears($i+1).ToString('yyyy-MM-dd');Revenue=$revenue;Growth=$growth
            OperatingIncome=$operatingIncome;Interest=$interest;NetIncome=$netIncome;DA=$da;Capex=$capex
            WorkingCapital=$workingCapital;Other=$other;NetInvestment=$netInvestment;NetBorrowing=$netBorrowing
            OwnerCash=$ownerCash;Discount=$discount;PV=$pv;ClosingInvestedCapital=$investedCapital;ClosingDebt=$debt
        }
    }

    $terminalReturn = if ($Outcome.Id -eq 'W3' -and $W3TerminalReturn -gt (D '0')) { $W3TerminalReturn } else { $Outcome.TerminalReturn }
    $last = $rows[-1]
    $terminalRevenue = $last.Revenue * ((D '1') + $Outcome.TerminalGrowth)
    $terminalOperatingIncome = $terminalRevenue * $Outcome.TerminalMargin
    $terminalInterest = $last.ClosingDebt * $interestRates[-1]
    $terminalNetIncome = ($terminalOperatingIncome - $terminalInterest) * ((D '1') - $Outcome.Tax)
    $period10NOPAT = $last.OperatingIncome * ((D '1') - $Outcome.Tax)
    $terminalNetInvestment = $period10NOPAT * ($Outcome.TerminalGrowth / $terminalReturn)
    $terminalDA = $terminalRevenue * $Outcome.TerminalDA
    $terminalCapex = $terminalRevenue * $Outcome.TerminalCapex
    $terminalWorkingCapital = $terminalRevenue * $Outcome.TerminalWC
    $terminalOther = $terminalNetInvestment - $terminalCapex + $terminalDA - $terminalWorkingCapital
    $terminalBorrowing = $L * $terminalNetInvestment
    $terminalOwnerCash = $terminalNetIncome + $terminalDA - $terminalCapex - $terminalWorkingCapital - $terminalOther + $terminalBorrowing
    $terminalValue = $terminalOwnerCash / ($r - $Outcome.TerminalGrowth)
    $pvTerminal = $terminalValue / $last.Discount
    $equityValue = $pvExplicit + $pvTerminal + $excessAssets
    $perShare = $equityValue / $ShareCount

    $sumInvestment = ($rows | ForEach-Object NetInvestment | Measure-Object -Sum).Sum
    $sumBorrowing = ($rows | ForEach-Object NetBorrowing | Measure-Object -Sum).Sum
    $icResidual = $rows[-1].ClosingInvestedCapital - $openingInvestedCapital - $sumInvestment
    $debtResidual = $rows[-1].ClosingDebt - $openingDebt - $sumBorrowing

    [pscustomobject]@{
        Id=$Outcome.Id;Name=$Outcome.Name;Probability=$Outcome.Probability;Rows=$rows;PVExplicit=$pvExplicit
        TerminalRevenue=$terminalRevenue;TerminalOperatingIncome=$terminalOperatingIncome;TerminalInterest=$terminalInterest
        TerminalNetIncome=$terminalNetIncome;TerminalDA=$terminalDA;TerminalCapex=$terminalCapex
        TerminalWorkingCapital=$terminalWorkingCapital;TerminalOther=$terminalOther;TerminalNetInvestment=$terminalNetInvestment
        TerminalBorrowing=$terminalBorrowing;TerminalOwnerCash=$terminalOwnerCash;TerminalReturn=$terminalReturn
        TerminalValue=$terminalValue;PVTerminal=$pvTerminal;EquityValue=$equityValue;ShareCount=$ShareCount;PerShare=$perShare
        ICResidual=$icResidual;DebtResidual=$debtResidual;MaxOwnerCashResidual=$maxOwnerCashResidual
    }
}

$terminalAcquisitionReturn = ((D '.20') * ((D '1') - (D '.235'))) / $brazeRevenueMultiple
$final = @{}
foreach ($o in $outcomes) {
    $terminalOverride = if ($o.Id -eq 'W3') { $terminalAcquisitionReturn } else { D '-1' }
    $final[$o.Id] = Invoke-ReviewDCF -Outcome $o -UseCorrectedW3Growth $true -W3TerminalReturn $terminalOverride -ShareCount $reviewedShares
}

# Reproduce the refute change sequence from the same drivers.
$w3 = $outcomes | Where-Object Id -eq 'W3'
$w3Original = Invoke-ReviewDCF -Outcome $w3 -UseCorrectedW3Growth $false -W3TerminalReturn (D '-1') -ShareCount $originalShares
$w3GrowthOnly = Invoke-ReviewDCF -Outcome $w3 -UseCorrectedW3Growth $true -W3TerminalReturn (D '-1') -ShareCount $originalShares
$w3BothCorrections = Invoke-ReviewDCF -Outcome $w3 -UseCorrectedW3Growth $true -W3TerminalReturn $terminalAcquisitionReturn -ShareCount $originalShares

$probabilitySum = ($outcomes | ForEach-Object Probability | Measure-Object -Sum).Sum
$weightedExact = D '0'
$weightedDisplayed = D '0'
foreach ($o in $outcomes) {
    $weightedExact += $o.Probability * $final[$o.Id].PerShare
    $weightedDisplayed += $o.Probability * (R2 $final[$o.Id].PerShare)
}

# Bare-array JSON matching the final displayed table, and an explicit schema check.
$jsonRows = foreach ($o in $outcomes) {
    [ordered]@{name=$o.Name;probability=$o.Probability;fair_value=(R2 $final[$o.Id].PerShare)}
}
$json = $jsonRows | ConvertTo-Json -Compress
$parsed = $json | ConvertFrom-Json
$jsonSchemaOK = $parsed.Count -eq $outcomes.Count
for ($i = 0; $i -lt $parsed.Count; $i++) {
    $properties = @($parsed[$i].PSObject.Properties.Name)
    $jsonSchemaOK = $jsonSchemaOK -and ($properties.Count -eq 3) -and ($properties[0] -eq 'name') -and ($properties[1] -eq 'probability') -and ($properties[2] -eq 'fair_value')
    $jsonSchemaOK = $jsonSchemaOK -and ($parsed[$i].name -eq $outcomes[$i].Name)
    $jsonSchemaOK = $jsonSchemaOK -and ((D $parsed[$i].probability) -eq $outcomes[$i].Probability)
    $jsonSchemaOK = $jsonSchemaOK -and ((D $parsed[$i].fair_value) -eq (R2 $final[$outcomes[$i].Id].PerShare))
}

"INPUT CHECKS"
"valuation=$($valuationDate.ToString('yyyy-MM-dd')); r=$r; L=$L; excess=$excessAssets"
"period-1 remaining FY27 revenue=$remainingFY27Revenue; Braze EV/revenue=$brazeRevenueMultiple; terminal acquisition return=$terminalAcquisitionReturn"
"shares pre-award=$preAwardShares; awards=$postCoverAwards; final denominator=$reviewedShares"

"FINAL RECOMPUTATION"
foreach ($o in $outcomes) {
    $x = $final[$o.Id]
    "$($o.Id) exact=$(F $x.PerShare 12) displayed=$(F (R2 $x.PerShare)) PV10=$(F $x.PVExplicit 4) PVTV=$(F $x.PVTerminal 4) equity=$(F $x.EquityValue 4) IC-residual=$($x.ICResidual) debt-residual=$($x.DebtResidual) OCF-residual=$($x.MaxOwnerCashResidual)"
}
"probability sum=$probabilitySum; weighted exact=$(F $weightedExact 12); weighted from displayed values=$(F $weightedDisplayed 12); displayed=$(F (R2 $weightedExact))"

"REFUTE CHANGE REPRODUCTION"
"R1 W3 $(F $w3Original.PerShare) -> $(F $w3GrowthOnly.PerShare); effect=$(F ($w3GrowthOnly.PerShare-$w3Original.PerShare)); weighted=$(F ((D '.20')*($w3GrowthOnly.PerShare-$w3Original.PerShare)))"
"R2 W3 $(F $w3GrowthOnly.PerShare) -> $(F $w3BothCorrections.PerShare); effect=$(F ($w3BothCorrections.PerShare-$w3GrowthOnly.PerShare)); weighted=$(F ((D '.20')*($w3BothCorrections.PerShare-$w3GrowthOnly.PerShare)))"
foreach ($o in $outcomes) {
    $old = if ($o.Id -eq 'W3') { $w3BothCorrections.EquityValue / $originalShares } else { (Invoke-ReviewDCF -Outcome $o -UseCorrectedW3Growth $true -W3TerminalReturn (D '-1') -ShareCount $originalShares).PerShare }
    $new = $final[$o.Id].PerShare
    "R3 $($o.Id) $(F $old) -> $(F $new); effect=$(F ($new-$old)); weighted=$(F ($o.Probability*($new-$old)))"
}

"GROSS-AWARD TREATMENT FULL-REVERSAL BOUND"
$grossAwardBoundWeighted = D '0'
foreach ($o in $outcomes) {
    $withoutGrossAwards = $final[$o.Id].EquityValue / $preAwardShares
    $effect = $withoutGrossAwards - $final[$o.Id].PerShare
    $grossAwardBoundWeighted += $o.Probability * $effect
    "$($o.Id) full-reversal effect=$(F $effect)"
}
"weighted full-reversal effect=$(F $grossAwardBoundWeighted)"

"CHANGED W3 SCHEDULE"
"P | End date | Revenue | Growth | Op income | NI | D&A | Capex | Other | Net borrowing | Owner cash | PV | Closing IC | Closing debt"
foreach ($row in $final.W3.Rows) {
    "$($row.Period) | $($row.EndDate) | $(F $row.Revenue 1) | $(F $row.Growth 4) | $(F $row.OperatingIncome 1) | $(F $row.NetIncome 1) | $(F $row.DA 1) | $(F $row.Capex 1) | $(F $row.Other 1) | $(F $row.NetBorrowing 1) | $(F $row.OwnerCash 1) | $(F $row.PV 1) | $(F $row.ClosingInvestedCapital 1) | $(F $row.ClosingDebt 1)"
}
"W3 terminal revenue=$(F $final.W3.TerminalRevenue 1); op income=$(F $final.W3.TerminalOperatingIncome 1); interest=$(F $final.W3.TerminalInterest 1); NI=$(F $final.W3.TerminalNetIncome 1); D&A=$(F $final.W3.TerminalDA 1); capex=$(F $final.W3.TerminalCapex 1); other=$(F $final.W3.TerminalOther 1); net investment=$(F $final.W3.TerminalNetInvestment 1); borrowing=$(F $final.W3.TerminalBorrowing 1); owner cash=$(F $final.W3.TerminalOwnerCash 1); TV=$(F $final.W3.TerminalValue 1); PVTV=$(F $final.W3.PVTerminal 1)"

"JSON schema/match=$jsonSchemaOK"
$json

if ($probabilitySum -ne (D '1')) { throw "Probability sum failed: $probabilitySum" }
if (-not $jsonSchemaOK) { throw 'JSON schema or table match failed.' }
foreach ($o in $outcomes) {
    $x = $final[$o.Id]
    $tol = D '.00000001'
    if ($x.ICResidual -gt $tol -or $x.ICResidual -lt -$tol -or $x.DebtResidual -gt $tol -or $x.DebtResidual -lt -$tol -or $x.MaxOwnerCashResidual -gt $tol) {
        throw "Balance or owner-cash identity failed for $($o.Id)."
    }
}
