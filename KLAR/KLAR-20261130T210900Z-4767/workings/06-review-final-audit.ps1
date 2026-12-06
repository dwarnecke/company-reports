param([string]$RunFolder = (Split-Path $PSScriptRoot -Parent))
$ErrorActionPreference = 'Stop'

$knownRate = [decimal]0.10
$rate = [decimal]0.0493 + [decimal]0.0441
$valuationDate = [datetime]'2026-11-30'
$sharesFromFiling = [decimal]380350154 + [decimal]3695727
$publishedWeighted = [decimal]14.14
$publishedFtcEffect = [decimal]-0.0290
$probabilityTolerance = [decimal]0.000000001
$probabilityStep = [decimal]0.05
$json = @'
[
  {"name": "Integrated Network", "probability": 0.30, "fair_value": 25.61},
  {"name": "Checkout Services", "probability": 0.10, "fair_value": 11.64},
  {"name": "Selective Credit", "probability": 0.35, "fair_value": 13.06},
  {"name": "Payment Utility", "probability": 0.20, "fair_value": 3.63},
  {"name": "Forced Restructuring", "probability": 0.05, "fair_value": 0.00}
]
'@

function Get-ReviewDiscountDivisors([decimal]$DiscountRate) {
    $current = [decimal]1
    for ($year = 1; $year -le 10; $year += 1) {
        $current *= 1 + $DiscountRate
        $current
    }
}

$knownDivisors = @(Get-ReviewDiscountDivisors $knownRate)
if ($knownDivisors[1] -ne [decimal]1.21 -or [decimal]121/$knownDivisors[1] -ne 100) {
    throw 'Known two-period discount check failed.'
}

# Import filed anchors and scenario inputs from the refute workbook. The
# recomputation below takes the cash roll from changes in common capital.
. (Join-Path $PSScriptRoot '04-refute-recompute.ps1') (Join-Path $RunFolder '03-model.md') | Out-Null
Assert-Close $rate $r 'Discount rate' 0
Assert-Close ($sharesFromFiling/1000000) $shares 'Common dilution proxy' 0
Assert-Close $ftcCash 16 'Recognized FTC provision, Q3 Note 10' 0
Assert-Close $ttm[0] 4145 'Reported trailing revenue' 0
Assert-Close $ttm[1] -21 'Reported trailing operating loss' 0
Assert-Close $openingWorking ([decimal]2453.7733333333333333333333333) 'Opening net working balances'
Assert-Close ($book.OtherLiab-$ftcCash) 377 'Recurring part of opening other liabilities' 0

function Get-ReviewQuarter($Case, [int]$Period, [decimal]$Gmv) {
    $ratios = Get-NeutralRatios $Case $Period
    $fairGmv = $Gmv*$ratios.FairMix
    $revenue = $Gmv*($ratios.Fee+$ratios.Gain+$ratios.LiquidInterest)+
        $fairGmv*$ratios.FairInterest+($Gmv-$fairGmv)*$ratios.ShortInterest
    $overheadRate = $ratios.Tech+$ratios.Sales+$ratios.Service+$ratios.Admin+$ratios.Sbc+$ratios.Da
    $ebit = $revenue*(1-$overheadRate)-$Gmv*($ratios.Processing+$ratios.Provision+$ratios.Funding)
    $capex = $revenue*$ratios.Capex
    $depreciation = $revenue*$ratios.Da
    if ($Period -eq 1) {
        $elevenMonths = [decimal]11/12
        $gmv = $Gmv*$elevenMonths+$quarter.Gmv/3
        $revenue = $revenue*$elevenMonths+$quarter.Revenue/3
        $fairGmv = $fairGmv*$elevenMonths+$quarter.Fair/3
        $ebit = $ebit*$elevenMonths+$quarter.Ebit/3
        $capex = $capex*$elevenMonths+$quarter.Capex/3
        $depreciation = $depreciation*$elevenMonths+$quarter.NonLeaseDa/3
    }
    @{ Gmv=$gmv; Fair=$fairGmv; Revenue=$revenue; Ebit=$ebit; Capex=$capex; Da=$depreciation; WorkingRatio=$ratios.Wc }
}

function Get-ReviewValue($Case, [decimal]$DiscountRate, [decimal]$PaidLiability, [switch]$NoFunding, [switch]$FreezeRatios) {
    $periodInputs = @()
    $gmv = $annualGMVGuide
    for ($year=1; $year -le 10; $year+=1) {
        $point = Get-ReviewQuarter $Case $year ($gmv*(1+$Case.Growth[$year-1]))
        $gmv = $point.Gmv
        $periodInputs += $point
    }
    $tenth = $periodInputs[9]
    $growth = $Case.G
    $netNewCapital = $tenth.Ebit*(1+$growth)*(1-$cashTaxRate)*$growth/$Case.R
    $wcRatioTen = ($netNewCapital-($tenth.Capex-$tenth.Da)*(1+$growth))/($tenth.Revenue*$growth)
    $divisors = @(Get-ReviewDiscountDivisors $DiscountRate)
    $debtRatio = if ($NoFunding) { [decimal]0 } else { $fractionDebt }
    $common = $openingCommon
    $debt = $financingDebt
    $fixed = $openingFixed
    $working = $openingWorking
    $taxShield = $Case.TaxShield
    $flowPv = [decimal]0
    $chargePeriod = 0

    for ($year=1; $year -le 10; $year+=1) {
        $line = $periodInputs[$year-1]
        if ($year -gt 4) {
            $step = ([decimal]$year-4)/6
            $line.WorkingRatio = $Case.Drivers.Wc[1]*(1-$step)+$wcRatioTen*$step
            if ($FreezeRatios) {
                $line.WorkingRatio = $p4Working
                $line.Ebit = $p4Ebit*$line.Revenue
                $line.Capex = $p4Capex*$line.Revenue
                $line.Da = $p4Da*$line.Revenue
            }
        }
        $deltaFixed = $line.Capex-$line.Da
        $fixed += $deltaFixed
        $progress = [decimal]$year/10
        $retainedLoan = (1-$progress)*$line.Gmv*$book.Loans/$trailingGmv+
            $progress*($line.Fair*$Case.Balance.FairLoans+($line.Gmv-$line.Fair)*$Case.Balance.ShortLoans)
        $commonFloor = $tangibleCommon*$capitalRatio*$retainedLoan/$book.Loans+
            $book.Goodwill+$book.TaxAssets+$fixed*$book.Software/($book.Software+$book.PPandE)
        $operatingIncrease = $line.WorkingRatio*$line.Revenue+$PaidLiability-$working+$deltaFixed
        $targetCommon = $common+$operatingIncrease*(1-$debtRatio)
        $closingCommon = [math]::Max($targetCommon,$commonFloor)
        if ($chargePeriod -eq 0 -and $closingCommon -eq $targetCommon) { $chargePeriod = $year }
        $changeCommon = $closingCommon-$common
        $investment = $changeCommon/(1-$debtRatio)
        $working += $investment-$deltaFixed
        $pretax = $line.Ebit-$debt*$Case.Interest
        $taxFloor = $line.Revenue*$cashTaxFloor
        $taxBeforeShield = [math]::Max($pretax*$cashTaxRate,$taxFloor)
        $shieldUsed = [math]::Min([decimal]12,[math]::Min($taxShield,[decimal]0.35*($taxBeforeShield-$taxFloor)))
        $taxShield -= $shieldUsed
        $commonIncome = $pretax-$taxBeforeShield+$shieldUsed-$minorityProfit
        $flowPv += ($commonIncome-$changeCommon)/$divisors[$year-1]
        $debt += $investment*$debtRatio
        $common = $closingCommon
        if ($year -eq 4) {
            $p4Working = ($working-$PaidLiability)/$line.Revenue
            $p4Ebit = $line.Ebit/$line.Revenue
            $p4Capex = $line.Capex/$line.Revenue
            $p4Da = $line.Da/$line.Revenue
        }
    }
    $terminalEbit = $line.Ebit*(1+$growth)
    $terminalPretax = $terminalEbit-$debt*$Case.Interest
    $terminalTax = [math]::Max($terminalPretax*$cashTaxRate,$line.Revenue*(1+$growth)*$cashTaxFloor)
    $terminalInvestment = $terminalEbit*(1-$cashTaxRate)*$growth/$Case.R
    if (-not $FreezeRatios -and -not $NoFunding) {
        $terminalInvestmentAtRatios = ($working-$PaidLiability)*$growth+($line.Capex-$line.Da)*(1+$growth)
        Assert-Close $terminalInvestmentAtRatios $terminalInvestment "Terminal reinvestment $($Case.ID)"
    }
    $terminalCash = $terminalPretax-$terminalTax-$minorityProfit-(1-$debtRatio)*$terminalInvestment
    $terminalValue = $terminalCash/($DiscountRate-$growth)
    $terminalPv = $terminalValue/$divisors[9]
    $legalPv = $legalChance*$legalNet/$divisors[$legalPeriod-1]
    $perShare = ($flowPv+$terminalPv+$legalPv)/$shares
    [pscustomobject]@{
        Value=[math]::Max([decimal]0,$perShare); CashPv=$flowPv; TerminalPv=$terminalPv
        Margin10=$line.Ebit/$line.Revenue; Nopat11=$terminalEbit*(1-$cashTaxRate)
        TerminalInvestment=$terminalInvestment; TerminalBorrowing=$terminalInvestment*$debtRatio
        TerminalCash=$terminalCash; TerminalValue=$terminalValue; FirstUnconstrained=$chargePeriod
    }
}

function Get-ReportRows([string]$FileName, [string]$Heading, [string]$FirstCellPattern) {
    $report = Get-Content (Join-Path $RunFolder $FileName) -Encoding UTF8
    $cursor = 0
    while ($cursor -lt $report.Length -and $report[$cursor] -ne $Heading) { $cursor += 1 }
    if ($cursor -eq $report.Length) { throw "Missing section $Heading in $FileName." }
    for ($i = $cursor+1; $i -lt $report.Length -and $report[$i] -notmatch '^## '; $i += 1) {
        if ($report[$i] -match "^\| $FirstCellPattern \|") {
            ,@($report[$i].Trim('|').Split('|') | ForEach-Object { $_.Trim() })
        }
    }
}

function Get-ReportDecimal([string]$Display) {
    $normalized = $Display.Trim('$','*','%').Replace([string][char]0x2212,'-')
    [decimal]::Parse($normalized,[Globalization.CultureInfo]::InvariantCulture)
}

function Get-Cents([decimal]$Amount) {
    [math]::Round($Amount,2,[MidpointRounding]::AwayFromZero)
}

$weighed = @(Get-ReportRows '02-weigh.md' '## Outcomes' '[A-E]')
$modeled = @(Get-ReportRows '03-model.md' '## Outcome table' '[A-E]')
$refuted = @(Get-ReportRows '04-refute.md' '## Outcome table' '[A-E]')
$compared = @(Get-ReportRows '05-compare.md' '## Outcome table' '[A-E]')
$refuteLog = @(Get-ReportRows '04-refute.md' '## Change log' 'R[0-9]+')
$compareLog = @(Get-ReportRows '05-compare.md' '## Change log' 'C[0-9]+')
$refuteBridges = @(Get-ReportRows '04-refute.md' '## Corrections' '[A-D]')
$refuteTests = @(Get-ReportRows '04-refute.md' '## Sensitivities' '[A-D]')
$compareTests = @(Get-ReportRows '05-compare.md' '## Sensitivities' '[A-D]')
$jsonItems = (ConvertFrom-Json -InputObject $json)
if ($weighed.Count -ne 5 -or $modeled.Count -ne 5 -or $refuted.Count -ne 5 -or $compared.Count -ne 5 -or $jsonItems.Count -ne 5 -or
    $refuteBridges.Count -ne 4 -or $refuteTests.Count -ne 4 -or $compareTests.Count -ne 4 -or
    $refuteLog.Count -ne 4 -or $compareLog.Count -ne 3) {
    throw 'Unexpected outcome, change, sensitivity or JSON row count.'
}
$runningWeight = [decimal]0
$weightedOriginal = [decimal]0
$weightedFull = [decimal]0
$weightedPrinted = [decimal]0
$arrow = [string][char]0x2192

for ($i=0; $i -lt 5; $i+=1) {
    $row = $compared[$i]
    $record = $jsonItems[$i]
    $case = $null
    if ($i -lt 4) { $case = $scenarios[$i] }
    $code = $row[0]
    $label = $row[1]
    $weight = Get-ReportDecimal $row[2]
    $publishedValue = Get-ReportDecimal $row[3]
    $oldValue = Get-ReportDecimal $modeled[$i][3]
    if ($code -ne $outcomeOrder[$i] -or -not $label -or $weight -lt 0 -or $weight -gt 1 -or $weight % $probabilityStep -ne 0) {
        throw "Malformed outcome row $code."
    }
    if ($weighed[$i][0] -ne $code -or $weighed[$i][1] -ne $label -or (Get-ReportDecimal $weighed[$i][3]) -ne $weight) {
        throw "Weigh outcome disagrees for $code."
    }
    if (($record.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or
        $record.name -ne $label -or [decimal]$record.probability -ne $weight -or [decimal]$record.fair_value -ne $publishedValue) {
        throw "Outcome JSON does not match $code."
    }
    foreach ($table in @($modeled,$refuted)) {
        if (($table[$i][0..2] -join '|') -ne ($row[0..2] -join '|')) { throw "Stage tables disagree for $code." }
    }
    if ($code -eq 'E') {
        $estate = Get-Estate $rate
        $before = $estate.Value
        $after = $estate.Value
        if ($estate.WithLegal -gt 0) { throw 'Positive resolution residual in the favorable legal branch.' }
        Assert-Close $weight $defaultWeight 'Resolution probability' 0
    } else {
        $original = Get-ReviewValue $case $rate 0
        $corrected = Get-ReviewValue $case $rate $ftcCash
        $before = $original.Value
        $after = $corrected.Value
        $source = Get-Value $case $rate $false $false $ftcCash
        Assert-Close $source.Explicit $corrected.CashPv "$code owner cash PV"
        Assert-Close $source.TerminalPV $corrected.TerminalPv "$code terminal PV"
        Assert-Close $source.Investment11 $corrected.TerminalInvestment "$code terminal investment"
        Assert-Close $weight $case.Weight "$code driver probability" 0
        $filedBridge = @($refuteBridges[$i][1..6] | ForEach-Object {
            $_ -split ' / ' | ForEach-Object { Get-ReportDecimal $_ }
        })
        $bridgeInputs = @(($corrected.Margin10*100), $corrected.Nopat11, $corrected.TerminalInvestment,
            $corrected.TerminalBorrowing, $corrected.TerminalCash, $corrected.TerminalValue, $corrected.CashPv, $corrected.TerminalPv)
        if ($refuteBridges[$i][0] -ne $code -or $filedBridge.Count -ne $bridgeInputs.Count) { throw "Invalid terminal bridge shape for $code." }
        for ($field=0; $field -lt $bridgeInputs.Count; $field+=1) {
            $correctDisplay = Get-Cents $bridgeInputs[$field]
            if ($code -eq 'C' -and $field -eq 6) {
                Assert-Close $filedBridge[$field] ([decimal]1393.61) 'Archived V1 display difference' 0
                Assert-Close $correctDisplay ([decimal]1393.60) 'Corrected V1 display' 0
                Write-Output ('V1 C explicit PV full precision {0:F10}; archived {1:F2}; corrected {2:F2}.' -f $bridgeInputs[$field],$filedBridge[$field],$correctDisplay)
            } else {
                Assert-Close $filedBridge[$field] $correctDisplay "$code bridge field $field" 0
            }
        }
        $tests = @(
            (Get-ReviewValue $case ($rate-[decimal]0.01) $ftcCash).Value
            (Get-ReviewValue $case ($rate+[decimal]0.01) $ftcCash).Value
            (Get-ReviewValue $case $rate $ftcCash -NoFunding).Value
            (Get-ReviewValue $case $rate $ftcCash -FreezeRatios).Value
        )
        if ($refuteTests[$i][0] -ne $code -or $compareTests[$i][0] -ne $code) { throw "Sensitivity row order disagrees for $code." }
        for ($j=0; $j -lt 4; $j+=1) {
            Assert-Close (Get-Cents $tests[$j]) (Get-ReportDecimal $refuteTests[$i][$j+1]) "$code sensitivity $j to cents" 0
            if ($refuteTests[$i][$j+1] -ne $compareTests[$i][$j+1]) { throw "Sensitivity copy mismatch for $code." }
        }
        if ($refuteLog[$i][0] -ne 'R1' -or $refuteLog[$i][1] -ne $code -or $refuteLog[$i][2] -ne "$($row[2]) $arrow $($row[2])" -or
            $refuteLog[$i][3] -ne "$($modeled[$i][3]) $arrow $($row[3])") { throw "Refute change log mismatch for $code." }
        if ($i -lt 3 -and ($compareLog[$i][0] -ne 'C6' -or $compareLog[$i][1] -ne $code -or
            $compareLog[$i][2] -ne "$($row[2]) $arrow $($row[2])" -or $compareLog[$i][3] -ne "$($row[3]) $arrow $($row[3])")) {
            throw "Compare change log mismatch for $code."
        }
        Write-Output ('  P1 starts {0:yyyy-MM-dd}, P10 ends {1:yyyy-MM-dd}; explicit/terminal PV {2:F6}/{3:F6}; terminal reinvestment {4:F6}; first unconstrained period {5}.' -f $valuationDate.AddDays(1),$valuationDate.AddYears(10),$corrected.CashPv,$corrected.TerminalPv,$corrected.TerminalInvestment,$corrected.FirstUnconstrained)
    }
    Assert-Close (Get-Cents $before) $oldValue "$code model to cents" 0
    Assert-Close (Get-Cents $after) $publishedValue "$code compare to cents" 0
    Assert-Close $publishedValue (Get-ReportDecimal $refuted[$i][3]) "$code refute to cents" 0
    $runningWeight += $weight
    $weightedOriginal += $weight*$before
    $weightedFull += $weight*$after
    $weightedPrinted += $weight*$publishedValue
    Write-Output ('{0} {1}; probability {2:F2}; original {3:F6}, corrected {4:F6}; earlier display {5:F2}.' -f $code,$label,$weight,$before,$after,$publishedValue)
}

Assert-Close $runningWeight 1 'Probability sum' $probabilityTolerance
Assert-Close ([math]::Round($weightedFull-$weightedOriginal,4)) $publishedFtcEffect 'R1 weighted effect to four decimals' 0
Assert-Close (Get-Cents $weightedFull) $publishedWeighted 'Weighted full precision' 0
Assert-Close (Get-Cents $weightedPrinted) $publishedWeighted 'Weighted printed cents' 0
Write-Output ('Weighted before R1 {0:F6}; weighted corrected {1:F6}; R1 effect {2:F6}; printed-value total {3:F6}; rounded total {4:F2}.' -f $weightedOriginal,$weightedFull,($weightedFull-$weightedOriginal),$weightedPrinted,$publishedWeighted)
Write-Output 'R1/C6 logs, sensitivity copies and five-object JSON validation passed.'
Write-Output $json
