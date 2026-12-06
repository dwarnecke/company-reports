$ErrorActionPreference = 'Stop'

# USD millions and millions of diluted shares unless noted.
$valuationDate = [datetime]'2026-11-30'
$discountRate = 0.0493d + 0.0441d
$taxRate = 0.245d
$shares = 21.380929d + 0.113d
$odds = [ordered]@{A=0.50d; B=0.40d; C=0.08d; D=0.02d}
$names = @{A='Standard Holds'; B='Lender Substitution'; C='Bureau Squeeze'; D='Financial Restructuring'}
$annualRevenue = 2534.873d
$annualSoftware = 882.651d
$reportedCash = 217.599d
$minimumCash = 100d
$reportedPPE = 97.142d
$reportedDTA = 95.663d
$reportedReceivables = 602.946d
$reportedPrepaid = 43.199d
$reportedDeferredRevenue = 222.074d
$faceDebt = 5285d+2.977d
$carryingDebt = 5259.104d+2.977d
$carryingEquity = -3873.211d
$otherOperatingAssets = 791.867d+26.418d+100.547d+51.714d
$otherOperatingLiabilities = 9.107d+18.816d+88.119d-0.492d
$legacyClaims = 65d+22.794d+52.269d
$sale = 47.927d
$repurchasePayable = 28.162d
$netNonoperatingDTA = 15.600d-11.503d
$coreAccruals = 34.672d+122.267d+203.181d-9.107d-2.485d-$legacyClaims
$stubDA = 3.1d
$stubCapex = 6.5d
$stubWC = 5d
# Mortgage subcategory, its B2B complement, consumer, SaaS, on-premises and services.
$categories = @('Mortgage','OtherB2B','Consumer','SaaS','OnPrem','Services')
$fy26 = @(950d,(1422.193d-950d),230.029d,505.689d,302.429d,74.533d)
$fy26December = @(127d,121.613d,55.921d,115.662d,72.559d,19.204d)
$fy27December = @(220d,118d,59d,140d,74d,18d)

function Check-Amount {
    param([decimal]$Actual,[decimal]$Expected,[string]$Label,[decimal]$Tolerance=0.0000001d)
    if ([Math]::Abs($Actual-$Expected) -gt $Tolerance) { throw "$Label differs ($Actual versus $Expected)." }
}
function Add-Decimals {
    param([decimal[]]$Numbers)
    $total = 0d
    foreach ($number in $Numbers) { $total += $number }
    return $total
}
function Cents {
    param([decimal]$Value)
    return [decimal]::Round($Value,2,[MidpointRounding]::AwayFromZero)
}

$knownFactor = 1d
foreach ($year in 1..2) { $knownFactor *= 1.10d }
Check-Amount (121d/$knownFactor) 100d 'Known decimal discount test' 0d
Check-Amount (Add-Decimals $fy26) $annualRevenue 'FY26 revenue categories' 0d
Check-Amount (Add-Decimals $fy26[3..5]) $annualSoftware 'FY26 Software categories' 0d
Check-Amount (3055.737d-3045.991d) ($repurchasePayable-18.416d) 'R1 treasury stock and cash reconciliation' 0d

# Reuse only the declared scenario judgments, without executing the prior model.
$drivers = @('firstYear','loanVolume','growth','fiscalStartWeight','softwareGross',
    'stressedSoftwareGross','softwareRD','softwareSales','capexRate','stressedCapexRate',
    'daRate','policy','saasGrowth','stressedSaaSGrowth','onPremGrowth','servicesGrowth','distress')
$tokens = $null
$parseErrors = $null
$modelPath = Join-Path $PSScriptRoot '03-model-dcf.ps1'
$tree = [System.Management.Automation.Language.Parser]::ParseFile($modelPath,[ref]$tokens,[ref]$parseErrors)
if ($parseErrors.Count) { throw 'Unable to read the Model driver declarations.' }
foreach ($assignment in $tree.EndBlock.Statements) {
    if ($assignment -is [System.Management.Automation.Language.AssignmentStatementAst] -and
        $assignment.Left -is [System.Management.Automation.Language.VariableExpressionAst] -and
        $assignment.Left.VariablePath.UserPath -in $drivers) {
        . ([scriptblock]::Create($assignment.Extent.Text))
    }
}

$stubScores = (Add-Decimals $fy27December[0..2])*2d/3d
$stubSoftware = (Add-Decimals $fy27December[3..5])*2d/3d
$stubEBIT = $stubScores*0.886d+$stubSoftware*0.285d-35d-($stubScores+$stubSoftware)*0.075d
$stubOwnerCash = ($stubEBIT-$faceDebt*0.0565d/6d)*(1d-$taxRate)+$stubDA-$stubCapex-$stubWC

function Get-Opening {
    param([decimal]$RepurchaseClaim,[decimal]$SeparateTax)
    $accruals = $coreAccruals-$RepurchaseClaim
    $dta = $reportedDTA-$SeparateTax
    $wc = $minimumCash+$reportedReceivables+$reportedPrepaid-$reportedDeferredRevenue-$accruals
    $capital = $wc+$reportedPPE+$dta+$otherOperatingAssets-$otherOperatingLiabilities
    $excessSeptember = $reportedCash-$minimumCash+$sale-$legacyClaims-$RepurchaseClaim+$SeparateTax
    Check-Amount $capital ($carryingEquity+$carryingDebt-$excessSeptember) 'September opening capital'
    [pscustomobject]@{WC=$wc+$stubWC; Trade=$accruals; DTA=$dta;
        Excess=$excessSeptember+$stubOwnerCash; Capital=$capital; L=$faceDebt/$capital}
}

function Get-RevenuePath {
    param([string]$Id)
    $first = $firstYear[$Id]
    $mortgage = (1d+$first.Volume)*(1d+$first.Pulls)*(1d+$first.Yield)
    $multipliers = @($mortgage) + @(foreach ($name in $categories[1..5]) { 1d+$first[$name] })
    $fiscal = ,@(foreach ($i in 0..5) { $fy27December[$i]+($fy26[$i]-$fy26December[$i])*$multipliers[$i] })
    $path = $growth[$Id]
    $saas = $saasGrowth
    if ($Id -eq 'C') { $saas=$stressedSaaSGrowth }
    foreach ($j in 0..9) {
        $rates = @(
            ((1d+$loanVolume[$j])*(1d+$path.Pulls[$j])*(1d+$path.Yield[$j])),
            (1d+$path.OtherB2B[$j]),(1d+$path.Consumer[$j]),(1d+$saas[$j]),
            (1d+$onPremGrowth[$j]),(1d+$servicesGrowth[$j]))
        $fiscal += ,@(foreach ($i in 0..5) { $fiscal[$j][$i]*$rates[$i] })
    }
    $calendar = @()
    foreach ($j in 0..9) {
        $calendar += ,@(foreach ($i in 0..5) {
            $weight = $fiscalStartWeight[$categories[$i]]
            $outgoing = $fiscal[$j][$i]*$weight
            if ($j -eq 0) { $outgoing=$fy27December[$i]*2d/3d }
            $fiscal[$j][$i]-$outgoing+$fiscal[$j+1][$i]*$weight
        })
    }
    return ,$calendar
}

function Get-Valuation {
    param([string]$Id,[pscustomobject]$Opening,[decimal]$Rate,[switch]$NoNewDebt,[switch]$Freeze)
    $case = $policy[$Id]
    $calendar = Get-RevenuePath $Id
    $netPPE = $reportedPPE+$stubCapex-$stubDA
    $deferredTax = $Opening.DTA
    $wc = $Opening.WC
    $debt = $faceDebt
    $otherNet = $otherOperatingAssets-$otherOperatingLiabilities
    $equity = $wc+$netPPE+$deferredTax+$otherNet-$debt
    $schedule = @()
    $pv = 0d
    $factor = 1d
    foreach ($j in 0..9) {
        $period = $j+1
        $scores = Add-Decimals $calendar[$j][0..2]
        $software = Add-Decimals $calendar[$j][3..5]
        $sales = $scores+$software
        $sbc = $sales*$case.SBC[$j]
        $softwareDelivery = $softwareGross[$j]
        $softwareCapital = $capexRate[$j]
        if ($Id -eq 'C') {
            $softwareDelivery=$stressedSoftwareGross[$j]
            $softwareCapital=$stressedCapexRate[$j]
        }
        $ebit = $scores*(1d-$case.ScoreGross[$j]-$case.ScoreRD-$case.ScoreSales)+
            $software*(1d-$softwareDelivery-$softwareRD[$j]-$softwareSales[$j])-$case.Overhead[$j]-$sbc
        $da = $software*$daRate[$j]
        $capex = $software*$softwareCapital
        $cash = $sales*$minimumCash/$annualRevenue
        $endWC = $cash+$sales*($case.AR[$j]+($reportedPrepaid-$Opening.Trade)/$annualRevenue)-
            $software*$reportedDeferredRevenue/$annualSoftware
        if ($Freeze -and $period -gt 5) {
            $anchor = $schedule[4]
            $ratio = $sales/$anchor.Sales
            $ebit = $anchor.EBIT*$ratio
            $da = $anchor.DA*$ratio
            $capex = $anchor.Capex*$ratio
            $cash = $anchor.Cash*$ratio
            $endWC = $anchor.WC*$ratio
        }
        $taxRelease = 0d
        if ($period -le 3) { $taxRelease=1.584d }
        if ($period -eq 1) { $taxRelease+=12d }
        $investment = $capex-$da+$endWC-$wc-$taxRelease
        $income = ($ebit-$debt*$case.Interest[$j])*(1d-$taxRate)
        $payment = 0d
        if ($period -eq 1) { $payment=337.5d+2.485d }
        if ($period -eq 2) { $payment=$case.SecondPaydown+0.492d }
        $advance = 0d
        if (-not $NoNewDebt -and $payment -eq 0d) {
            $advance=[Math]::Max(0d,$investment)*[Math]::Min($case.IncrementalDebt,$Opening.L)
        }
        $capacity = $cash+($ebit+$da+$sbc)*$case.Covenant[[Math]::Min(2,$j)]
        $endDebt = [Math]::Max(0d,[Math]::Min($debt-$payment+$advance,$capacity))
        $fcfe = $income-$investment+($endDebt-$debt)
        Check-Amount $fcfe ($income+$da-$capex-($endWC-$wc)+$taxRelease+$endDebt-$debt) "$Id period $period cash flow"
        $deferredTax -= $taxRelease
        $equity += $income-$fcfe
        $netPPE += $capex-$da
        Check-Amount ($endWC+$netPPE+$deferredTax+$otherNet) ($equity+$endDebt) "$Id period $period balance sheet"
        $factor *= 1d+$Rate
        $pv += $fcfe/$factor
        $schedule += [pscustomobject]@{End=$valuationDate.AddYears($period); Sales=$sales;
            EBIT=$ebit; Cash=$cash; WC=$endWC; DA=$da; Capex=$capex}
        $debt=$endDebt
        $wc=$endWC
    }

    $g = $case.LongGrowth
    $return = $case.NewReturn
    if ($return -eq 0d) { $return=$Rate }
    $nopat = $schedule[-1].EBIT*(1d+$g)*(1d-$taxRate)
    $reinvestment = $nopat*$g/$return
    $afterTaxInterest = $debt*$case.Interest[-1]*(1d-$taxRate)
    $advance = [Math]::Min($Opening.L*$reinvestment,$debt*$g)
    if ($NoNewDebt) { $advance=0d }
    $oldTerminal = ($nopat-$reinvestment+$advance-$afterTaxInterest)/($Rate-$g)
    $terminal = $oldTerminal
    if ($NoNewDebt) { $terminal=($nopat-$reinvestment)/($Rate-$g)-$afterTaxInterest/$Rate }
    $shareValue = [Math]::Max(0d,($pv+$terminal/$factor+$Opening.Excess)/$shares)
    [pscustomobject]@{Value=$shareValue; ExplicitPV=$pv; TerminalPV=$terminal/$factor;
        Period11Investment=$reinvestment; Factor=$factor; FirstSales=$schedule[0].Sales;
        FirstDate=$schedule[0].End; LastDate=$schedule[-1].End; Count=$schedule.Count;
        OldNoDebt=($pv+$oldTerminal/$factor+$Opening.Excess)/$shares}
}

function Get-Recovery {
    param([decimal]$Rate)
    $ebit = $distress.Scores*$distress.ScoreMargin+$distress.Software*$distress.SoftwareMargin-$distress.SharedExpense
    $assets = $minimumCash+$ebit*(1d-$taxRate)/$Rate
    $claims = $faceDebt-337.5d+$legacyClaims+$distress.CreditorCure+$distress.Friction
    $factor = 1d
    foreach ($year in 1..$distress.Period) { $factor *= 1d+$Rate }
    $raw = ($assets-$claims)/($factor*$shares)
    [pscustomobject]@{Value=[Math]::Max(0d,$raw); Raw=$raw; Assets=$assets; Claims=$claims}
}

function Read-Outcomes {
    param([string]$File)
    $rows = [ordered]@{}
    foreach ($line in Get-Content -LiteralPath $File -Encoding UTF8) {
        if ($line -match '^\| ([A-D]) \| ([^|]+?) \| (0\.\d+) \| \$([\d.]+) \|$') {
            $rows[$Matches[1]]=[pscustomobject]@{Name=$Matches[2]; Odds=[decimal]$Matches[3]; Value=[decimal]$Matches[4]}
        }
    }
    if ($rows.Count -ne 4) { throw "Incomplete outcome table in $File." }
    return $rows
}

$runPath = Split-Path -Parent $PSScriptRoot
$originalTable = Read-Outcomes (Join-Path $runPath '03-model.md')
$refuteTable = Read-Outcomes (Join-Path $runPath '04-refute.md')
$compareTable = Read-Outcomes (Join-Path $runPath '05-compare.md')
$refuteText = Get-Content -LiteralPath (Join-Path $runPath '04-refute.md') -Raw -Encoding UTF8
$compareText = Get-Content -LiteralPath (Join-Path $runPath '05-compare.md') -Raw -Encoding UTF8
$weighText = Get-Content -LiteralPath (Join-Path $runPath '02-weigh.md') -Raw -Encoding UTF8
if ($compareText -match '(?m)^\| C\d+ \| .* \| (Confirmed|Partly confirmed) \|') {
    throw 'Compare contains an adopted finding that requires review.'
}

$legacyOpening = Get-Opening 0d 0d
$r1Opening = Get-Opening $repurchasePayable 0d
$finalOpening = Get-Opening $repurchasePayable $netNonoperatingDTA
$weightedOriginal = 0d
$weightedR1 = 0d
$weightedFinal = 0d
$balancesChecked = 0
$reviewed = @{}
$invariant = [Globalization.CultureInfo]::InvariantCulture
function Display-Decimal {
    param([decimal]$Value)
    return $Value.ToString('0.00',$invariant)
}

foreach ($id in @('A','B','C')) {
    $old = Get-Valuation $id $legacyOpening $discountRate
    $r1 = Get-Valuation $id $r1Opening $discountRate
    $base = Get-Valuation $id $finalOpening $discountRate
    $low = Get-Valuation $id $finalOpening ($discountRate-0.01d)
    $high = Get-Valuation $id $finalOpening ($discountRate+0.01d)
    $noNew = Get-Valuation $id $finalOpening $discountRate -NoNewDebt
    $held = Get-Valuation $id $finalOpening $discountRate -Freeze
    Check-Amount (Cents $old.Value) $originalTable[$id].Value "$id Model value" 0d
    Check-Amount (Cents $base.Value) $refuteTable[$id].Value "$id Refute value" 0d
    Check-Amount ($base.FirstDate-$valuationDate.AddYears(1)).Days 0d "$id first period" 0d
    Check-Amount ($base.LastDate-$valuationDate.AddYears(10)).Days 0d "$id terminal date" 0d
    $arrow = [string][char]0x2192
    $p = Display-Decimal $odds[$id]
    $v0 = Display-Decimal (Cents $old.Value)
    $v1 = Display-Decimal (Cents $r1.Value)
    $v2 = Display-Decimal (Cents $base.Value)
    $vNoNewOld = Display-Decimal (Cents $noNew.OldNoDebt)
    $vNoNew = Display-Decimal (Cents $noNew.Value)
    $dollar = [string][char]36
    $rowR1 = '| R1 | {0} | {1} {2} {1} | {3}{4} {2} {3}{5} |' -f $id,$p,$arrow,$dollar,$v0,$v1
    $rowR2 = '| R2 | {0} | {1} {2} {1} | {3}{4} {2} {3}{5} |' -f $id,$p,$arrow,$dollar,$v1,$v2
    $rowR3 = '| R3 | {0}, no-new-borrowing sensitivity | {1} {2} {1} | {3}{4} {2} {3}{5} |' -f $id,$p,$arrow,$dollar,$vNoNewOld,$vNoNew
    foreach ($row in @($rowR1,$rowR2,$rowR3)) {
        if (-not $refuteText.Contains($row)) { throw "Published change log differs from $row" }
    }
    $sensitivity = '| {0} | {1}{2} | {1}{3} | {1}{4} | {1}{5} |' -f $id,$dollar,
        (Display-Decimal $low.Value),(Display-Decimal $high.Value),$vNoNew,(Display-Decimal $held.Value)
    if (-not $refuteText.Contains($sensitivity) -or -not $compareText.Contains($sensitivity)) {
        throw "$id published sensitivities differ from $sensitivity"
    }
    $weightedOriginal += $odds[$id]*$old.Value
    $weightedR1 += $odds[$id]*$r1.Value
    $weightedFinal += $odds[$id]*$base.Value
    $balancesChecked += $old.Count+$r1.Count+$base.Count+$low.Count+$high.Count+$noNew.Count+$held.Count
    $reviewed[$id]=$base.Value
    [pscustomobject]@{ID=$id; Period1Revenue=$base.FirstSales; ExplicitPV=$base.ExplicitPV;
        TerminalPV=$base.TerminalPV; Reinvest11=$base.Period11Investment; DiscountDivisor=$base.Factor;
        Old=$old.Value; R1=$r1.Value; Final=$base.Value; R3Before=$noNew.OldNoDebt; R3After=$noNew.Value} | Format-List
}

$d = Get-Recovery $discountRate
$dLow = Get-Recovery ($discountRate-0.01d)
$dHigh = Get-Recovery ($discountRate+0.01d)
Check-Amount $d.Value $refuteTable.D.Value 'D recovery' 0d
Check-Amount $dLow.Value 0d 'D sensitivity -100 bp' 0d
Check-Amount $dHigh.Value 0d 'D sensitivity +100 bp' 0d
$reviewed.D=$d.Value
$weightedOriginal += $odds.D*$d.Value
$weightedR1 += $odds.D*$d.Value
$weightedFinal += $odds.D*$d.Value
Check-Amount (Cents ($weightedR1-$weightedOriginal)) (-1.53d) 'R1 weighted effect' 0d
Check-Amount (Cents ($weightedFinal-$weightedR1)) 0.19d 'R2 weighted effect' 0d

$jsonEntries = @()
$printedTotal = 0d
$totalProb = 0d
foreach ($id in $odds.Keys) {
    $published = $compareTable[$id]
    if ($published.Name -cne $names[$id] -or $published.Name -cne $refuteTable[$id].Name) { throw "Invalid name for $id." }
    Check-Amount $published.Odds $odds[$id] "$id probability" 0d
    Check-Amount $published.Odds $refuteTable[$id].Odds "$id Refute probability" 0d
    Check-Amount $published.Value (Cents $reviewed[$id]) "$id Compare value" 0d
    $permittedStep = 100d
    if ($published.Odds -ge 0.10d) { $permittedStep=20d }
    if (($published.Odds*$permittedStep)%1d -ne 0d) { throw "$id probability increment." }
    $probabilityPattern = '(?m)^\| '+$id+' \| '+$published.Name+' \| [^\r\n]+ \| '+[regex]::Escape((Display-Decimal $published.Odds))+' \|'
    if ($weighText -notmatch $probabilityPattern) { throw "$id Weigh probability differs." }
    $totalProb += $published.Odds
    $printedTotal += $published.Odds*$published.Value
    $jsonEntries += ('  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f
        (ConvertTo-Json -InputObject $published.Name -Compress),(Display-Decimal $published.Odds),
        (Display-Decimal $published.Value))
}
Check-Amount $totalProb 1d 'Probability sum' 0.000000001d
Check-Amount (Cents $printedTotal) (Cents $weightedFinal) 'Weighted value from printed rows' 0d
$newLine = [Environment]::NewLine
$json = '['+$newLine+($jsonEntries -join (','+$newLine))+$newLine+']'
$decoded = ConvertFrom-Json -InputObject $json
$ids = @('A','B','C','D')
if ($decoded.Count -ne $ids.Count) { throw 'Invalid JSON outcome count.' }
foreach ($i in 0..3) {
    $record = $compareTable[$ids[$i]]
    if (($decoded[$i].PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or
        $decoded[$i].name -cne $record.Name) { throw 'Invalid JSON schema or outcome name.' }
    Check-Amount ([decimal]$decoded[$i].probability) $record.Odds 'JSON probability' 0d
    Check-Amount ([decimal]$decoded[$i].fair_value) $record.Value 'JSON fair value' 0d
}
[pscustomobject]@{
    DiscountRate=$discountRate; Shares=$shares; OpeningCapital=$finalOpening.Capital; OpeningWC=$finalOpening.WC;
    OpeningDTA=$finalOpening.DTA; Excess=$finalOpening.Excess; L=$finalOpening.L; StubOwnerCash=$stubOwnerCash;
    WeightedOriginal=$weightedOriginal; R1=$weightedR1-$weightedOriginal; R2=$weightedFinal-$weightedR1;
    WeightedFinal=$weightedFinal; PrintedTotal=$printedTotal; SumProb=$totalProb; BalanceChecks=$balancesChecked;
    DAssets=$d.Assets; DClaims=$d.Claims; DUnfloored=$d.Raw; DLowUnfloored=$dLow.Raw; DHighUnfloored=$dHigh.Raw
} | Format-List
Write-Output $json
