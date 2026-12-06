$ErrorActionPreference = 'Stop'

# Audit targets transcribed from Model, Refute and Compare. All money is USD millions
# except per-share figures. Targets are used only after the independent calculations.
$outcomeNames = [ordered]@{
    A='Repeat Deployments'; B='Competitive Market'; C='Financing Retrenchment'
    D='Input Shortfall'; E='Creditor Restructuring'
}
$finalOdds = [ordered]@{ A=[decimal]0.40; B=[decimal]0.35; C=[decimal]0.15; D=[decimal]0.05; E=[decimal]0.05 }
$publishedCents = @{ A=[decimal]94.56; B=[decimal]35.69; C=[decimal]21.77; D=[decimal]21.96; E=[decimal]0.00 }
$publishedModel = @{ A=[decimal]103.6995; B=[decimal]35.6897; C=[decimal]21.7724; D=[decimal]21.9340; E=[decimal]0 }
$expectedRefute = @{ A=[decimal]94.558825; B=[decimal]35.689655; C=[decimal]21.772370; D=[decimal]21.964935; E=[decimal]0 }
$expectedSensitivity = @{
    A=[decimal[]]@(107.98,83.84,94.39,98.15)
    B=[decimal[]]@(39.34,32.74,35.53,42.28)
    D=[decimal[]]@(24.27,20.10,21.90,23.76)
}
$moneyCheck = [decimal]0.000001
$modelPriceTolerance = [decimal]0.000052
$reportedWeighted = [decimal]54.68
$officialTreasury = [decimal]0.0493
$officialPremium = [decimal]0.0441
$quantaCalifornia = [decimal]249.878
$quantaTennessee = [decimal]117.124

# Import the archived inputs and literal volume, price and cost assumptions only.
# The preceding calculators, forecast schedules and valuation outputs are never run.
$archived = Get-Content -LiteralPath (Join-Path $PSScriptRoot '04-refute-rebuild.ps1') -Raw
$firstFunction = $archived.IndexOf('function Sum-Decimal', [StringComparison]::Ordinal)
if ($firstFunction -lt 1) { throw 'Refute input boundary is missing.' }
$reviewRoot = $PSScriptRoot
$archivedInputs = $archived.Substring(0,$firstFunction).Replace('$PSScriptRoot','$reviewRoot')
. ([scriptblock]::Create($archivedInputs))

function Assert-Near([decimal]$actual,[decimal]$expected,[decimal]$tolerance,[string]$label) {
    if ([math]::Abs($actual-$expected) -gt $tolerance) {
        throw "$label yielded $actual, expected $expected."
    }
}

function Add-Decimal($numbers) {
    $total = [decimal]0
    foreach ($amount in $numbers) { $total += [decimal]$amount }
    return $total
}

if (([decimal]121/(1+[decimal]0.10))/(1+[decimal]0.10) -ne 100) {
    throw 'Known discount calculation failed.'
}
Assert-Near $baseRate ($officialTreasury+$officialPremium) 0 'Discount rate'
Assert-Near ($quantaCalifornia+$quantaTennessee) 367.002 0 'Quanta counterparty amounts'
$trailing = [ordered]@{}
foreach ($item in $filed.Keys) {
    $sourceAmounts = $filed[$item]
    $trailing[$item] = [decimal]$sourceAmounts[1]-[decimal]$sourceAmounts[2]+[decimal]$sourceAmounts[0]
}
Assert-Near $trailing.Revenue 3829.939 0 'Trailing revenue'
Assert-Near $trailing.NetCommon 518.306 0 'Trailing net income to common'
Assert-Near ($trailing.Product+$trailing.Installation+$trailing.Service+$trailing.Power) $trailing.Revenue 0 'Sum of revenue types'

$decemberRevenue = ($guideMid-[decimal]$filed.Revenue[1])/3
$decemberAmortization = $quarterLeaseOracle/3
$decemberHardware = $decemberRevenue-($quarterInstall+$quarterService+$quarterPower)/3+$decemberAmortization
$decemberGross = $decemberHardware*$quarterGM[0]+($quarterInstall*$quarterGM[1]+$quarterService*$quarterGM[2]+$quarterPower*$quarterGM[3])/3-$decemberAmortization
$decemberOperatingExpenses = (Add-Decimal $quarterOpEx)/3
$octNovPretax = 2*($decemberGross-$decemberOperatingExpenses)-$stubInterest
$octNovIncome = $octNovPretax*(1-$stubTax)-2*$decemberRevenue*$minorityPct
$octNovInvestment = ($quarterCapex-$quarterDepreciation-$quarterLeaseOracle)*[decimal]2/3+$stubWc+$stubJV
$initialExcess = $cash-$cashReserve-$local
$excessAtValuation = $initialExcess+$octNovIncome-$octNovInvestment+$initialExcess*$excessYield*(1-$stubTax)/6
$startingDebt = $principalNoteDebt-$localLoan+$financialLeases+$managedContractPV
$reportedFinancingDebt = $bookNoteDebt+$financialLeases+$managedContractPV
$borrowShare = $reportedFinancingDebt/($bookEquity+$reportedFinancingDebt-$initialExcess)
$workingCapitalStart = $billed+$unbilled+$inventories-$payable-$customerFunding+$stubWc
$plantStart = $fixedAssets+($quarterCapex-$quarterDepreciation)*[decimal]2/3
$oracleStart = $oracleBalance-2*$decemberAmortization
$affiliateStart = $equityMethodAssets+$stubJV
$operatingCash = $cashReserve+$local-$localLoan
$totalEquityStart = $bookEquity-$initialExcess-($principalNoteDebt-$bookNoteDebt)+$octNovInvestment
Assert-Near ($operatingCash+$workingCapitalStart+$plantStart+$oracleStart+$affiliateStart+$otherAssets-$otherLiabilities-$startingDebt) $totalEquityStart $moneyCheck 'Opening operating balance sheet'

function Get-ReviewValue([string]$id,[decimal]$rate,[bool]$useRefute,[int]$freezeYear,[bool]$forbidDraws) {
    $plan = $drivers[$id]
    $growth = [decimal]$plan.G
    $returnNew = $rate
    $capexReturn = $baseRate
    if ($id -eq 'A' -and -not $useRefute) {
        $returnNew = [decimal]$plan.MoatReturn
        $capexReturn = $returnNew
    }
    $fleetMW = $openingFleet
    $powerRevenue = $annualPower
    $wc = $workingCapitalStart
    $plant = $plantStart
    $oracleAsset = $oracleStart
    $affiliates = $affiliateStart
    $totalEquity = $totalEquityStart
    $draw = [decimal]0
    $longInterest = $startingDebt*($cashRate10y+[decimal]$plan.RefiSpread)
    $unlimitedNol = $openingLosses[0]
    $limitedNol = $openingLosses[1]
    $taxCredits = $creditPool
    $factor = [decimal]1
    $cashPV = [decimal]0
    $schedule = [System.Collections.Generic.List[object]]::new()

    foreach ($year in 1..10) {
        $i = $year-1
        $calendarFraction = [decimal]1
        $mw = [decimal]$plan.MW[$i]
        $acceptedForService = $mw
        $oracleRelease = [decimal]$plan.Oracle[$i]
        $calendarOracle = $oracleRelease
        if ($year -eq 1) {
            $calendarFraction = [decimal]11/12
            $acceptedForService = $mw*$calendarFraction+$decemberHardware/$quarterPrice
            $calendarOracle -= $decemberAmortization
        }
        $netNewService = $acceptedForService*[decimal]$plan.Attach-$fleetMW*[decimal]$plan.Retire
        $installedService = ($fleetMW+$netNewService/2)*[decimal]$plan.ServiceFee
        $fleetMW += $netNewService
        $hardware = $mw*[decimal]$plan.Price[$i]
        $installation = $hardware*[decimal]$plan.Install[$i]
        $annualRevenue = $hardware+$installation+$installedService+$powerRevenue
        $revenue = $annualRevenue*$calendarFraction-$calendarOracle
        $gross = ($hardware*[decimal]$plan.PM[$i]+$installation*[decimal]$plan.IM[$i]+$installedService*[decimal]$plan.SM[$i]+$powerRevenue*[decimal]0.30)*$calendarFraction-$calendarOracle
        $expenses = $revenue*([decimal]$plan.RD[$i]+[decimal]$plan.Sales[$i]+[decimal]$plan.GA[$i])
        $ebit = $gross-$expenses
        $wcRatio = [decimal]$plan.AR[$i]+[decimal]$plan.Inventory[$i]-[decimal]$plan.Pay-[decimal]$plan.Deposit
        $capexRatio = [decimal]$plan.Capex[$i]
        $daRatio = [decimal]$plan.DA[$i]
        $affiliateRatio = [decimal]$plan.JV[$i]
        if ($year -eq 10) {
            $netInvestmentRatio = ($ebit/$revenue)*(1-$steadyTax)*$growth/$capexReturn
            $capexRatio = $netInvestmentRatio+$daRatio-$wcRatio*$growth/(1+$growth)-$affiliateRatio
        }
        if ($freezeYear -gt 0 -and $year -gt $freezeYear) {
            $frozen = $schedule[$freezeYear-1]
            $ebit = $revenue*$frozen.Margin
            $wcRatio = $frozen.WcRatio
            $capexRatio = $frozen.CapexRatio
            $daRatio = $frozen.DaRatio
        }
        $capex = $revenue*$capexRatio
        $ordinaryDa = $revenue*$daRatio
        if ($year -eq 1) {
            $revenue += $decemberRevenue
            $ebit += $decemberGross-$decemberOperatingExpenses
            $capex += $quarterCapex/3
            $ordinaryDa += $quarterDepreciation/3
        }
        $closingWc = $wcRatio*$revenue
        $affiliateCash = $affiliateRatio*$revenue
        $reinvestment = $capex-$ordinaryDa-$oracleRelease+($closingWc-$wc)+$affiliateCash

        $interest = $existingCost+$draw*$revolverCost
        if ($year -eq 4) { $interest += ($longInterest-$existingCost)*[decimal]15/365 }
        if ($year -gt 4) { $interest = $longInterest }
        $pretax = $ebit-$interest
        $incomeForTax = [math]::Max([decimal]0,$pretax)
        $domestic = $incomeForTax*$taxableUS
        $legacyUse = [math]::Min($domestic,$unlimitedNol)
        $limitedUse = [math]::Min($limitedNol,($domestic-$legacyUse)*[decimal]0.80)
        $beforeCredit = $incomeForTax*$steadyTax-($legacyUse+$limitedUse)*[decimal]0.23
        $creditsApplied = [math]::Min($taxCredits,$beforeCredit/2)
        $tax = $beforeCredit-$creditsApplied
        $unlimitedNol -= $legacyUse
        $limitedNol -= $limitedUse+([math]::Min([decimal]0,$pretax))*$taxableUS
        $taxCredits -= $creditsApplied
        if ($year -eq $homeYears) { $unlimitedNol=[decimal]0; $taxCredits=[decimal]0 }
        $income = $pretax-$tax-$revenue*$minorityPct

        $closingDraw = [decimal]0
        if ($year -le 3 -and -not $forbidDraws) {
            $covenantIncome = $ebit
            if ($useRefute) { $covenantIncome += $ordinaryDa+$revenue*[decimal]$plan.SBC[$i] }
            $coverageLimit = ($covenantIncome/$coverageThreshold-$existingCost)/$revolverCost
            $securedLimit = $covenantIncome*$leverageThreshold
            $facilityLimit = [math]::Min([decimal]$plan.LenderCap,[math]::Min($coverageLimit,$securedLimit))
            $closingDraw = [math]::Max([decimal]0,[math]::Min($facilityLimit,$draw+$borrowShare*$reinvestment))
        }
        $netBorrowing = $closingDraw-$draw
        $owner = $income-$reinvestment+$netBorrowing
        $factor *= 1+$rate
        $cashPV += $owner/$factor
        $plant += $capex-$ordinaryDa
        $oracleAsset -= $oracleRelease
        $affiliates += $affiliateCash
        $totalEquity += $income-$owner
        $netCapital = $operatingCash+$closingWc+$plant+$oracleAsset+$affiliates+$otherAssets-$otherLiabilities
        Assert-Near ($netCapital-$startingDebt-$closingDraw) $totalEquity $moneyCheck "$id period $year operating balance"
        $schedule.Add([pscustomobject]@{
            End=$valuationDate.AddYears($year); Revenue=$revenue; EBIT=$ebit; Margin=$ebit/$revenue
            WcRatio=$wcRatio; CapexRatio=$capex/$revenue; DaRatio=$ordinaryDa/$revenue
            Capex=$capex; Owner=$owner; Draw=$closingDraw
        })
        $draw = $closingDraw
        $wc = $closingWc
        $powerRevenue *= $powerRetention
    }
    Assert-Near $oracleAsset 0 $moneyCheck "$id Oracle asset roll-forward"
    $end = $schedule[9]
    $terminalRevenue = $end.Revenue*(1+$growth)
    $nopat = $end.EBIT*(1+$growth)*(1-$steadyTax)
    $terminalInvestment = $growth/$returnNew*$nopat
    if ($rate -eq $baseRate -and $freezeYear -eq 0) {
        $ratioInvestment = $terminalRevenue*($end.CapexRatio-$end.DaRatio+[decimal]$plan.JV[9])+$wc*$growth
        Assert-Near $ratioInvestment $terminalInvestment $moneyCheck "$id steady-state investment"
    }
    $terminalOwner = $nopat-$longInterest*(1-$steadyTax)-$terminalRevenue*$minorityPct-$terminalInvestment
    $terminal = $terminalOwner/($rate-$growth)
    $terminalPV = $terminal/$factor
    $value = [math]::Max([decimal]0,($cashPV+$terminalPV+$excessAtValuation)/$commonShares)
    [pscustomobject]@{
        Value=$value; Rows=$schedule; NOPAT=$nopat; Reinvest=$terminalInvestment
        Terminal=$terminal; TerminalPV=$terminalPV; ExplicitPV=$cashPV; TerminalReturn=$returnNew
    }
}

$old = [ordered]@{}
$checked = [ordered]@{}
foreach ($id in @('A','B','C','D')) {
    $old[$id] = Get-ReviewValue $id $baseRate $false 0 $false
    $checked[$id] = Get-ReviewValue $id $baseRate $true 0 $false
    $row = $checked[$id]
    Assert-Near $old[$id].Value $publishedModel[$id] $modelPriceTolerance "$id Model per share"
    Assert-Near $row.Value $expectedRefute[$id] $moneyCheck "$id Refute per share"
    '{0} | first {1:yyyy-MM-dd}, last {2:yyyy-MM-dd}, P1 sales {3:0.000}, owner cash {4:0.000}, P11 NOPAT {5:0.000}, P11 investment {6:0.000}, terminal {7:0.000}, PV explicit {8:0.000}, PV terminal {9:0.000}, price {10:0.000000}' -f $id,$row.Rows[0].End,$row.Rows[9].End,$row.Rows[0].Revenue,$row.Rows[0].Owner,$row.NOPAT,$row.Reinvest,$row.Terminal,$row.ExplicitPV,$row.TerminalPV,$row.Value
}
$recoverable = [decimal]0
$pledgedAssets = @($billed,$unbilled,$inventories,$fixedAssets,$equityMethodAssets)
foreach ($i in 0..4) { $recoverable += $pledgedAssets[$i]*$distressRecoveries[$i] }
$recoverable += [math]::Max([decimal]0,$excessAtValuation+$cashReserve-$distressUse)
$claims = $startingDebt+$payable*$distressTradePct+$customerFunding*$distressCustomerPct+$distressPriority
$recovery = ($recoverable-$claims)/$commonShares
foreach ($y in 1..$distressWhen) { $recovery /= 1+$baseRate }
$checked.E = [pscustomobject]@{ Value=[math]::Max([decimal]0,$recovery) }
$old.E = $checked.E
Assert-Near $recovery -3.5961 $modelPriceTolerance 'E unfloored recovery'

$aBeforeFreeze = Get-ReviewValue 'A' $baseRate $true $freezeAfter.A $false
$aAfterFreeze = Get-ReviewValue 'A' $baseRate $true $auditedAFadeYear $false
Assert-Near $aBeforeFreeze.Value 96.302350 $moneyCheck 'R2 before freeze correction'
Assert-Near $aAfterFreeze.Value 98.151277 $moneyCheck 'R2 after freeze correction'
foreach ($id in $expectedSensitivity.Keys) {
    $anchor = $freezeAfter[$id]
    if ($id -eq 'A') { $anchor = $auditedAFadeYear }
    $scenarioTests = @(
        (Get-ReviewValue $id ($baseRate-[decimal]0.01) $true 0 $false),
        (Get-ReviewValue $id ($baseRate+[decimal]0.01) $true 0 $false),
        (Get-ReviewValue $id $baseRate $true 0 $true),
        (Get-ReviewValue $id $baseRate $true $anchor $false)
    )
    foreach ($i in 0..3) {
        Assert-Near ([math]::Round($scenarioTests[$i].Value,2)) $expectedSensitivity[$id][$i] 0 "$id sensitivity $i"
    }
}

$priorWeightValue = [decimal]0
$finalWeightValue = [decimal]0
$printedWeightValue = [decimal]0
$rowText = [System.Collections.Generic.List[string]]::new()
$invariant = [Globalization.CultureInfo]::InvariantCulture
Assert-Near (Add-Decimal $finalOdds.Values) 1 0.000000001 'Final probability sum'
foreach ($id in $outcomeNames.Keys) {
    $weight = $finalOdds[$id]
    $price = [math]::Round($checked[$id].Value,2)
    if ($weight -lt 0 -or $weight -gt 1 -or $weight % [decimal]0.05 -ne 0 -or [string]::IsNullOrWhiteSpace($outcomeNames[$id])) {
        throw "Incomplete outcome or invalid probability for $id."
    }
    Assert-Near $price $publishedCents[$id] 0 "$id printed fair value"
    $priorWeightValue += $probability[$id]*$checked[$id].Value
    $finalWeightValue += $weight*$checked[$id].Value
    $printedWeightValue += $weight*$price
    $escapedName = ConvertTo-Json -InputObject $outcomeNames[$id] -Compress
    $rowText.Add('  {"name": '+$escapedName+', "probability": '+$weight.ToString('0.00',$invariant)+', "fair_value": '+$price.ToString('0.00',$invariant)+'}')
}
$r1 = $probability.A*($checked.A.Value-$old.A.Value)
$r3 = $probability.D*($checked.D.Value-$old.D.Value)
$c1 = $finalWeightValue-$priorWeightValue
Assert-Near $r1 -3.199225 $moneyCheck 'R1 weighted effect'
Assert-Near $r3 0.001545 $moneyCheck 'R3 weighted effect'
Assert-Near $c1 2.943459 $moneyCheck 'C1 weighted effect'
Assert-Near ([math]::Round($printedWeightValue,2)) $reportedWeighted 0 'Weighted value from printed cents'
Assert-Near ([math]::Round($finalWeightValue,2)) $reportedWeighted 0 'Weighted value from full precision'

# Verify the before and after entries in the delivered stage records.
$archivePaths = @('..\04-refute.md','..\05-compare.md')
$requiredLogs = @(
    @('| R1 | A | 0.35 -> 0.35 | $103.70 -> $94.56 |',
      '| R2 | A | 0.35 -> 0.35 | $96.30 -> $98.15 (pre-fade sensitivity after R1) |',
      '| R3 | D | 0.05 -> 0.05 | $21.93 -> $21.96 |'),
    @('| C1 | A | 0.35 -> 0.40 | $94.56 -> $94.56 |',
      '| C1 | B | 0.40 -> 0.35 | $35.69 -> $35.69 |')
)
$arrow = [string][char]0x2192
foreach ($i in 0..1) {
    $stageText = Get-Content -LiteralPath (Join-Path $PSScriptRoot $archivePaths[$i]) -Raw -Encoding UTF8
    foreach ($line in $requiredLogs[$i]) {
        if (-not $stageText.Contains($line.Replace('->',$arrow))) { throw "Missing or inconsistent change log: $line" }
    }
}

$outcomeJson = "[`n"+($rowText -join ",`n")+"`n]"
$parsed = ConvertFrom-Json -InputObject $outcomeJson
if (-not $outcomeJson.StartsWith('[') -or -not $outcomeJson.EndsWith(']') -or $parsed.Count -ne $outcomeNames.Count) {
    throw 'Outcome JSON must be one bare array.'
}
$j = 0
foreach ($id in $outcomeNames.Keys) {
    $row = $parsed[$j]
    if (($row.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or $row.name -cne $outcomeNames[$id]) {
        throw "Invalid JSON keys or name at $id."
    }
    Assert-Near ([decimal]$row.probability) $finalOdds[$id] 0 "$id JSON probability"
    Assert-Near ([decimal]$row.fair_value) $publishedCents[$id] 0 "$id JSON fair value"
    $j++
}

'Excess {0:0.000000}, diluted shares {1:0.000000}, book debt share {2:0.000000%}, discount rate {3:0.0000}' -f $excessAtValuation,$commonShares,$borrowShare,$baseRate
'R1 A return {0:0.00%} -> {1:0.00%}, P10 capex {2:0.000} -> {3:0.000}, P11 investment {4:0.000} -> {5:0.000}, weighted effect {6:0.000000}' -f $old.A.TerminalReturn,$checked.A.TerminalReturn,$old.A.Rows[9].Capex,$checked.A.Rows[9].Capex,$old.A.Reinvest,$checked.A.Reinvest,$r1
'R2 P3/P4 margins {0:0.0000%}/{1:0.0000%}, freeze {2:0.000000} -> {3:0.000000}' -f $checked.A.Rows[2].Margin,$checked.A.Rows[3].Margin,$aBeforeFreeze.Value,$aAfterFreeze.Value
'R3 D period-2 draw {0:0.000000} -> {1:0.000000}, owner cash {2:0.000000} -> {3:0.000000}, weighted effect {4:0.000000}' -f $old.D.Rows[1].Draw,$checked.D.Rows[1].Draw,$old.D.Rows[1].Owner,$checked.D.Rows[1].Owner,$r3
'C1 effect {0:0.000000}; full precision {1:0.000000}; table cents weighted {2:0.000000} -> {3:0.00}' -f $c1,$finalWeightValue,$printedWeightValue,$reportedWeighted
$outcomeJson
